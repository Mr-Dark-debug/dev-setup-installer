# NPM Global Packages Installer
# Run: .\install-npm-packages.ps1

param(
    [string]$Category = "all"
)

$packages = @{
    # AI/LLM CLI Tools
    ai = @(
        "@anthropic-ai/claude-code",
        "@google/gemini-cli",
        "@openai/codex"
    )

    # Build & Bundling
    build = @(
        "autoprefixer",
        "postcss",
        "esbuild"
    )

    # Deployment
    deploy = @(
        "vercel",
        "eas-cli",
        "netlify-cli"
    )

    # Utilities
    utilities = @(
        "pnpm",
        "npm-check-updates",
        "degit",
        "png-to-ico",
        "serve"
    )

    # Development Tools
    dev = @(
        "n8n",
        "nodemon",
        "concurrently",
        "cross-env"
    )

    # Framework CLIs
    frameworks = @(
        "create-next-app",
        "create-react-app",
        "create-vite",
        "@angular/cli",
        "expo-cli"
    )

    # Custom Packages (from your system)
    custom = @(
        "clawdbot"
    )
}

function Install-Packages {
    param([string[]]$pkgList)

    foreach ($pkg in $pkgList) {
        Write-Host "Installing: $pkg" -ForegroundColor Cyan
        npm install -g $pkg 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] $pkg" -ForegroundColor Green
        } else {
            Write-Host "  [ERROR/SKIP] $pkg" -ForegroundColor Yellow
        }
    }
}

Write-Host "`n========================================" -ForegroundColor Magenta
Write-Host " NPM Global Packages Installer" -ForegroundColor Magenta
Write-Host "========================================`n" -ForegroundColor Magenta

# Ensure npm is up to date
Write-Host "Upgrading npm..." -ForegroundColor Yellow
npm install -g npm@latest --quiet

if ($Category -eq "all") {
    foreach ($key in $packages.Keys) {
        Write-Host "`n[$key]" -ForegroundColor Yellow
        Install-Packages $packages[$key]
    }
} elseif ($packages.ContainsKey($Category)) {
    Write-Host "`nInstalling $Category packages..." -ForegroundColor Yellow
    Install-Packages $packages[$Category]
} else {
    Write-Host "Available categories:" -ForegroundColor Yellow
    $packages.Keys | ForEach-Object { Write-Host "  - $_" }
    Write-Host "  - all"
}

Write-Host "`n[Done] NPM packages installed!" -ForegroundColor Green
Write-Host "`nInstalled global packages:" -ForegroundColor Cyan
npm list -g --depth=0
