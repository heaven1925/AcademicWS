<#
.SYNOPSIS
    Compiles a LaTeX document into <source-dir>/out/.
.DESCRIPTION
    pdflatex -> bibtex (only if the document uses \bibliography) -> pdflatex x2.
    tools/tex// is prepended to TEXINPUTS/BSTINPUTS so shared .cls/.sty/.bst files are found.
    -PublishTo copies the PDF to a folder (keeps the name) or to an explicit .pdf path.
    Exit code 1 on LaTeX/BibTeX errors or when no fresh PDF is produced.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 Papers/01/Output/LaTeX -PublishTo Papers/01/Output/PDF
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 templates/ieee/main.tex -Clean
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)][string]$Path,
    [string]$PublishTo,
    [switch]$Clean
)

$ErrorActionPreference = 'Stop'

function Find-TexTool([string]$Name) {
    $cmd = Get-Command "$Name.exe" -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA "Programs\MiKTeX\miktex\bin\x64\$Name.exe"),
        (Join-Path $env:ProgramFiles "MiKTeX\miktex\bin\x64\$Name.exe")
    )
    foreach ($c in $candidates) { if (Test-Path -LiteralPath $c) { return $c } }
    throw "$Name not found. Install MiKTeX / TeX Live or add it to PATH."
}

function Invoke-Pass([string]$Label, [string]$Exe, [string[]]$Arguments) {
    Write-Host "  -> $Label"
    # PS 5.1 turns native stderr into terminating errors under 'Stop'; diagnostics are read from the log instead.
    $prev = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    & $Exe @Arguments 2>&1 | Out-Null
    $code = $LASTEXITCODE
    $ErrorActionPreference = $prev
    return $code
}

$target = Get-Item -LiteralPath $Path
if ($target.PSIsContainer) { $target = Get-Item -LiteralPath (Join-Path $target.FullName 'main.tex') }
if ($target.Extension -ne '.tex') { throw "Not a .tex file: $($target.FullName)" }

$srcDir = $target.DirectoryName
$job    = $target.BaseName
$outDir = Join-Path $srcDir 'out'
$log    = Join-Path $outDir "$job.log"
$aux    = Join-Path $outDir "$job.aux"
$blg    = Join-Path $outDir "$job.blg"
$pdf    = Join-Path $outDir "$job.pdf"

if ($Clean) {
    if (Test-Path -LiteralPath $outDir) { Remove-Item -LiteralPath $outDir -Recurse -Force }
    Write-Host "Cleaned $outDir"
    exit 0
}

$pdflatex = Find-TexTool 'pdflatex'
$bibtex   = Find-TexTool 'bibtex'

$shared = Join-Path $PSScriptRoot 'tex'
$env:TEXINPUTS = "$shared//;$env:TEXINPUTS"
$env:BSTINPUTS = "$shared//;$env:BSTINPUTS"

New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$texArgs = @('-synctex=1', '-interaction=nonstopmode', '-file-line-error', '-output-directory=out', $target.Name)
$started = Get-Date
$bibErrors = $false
$bibRan = $false

Write-Host "Building $($target.FullName)"
Push-Location -LiteralPath $srcDir
try {
    # Always run the full sequence: a stale .bbl can break pass 1, and only bibtex can repair it.
    # Errors are judged from the final log.
    [void](Invoke-Pass 'pdflatex [1]' $pdflatex $texArgs)
        $usesBib = (Test-Path -LiteralPath $aux) -and [IO.File]::ReadAllText($aux).Contains('\bibdata')
    if ($usesBib) {
        # bibtex: 0 = ok, 1 = warnings, >=2 = errors
        if ((Invoke-Pass 'bibtex' $bibtex @("out/$job")) -ge 2) { $bibErrors = $true }
        $bibRan = $true
    }
    [void](Invoke-Pass 'pdflatex [2]' $pdflatex $texArgs)
    if ($usesBib) { [void](Invoke-Pass 'pdflatex [3]' $pdflatex $texArgs) }
}
finally {
    Pop-Location
}

# ---- Report ---------------------------------------------------------------
$logLines = if (Test-Path -LiteralPath $log) { Get-Content -LiteralPath $log } else { @() }
$errors   = @($logLines | Where-Object { $_ -match '^(! |.+?:\d+: )' })
$undef    = @($logLines | Where-Object { $_ -match 'LaTeX Warning: (Reference|Citation) .* undefined' })
$overfull = @($logLines | Where-Object { $_ -match '^Overfull \\hbox' })
$bibWarn  = if ($bibRan -and (Test-Path -LiteralPath $blg)) { @(Select-String -LiteralPath $blg -Pattern '^Warning--' | ForEach-Object { $_.Line }) } else { @() }
# MiKTeX bibtex can exit 0 despite errors; its error messages end with "---line N of file F".
$bibErr   = if ($bibRan -and (Test-Path -LiteralPath $blg)) { @(Select-String -LiteralPath $blg -Pattern '---line \d+ of file' | ForEach-Object { $_.Line }) } else { @() }
if ($bibErr.Count -gt 0) { $bibErrors = $true }

function Show-Group([string]$Title, [object[]]$Items, [string]$Color) {
    if ($Items.Count -eq 0) { return }
    Write-Host "$Title ($($Items.Count)):" -ForegroundColor $Color
    $Items | Select-Object -First 10 | ForEach-Object { Write-Host "    $_" -ForegroundColor $Color }
}

Show-Group 'LaTeX errors'           $errors   'Red'
Show-Group 'Undefined refs/cites'   $undef    'Yellow'
Show-Group 'Overfull hbox'          $overfull 'Yellow'
Show-Group 'BibTeX errors'          $bibErr   'Red'
Show-Group 'BibTeX warnings'        $bibWarn  'Yellow'
if ($bibErrors) { Write-Host "BibTeX reported errors, see $blg" -ForegroundColor Red }

$fresh = (Test-Path -LiteralPath $pdf) -and ((Get-Item -LiteralPath $pdf).LastWriteTime -ge $started)
if ($errors.Count -gt 0 -or $bibErrors -or -not $fresh) {
    Write-Host "BUILD FAILED - see $log" -ForegroundColor Red
    exit 1
}

$pages = [regex]::Match(($logLines -join ''), 'Output written on .*?\((\d+) pages?').Groups[1].Value
Write-Host "OK: $pdf ($pages pages)" -ForegroundColor Green
if ($PublishTo) {
    $dest = if ($PublishTo -like '*.pdf') { $PublishTo } else {
        New-Item -ItemType Directory -Force -Path $PublishTo | Out-Null
        Join-Path $PublishTo "$job.pdf"
    }
    Copy-Item -LiteralPath $pdf -Destination $dest -Force
    Write-Host "Published: $((Resolve-Path -LiteralPath $dest).Path)" -ForegroundColor Green
}
exit 0
