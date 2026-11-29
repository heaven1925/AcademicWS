<#
.SYNOPSIS
    Builds an MDPI LaTeX submission package from a modular MDPI paper project.
.DESCRIPTION
    MDPI requires the whole paper in ONE .tex file, zipped together with everything needed to
    compile it (Definitions/, figures, .bib) under pdfLaTeX. This script:
      1. flattens <Source>/main.tex: every \input{...} that resolves to a project file is inlined
         (recursively) and every \lstinputlisting is turned into an inline lstlisting; full-line
         comments of the inlined files (TODO notes, source notes) are dropped;
      2. copies Definitions/, references.bib and only the referenced figures into <Out> and
         writes README.txt for the Editorial Office;
      3. compiles <Out>/<Name>.tex with build.ps1 and copies the resulting .bbl next to it;
      4. writes <Out>/upload/<Name>.tex, <Name>.pdf and <Name>.zip (all LaTeX sources), and
         upload/CoverLetter/cover-letter.pdf when <Source>/CoverLetter/cover-letter.tex exists.
    <Out> is regenerated on every run; edit the modular sources, never <Out>.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/mdpi-submission.ps1 Papers/01/Output/MDPI
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)][string]$Source,
    [string]$Out,
    [string]$Name = 'manuscript'
)

$ErrorActionPreference = 'Stop'
$utf8 = New-Object Text.UTF8Encoding $false

$src = (Get-Item -LiteralPath $Source).FullName
if (-not $Out) { $Out = Join-Path $src 'Submission' }
if (-not (Test-Path -LiteralPath (Join-Path $src 'main.tex'))) { throw "main.tex not found in $src" }

function Read-Text([string]$Path) { [IO.File]::ReadAllText($Path, $utf8) -replace "`r`n", "`n" }

function Expand-Tex([string]$Text, [bool]$StripComments) {
    $lines = $Text -split "`n"
    if ($StripComments) { $lines = @($lines | Where-Object { $_ -notmatch '^\s*%' }) }
    $Text = $lines -join "`n"

    # \lstinputlisting[opts]{file} -> inline lstlisting (the code is kept verbatim)
    $Text = [regex]::Replace($Text, '\\lstinputlisting(\[[^\]]*\])?\{([^}]+)\}', {
        param($m)
        $file = Join-Path $src $m.Groups[2].Value
        $code = (Read-Text $file).TrimEnd("`n")
        "\begin{lstlisting}$($m.Groups[1].Value)`n$code`n\end{lstlisting}"
    })

    # \input{file} -> file content, only for files inside the project
    return [regex]::Replace($Text, '\\input\{([^}]+)\}', {
        param($m)
        $rel = $m.Groups[1].Value
        if ($rel -notlike '*.tex') { $rel += '.tex' }
        $file = Join-Path $src $rel
        if (-not (Test-Path -LiteralPath $file)) { return $m.Value }
        "% ---- begin $rel`n" + (Expand-Tex (Read-Text $file) $true).Trim("`n") + "`n% ---- end $rel"
    })
}

# ---- 1. Fresh output folder ----------------------------------------------
# Empty the folder instead of deleting it, so a shell or Explorer window open in it does not block the run.
New-Item -ItemType Directory -Force -Path $Out | Out-Null
Get-ChildItem -LiteralPath $Out -Force | Remove-Item -Recurse -Force
$Out = (Get-Item -LiteralPath $Out).FullName

# ---- 2. Single .tex file -------------------------------------------------
$tex = Expand-Tex (Read-Text (Join-Path $src 'main.tex')) $false
$header = "% MDPI submission file, generated from the modular sources by tools/mdpi-submission.ps1.`n" +
          "% Compile with pdfLaTeX: pdflatex -> bibtex -> pdflatex x2 ($Name.bbl is included).`n"
$texFile = Join-Path $Out "$Name.tex"
[IO.File]::WriteAllText($texFile, $header + $tex.Replace("`n", "`r`n"), $utf8)
if ($tex -match '\\(input|lstinputlisting)\{(?!Definitions/)') { Write-Host "Warning: unresolved \input left in $Name.tex" -ForegroundColor Yellow }

# ---- 3. Supporting files -------------------------------------------------
Copy-Item -LiteralPath (Join-Path $src 'Definitions') -Destination $Out -Recurse
Copy-Item -LiteralPath (Join-Path $src 'references.bib') -Destination $Out

$figSrc = Join-Path $src 'figures'
$figOut = Join-Path $Out 'figures'
New-Item -ItemType Directory -Force -Path $figOut | Out-Null
$figs = [regex]::Matches($tex, '\\includegraphics(\[[^\]]*\])?\{([^}]+)\}') | ForEach-Object { $_.Groups[2].Value } | Sort-Object -Unique
foreach ($f in $figs) {
    $hit = Get-ChildItem -LiteralPath $figSrc -File | Where-Object { $_.Name -eq $f -or $_.BaseName -eq $f } | Select-Object -First 1
    if (-not $hit) { throw "Figure not found: $f" }
    Copy-Item -LiteralPath $hit.FullName -Destination $figOut
}
Write-Host "Flattened $Name.tex, $($figs.Count) figures copied"

# README.txt for the Editorial Office (title, journal and class version read from the sources)
$title   = [regex]::Match($tex, '\\Title\{([^\n]+?)\}\s*\n').Groups[1].Value
$journal = [regex]::Match($tex, '\\documentclass\[([^,\]]+)').Groups[1].Value
$clsVer  = [regex]::Match((Read-Text (Join-Path $src 'Definitions\mdpi.cls')), '\\def\\mdpiversion\{([^}]+)\}').Groups[1].Value
$corres  = [regex]::Match($tex, '\\corres\{Correspondence:\s*([^}]+)\}').Groups[1].Value.Trim()
$readme = @(
    'LaTeX source package for an MDPI submission'
    '============================================'
    ''
    "Manuscript : $title"
    "Journal    : $journal (class option), article type: article, status: submit"
    "Contact    : $corres (corresponding author)"
    ''
    'Contents'
    '--------'
    "$Name.tex    complete manuscript in a single .tex file"
    "$Name.bbl    bibliography generated by BibTeX from references.bib"
    'references.bib    BibTeX database (style: Definitions/mdpi.bst)'
    "Definitions/      MDPI class and style files (mdpi.cls $clsVer), logos"
    'figures/          raster figures (PNG) used by the manuscript:'
) + ($figs | ForEach-Object { "                    $_.png" }) + @(
    ''
    'Diagrams (TikZ) and code excerpts (listings) are embedded in the .tex file;'
    'no other external files are required.'
    ''
    'Compilation (pdfLaTeX)'
    '----------------------'
    "  pdflatex $Name"
    "  bibtex   $Name"
    "  pdflatex $Name"
    "  pdflatex $Name"
    "Alternatively, run pdflatex twice; the included $Name.bbl provides the references."
    'Packages loaded in addition to those of the MDPI class: listings (standard in TeX Live/MiKTeX).'
)
[IO.File]::WriteAllText((Join-Path $Out 'README.txt'), ($readme -join "`r`n") + "`r`n", $utf8)

# ---- 4. Compile and keep the .bbl ----------------------------------------
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'build.ps1') $texFile
if ($LASTEXITCODE -ne 0) { throw 'Build of the submission package failed.' }
Copy-Item -LiteralPath (Join-Path $Out "out\$Name.bbl") -Destination $Out

# ---- 5. Upload files -----------------------------------------------------
$upload = Join-Path $Out 'upload'
New-Item -ItemType Directory -Force -Path $upload | Out-Null
$zip = Join-Path $upload "$Name.zip"
# ZipFile instead of Compress-Archive: PS 5.1 writes "\" into entry names, which breaks on Linux.
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open($zip, 'Create')
try {
    Get-ChildItem -LiteralPath $Out -Recurse -File |
        Where-Object { $_.FullName.Substring($Out.Length + 1) -notmatch '^(out|upload)\\' } |
        ForEach-Object {
            $entry = $_.FullName.Substring($Out.Length + 1).Replace('\', '/')
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $_.FullName, $entry)
        }
}
finally { $archive.Dispose() }
Copy-Item -LiteralPath $texFile -Destination $upload
Copy-Item -LiteralPath (Join-Path $Out "out\$Name.pdf") -Destination $upload

# Optional cover letter: <Source>/CoverLetter/cover-letter.tex -> upload/CoverLetter/cover-letter.pdf
$cover = Join-Path $src 'CoverLetter\cover-letter.tex'
if (Test-Path -LiteralPath $cover) {
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'build.ps1') $cover
    if ($LASTEXITCODE -ne 0) { throw 'Build of the cover letter failed.' }
    $coverOut = Join-Path $upload 'CoverLetter'
    New-Item -ItemType Directory -Force -Path $coverOut | Out-Null
    Copy-Item -LiteralPath (Join-Path $src 'CoverLetter\out\cover-letter.pdf') -Destination $coverOut
}
Get-ChildItem -LiteralPath $upload -Recurse -File | ForEach-Object { Write-Host "Upload: $($_.FullName)" -ForegroundColor Green }
