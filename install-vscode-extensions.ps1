# VS Code Extensions Installer
# Run: .\install-vscode-extensions.ps1

param(
    [string]$Category = "all"
)

$extensions = @{
    # Python Development
    python = @(
        "ms-python.python",
        "ms-python.vscode-pylance",
        "ms-python.debugpy",
        "ms-python.isort",
        "ms-toolsai.jupyter",
        "ms-toolsai.jupyter-keymap",
        "ms-toolsai.jupyter-renderers"
    )

    # JavaScript/TypeScript/React
    javascript = @(
        "esbenp.prettier-vscode",
        "dbaeumer.vscode-eslint",
        "ms-vscode.vscode-typescript-next",
        "dsznajder.es7-react-js-snippets",
        "bradlc.vscode-tailwindcss",
        "burkeholland.simple-react-snippets",
        "formulahendry.auto-rename-tag",
        "visualstudioexptteam.vscodeintellicode"
    )

    # Go
    go = @(
        "golang.go"
    )

    # Rust
    rust = @(
        "rust-lang.rust-analyzer"
    )

    # Flutter/Dart
    flutter = @(
        "dart-code.dart-code",
        "dart-code.flutter",
        "nash.awesome-flutter-snippets",
        "aksharpatel47.vscode-flutter-helper",
        "amiralizadeh9480.flutter-widget-wrap",
        "marcelovelasquez.flutter-tree",
        "alexisvt.flutter-snippets",
        "felixangelov.bloc"
    )

    # Java
    java = @(
        "redhat.java",
        "vscjava.vscode-java-pack",
        "vscjava.vscode-java-debug",
        "vscjava.vscode-maven",
        "vscjava.vscode-gradle",
        "vscjava.vscode-java-dependency",
        "vscjava.vscode-java-test"
    )

    # C/C++
    cpp = @(
        "ms-vscode.cpptools",
        "ms-vscode.cpptools-extension-pack",
        "ms-vscode.cmake-tools",
        "twxs.cmake",
        "jeff-hykin.better-cpp-syntax"
    )

    # Vue
    vue = @(
        "vue.volar"
    )

    # Docker & Containers
    docker = @(
        "ms-azuretools.vscode-docker",
        "ms-vscode-remote.remote-containers"
    )

    # Git
    git = @(
        "eamodio.gitlens"
    )

    # Database
    database = @(
        "mtxr.sqltools",
        "alexcvzz.vscode-sqlite",
        "qwtel.sqlite-viewer",
        "formulahendry.vscode-mysql"
    )

    # AI Assistants
    ai = @(
        "github.copilot",
        "github.copilot-chat",
        "anthropic.claude-code",
        "amazonwebservices.amazon-q-vscode",
        "augment.vscode-augment",
        "rooveterinaryinc.roo-cline"
    )

    # Remote Development
    remote = @(
        "ms-vscode-remote.remote-ssh",
        "ms-vscode-remote.remote-wsl",
        "ms-vscode.remote-explorer"
    )

    # Utilities
    utilities = @(
        "formulahendry.code-runner",
        "alefragnani.project-manager",
        "pkief.material-icon-theme",
        "ritwickdey.liveserver",
        "mechatroner.rainbow-csv",
        "tomoki1207.pdf",
        "adpyke.codesnap",
        "christian-kohler.path-intellisense",
        "christian-kohler.npm-intellisense"
    )

    # Themes
    themes = @(
        "zhuangtongfa.material-theme",
        "ahmadawais.shades-of-purple"
    )
}

function Install-Extensions {
    param([string[]]$extList)

    foreach ($ext in $extList) {
        Write-Host "Installing: $ext" -ForegroundColor Cyan
        code --install-extension $ext --force 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] $ext" -ForegroundColor Green
        } else {
            Write-Host "  [SKIP] $ext (may already be installed)" -ForegroundColor Yellow
        }
    }
}

Write-Host "`n========================================" -ForegroundColor Magenta
Write-Host " VS Code Extensions Installer" -ForegroundColor Magenta
Write-Host "========================================`n" -ForegroundColor Magenta

if ($Category -eq "all") {
    foreach ($key in $extensions.Keys) {
        Write-Host "`n[$key]" -ForegroundColor Yellow
        Install-Extensions $extensions[$key]
    }
} elseif ($extensions.ContainsKey($Category)) {
    Write-Host "`nInstalling $Category extensions..." -ForegroundColor Yellow
    Install-Extensions $extensions[$Category]
} else {
    Write-Host "Available categories:" -ForegroundColor Yellow
    $extensions.Keys | ForEach-Object { Write-Host "  - $_" }
    Write-Host "  - all"
}

Write-Host "`n[Done] Extensions installed!" -ForegroundColor Green
