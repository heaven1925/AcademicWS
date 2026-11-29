<#
.SYNOPSIS
    Extracts plain text from source material into <name>.extracted.txt (UTF-8) for paper writing.
.DESCRIPTION
    Inputs may be files or folders (folders are scanned recursively for supported types).
    .docx : body order is preserved; headings -> "#", list items -> "-", tables -> "| a | b |",
            equations kept as text; tracked deletions and field codes are skipped.
    .pdf  : pdftotext (ships with MiKTeX), layout mode by default, "=== Page N ===" markers.
    .txt/.md/.tex/.csv : BOM -> strict UTF-8 -> Windows-1254 (Turkish) fallback.
    Outputs are skipped when newer than the source unless -Force is given.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/extract-text.ps1 Papers/01/References
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/extract-text.ps1 draft.docx notes.pdf -OutDir C:\tmp -Force
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0, ValueFromRemainingArguments = $true)][string[]]$Path,
    [string]$OutDir,
    [switch]$NoLayout,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$supported = '.docx', '.pdf', '.txt', '.md', '.tex', '.csv'
$W = 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'
$M = 'http://schemas.openxmlformats.org/officeDocument/2006/math'

# ---- .docx ----------------------------------------------------------------
function Read-ZipXml($Zip, [string]$Entry) {
    $e = $Zip.GetEntry($Entry)
    if (-not $e) { return $null }
    $reader = New-Object IO.StreamReader($e.Open(), $utf8)
    try { return [xml]$reader.ReadToEnd() } finally { $reader.Dispose() }
}

function Get-RunText([System.Xml.XmlNode]$Node) {
    $sb = New-Object System.Text.StringBuilder
    foreach ($n in $Node.SelectNodes('.//*')) {
        if ($n.NamespaceURI -eq $W) {
            switch ($n.LocalName) {
                't'   { [void]$sb.Append($n.InnerText) }
                'tab' { if ($n.ParentNode.LocalName -eq 'r') { [void]$sb.Append("`t") } }
                'br'  { [void]$sb.Append("`n") }
                'cr'  { [void]$sb.Append("`n") }
            }
        }
        elseif ($n.NamespaceURI -eq $M -and $n.LocalName -eq 't') { [void]$sb.Append($n.InnerText) }
    }
    return $sb.ToString()
}

function Convert-DocxParagraph([System.Xml.XmlNode]$P, [hashtable]$Headings, $Ns) {
    $text = (Get-RunText $P).TrimEnd()
    if (-not $text) { return '' }
    $style = $P.SelectSingleNode('w:pPr/w:pStyle/@w:val', $Ns)
    if ($style -and $Headings.ContainsKey($style.Value)) { return ('#' * $Headings[$style.Value]) + ' ' + $text }
    $lvl = $P.SelectSingleNode('w:pPr/w:numPr/w:ilvl/@w:val', $Ns)
    if ($P.SelectSingleNode('w:pPr/w:numPr', $Ns)) {
        $indent = if ($lvl) { '  ' * [int]$lvl.Value } else { '' }
        return "$indent- $text"
    }
    return $text
}

function Convert-DocxBlock([System.Xml.XmlNode]$Parent, [hashtable]$Headings, $Ns) {
    foreach ($child in $Parent.ChildNodes) {
        switch ($child.LocalName) {
            'p'   { Convert-DocxParagraph $child $Headings $Ns }
            'sdt' { $c = $child.SelectSingleNode('w:sdtContent', $Ns); if ($c) { Convert-DocxBlock $c $Headings $Ns } }
            'tbl' {
                ''
                foreach ($row in $child.SelectNodes('w:tr', $Ns)) {
                    $cells = foreach ($tc in $row.SelectNodes('w:tc', $Ns)) {
                        ((Convert-DocxBlock $tc $Headings $Ns) -join ' ').Replace('|', '/').Trim()
                    }
                    '| ' + ($cells -join ' | ') + ' |'
                }
                ''
            }
        }
    }
}

function Get-DocxText([string]$File) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead($File)
    try {
        $doc = Read-ZipXml $zip 'word/document.xml'
        if (-not $doc) { throw "word/document.xml missing in $File (not a Word document?)" }
        $styles = Read-ZipXml $zip 'word/styles.xml'
    }
    finally { $zip.Dispose() }

    $ns = New-Object System.Xml.XmlNamespaceManager($doc.NameTable)
    $ns.AddNamespace('w', $W)
    # Built-in style names are English in styles.xml even when the UI is localized (e.g. "Balk1").
    $headings = @{}
    if ($styles) {
        $sns = New-Object System.Xml.XmlNamespaceManager($styles.NameTable)
        $sns.AddNamespace('w', $W)
        foreach ($s in $styles.SelectNodes('//w:style[@w:type="paragraph"]', $sns)) {
            $name = $s.SelectSingleNode('w:name/@w:val', $sns)
            if (-not $name) { continue }
            $id = $s.GetAttribute('styleId', $W)
            if ($name.Value -match '^heading (\d)$') { $headings[$id] = [int]$Matches[1] }
            elseif ($name.Value -eq 'Title') { $headings[$id] = 1 }
        }
    }
    $body = $doc.SelectSingleNode('/w:document/w:body', $ns)
    return (Convert-DocxBlock $body $headings $ns) -join "`n"
}

# ---- .pdf -----------------------------------------------------------------
function Get-PdfText([string]$File) {
    $tool = (Get-Command 'pdftotext.exe' -ErrorAction SilentlyContinue).Source
    if (-not $tool) {
        $tool = Join-Path $env:LOCALAPPDATA 'Programs\MiKTeX\miktex\bin\x64\pdftotext.exe'
        if (-not (Test-Path -LiteralPath $tool)) { throw 'pdftotext not found (install MiKTeX or poppler).' }
    }
    $tmp = [IO.Path]::GetTempFileName()
    try {
        $toolArgs = @('-enc', 'UTF-8')
        if (-not $NoLayout) { $toolArgs += '-layout' }
        $prev = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
        & $tool @toolArgs $File $tmp 2>&1 | Out-Null
        $code = $LASTEXITCODE; $ErrorActionPreference = $prev
        if ($code -ne 0) { throw "pdftotext failed ($code) on $File (encrypted or damaged PDF?)" }
        $pages = [IO.File]::ReadAllText($tmp, $utf8).TrimEnd("`f", "`r", "`n").Split("`f")
        $out = for ($i = 0; $i -lt $pages.Count; $i++) { "=== Page $($i + 1) ==="; $pages[$i].TrimEnd() }
        return $out -join "`n"
    }
    finally { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
}

# ---- plain text -------------------------------------------------------------
function Get-PlainText([string]$File) {
    $bytes = [IO.File]::ReadAllBytes($File)
    if ($bytes.Length -ge 2 -and (($bytes[0] -eq 0xFF -and $bytes[1] -eq 0xFE) -or ($bytes[0] -eq 0xFE -and $bytes[1] -eq 0xFF) -or
        ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF))) {
        return [IO.File]::ReadAllText($File)
    }
    try { return (New-Object System.Text.UTF8Encoding($false, $true)).GetString($bytes) }
    catch [System.Text.DecoderFallbackException] { return [System.Text.Encoding]::GetEncoding(1254).GetString($bytes) }
}

# Trailing spaces removed, line endings unified, runs of blank lines collapsed.
function Format-Text([string]$Text) {
    $lines = $Text.Replace("`r`n", "`n").Replace("`r", "`n").Split("`n") | ForEach-Object { $_.TrimEnd() }
    $joined = ($lines -join "`r`n") -replace '(\r\n){3,}', "`r`n`r`n"
    return $joined.Trim("`r", "`n") + "`r`n"
}

# ---- main -----------------------------------------------------------------
$files = foreach ($p in $Path) {
    $item = Get-Item -LiteralPath $p
    if ($item.PSIsContainer) {
        Get-ChildItem -LiteralPath $item.FullName -Recurse -File |
            Where-Object { $supported -contains $_.Extension.ToLowerInvariant() -and $_.Name -notlike '*.extracted.txt' -and $_.Name -notlike '~$*' }
    }
    elseif ($supported -contains $item.Extension.ToLowerInvariant()) { $item }
    else { throw "Unsupported file type: $($item.Name). Supported: $($supported -join ' '). Convert .doc to .docx first." }
}
if (-not $files) { Write-Host 'No supported files found.' -ForegroundColor Yellow; exit 0 }

$outRoot = if ($OutDir) { (New-Item -ItemType Directory -Force -Path $OutDir).FullName }
$failed = 0
foreach ($file in $files) {
    $dir = if ($outRoot) { $outRoot } else { $file.DirectoryName }
    $out = Join-Path $dir "$($file.BaseName).extracted.txt"
    if (-not $Force -and (Test-Path -LiteralPath $out) -and (Get-Item -LiteralPath $out).LastWriteTime -ge $file.LastWriteTime) {
        Write-Host "SKIP (up to date): $out" -ForegroundColor DarkGray
        continue
    }
    try {
        $raw = switch ($file.Extension.ToLowerInvariant()) {
            '.docx' { Get-DocxText $file.FullName }
            '.pdf'  { Get-PdfText  $file.FullName }
            default { Get-PlainText $file.FullName }
        }
        $text = Format-Text $raw
        [IO.File]::WriteAllText($out, $text, $utf8)
        $lineCount = ([regex]::Matches($text, "`n")).Count
        Write-Host "OK: $out ($lineCount lines, $($text.Length) chars)" -ForegroundColor Green
    }
    catch {
        $failed++
        Write-Host "FAIL: $($file.FullName): $($_.Exception.Message)" -ForegroundColor Red
    }
}
if ($failed -gt 0) { exit 1 }
exit 0
