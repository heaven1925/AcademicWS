<#
.SYNOPSIS
    Creates a new paper under Papers/<Name> from templates/<Template>.
.DESCRIPTION
    Layout: Papers/<Name>/{About.txt, References, Workaround, Output/LaTeX, Output/PDF}.
    The template is copied into Output/LaTeX, skipping README.md, out/ and anything starting
    with "_" (template-only material). Existing files are kept; the script refuses to overwrite
    an existing main.tex unless -Force is given.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/new-paper.ps1 -Template ieee -Name 02
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$Name,
    [string]$Template = 'ieee',
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

if ($Name -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$' -or $Name.Contains('..')) {
    throw "Invalid paper name '$Name'. Use letters, digits, '.', '_' or '-' (e.g. 02)."
}

$root      = Split-Path -Parent $PSScriptRoot
$templates = Join-Path $root 'templates'
$src       = Join-Path $templates $Template
$paper     = Join-Path (Join-Path $root 'Papers') $Name
$dst       = Join-Path $paper 'Output\LaTeX'

if (-not (Test-Path -LiteralPath (Join-Path $src 'main.tex'))) {
    $available = Get-ChildItem -LiteralPath $templates -Directory |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'main.tex') } |
        ForEach-Object Name
    throw "Template '$Template' not found. Available: $($available -join ', ')"
}
if ((Test-Path -LiteralPath (Join-Path $dst 'main.tex')) -and -not $Force) {
    throw "$dst already contains main.tex. Use -Force to overwrite template files."
}

New-Item -ItemType Directory -Force -Path $dst | Out-Null
foreach ($sub in 'References', 'Workaround', 'Output\PDF') {
    New-Item -ItemType Directory -Force -Path (Join-Path $paper $sub) | Out-Null
}
$items = Get-ChildItem -LiteralPath $src -Force |
    Where-Object { $_.Name -ne 'README.md' -and $_.Name -ne 'out' -and -not $_.Name.StartsWith('_') }
foreach ($item in $items) {
    Copy-Item -LiteralPath $item.FullName -Destination $dst -Recurse -Force
}
$about = Join-Path $paper 'About.txt'
if (-not (Test-Path -LiteralPath $about)) {
    [IO.File]::WriteAllText($about, "<Paper title>`r`n`r`n<Research question>`r`n", (New-Object System.Text.UTF8Encoding($false)))
}

Write-Host "Created $paper (template '$Template'):" -ForegroundColor Green
Get-ChildItem -LiteralPath $paper -Recurse -File | ForEach-Object {
    Write-Host "    $($_.FullName.Substring($paper.Length + 1))"
}
Write-Host "Build: powershell -NoProfile -ExecutionPolicy Bypass -File tools/build.ps1 Papers/$Name/Output/LaTeX -PublishTo Papers/$Name/Output/PDF"
