<#
.SYNOPSIS
    Stages R.A.T.S. Radio - English Pack (the voice pack nato-en) in dist\SeaPowerRadioEnglish\ for the Workshop.

.DESCRIPTION
    The pack's files live in R.A.T.S. Radio's repo: metadata in mod\voices\ (voicepack.ini, personas, catalog, names,
    stockmap, accents, nations) and the rendered clips in mod\voices\<persona>\ (not in git).
    This runs Radio's tools\package.ps1 -Pack nato-en (no mood folders) and moves the result here.
    -RadioDir: the Radio checkout with the 2.0 metadata (default ..\SeaPowerRadio). -VoicesDir: where the clips are, if
    not in that checkout. -GameDir: the game for -Install, which also puts the pack into StreamingAssets\SeaPowerRadioEnglish (the game must be closed).
#>
param(
    [string]$RadioDir = (Join-Path $PSScriptRoot '..\..\SeaPowerRadio'),
    [string]$VoicesDir = '',
    [string]$GameDir = $(if ($env:GameDir) { $env:GameDir } else { 'E:\Games\steamapps\common\Sea Power' }),
    [switch]$Install
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$packArgs = @{ Pack = 'nato-en' }
if ($VoicesDir) { $packArgs.VoicesDir = $VoicesDir }
& (Join-Path $RadioDir 'tools\package.ps1') @packArgs
$dist = Join-Path $root 'dist\SeaPowerRadioEnglish'
if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
# The pack goes into voices\, next to the item's own files: Radio Net looks there, and _info.ini stays at the top. Moved, not copied: 57,000 small files.
New-Item -ItemType Directory -Force $dist | Out-Null
Move-Item (Join-Path $RadioDir 'dist\pack-nato-en') (Join-Path $dist 'voices')
Copy-Item (Join-Path $root 'mod\_info.ini') $dist
Copy-Item (Join-Path $root 'LICENSE-VOICES.md') (Join-Path $dist 'CREDITS.txt')
Copy-Item (Join-Path $root 'LICENSE') (Join-Path $dist 'LICENSE.txt')
Copy-Item (Join-Path $root 'CHANGELOG.md') $dist   # Keel's What's new shows its newest lines when there are no Workshop notes (local copies, GitHub zips)
$preview = Join-Path $root 'workshop\preview.jpg'
if (Test-Path $preview) { Copy-Item $preview $dist }
Write-Host "Staged R.A.T.S. Radio - English Pack in $dist"
if ($Install) {
    Import-Module (Join-Path $root '..\SeaPowerRigging\build\RatsPackage.psm1') -Force
    Install-RatsMod -Dist $dist -GameDir $GameDir
}
