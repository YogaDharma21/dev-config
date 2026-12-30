---
name: office
description: "Create, inspect, and edit .docx, .xlsx, .pptx, .pdf, Notion pages, reports, and slides with strict in-place source preservation and installed Python package checks."
---

# Office

Create, inspect, and edit `.docx`, `.xlsx`, `.pptx`, `.pdf`, Notion pages, reports, slides, and embedded images. Work directly on the main thread by default; use a child subagent only when the user explicitly asks.

## Writing Mode and Styling

- Apply `humanize` Deliverable and Prose Mode across body copy: vary sentence length for natural cadence and use plain everyday wording.
- Zero emojis, zero em or en dashes, and zero prose parentheses in document body text, slides, or Notion pages.
- Strip raw Markdown such as `**Label:**` prefixes or inline backticks from Word, PDF, slide, and Notion body text unless code snippets are requested.
- Use `DESIGN.md` Slate-Mist light tokens only for new styled print docs when Yoga styling is explicitly requested. Never impose `DESIGN.md` on existing documents or templates.

## Hard Source Preservation

- Edit existing `.docx`, `.xlsx`, `.pptx`, `.pdf`, and Notion files by cloning existing styles, XML nodes, run formatting, sheet formulas, and slide masters.
- Never replace formatted runs with plain text, drop formulas or comments, or inject unrequested brand colors, fonts, icons, callouts, borders, or `DESIGN.md` themes into an existing template.
- Write outputs to a copy or temp file unless in-place overwrite is explicitly requested and cleared by the `orchestrate` pause-once gate.

## Live Capability Probe

Probe the runtime before choosing a workflow. On Windows Store stub environments, invoke `python` instead of `python3`.

```powershell
python -c "import importlib.util, shutil; pkgs=['docx','openpyxl','pptx','pypdf','PIL','pdfplumber','fitz','reportlab','matplotlib','yaml']; bins=['soffice','libreoffice','pandoc','pdftoppm']; print('pkgs:', {p: bool(importlib.util.find_spec(p)) for p in pkgs}); print('bins:', {b: bool(shutil.which(b)) for b in bins})"
```

## Verified Runtime Baseline

Probe live first because installed tooling can change. Baseline Python 3.13 environment status:

- Installed Python packages: `docx`, `openpyxl`, `pptx`, `pypdf`, and `PIL`.
- Missing Python packages: `pdfplumber`, `fitz`, `reportlab`, `matplotlib`, and `yaml`.
- Missing CLI binaries: `libreoffice`, `soffice`, `pandoc`, and `pdftoppm`.

## Format Workflows

### Word `.docx`

- Library: `python-docx`.
- Edit individual runs in place or clone XML and style nodes so headers, footers, tables, comments, and numbering stay intact.
- Never assign `paragraph.text` over multi-run formatted content when bold, italic, link, or color runs exist.

### Excel `.xlsx`

- Library: `openpyxl` loaded with `data_only=False`.
- Preserve formulas, cell styles, number formats, column widths, and sheet structure.
- Cached formula values update only after Excel or LibreOffice recalculates the workbook, so do not overwrite formula cells with hardcoded results.

### PowerPoint `.pptx`

- Library: `python-pptx`.
- Clone existing slide layouts, shapes, and run styles; keep slide masters and theme XML untouched.

### PDF `.pdf`

- Library: `pypdf` for text extraction, merge, split, rotate, metadata, and form fields.
- Report an honest capability gap for layout-faithful table extraction, coordinate redaction, direct PDF authoring, or PNG visual rendering whenever `pdfplumber`, `fitz`, `reportlab`, `soffice`, or `pdftoppm` are absent.
- Offer HTML-to-print or `.docx` fallback when the user asks to author a new PDF without `reportlab` or `libreoffice`.

### Images and Notion Pages

- Images: use `PIL` for resize, crop, format conversion, and dimension checks.
- Notion pages: preserve existing page hierarchy, block types, and databases; apply surgical updates with `humanize` Deliverable Mode copy.

## Verification Seam

Run these checks after writing the output file:

```powershell
python -c "import zipfile; z=zipfile.ZipFile('output.docx'); print('bad_member:', z.testzip())"
```

1. Reopen the generated or edited file using the same Python library to confirm valid load and expected sheet, slide, or page counts.
2. Run `zipfile.ZipFile.testzip()` on OOXML archives such as `.docx`, `.xlsx`, and `.pptx` to verify container integrity.
3. For `.xlsx`, reopen with `data_only=False` and confirm edited and untouched formula strings remain intact.
4. Scan extracted text for raw Markdown leaks, em or en dashes, emojis, and prose parentheses.
5. Explicitly report skipped visual rendering whenever `soffice` or `pdftoppm` are absent instead of claiming layout verification.

## Output Handoff

Return a concise summary listing output path, format checks run, intact count or formula check, and any skipped visual render step due to missing binaries.
