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

<h3>Homebrew Tap for 2KAbhishek CLI Tools! 🍺🚀</h3>

</div>

Personal [Homebrew](https://brew.sh) tap for installing and updating CLI tools from [`2KAbhishek`](https://github.com/2KAbhishek) on macOS (`arm64` / `amd64`) and Linux (`x86_64` / `arm64`).

## 📦 Packages

| Package | Repository | Description |
| --- | --- | --- |
| `tdo` | [2KAbhishek/tdo](https://github.com/2KAbhishek/tdo) | Fast and simple CLI note taking |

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
3. Open a pull request — CI audits, installs, and tests every formula across macOS (`arm64` / `amd64`) and Linux (`x86_64` / `arm64`).
4. Optionally add a `.github/workflows/homebrew.yml` workflow in the tool's repo (using `mislav/bump-homebrew-formula-action` + a `HOMEBREW_TAP_TOKEN` secret) to open version-bump PRs automatically on new releases.

### ✅ To-Do

- [x] Publish `tdo`
- [ ] Add `gh-repo-man`, `gh-sec-man`, `dexe`, and `btok`
- [ ] Add `ghpm`, `git-sync`, and `repowatch`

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
