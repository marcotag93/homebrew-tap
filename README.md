# marcotag93/homebrew-tap

Personal [Homebrew](https://brew.sh) tap for macOS applications (`Casks/`) and command-line tools (`Formula/`) maintained by [Marco Tagliaferri](https://github.com/marcotag93).

## Usage

Add the tap once:

```bash
brew tap marcotag93/tap
```

Install a macOS application (Cask) or a CLI tool (Formula):

```bash
# Casks (macOS .app bundles)
brew install --cask marcotag93/tap/<app>

# Formulas (CLI tools)
brew install marcotag93/tap/<tool>
```

Update or uninstall:

```bash
brew update
brew upgrade --cask --greedy marcotag93/tap/<app>
brew uninstall --cask <app>
```

## Available Packages

| Package | Kind | Status | Install command |
| --- | --- | --- | --- |
| [TractEdit](https://tractedit.org/) | Cask (macOS Apple Silicon) | `3.8.0` | `brew install --cask marcotag93/tap/tractedit` |

## macOS Gatekeeper Notice

Open-source desktop applications distributed through this tap may not be notarized with a paid Apple Developer ID. Because Homebrew enforces macOS quarantine attributes, macOS Gatekeeper can block the first launch.

To approve an unnotarized application once:

1. Attempt to open the app, then go to **System Settings → Privacy & Security** and click **Open Anyway**.
2. Or remove the quarantine attribute manually in Terminal (verify the release SHA-256 first):

```bash
xattr -dr com.apple.quarantine "/Applications/<App>.app"
```

## Repository Layout

```text
homebrew-tap/
├── Casks/            # Published macOS application Casks (.rb)
├── Formula/          # Published CLI Formulas (.rb)
├── templates/        # Starter templates (not loaded by Homebrew)
└── .github/workflows # Syntax and `brew style` validation CI
```

## Maintainer Workflow

1. Publish the target GitHub Release and copy the SHA-256 digest of the macOS release asset.
2. Copy the relevant starter from `templates/` into `Casks/<token>.rb` or `Formula/<name>.rb` and fill in `version` and `sha256`.
3. Validate locally on macOS (or via the `Lint Tap` GitHub Actions workflow):

```bash
ruby -c Casks/<token>.rb
brew style Casks/<token>.rb
```

4. Update the **Available Packages** table in this README and push to `main`.

## License

MIT License. See [LICENSE](LICENSE).
