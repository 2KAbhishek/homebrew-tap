<div align = "center">

<h1><a href="https://github.com/2KAbhishek/homebrew-tap">homebrew-tap</a></h1>

<a href="https://github.com/2KAbhishek/homebrew-tap/graphs/contributors">
<img alt="People" src="https://img.shields.io/github/contributors/2kabhishek/homebrew-tap?style=flat&color=ffaaf2&label=People"> </a>

<a href="https://github.com/2KAbhishek/homebrew-tap/stargazers">
<img alt="Stars" src="https://img.shields.io/github/stars/2kabhishek/homebrew-tap?style=flat&color=98c379&label=Stars"></a>

<a href="https://github.com/2KAbhishek/homebrew-tap/network/members">
<img alt="Forks" src="https://img.shields.io/github/forks/2kabhishek/homebrew-tap?style=flat&color=66a8e0&label=Forks"> </a>

<a href="https://github.com/2KAbhishek/homebrew-tap/watchers">
<img alt="Watches" src="https://img.shields.io/github/watchers/2kabhishek/homebrew-tap?style=flat&color=f5d08b&label=Watches"> </a>

<a href="https://github.com/2KAbhishek/homebrew-tap/pulse">
<img alt="Last Updated" src="https://img.shields.io/github/last-commit/2kabhishek/homebrew-tap?style=flat&color=e06c75&label="> </a>

<h3>Homebrew tap for my tools 🍺🚀</h3>

</div>

Personal [Homebrew](https://brew.sh) tap for installing and updating my tools on macOS (`arm64`) and Linux (`x86_64` / `arm64`).

## 📦 Packages

| Package | Repository | Description |
| --- | --- | --- |
| `btok` | [2KAbhishek/btok](https://github.com/2KAbhishek/btok) | Context-aware LOC and LLM token counter |
| `cmtr` | [2KAbhishek/cmtr](https://github.com/2KAbhishek/cmtr) | Quickly commit individual files in git |
| `dexe` | [2KAbhishek/dexe](https://github.com/2KAbhishek/dexe) | Fuzzy executable, alias, and function launcher |
| `ghpm` | [2KAbhishek/ghpm](https://github.com/2KAbhishek/ghpm) | Batch GitHub repository project manager |
| `git-sync` | [2KAbhishek/git-sync](https://github.com/2KAbhishek/git-sync) | Parallel git repository syncing tool |
| `gitrim` | [2KAbhishek/gitrim](https://github.com/2KAbhishek/gitrim) | Trim accidentally committed or obsolete files from git history |
| `mkrepo` | [2KAbhishek/mkrepo](https://github.com/2KAbhishek/mkrepo) | Create ready-to-go GitHub repositories from the CLI |
| `orgpy` | [2KAbhishek/orgpy](https://github.com/2KAbhishek/orgpy) | Organize files into predefined category directories |
| `repowatch` | [2KAbhishek/repowatch](https://github.com/2KAbhishek/repowatch) | Interactive multi-repository dashboard and lazygit launcher |
| `tdo` | [2KAbhishek/tdo](https://github.com/2KAbhishek/tdo) | Fast and simple CLI note taking |
| `tmux-tea` | [2KAbhishek/tmux-tea](https://github.com/2KAbhishek/tmux-tea) | Interactive tmux session manager (installs `tea`) |

### 🔌 Distributed Elsewhere

- **GitHub CLI Extensions** (install via `gh extension install`):
  - [2KAbhishek/gh-repo-man](https://github.com/2KAbhishek/gh-repo-man) — `gh extension install 2KAbhishek/gh-repo-man`
  - [2KAbhishek/gh-sec-man](https://github.com/2KAbhishek/gh-sec-man) — `gh extension install 2KAbhishek/gh-sec-man`
- **Python / Ruby**:
  - [2KAbhishek/mcp-tdo](https://github.com/2KAbhishek/mcp-tdo) — `uvx mcp-tdo` / `pipx install mcp-tdo`
  - [2KAbhishek/exercism-fetcher](https://github.com/2KAbhishek/exercism-fetcher) — `gem install exercism-fetcher`

## ⚡ Setup

### 📋 Requirements

- [Homebrew](https://brew.sh) on macOS or Linux

### 💻 Installation

```bash
# Add the tap
brew tap 2KAbhishek/tap

# Install a package
brew install 2KAbhishek/tap/tdo
```

Or install directly in one command (auto-taps the repository):

```bash
brew install 2KAbhishek/tap/tdo
```

### 🚀 Updating

```bash
brew update
brew upgrade tdo
```

## 🏗️ Adding a New Package

1. Add a formula file at `Formula/<tool>.rb`.
2. Link the package and its GitHub repository in the **Packages** table above.
3. Open a pull request — CI audits, installs, and tests every formula across macOS (`arm64`) and Linux (`x86_64` / `arm64`).
4. Optionally add a `.github/workflows/homebrew.yml` workflow in the tool's repo (using `mislav/bump-homebrew-formula-action` + a `HOMEBREW_TAP_TOKEN` secret) to open version-bump PRs automatically on new releases.

### ✅ To-Do

- [x] Publish `tdo`
- [x] Publish `dexe`, `tmux-tea`, and `ghpm`
- [x] Publish `repowatch`, `git-sync`, `mkrepo`, `orgpy`, `cmtr`, and `gitrim`
- [x] Publish `btok`

## 🧑‍💻 Behind The Code

### 🌈 Inspiration

I maintain a growing collection of CLI tools and wanted a single `brew install` experience across macOS and Linux with automated release bumps and CI checks.

### 🧰 Tooling

- [dots2k](https://github.com/2kabhishek/dots2k) — Dev Environment
- [nvim2k](https://github.com/2kabhishek/nvim2k) — Personalized Editor
- [mac2k](https://github.com/2kabhishek/mac2k) — Mac OS Dev Setup

<hr>

<div align="center">

<strong>⭐ hit the star button if you found this useful ⭐</strong><br>

<a href="https://github.com/2KAbhishek/homebrew-tap">Source</a>
| <a href="https://2kabhishek.github.io/blog" target="_blank">Blog </a>
| <a href="https://twitter.com/2kabhishek" target="_blank">Twitter </a>
| <a href="https://linkedin.com/in/2kabhishek" target="_blank">LinkedIn </a>
| <a href="https://2kabhishek.github.io/links" target="_blank">More Links </a>
| <a href="https://2kabhishek.github.io/projects" target="_blank">Other Projects </a>

</div>
