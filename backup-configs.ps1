# Backup Configuration Files
# Run: .\backup-configs.ps1

param(
    [string]$BackupPath = ".\config-backup"
)

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$backupDir = Join-Path $BackupPath $timestamp

# Create backup directory
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
New-Item -ItemType Directory -Force -Path "$backupDir\vscode" | Out-Null
New-Item -ItemType Directory -Force -Path "$backupDir\claude" | Out-Null
New-Item -ItemType Directory -Force -Path "$backupDir\git" | Out-Null
New-Item -ItemType Directory -Force -Path "$backupDir\ssh" | Out-Null

Write-Host "Backing up configuration files..." -ForegroundColor Cyan

# VS Code
$vscodeSettings = "$env:APPDATA\Code\User\settings.json"
if (Test-Path $vscodeSettings) {
    Copy-Item $vscodeSettings "$backupDir\vscode\settings.json"
    Write-Host "  [OK] VS Code settings" -ForegroundColor Green
}

# VS Code Keybindings
$vscodeKeybindings = "$env:APPDATA\Code\User\keybindings.json"
if (Test-Path $vscodeKeybindings) {
    Copy-Item $vscodeKeybindings "$backupDir\vscode\keybindings.json"
    Write-Host "  [OK] VS Code keybindings" -ForegroundColor Green
}

# VS Code Extensions List
code --list-extensions > "$backupDir\vscode\extensions.txt"
Write-Host "  [OK] VS Code extensions list" -ForegroundColor Green

# Claude Settings
$claudeSettings = "$env:USERPROFILE\.claude\settings.json"
if (Test-Path $claudeSettings) {
    Copy-Item $claudeSettings "$backupDir\claude\settings.json"
    Write-Host "  [OK] Claude settings" -ForegroundColor Green
}

# Git Config
$gitConfig = "$env:USERPROFILE\.gitconfig"
if (Test-Path $gitConfig) {
    Copy-Item $gitConfig "$backupDir\git\.gitconfig"
    Write-Host "  [OK] Git config" -ForegroundColor Green
}

# SSH Known Hosts
$sshKnownHosts = "$env:USERPROFILE\.ssh\known_hosts"
if (Test-Path $sshKnownHosts) {
    Copy-Item $sshKnownHosts "$backupDir\ssh\known_hosts"
    Write-Host "  [OK] SSH known_hosts" -ForegroundColor Green
}

# NPM packages list
npm list -g --depth=0 > "$backupDir\npm-global-packages.txt"
Write-Host "  [OK] NPM global packages list" -ForegroundColor Green

# Pip packages list
pip freeze > "$backupDir\pip-packages.txt"
Write-Host "  [OK] Pip packages list" -ForegroundColor Green

# Winget packages list
winget export -o "$backupDir\winget-packages.json" --accept-source-agreements 2>$null
Write-Host "  [OK] Winget packages list" -ForegroundColor Green

# Environment Variables (PATH only)
$env:Path > "$backupDir\path-backup.txt"
[Environment]::GetEnvironmentVariable("Path", "User") >> "$backupDir\path-backup.txt"
[Environment]::GetEnvironmentVariable("Path", "Machine") >> "$backupDir\path-backup.txt"
Write-Host "  [OK] PATH backup" -ForegroundColor Green

# Create restore script
$restoreScript = @'
# Restore Configuration Files
# Run: .\restore-configs.ps1

param([string]$BackupDir)

Write-Host "Restoring configuration files from: $BackupDir" -ForegroundColor Cyan

# VS Code
if (Test-Path "$BackupDir\vscode\settings.json") {
    Copy-Item "$BackupDir\vscode\settings.json" "$env:APPDATA\Code\User\settings.json" -Force
    Write-Host "  [OK] VS Code settings restored"
}

# VS Code Extensions
if (Test-Path "$BackupDir\vscode\extensions.txt") {
    Get-Content "$BackupDir\vscode\extensions.txt" | ForEach-Object {
        code --install-extension $_ --force
    }
    Write-Host "  [OK] VS Code extensions restored"
}

# Git Config
if (Test-Path "$BackupDir\git\.gitconfig") {
    Copy-Item "$BackupDir\git\.gitconfig" "$env:USERPROFILE\.gitconfig" -Force
    Write-Host "  [OK] Git config restored"
}

Write-Host "[Done] Configuration restored!" -ForegroundColor Green
'@

$restoreScript | Out-File "$backupDir\restore-configs.ps1" -Encoding UTF8

Write-Host "`n[Done] Backup created at: $backupDir" -ForegroundColor Green
Write-Host "`nTo restore, run: .\restore-configs.ps1 -BackupDir `"$backupDir`"" -ForegroundColor Yellow
