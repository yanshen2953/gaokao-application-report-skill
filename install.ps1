$ErrorActionPreference = "Stop"

$PackageRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillSource = Join-Path $PackageRoot "gaokao-application-report"

if (-not (Test-Path -LiteralPath $SkillSource)) {
    throw "Cannot find skill folder: $SkillSource"
}

if ($env:CODEX_HOME) {
    $CodexHome = $env:CODEX_HOME
} else {
    $CodexHome = Join-Path $HOME ".codex"
}

$SkillsDir = Join-Path $CodexHome "skills"
$Destination = Join-Path $SkillsDir "gaokao-application-report"

New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

if (Test-Path -LiteralPath $Destination) {
    $Backup = "$Destination.backup-$(Get-Date -Format 'yyyyMMddHHmmss')"
    Move-Item -LiteralPath $Destination -Destination $Backup
    Write-Host "Existing skill backed up to: $Backup"
}

Copy-Item -Recurse -Force -LiteralPath $SkillSource -Destination $Destination
Write-Host "Installed gaokao-application-report to: $Destination"
Write-Host "Restart Codex or refresh skills if it is already running."
