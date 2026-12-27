param(
    [switch]$Quiet,
    [switch]$Json,
    [switch]$SkipGlobal
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsRoot = Join-Path $RepoRoot '.agents\skills'
$RootAgentsPath = Join-Path $RepoRoot 'AGENTS.md'
$RootDesignPath = Join-Path $RepoRoot 'DESIGN.md'
$ExpectedSkills = @('orchestrate', 'humanize', 'code', 'design', 'office', 'setup')

$Results = New-Object System.Collections.Generic.List[object]

function Add-CheckResult {
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('OK', 'INFO', 'FAIL')]
        [string]$Status,
        [Parameter(Mandatory = $true)]
        [string]$Check,
        [Parameter(Mandatory = $true)]
        [string]$Target,
        [Parameter(Mandatory = $true)]
        [string]$Message
    )

    $Results.Add([PSCustomObject]@{
        status  = $Status
        check   = $Check
        target  = $Target
        message = $Message
    })
}

function Normalize-DirectoryPath {
    param(
        [Parameter(Mandatory = $true)]
        [string]$PathValue
    )

    try {
        return [IO.Path]::GetFullPath($PathValue).TrimEnd('\')
    } catch {
        return $null
    }
}

function Get-SafeFileHash {
    param(
        [Parameter(Mandatory = $true)]
        [string]$LiteralPath
    )

    if (-not (Test-Path -LiteralPath $LiteralPath -PathType Leaf)) {
        return $null
    }

    return (Get-FileHash -Algorithm SHA256 -LiteralPath $LiteralPath).Hash
}

function Get-RelativeRepoPath {
    param(
        [Parameter(Mandatory = $true)]
        [string]$FullPath
    )

    $normalizedRoot = Normalize-DirectoryPath -PathValue $RepoRoot
    if ($null -ne $normalizedRoot -and $FullPath.StartsWith($normalizedRoot + '\', [StringComparison]::OrdinalIgnoreCase)) {
        return $FullPath.Substring($normalizedRoot.Length + 1)
    }

    return $FullPath
}

function Test-SkillJunction {
    param(
        [Parameter(Mandatory = $true)]
        [string]$PathValue,
        [Parameter(Mandatory = $true)]
        [bool]$Required,
        [Parameter(Mandatory = $true)]
        [string]$ExpectedNormalized
    )

    $item = Get-Item -LiteralPath $PathValue -Force -ErrorAction SilentlyContinue
    if ($null -eq $item) {
        if ($Required) {
            Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $PathValue -Message 'missing required skill junction'
        } else {
            Add-CheckResult -Status 'INFO' -Check 'junction' -Target $PathValue -Message 'optional skill path absent'
        }
        return
    }

    $isReparse = [bool]($item.Attributes -band [IO.FileAttributes]::ReparsePoint)
    if (-not $isReparse) {
        if ($item.PSIsContainer -and (-not $Required)) {
            Add-CheckResult -Status 'INFO' -Check 'junction' -Target $PathValue -Message 'optional skill path is regular directory'
        } else {
            Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $PathValue -Message 'path is not a junction'
        }
        return
    }

    $rawTarget = $null
    if ($null -ne $item.PSObject.Properties['Target']) {
        $rawTarget = $item.Target
    }

    $targetCandidates = @($rawTarget | Where-Object { $_ -is [string] -and -not [string]::IsNullOrWhiteSpace($_) })
    if ($targetCandidates.Count -eq 0) {
        Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $PathValue -Message 'junction target missing or unreadable'
        return
    }

    $normalizedTarget = Normalize-DirectoryPath -PathValue $targetCandidates[0]
    if ($null -eq $normalizedTarget) {
        Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $PathValue -Message ('invalid junction target: ' + $targetCandidates[0])
        return
    }

    if (-not (Test-Path -LiteralPath $normalizedTarget -PathType Container)) {
        Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $PathValue -Message ('dangling junction target: ' + $normalizedTarget)
        return
    }

    if ($normalizedTarget -ine $ExpectedNormalized) {
        Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $PathValue -Message ('wrong junction target: ' + $normalizedTarget + '; expected ' + $ExpectedNormalized)
        return
    }

    Add-CheckResult -Status 'OK' -Check 'junction' -Target $PathValue -Message 'linked to repo skills'
}

function Compare-HashPair {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Check,
        [Parameter(Mandatory = $true)]
        [string]$SourcePath,
        [Parameter(Mandatory = $true)]
        [string]$TargetPath,
        [Parameter(Mandatory = $true)]
        [string]$DisplayTarget,
        [switch]$OptionalTarget,
        [switch]$SuggestCopy
    )

    $sourceExists = Test-Path -LiteralPath $SourcePath -PathType Leaf
    $targetExists = Test-Path -LiteralPath $TargetPath -PathType Leaf

    if (-not $targetExists) {
        if ($OptionalTarget) {
            Add-CheckResult -Status 'INFO' -Check $Check -Target $DisplayTarget -Message 'optional file absent'
        } else {
            Add-CheckResult -Status 'FAIL' -Check $Check -Target $DisplayTarget -Message 'missing required file'
        }
        return
    }

    if (-not $sourceExists) {
        Add-CheckResult -Status 'FAIL' -Check $Check -Target $DisplayTarget -Message ('missing source file: ' + (Get-RelativeRepoPath -FullPath $SourcePath))
        return
    }

    $sourceHash = Get-SafeFileHash -LiteralPath $SourcePath
    $targetHash = Get-SafeFileHash -LiteralPath $TargetPath

    if ($sourceHash -eq $targetHash) {
        Add-CheckResult -Status 'OK' -Check $Check -Target $DisplayTarget -Message 'hash matches source'
        return
    }

    $msg = 'hash mismatch'
    if ($SuggestCopy) {
        $msg = "hash mismatch; run Copy-Item -LiteralPath '$SourcePath' -Destination '$TargetPath'"
    }
    Add-CheckResult -Status 'FAIL' -Check $Check -Target $DisplayTarget -Message $msg
}

function Strip-YamlQuotes {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Value
    )

    $trimmed = $Value.Trim()
    if ($trimmed.Length -ge 2) {
        if (($trimmed.StartsWith('"') -and $trimmed.EndsWith('"')) -or ($trimmed.StartsWith("'") -and $trimmed.EndsWith("'"))) {
            return $trimmed.Substring(1, $trimmed.Length - 2).Trim()
        }
    }

    return $trimmed
}

# 1. Global skill junctions
$expectedSkillsNormalized = Normalize-DirectoryPath -PathValue $SkillsRoot
if ($null -eq $expectedSkillsNormalized) {
    Add-CheckResult -Status 'FAIL' -Check 'junction' -Target $SkillsRoot -Message 'invalid repo skills path'
} else {
    $requiredJunctions = @(
        (Join-Path $env:USERPROFILE '.agents\skills'),
        (Join-Path $env:USERPROFILE '.gemini\config\skills')
    )
    foreach ($junctionPath in $requiredJunctions) {
        Test-SkillJunction -PathValue $junctionPath -Required $true -ExpectedNormalized $expectedSkillsNormalized
    }

    $optionalJunctions = @(
        (Join-Path $env:USERPROFILE '.claude\skills'),
        (Join-Path $env:USERPROFILE '.codex\skills')
    )
    foreach ($junctionPath in $optionalJunctions) {
        Test-SkillJunction -PathValue $junctionPath -Required $false -ExpectedNormalized $expectedSkillsNormalized
    }
}

# 2. Repo-internal reference drift
$refAgentsPath = Join-Path $RepoRoot '.agents\skills\setup\reference\AGENTS.md'
$refDesignPath = Join-Path $RepoRoot '.agents\skills\setup\reference\DESIGN.md'
Compare-HashPair -Check 'repo-ref' -SourcePath $RootAgentsPath -TargetPath $refAgentsPath -DisplayTarget '.agents\skills\setup\reference\AGENTS.md'
Compare-HashPair -Check 'repo-ref' -SourcePath $RootDesignPath -TargetPath $refDesignPath -DisplayTarget '.agents\skills\setup\reference\DESIGN.md'

foreach ($localCopy in @('CLAUDE.md', 'GEMINI.md')) {
    $localCopyPath = Join-Path $RepoRoot $localCopy
    Compare-HashPair -Check 'repo-local' -SourcePath $RootAgentsPath -TargetPath $localCopyPath -DisplayTarget $localCopy -OptionalTarget
}

# 3. Global instruction drift
if (-not $SkipGlobal) {
    $globalFiles = @(
        (Join-Path $env:USERPROFILE '.claude\CLAUDE.md'),
        (Join-Path $env:USERPROFILE '.codex\AGENTS.md'),
        (Join-Path $env:USERPROFILE '.gemini\GEMINI.md'),
        (Join-Path $env:USERPROFILE '.agents\AGENTS.md')
    )
    foreach ($globalPath in $globalFiles) {
        Compare-HashPair -Check 'global' -SourcePath $RootAgentsPath -TargetPath $globalPath -DisplayTarget $globalPath -OptionalTarget -SuggestCopy
    }
}

# 4. Skill integrity
if (-not (Test-Path -LiteralPath $SkillsRoot -PathType Container)) {
    Add-CheckResult -Status 'FAIL' -Check 'skill' -Target '.agents\skills' -Message 'skills directory missing'
} else {
    $actualSkillDirs = @(Get-ChildItem -LiteralPath $SkillsRoot -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name)

    foreach ($expectedName in $ExpectedSkills) {
        if ($actualSkillDirs -notcontains $expectedName) {
            Add-CheckResult -Status 'FAIL' -Check 'skill' -Target (".agents\skills\" + $expectedName) -Message 'expected skill directory missing'
        }
    }

    foreach ($actualName in $actualSkillDirs) {
        if ($ExpectedSkills -notcontains $actualName) {
            Add-CheckResult -Status 'FAIL' -Check 'skill' -Target (".agents\skills\" + $actualName) -Message 'unexpected extra skill directory'
        }
    }

    foreach ($expectedName in $ExpectedSkills) {
        if ($actualSkillDirs -notcontains $expectedName) {
            continue
        }

        $skillMdPath = Join-Path (Join-Path $SkillsRoot $expectedName) 'SKILL.md'
        $displaySkillMd = ".agents\skills\$expectedName\SKILL.md"
        if (-not (Test-Path -LiteralPath $skillMdPath -PathType Leaf)) {
            Add-CheckResult -Status 'FAIL' -Check 'skill' -Target $displaySkillMd -Message 'SKILL.md missing'
            continue
        }

        $rawContent = Get-Content -LiteralPath $skillMdPath -Raw -Encoding UTF8
        if ($null -eq $rawContent) {
            Add-CheckResult -Status 'FAIL' -Check 'skill' -Target $displaySkillMd -Message 'SKILL.md empty'
            continue
        }

        $frontmatterMatch = [regex]::Match($rawContent, '\A---\r?\n([\s\S]*?)\r?\n---(?:\r?\n|\z)')
        if (-not $frontmatterMatch.Success) {
            Add-CheckResult -Status 'FAIL' -Check 'skill' -Target $displaySkillMd -Message 'missing YAML frontmatter block'
            continue
        }

        $frontmatter = $frontmatterMatch.Groups[1].Value
        $nameMatch = [regex]::Match($frontmatter, '(?m)^name:\s*(.*?)\s*$')
        $descMatch = [regex]::Match($frontmatter, '(?m)^description:\s*(.*?)\s*$')

        $parsedName = ''
        if ($nameMatch.Success) {
            $parsedName = Strip-YamlQuotes -Value $nameMatch.Groups[1].Value
        }
        $parsedDesc = ''
        if ($descMatch.Success) {
            $parsedDesc = Strip-YamlQuotes -Value $descMatch.Groups[1].Value
        }

        $errors = New-Object System.Collections.Generic.List[string]
        if (-not $nameMatch.Success -or ($parsedName -cne $expectedName)) {
            $errors.Add("frontmatter name '$parsedName' does not match '$expectedName'")
        }
        if (-not $descMatch.Success -or [string]::IsNullOrWhiteSpace($parsedDesc)) {
            $errors.Add('frontmatter description missing or empty')
        }

        if ($errors.Count -gt 0) {
            Add-CheckResult -Status 'FAIL' -Check 'skill' -Target $displaySkillMd -Message ($errors -join '; ')
        } else {
            Add-CheckResult -Status 'OK' -Check 'skill' -Target $displaySkillMd -Message 'frontmatter valid'
        }
    }
}

# 5. Stale reference scan
$stalePatterns = @(
    @{ label = 'deleted skill token'; regex = '\b(setup-yoga-skills|design-craft|yolo)\b' },
    @{ label = 'deleted backticked skill'; regex = '`(yolo|scout|spec|build|review|launch|debug|qa|design-craft|map|prototype|setup-yoga-skills)`' },
    @{ label = 'deleted skill path';  regex = '\.agents[/\\]skills[/\\](yolo|scout|spec|build|review|launch|debug|qa|design-craft|map|prototype|setup-yoga-skills)\b' }
)

$scanTargets = New-Object System.Collections.Generic.List[string]
$scanTargets.Add($RootAgentsPath)
$scanTargets.Add((Join-Path $RepoRoot 'README.md'))
$scanTargets.Add($refAgentsPath)

if (Test-Path -LiteralPath $SkillsRoot -PathType Container) {
    $skillMdFiles = @(Get-ChildItem -LiteralPath $SkillsRoot -Directory -ErrorAction SilentlyContinue | ForEach-Object {
        $candidate = Join-Path $_.FullName 'SKILL.md'
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            $candidate
        }
    })
    foreach ($file in $skillMdFiles) {
        $scanTargets.Add($file)
    }
}

foreach ($scanPath in $scanTargets) {
    $displayScan = Get-RelativeRepoPath -FullPath $scanPath
    if (-not (Test-Path -LiteralPath $scanPath -PathType Leaf)) {
        Add-CheckResult -Status 'FAIL' -Check 'stale-ref' -Target $displayScan -Message 'scan target missing'
        continue
    }

    $lines = @(Get-Content -LiteralPath $scanPath -Encoding UTF8)
    $hits = New-Object System.Collections.Generic.List[string]
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $lineText = [string]$lines[$i]
        $lineNumber = $i + 1
        foreach ($pattern in $stalePatterns) {
            $regexMatches = [regex]::Matches($lineText, $pattern.regex, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
            foreach ($m in $regexMatches) {
                $hits.Add("line $lineNumber $($pattern.label) '$($m.Value)'")
            }
        }
    }

    if ($hits.Count -gt 0) {
        Add-CheckResult -Status 'FAIL' -Check 'stale-ref' -Target $displayScan -Message ($hits -join '; ')
    } else {
        Add-CheckResult -Status 'OK' -Check 'stale-ref' -Target $displayScan -Message 'no stale references'
    }
}

$okCount = @($Results | Where-Object { $_.status -eq 'OK' }).Count
$infoCount = @($Results | Where-Object { $_.status -eq 'INFO' }).Count
$failCount = @($Results | Where-Object { $_.status -eq 'FAIL' }).Count
$exitCode = 0
if ($failCount -gt 0) {
    $exitCode = 1
}

if ($Json) {
    $payload = [PSCustomObject]@{
        repoRoot   = $RepoRoot
        skillsRoot = $SkillsRoot
        skipGlobal = [bool]$SkipGlobal
        ok         = $okCount
        info       = $infoCount
        fail       = $failCount
        exitCode   = $exitCode
        results    = @($Results.ToArray())
    }
    $payload | ConvertTo-Json -Depth 4
} else {
    foreach ($entry in $Results) {
        if ($Quiet -and ($entry.status -ne 'FAIL')) {
            continue
        }
        $padStatus = $entry.status.PadRight(4)
        $padCheck = $entry.check.PadRight(10)
        Write-Output "$padStatus  $padCheck  $($entry.target) : $($entry.message)"
    }
    Write-Output "Summary: $okCount ok, $infoCount info, $failCount fail"
}

exit $exitCode
