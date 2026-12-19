[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_-]*$')][string]$Model,
    [Parameter(Mandatory)][ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')][string]$Version
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path $PSScriptRoot
function Read-ArchiveText($entry) {
    $reader = [IO.StreamReader]::new($entry.Open())
    try { $reader.ReadToEnd() } finally { $reader.Dispose() }
}
$temp = $null
$zip = Join-Path $root "$Model-$Version.zip"
# Include only tracked model files from the approved commit.
Push-Location $root
try {
    if (Test-Path -LiteralPath $zip) { throw "Archive already exists: $zip" }
    $changes = git status --porcelain -- $Model LICENSE LICENSING.md
    if ($LASTEXITCODE -ne 0 -or $changes) { throw 'Use a clean, committed model and licensing files.' }
    $revision = git rev-parse --verify HEAD
    if ($LASTEXITCODE -ne 0) { throw 'Cannot resolve HEAD.' }
    $blob = git rev-parse --verify "${revision}:LICENSE"
    $localBlob = git hash-object --no-filters LICENSE
    if (!$blob -or $localBlob -cne $blob) { throw 'Local LICENSE differs from committed bytes.' }
    $temp = "$zip.$([guid]::NewGuid()).tmp"
    git archive --format=zip "--output=$temp" $revision -- LICENSE LICENSING.md "$Model/"
    if ($LASTEXITCODE -ne 0) { throw 'Could not archive release files.' }
    $archive = [IO.Compression.ZipFile]::OpenRead($temp)
    try {
        $required = @('LICENSE','LICENSING.md',"$Model/README.md","$Model/CHANGELOG.md","$Model/source/constants.scad")
        foreach ($path in $required) {
            $entry = $archive.GetEntry($path)
            if (!$entry -or !$entry.Length) { throw "Missing or empty: $path" }
        }
        $files = @($archive.Entries | Where-Object { $_.Length } | ForEach-Object { $_.FullName })
        if (!($files -cmatch "^$Model/source/(?!constants\.scad$).+\.scad$") -or
            !($files -cmatch "^$Model/models/.+\.stl$")) { throw 'Require SCAD source and STL export.' }
        foreach ($name in $files) {
            if ($name -match '/(\.|private/|internal/|drafts/)' -or $name -match '\.(zip|bak|tmp)$') {
                throw "Review unexpected file: $name"
            }
        }
        $readme = Read-ArchiveText ($archive.GetEntry("$Model/README.md"))
        $versions = [regex]::Matches($readme, '(?m)^Version: ([^\r\n]+)')
        if ($versions.Count -ne 1 -or $versions[0].Groups[1].Value -cne $Version) {
            throw 'README version mismatch.'
        }
        foreach ($credit in @("Papa's Bike Works, LLC", 'CC-BY-NC-SA-4.0', 'https://creativecommons.org/licenses/by-nc-sa/4.0/', '../LICENSE)', '../LICENSING.md)', 'CHANGELOG.md)')) {
            if (!$readme.Contains($credit)) { throw "Missing README credit or link: $credit" }
        }
        if ($readme -cnotmatch "https://github\.com/papasbikeworks/3d-models/tree/([0-9a-f]{40}|$Model-v$([regex]::Escape($Version)))/$Model(?=[\s/)\x23]|$)") {
            throw 'Supply the project source permalink for a commit or project version tag.'
        }
        $stream = $archive.GetEntry('LICENSE').Open()
        try { $hash = (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash }
        finally { $stream.Dispose() }
        if ($hash -cne (Get-FileHash -LiteralPath LICENSE -Algorithm SHA256).Hash) {
            throw 'Archive LICENSE differs from committed bytes.'
        }
    } finally { $archive.Dispose() }
    [IO.File]::Move($temp, $zip)
    Write-Output $zip
} finally {
    Pop-Location
    if ($temp -and [IO.File]::Exists($temp)) { [IO.File]::Delete($temp) }
}
