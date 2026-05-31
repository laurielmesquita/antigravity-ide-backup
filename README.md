<h1 align="center">
    <img alt="Space Square IDE Sync Logo" title="Space Square IDE Sync Logo" src=".gitimg/logo.png" width="220px" />
</h1>

<p align="center">
  <b>Antigravity IDE - Development Profile & Configuration</b>
</p>

<p align="center">
  <a href="#-architecture-overview">Architecture</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#-quick-restore">Quick Restore</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#-backup-workflow">Backup Workflow</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#-premium-assets">Premium Assets</a>
</p>

<p align="center">
  <a href="https://github.com/laurielmesquita">
    <img alt="Made by Space Square" src="https://img.shields.io/static/v1?label=made%20by&message=Space%20Square&color=bd93f9&labelColor=282a36">
  </a>
  <img alt="Code Style: standard" src="https://img.shields.io/static/v1?label=code%20style&message=standard&color=f1fa8c&labelColor=282a36">
  <img alt="Platform: macOS" src="https://img.shields.io/static/v1?label=platform&message=macOS&color=8be9fd&labelColor=282a36">
  <img alt="License: MIT" src="https://img.shields.io/static/v1?label=license&message=MIT&color=50fa7b&labelColor=282a36">
</p>

<p align="center">
  <img alt="Antigravity IDE Hero Workspace" src=".gitimg/hero.png" width="100%">
</p>

<br>

## 🚀 Architecture Overview

This repository holds the **Space Square global engineering standards** for setting up an elite macOS coding workspace. By automating our configuration management, we guarantee a pixel-perfect IDE setup, complete with advanced linting, syntax highlighting, formatting rules, and modern developer aesthetics.

### Key Components

- `settings.json`: Core preference configurations including Prettier formatters, ESLint auto-fix policies, and status-bar monitors.
- `extensions.txt`: Catalogs our exact modular extension stack for Python, Go, Ruby, Clangd, Jupyter, and AI co-piloting.
- `sync.sh`: Universal restoration and backup automation CLI utility.

---

## 💻 Premium Assets

To achieve the reference workstation design, two premium components must be installed on your macOS system:

### 1. Dracula Pro Palette 🟣
*   **Palette Theme:** Install the Dracula Pro (premium edition) visual theme manually on your machine.
*   **Activation:** Once the extension is restored via the setup script, select the theme from your command palette (`Cmd+K Cmd+T`) by choosing **Dracula Pro**.

### 2. Fira Code Typography ⌨️
*   **Font Features:** We use **Fira Code** with full font ligatures enabled (`"editor.fontLigatures": true`) for clean semantic code operators (`=>`, `===`, `!=`).
*   **Installation:** 
    Download the font files directly from the [Official Github Repository](https://github.com/tonsky/FiraCode) or install via Homebrew:
    ```bash
    brew tap homebrew/cask-fonts
    brew install --cask font-fira-code
    ```

---

## ⚙️ Quick Restore

To provision a fresh macOS workstation with this high-performance configuration, run the following automated restore loop:

```bash
# 1. Clone this repository to your computer
$ git clone https://github.com/laurielmesquita/antigravity-ide-backup.git
$ cd antigravity-ide-backup

# 2. Grant execution permissions and run the restore sequence
$ chmod +x sync.sh
$ ./sync.sh restore
```

This will automatically:
1. Ensure system directories exist.
2. Synchronize `settings.json` to the Antigravity IDE configuration path.
3. Install all listed IDE extensions sequentially using the native CLI.

---

## 🔄 Backup Workflow

When you install new tools, customize settings, or optimize your local IDE configuration, capture and synchronize your changes back to the repository:

```bash
# 1. Run the local backup script
$ ./sync.sh backup

# 2. Push updates to GitHub
$ git add .
$ git commit -m "style: optimize workspace preferences and extension registry"
$ git push origin main
```

---

## 📝 License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for further details.

---
<br>
<p align="center">
  <img alt="May the Code Review be with you" src=".gitimg/code_review.png" />
</p>
