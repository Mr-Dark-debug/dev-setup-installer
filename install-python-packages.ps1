# Python Packages Installer
# Run: .\install-python-packages.ps1

param(
    [string]$Category = "all"
)

$packages = @{
    # Web/API Development
    web = @(
        "fastapi",
        "uvicorn[standard]",
        "httpx",
        "starlette",
        "python-multipart",
        "jinja2",
        "aiohttp",
        "httpcore"
    )

    # AI/ML & LLM
    ai = @(
        "langchain",
        "langchain-community",
        "langchain-core",
        "langchain-openai",
        "langchain-google-genai",
        "langgraph",
        "openai",
        "anthropic",
        "google-generativeai",
        "google-genai"
    )

    # Database
    database = @(
        "sqlalchemy",
        "asyncpg",
        "psycopg2-binary",
        "supabase",
        "redis",
        "motor",
        "pymongo"
    )

    # AWS & Cloud
    cloud = @(
        "boto3",
        "botocore"
    )

    # Data Science
    datascience = @(
        "numpy",
        "pandas",
        "scipy",
        "matplotlib",
        "seaborn",
        "pillow",
        "opencv-python"
    )

    # Testing
    testing = @(
        "pytest",
        "pytest-asyncio",
        "pytest-cov",
        "coverage"
    )

    # Utilities
    utilities = @(
        "python-dotenv",
        "pydantic",
        "pydantic-settings",
        "rich",
        "requests",
        "click",
        "typer",
        "tqdm"
    )

    # Browser Automation
    browser = @(
        "playwright",
        "selenium",
        "beautifulsoup4",
        "lxml"
    )

    # Build & Package
    build = @(
        "build",
        "twine",
        "setuptools",
        "wheel",
        "pip-tools"
    )

    # Task Queues
    tasks = @(
        "celery",
        "dramatiq",
        "huey"
    )

    # Authentication
    auth = @(
        "python-jose",
        "passlib",
        "bcrypt",
        "pyjwt"
    )
}

function Install-Packages {
    param([string[]]$pkgList)

    foreach ($pkg in $pkgList) {
        Write-Host "Installing: $pkg" -ForegroundColor Cyan
        pip install $pkg --quiet --upgrade
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] $pkg" -ForegroundColor Green
        } else {
            Write-Host "  [ERROR] $pkg" -ForegroundColor Red
        }
    }
}

Write-Host "`n========================================" -ForegroundColor Magenta
Write-Host " Python Packages Installer" -ForegroundColor Magenta
Write-Host "========================================`n" -ForegroundColor Magenta

# Ensure pip is up to date
Write-Host "Upgrading pip..." -ForegroundColor Yellow
python -m pip install --upgrade pip --quiet

if ($Category -eq "all") {
    foreach ($key in $packages.Keys) {
        Write-Host "`n[$key]" -ForegroundColor Yellow
        Install-Packages $packages[$key]
    }

    # Install Playwright browsers
    Write-Host "`n[browser] Installing Playwright browsers..." -ForegroundColor Yellow
    playwright install
} elseif ($packages.ContainsKey($Category)) {
    Write-Host "`nInstalling $Category packages..." -ForegroundColor Yellow
    Install-Packages $packages[$Category]

    if ($Category -eq "browser") {
        Write-Host "`nInstalling Playwright browsers..." -ForegroundColor Yellow
        playwright install
    }
} else {
    Write-Host "Available categories:" -ForegroundColor Yellow
    $packages.Keys | ForEach-Object { Write-Host "  - $_" }
    Write-Host "  - all"
}

Write-Host "`n[Done] Python packages installed!" -ForegroundColor Green
Write-Host "`nInstalled packages:" -ForegroundColor Cyan
pip list --format=columns | Select-String -Pattern "langchain|fastapi|numpy|pandas|openai|anthropic|playwright"
