#Requires -RunAsAdministrator

<#
.SYNOPSIS
    Development Environment Installer for Windows
.DESCRIPTION
    This script installs all development tools, languages, IDEs, and utilities
    for a complete development environment setup.

.NOTES
    Version: 1.0.0
    Author: Auto-generated
    Run this script as Administrator
#>

param(
    [switch]$SkipWinget,
    [switch]$SkipChocolatey,
    [switch]$SkipNpm,
    [switch]$SkipPip,
    [switch]$SkipVsCodeExtensions,
    [switch]$SkipConfig,
    [string]$Categories = "all"
)

# Colors for output
function Write-ColorOutput($ForegroundColor) {
    $fc = $host.UI.RawUI.ForegroundColor
    $host.UI.RawUI.ForegroundColor = $ForegroundColor
    if ($args) {
        Write-Output $args
    }
    $host.UI.RawUI.ForegroundColor = $fc
}

function Write-Step($message) {
    Write-ColorOutput Cyan "`n========================================"
    Write-ColorOutput Cyan " $message"
    Write-ColorOutput Cyan "========================================`n"
}

function Write-Success($message) {
    Write-ColorOutput Green "[OK] $message"
}

function Write-Error($message) {
    Write-ColorOutput Red "[ERROR] $message"
}

function Write-Info($message) {
    Write-ColorOutput Yellow "[INFO] $message"
}

# Check if running as administrator
function Test-Administrator {
    $currentUser = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
    return $currentUser.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

if (-not (Test-Administrator)) {
    Write-Error "This script must be run as Administrator!"
    exit 1
}

# ============================================================
# STEP 0: Install Package Managers
# ============================================================
Write-Step "Installing Package Managers"

# Install Chocolatey if not present
if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Info "Installing Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    Write-Success "Chocolatey installed"
} else {
    Write-Success "Chocolatey already installed"
}

# winget should be pre-installed on Windows 11
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Error "winget not found. Please install App Installer from Microsoft Store."
    exit 1
} else {
    Write-Success "winget available"
}

# ============================================================
# STEP 1: Install Programming Languages & Runtimes
# ============================================================
Write-Step "Installing Programming Languages & Runtimes"

# Node.js
Write-Info "Installing Node.js..."
winget install OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
Write-Success "Node.js installed"

# Go
Write-Info "Installing Go..."
winget install GoLang.Go --accept-source-agreements --accept-package-agreements
Write-Success "Go installed"

# Rust
Write-Info "Installing Rust..."
winget install Rustlang.Rustup --accept-source-agreements --accept-package-agreements
Write-Success "Rust installed"

# Java JDK 17
Write-Info "Installing Java JDK 17..."
winget install Oracle.JDK.17 --accept-source-agreements --accept-package-agreements
Write-Success "Java JDK 17 installed"

# Python (Microsoft Store version for easier management)
Write-Info "Installing Python 3.13..."
winget install Python.Python.3.13 --accept-source-agreements --accept-package-agreements
Write-Success "Python installed"

# Bun
Write-Info "Installing Bun..."
winget install Oven-sh.Bun --accept-source-agreements --accept-package-agreements
Write-Success "Bun installed"

# Deno
Write-Info "Installing Deno..."
winget install DenoLand.Deno --accept-source-agreements --accept-package-agreements
Write-Success "Deno installed"

# ============================================================
# STEP 2: Install Compilers & Build Tools
# ============================================================
Write-Step "Installing Compilers & Build Tools"

# CMake
Write-Info "Installing CMake..."
winget install Kitware.CMake --accept-source-agreements --accept-package-agreements
Write-Success "CMake installed"

# Make (via Chocolatey)
Write-Info "Installing Make..."
choco install make -y
Write-Success "Make installed"

# GCC/MinGW (via winget - MSYS2)
Write-Info "Installing MSYS2 (for GCC)..."
winget install MSYS2.MSYS2 --accept-source-agreements --accept-package-agreements
Write-Success "MSYS2 installed - run 'pacman -S mingw-w64-x86_64-gcc' in MSYS2 terminal"

# CUDA Toolkit (optional - large download)
Write-Info "Installing CUDA Toolkit..."
$installCuda = Read-Host "Install CUDA Toolkit? This is a large download (Y/n)"
if ($installCuda -ne 'n') {
    winget install Nvidia.CUDA --accept-source-agreements --accept-package-agreements
    Write-Success "CUDA Toolkit installed"
}

# ============================================================
# STEP 3: Install Databases
# ============================================================
Write-Step "Installing Databases"

# PostgreSQL
Write-Info "Installing PostgreSQL 17..."
winget install PostgreSQL.PostgreSQL.17 --accept-source-agreements --accept-package-agreements
Write-Success "PostgreSQL installed"

# ============================================================
# STEP 4: Install IDEs & Editors
# ============================================================
Write-Step "Installing IDEs & Editors"

# Visual Studio Code
Write-Info "Installing Visual Studio Code..."
winget install Microsoft.VisualStudioCode --accept-source-agreements --accept-package-agreements
Write-Success "VS Code installed"

# Visual Studio 2022 Community
Write-Info "Installing Visual Studio 2022 Community..."
winget install Microsoft.VisualStudio.2022.Community --accept-source-agreements --accept-package-agreements
Write-Success "Visual Studio 2022 installed"

# Android Studio
Write-Info "Installing Android Studio..."
winget install Google.AndroidStudio --accept-source-agreements --accept-package-agreements
Write-Success "Android Studio installed"

# Cursor (AI IDE)
Write-Info "Installing Cursor..."
winget install CursorAI.Cursor --accept-source-agreements --accept-package-agreements
Write-Success "Cursor installed"

# Windsurf
Write-Info "Installing Windsurf..."
winget install Codeium.Windsurf --accept-source-agreements --accept-package-agreements
Write-Success "Windsurf installed"

# ============================================================
# STEP 5: Install Flutter
# ============================================================
Write-Step "Installing Flutter"

Write-Info "Installing Flutter via Git..."
$flutterPath = "C:\flutter"
if (-not (Test-Path $flutterPath)) {
    git clone https://github.com/flutter/flutter.git -b stable $flutterPath
    Write-Success "Flutter cloned to $flutterPath"
} else {
    Write-Info "Flutter already exists at $flutterPath"
}

# ============================================================
# STEP 6: Install CLI Tools
# ============================================================
Write-Step "Installing CLI Tools"

# Git
Write-Info "Installing Git..."
winget install Git.Git --accept-source-agreements --accept-package-agreements
Write-Success "Git installed"

# FFmpeg
Write-Info "Installing FFmpeg..."
winget install Gyan.FFmpeg --accept-source-agreements --accept-package-agreements
Write-Success "FFmpeg installed"

# Tesseract OCR
Write-Info "Installing Tesseract OCR..."
winget install UB-Mannheim.TesseractOCR --accept-source-agreements --accept-package-agreements
Write-Success "Tesseract OCR installed"

# scrcpy (Android screen mirroring)
Write-Info "Installing scrcpy..."
winget install Genymobile.scrcpy --accept-source-agreements --accept-package-agreements
Write-Success "scrcpy installed"

# wget (via Chocolatey)
Write-Info "Installing wget..."
choco install wget -y
Write-Success "wget installed"

# ============================================================
# STEP 7: Install Docker
# ============================================================
Write-Step "Installing Docker Desktop"

Write-Info "Installing Docker Desktop..."
winget install Docker.DockerDesktop --accept-source-agreements --accept-package-agreements
Write-Success "Docker Desktop installed"

# ============================================================
# STEP 8: Install AI/ML Tools
# ============================================================
Write-Step "Installing AI/ML Tools"

# Ollama
Write-Info "Installing Ollama..."
winget install Ollama.Ollama --accept-source-agreements --accept-package-agreements
Write-Success "Ollama installed"

# LM Studio
Write-Info "Installing LM Studio..."
winget install ElementLabs.LMStudio --accept-source-agreements --accept-package-agreements
Write-Success "LM Studio installed"

# Claude Desktop
Write-Info "Installing Claude Desktop..."
winget install Anthropic.Claude --accept-source-agreements --accept-package-agreements
Write-Success "Claude Desktop installed"

# ============================================================
# STEP 9: Install Browsers
# ============================================================
Write-Step "Installing Browsers"

# Google Chrome
Write-Info "Installing Google Chrome..."
winget install Google.Chrome --accept-source-agreements --accept-package-agreements
Write-Success "Chrome installed"

# Zen Browser
Write-Info "Installing Zen Browser..."
winget install Zen-Team.Zen-Browser --accept-source-agreements --accept-package-agreements
Write-Success "Zen Browser installed"

# ============================================================
# STEP 10: Install Utilities & Other Apps
# ============================================================
Write-Step "Installing Utilities"

# VLC
Write-Info "Installing VLC..."
winget install VideoLAN.VLC --accept-source-agreements --accept-package-agreements
Write-Success "VLC installed"

# Postman
Write-Info "Installing Postman..."
winget install Postman.Postman --accept-source-agreements --accept-package-agreements
Write-Success "Postman installed"

# PowerToys
Write-Info "Installing PowerToys..."
winget install Microsoft.PowerToys --accept-source-agreements --accept-package-agreements
Write-Success "PowerToys installed"

# Windows Terminal
Write-Info "Installing Windows Terminal..."
winget install Microsoft.WindowsTerminal --accept-source-agreements --accept-package-agreements
Write-Success "Windows Terminal installed"

# Proton VPN
Write-Info "Installing Proton VPN..."
winget install Proton.ProtonVPN --accept-source-agreements --accept-package-agreements
Write-Success "Proton VPN installed"

# MiKTeX (LaTeX)
Write-Info "Installing MiKTeX..."
winget install MiKTeX.MiKTeX --accept-source-agreements --accept-package-agreements
Write-Success "MiKTeX installed"

# ============================================================
# STEP 11: Install WSL
# ============================================================
Write-Step "Installing WSL"

Write-Info "Enabling WSL..."
wsl --install --no-distribution
Write-Success "WSL enabled"

Write-Info "Installing Ubuntu..."
wsl --install -d Ubuntu
Write-Success "Ubuntu installed"

# ============================================================
# STEP 12: Install Global NPM Packages
# ============================================================
Write-Step "Installing Global NPM Packages"

# Refresh environment variables
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# pnpm
Write-Info "Installing pnpm..."
npm install -g pnpm
Write-Success "pnpm installed"

# Vercel CLI
Write-Info "Installing Vercel CLI..."
npm install -g vercel
Write-Success "Vercel CLI installed"

# EAS CLI (for React Native/Expo)
Write-Info "Installing EAS CLI..."
npm install -g eas-cli
Write-Success "EAS CLI installed"

# n8n
Write-Info "Installing n8n..."
npm install -g n8n
Write-Success "n8n installed"

# Claude Code CLI
Write-Info "Installing Claude Code CLI..."
npm install -g @anthropic-ai/claude-code
Write-Success "Claude Code CLI installed"

# Gemini CLI
Write-Info "Installing Gemini CLI..."
npm install -g @google/gemini-cli
Write-Success "Gemini CLI installed"

# OpenAI Codex CLI
Write-Info "Installing OpenAI Codex CLI..."
npm install -g @openai/codex
Write-Success "Codex CLI installed"

# Autoprefixer
Write-Info "Installing Autoprefixer..."
npm install -g autoprefixer
Write-Success "Autoprefixer installed"

# png-to-ico
Write-Info "Installing png-to-ico..."
npm install -g png-to-ico
Write-Success "png-to-ico installed"

# ============================================================
# STEP 13: Install Python Packages
# ============================================================
Write-Step "Installing Python Packages (Global)"

$pythonPackages = @(
    # Web/API
    "fastapi",
    "uvicorn",
    "httpx",
    # AI/ML
    "langchain",
    "langchain-community",
    "langgraph",
    "google-generativeai",
    "google-genai",
    "openai",
    "anthropic",
    # Database
    "sqlalchemy",
    "asyncpg",
    "supabase",
    "redis",
    # AWS
    "boto3",
    # Data/Science
    "numpy",
    "pandas",
    "pillow",
    "opencv-python",
    # Testing
    "pytest",
    "pytest-asyncio",
    # Utilities
    "python-dotenv",
    "pydantic",
    "rich",
    "requests",
    "playwright",
    # Build
    "build",
    "twine"
)

foreach ($package in $pythonPackages) {
    Write-Info "Installing $package..."
    pip install $package --quiet
}
Write-Success "Python packages installed"

# Install Playwright browsers
Write-Info "Installing Playwright browsers..."
playwright install
Write-Success "Playwright browsers installed"

# ============================================================
# STEP 14: Install VS Code Extensions
# ============================================================
Write-Step "Installing VS Code Extensions"

$vscodeExtensions = @(
    # Python
    "ms-python.python",
    "ms-python.vscode-pylance",
    "ms-python.debugpy",
    "ms-python.isort",
    # JavaScript/TypeScript
    "esbenp.prettier-vscode",
    "dbaeumer.vscode-eslint",
    "ms-vscode.vscode-typescript-next",
    # React/Next.js
    "dsznajder.es7-react-js-snippets",
    "bradlc.vscode-tailwindcss",
    # Go
    "golang.go",
    # Rust
    "rust-lang.rust-analyzer",
    # Flutter/Dart
    "dart-code.dart-code",
    "dart-code.flutter",
    # Java
    "redhat.java",
    "vscjava.vscode-java-pack",
    "vscjava.vscode-java-debug",
    "vscjava.vscode-maven",
    "vscjava.vscode-gradle",
    # C/C++
    "ms-vscode.cpptools",
    "ms-vscode.cmake-tools",
    # Docker
    "ms-azuretools.vscode-docker",
    "ms-vscode-remote.remote-containers",
    # Git
    "eamodio.gitlens",
    # Database
    "mtxr.sqltools",
    "alexcvzz.vscode-sqlite",
    # AI Assistants
    "github.copilot",
    "github.copilot-chat",
    "anthropic.claude-code",
    # Utilities
    "formulahendry.code-runner",
    "alefragnani.project-manager",
    "pkief.material-icon-theme",
    "ritwickdey.liveserver",
    "mechatroner.rainbow-csv",
    "tomoki1207.pdf",
    # Jupyter
    "ms-toolsai.jupyter",
    # Vue
    "vue.volar",
    # Remote
    "ms-vscode-remote.remote-ssh",
    "ms-vscode-remote.remote-wsl",
    "ms-vscode.remote-explorer"
)

foreach ($ext in $vscodeExtensions) {
    Write-Info "Installing VS Code extension: $ext"
    code --install-extension $ext --force 2>$null
}
Write-Success "VS Code extensions installed"

# ============================================================
# STEP 15: Configure Environment Variables
# ============================================================
Write-Step "Configuring Environment Variables"

# Add paths to system PATH
$pathsToAdd = @(
    "C:\flutter\bin",
    "C:\gcc-14.3.0\bin",
    "$env:USERPROFILE\.cargo\bin",
    "$env:USERPROFILE\.bun\bin",
    "$env:USERPROFILE\.deno\bin",
    "$env:USERPROFILE\go\bin",
    "$env:APPDATA\npm"
)

$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")

foreach ($path in $pathsToAdd) {
    if ($currentPath -notlike "*$path*") {
        Write-Info "Adding to PATH: $path"
        [Environment]::SetEnvironmentVariable("Path", $currentPath + ";$path", "User")
        $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
    }
}
Write-Success "Environment variables configured"

# ============================================================
# STEP 16: Configure Git
# ============================================================
Write-Step "Configuring Git"

Write-Info "Enter your Git configuration:"
$gitName = Read-Host "Git user name (e.g., John Doe)"
$gitEmail = Read-Host "Git email (e.g., john@example.com)"

if ($gitName) {
    git config --global user.name $gitName
}
if ($gitEmail) {
    git config --global user.email $gitEmail
}
git config --global credential.helper manager
Write-Success "Git configured"

# ============================================================
# STEP 17: Run Flutter Doctor
# ============================================================
Write-Step "Running Flutter Doctor"

Write-Info "Setting up Flutter..."
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

flutter doctor
Write-Success "Flutter setup complete"

# ============================================================
# FINAL SUMMARY
# ============================================================
Write-Step "Installation Complete!"

Write-ColorOutput Green @"
╔══════════════════════════════════════════════════════════════╗
║                 INSTALLATION SUMMARY                         ║
╠══════════════════════════════════════════════════════════════╣
║ Installed:                                                   ║
║   - Node.js, npm, pnpm, Bun, Deno                           ║
║   - Python 3.13 with essential packages                     ║
║   - Go 1.24                                                 ║
║   - Rust with Cargo                                         ║
║   - Java JDK 17                                             ║
║   - Flutter 3.x                                             ║
║   - GCC/MinGW (via MSYS2)                                   ║
║   - PostgreSQL 17                                           ║
║   - Docker Desktop                                          ║
║   - VS Code with extensions                                 ║
║   - Visual Studio 2022 Community                            ║
║   - Android Studio                                          ║
║   - Various CLI tools and utilities                         ║
╠══════════════════════════════════════════════════════════════╣
║ Next Steps:                                                  ║
║   1. Restart your computer                                  ║
║   2. Run 'flutter doctor' to verify Flutter setup           ║
║   3. Run 'rustup default stable' to set Rust channel        ║
║   4. Open Android Studio and install SDK components         ║
║   5. Sign in to your accounts (Git, VS Code, etc.)          ║
╚══════════════════════════════════════════════════════════════╝
"@

Write-Info "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
