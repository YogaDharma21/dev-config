Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

function prompt {
    $folder = Split-Path -Leaf -Path (Get-Location)
    $branch = git branch --show-current 2>$null

    if ($branch) {
        Write-Host "$folder " -NoNewline -ForegroundColor White
        Write-Host "($branch)" -NoNewline -ForegroundColor Cyan
        Write-Host " " -NoNewline
    } else {
        Write-Host "$folder " -NoNewline -ForegroundColor White
    }

    return "> "
}

function project {
    Set-Location -Path "C:\Users\YogaDharma\Documents\_PROJECT"
}

function nrd {
    npm run dev
}

function pas {
    php artisan serve
}

function c {
    Set-Location -Path "C:\"
}
