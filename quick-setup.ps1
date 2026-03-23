# Quick Essential Setup
# Installs only the most essential development tools
# Run as Administrator: .\quick-setup.ps1

#Requires -RunAsAdministrator

Write-Host @"

  ╔═══════════════════════════════════════════════════╗
  ║      QUICK ESSENTIAL DEVELOPMENT SETUP            ║
  ║                                                   ║
  ║  This installs the core essentials only:          ║
  ║  - Git, Node.js, Python                           ║
  ║  - VS Code                                        ║
  ║  - Essential CLI tools                            ║
  ╚═══════════════════════════════════════════════════╝

"@ -ForegroundColor Cyan

# Install Chocolatey if needed
if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Chocolatey..." -ForegroundColor Yellow
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
}

# Essential packages via winget
$essentials = @(
    @{Name="Git"; Id="Git.Git"},
    @{Name="Node.js"; Id="OpenJS.NodeJS.LTS"},
    @{Name="Python"; Id="Python.Python.3.13"},
    @{Name="VS Code"; Id="Microsoft.VisualStudioCode"},
    @{Name="Windows Terminal"; Id="Microsoft.WindowsTerminal"},
    @{Name="7-Zip"; Id="7zip.7zip"}
)

foreach ($pkg in $essentials) {
    Write-Host "Installing $($pkg.Name)..." -ForegroundColor Cyan
    winget install $pkg.Id --accept-source-agreements --accept-package-agreements
    Write-Host "  [OK] $($pkg.Name)" -ForegroundColor Green
}

# Essential CLI tools via Chocolatey
Write-Host "`nInstalling CLI tools..." -ForegroundColor Cyan
choco install make wget -y

# Refresh PATH
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Essential VS Code extensions
Write-Host "`nInstalling essential VS Code extensions..." -ForegroundColor Cyan
$essentialExtensions = @(
    "ms-python.python",
    "esbenp.prettier-vscode",
    "dbaeumer.vscode-eslint",
    "formulahendry.code-runner",
    "eamodio.gitlens"
)

foreach ($ext in $essentialExtensions) {
    code --install-extension $ext --force 2>$null
    Write-Host "  [OK] $ext" -ForegroundColor Green
}

# Essential npm packages
Write-Host "`nInstalling essential npm packages..." -ForegroundColor Cyan
npm install -g pnpm npm-check-updates 2>$null
Write-Host "  [OK] pnpm, npm-check-updates" -ForegroundColor Green

# Configure Git
Write-Host "`nConfiguring Git..." -ForegroundColor Cyan
git config --global credential.helper manager
git config --global init.defaultBranch main
Write-Host "  [OK] Git configured" -ForegroundColor Green

Write-Host @"

  ╔═══════════════════════════════════════════════════╗
  ║              QUICK SETUP COMPLETE!                ║
  ╠═══════════════════════════════════════════════════╣
  ║  Installed:                                       ║
  ║    - Git                                          ║
  ║    - Node.js + npm + pnpm                         ║
  ║    - Python 3.13                                  ║
  ║    - VS Code with essential extensions            ║
  ║    - Windows Terminal                             ║
  ║    - make, wget                                   ║
  ╠═══════════════════════════════════════════════════╣
  ║  Next:                                            ║
  ║    1. Restart your terminal                       ║
  ║    2. Configure git user:                         ║
  ║       git config --global user.name "Your Name"   ║
  ║       git config --global user.email "you@x.com"  ║
  ╚═══════════════════════════════════════════════════╝

"@ -ForegroundColor Green
