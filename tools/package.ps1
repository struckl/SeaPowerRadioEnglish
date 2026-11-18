<#
.SYNOPSIS
    Stages R.A.T.S. Radio English (the voice pack nato-en) in dist\SeaPowerRadioEnglish\ for the Workshop.

.DESCRIPTION
    The pack's files live in R.A.T.S. Radio's repo: metadata in mod\voices\ (voicepack.ini, personas, catalog, names,
    stockmap, accents, nations, _info.ini, CREDITS.txt) and the rendered clips in mod\voices\<persona>\ (not in git).
    This runs Radio's tools\package.ps1 -Pack nato-en (no mood folders) and copies the result here.
    -RadioDir: the Radio checkout with the 2.0 metadata (default ..\SeaPowerRadio). -VoicesDir: where the clips are, if
    not in that checkout. -Install also puts the pack into StreamingAssets\SeaPowerRadioEnglish (the game must be closed).
#>
param(
    [string]$RadioDir = (Join-Path $PSScriptRoot '..\..\SeaPowerRadio'),
    [string]$VoicesDir = '',
    [switch]$Install
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$args2 = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', (Join-Path $RadioDir 'tools\package.ps1'), '-Pack', 'nato-en')
if ($VoicesDir) { $args2 += @('-VoicesDir', $VoicesDir) }
if ($Install) { $args2 += '-Install' }
& powershell @args2
if ($LASTEXITCODE -ne 0) { throw 'Staging the pack failed.' }
$dist = Join-Path $root 'dist\SeaPowerRadioEnglish'
if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
New-Item -ItemType Directory -Force (Split-Path $dist) | Out-Null
robocopy (Join-Path $RadioDir 'dist\pack-nato-en') $dist /E /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw "Copying failed (robocopy $LASTEXITCODE)." }
Copy-Item (Join-Path $root 'LICENSE') (Join-Path $dist 'LICENSE.txt')
Copy-Item (Join-Path $root 'CHANGELOG.md') $dist   # Keel's What's new shows its newest lines when there are no Workshop notes (local copies, GitHub zips)
$preview = Join-Path $root 'workshop\preview.jpg'
if (Test-Path $preview) { Copy-Item $preview $dist }
Write-Host "Staged R.A.T.S. Radio English in $dist"
