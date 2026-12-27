<#
.SYNOPSIS
    Stages R.A.T.S. Radio - English Male Pack (the male voices of the voice pack nato-en) in dist\SeaPowerRadioEnglish\ for the Workshop.
.DESCRIPTION
    The pack's files live in R.A.T.S. Radio Net's repo, and so does the work: tools\stage-voice-item.ps1 there.
    -RadioDir: the Radio Net checkout (default ..\SeaPowerRadio). -VoicesDir: where the clips are, if not in that checkout.
    -GameDir: the game for -Install, which also puts the pack into StreamingAssets\SeaPowerRadioEnglish (the game must be closed).
#>
param(
    [string]$RadioDir = (Join-Path $PSScriptRoot '..\..\SeaPowerRadio'),
    [string]$VoicesDir = '',
    [string]$GameDir = $(if ($env:GameDir) { $env:GameDir } else { 'E:\Games\steamapps\common\Sea Power' }),
    [switch]$Install
)
& (Join-Path $RadioDir 'tools\stage-voice-item.ps1') -Root (Split-Path -Parent $PSScriptRoot) -Pack nato-en -Gender m -VoicesDir $VoicesDir -GameDir $GameDir -Install:$Install
