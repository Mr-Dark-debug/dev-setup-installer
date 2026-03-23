# Development Environment Installer

A PowerShell-based installer to set up a complete development environment on Windows 11.

## Quick Start

```powershell
# Run as Administrator
Set-ExecutionPolicy Bypass -Scope Process -Force
.\install-dev-environment.ps1
```

## What Gets Installed

### Programming Languages & Runtimes
- **Node.js** (LTS) with npm
- **Python** 3.13
- **Go** 1.24
- **Rust** (via Rustup)
- **Java JDK** 17
- **Bun** (JavaScript runtime)
- **Deno** (JavaScript/TypeScript runtime)
- **Flutter** (via Git clone)
- **GCC/MinGW** (via MSYS2)

### Databases
- **PostgreSQL** 17

### IDEs & Editors
- **Visual Studio Code**
- **Visual Studio 2022 Community**
- **Android Studio**
- **Cursor** (AI-powered IDE)
- **Windsurf** (AI-powered IDE)

### CLI Tools
- **Git**
- **CMake**
- **Make** (via Chocolatey)
- **FFmpeg**
- **Tesseract OCR**
- **scrcpy** (Android screen mirroring)
- **wget**

### Package Managers
- **Chocolatey**
- **winget** (pre-installed on Windows 11)
- **pnpm** (via npm)

### Docker & Containers
- **Docker Desktop**
- **WSL 2** with Ubuntu

### AI/ML Tools
- **Ollama**
- **LM Studio**
- **Claude Desktop**

### Global NPM Packages
- @anthropic-ai/claude-code
- @google/gemini-cli
- @openai/codex
- vercel
- eas-cli
- n8n
- pnpm
- autoprefixer
- png-to-ico

### Python Packages
- fastapi, uvicorn (API development)
- langchain, langgraph (AI/LLM)
- google-generativeai, openai, anthropic
- sqlalchemy, asyncpg, supabase, redis
- boto3 (AWS)
- numpy, pandas, pillow, opencv-python
- pytest, pytest-asyncio
- playwright (with browsers)

### VS Code Extensions
100+ extensions including:
- Python, Pylance, Jupyter
- ESLint, Prettier, Tailwind CSS
- Go, Rust Analyzer
- Flutter, Dart
- Java Extension Pack
- C/C++, CMake
- Docker, Remote SSH/WSL
- GitLens
- GitHub Copilot
- Claude Code

## Prerequisites

- Windows 11 (or Windows 10 with winget)
- Administrator access
- Internet connection
- ~20GB free disk space (minimum)

## Manual Installation Required

Some tools require manual installation:

1. **GCC 14.3.0** - Download from https://github.com/niXman/mingw-builds-binaries
2. **DaVinci Resolve** - Download from Blackmagic Design website
3. **Visual Studio 2022 Preview** - May require manual component selection
4. **Paid Software Licenses** - Enter licenses manually

## Configuration Files

After installation, configure:

1. **Git** - `~/.gitconfig`
2. **SSH Keys** - Generate with `ssh-keygen -t ed25519`
3. **VS Code Settings** - Import from backup
4. **Environment Variables** - Verify PATH

## Troubleshooting

### winget not found
Install App Installer from Microsoft Store.

### Flutter not in PATH
Add `C:\flutter\bin` to system PATH manually.

### Rust not working
Run: `rustup default stable`

### Python not found
Restart terminal or re-login.

## File Structure

```
dev-setup-installer/
├── install-dev-environment.ps1    # Main installer script
├── install-languages.ps1          # Languages only
├── install-ides.ps1               # IDEs only
├── install-tools.ps1              # CLI tools only
├── install-npm-packages.ps1       # NPM packages
├── install-python-packages.ps1    # Python packages
├── install-vscode-extensions.ps1  # VS Code extensions
├── SYSTEM_INVENTORY.md            # Full system inventory
└── README.md                      # This file
```

## Customization

Edit the script to:
- Add/remove packages
- Change versions
- Add custom configurations
- Skip specific sections

## License

This script is provided as-is. Use at your own risk.

## Credits

Generated automatically from system analysis.
