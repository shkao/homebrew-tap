# Homebrew Tap

A custom [Homebrew](https://brew.sh/) tap for installing my macOS applications.

## Usage

### Add the Tap

```bash
brew tap shkao/tap
```

### Install Applications

Once tapped, install any application from this repository:

```bash
brew install --cask <cask-name>
```

## Available Casks

| Cask | Description | Version |
|------|-------------|---------|
| [nami](#nami) | Japanese community FM radio streaming menu bar app | 1.1.3 |

---

## Nami

A lightweight macOS menu bar app for streaming Japanese community FM radio stations from the Shonan coast.

**Repository:** [shkao/Nami](https://github.com/shkao/Nami)

### Install

```bash
brew tap shkao/tap
brew install --cask nami
```

### Update

```bash
brew upgrade --cask nami
```

### Uninstall

```bash
brew uninstall --cask nami
```

### Features

- Stream 5 Shonan-coast community FM stations from the menu bar
- Real-time signal quality indicator
- Auto-reconnect when a stream or the network drops
- Sleep timer and launch at login
- Volume control with persistence
- Quick station switching
- Minimal resource usage (~30MB memory)

### Requirements

- macOS 14.0 (Sonoma) or later

---

## Troubleshooting

### App is blocked by macOS Gatekeeper

Nami is unsigned, so macOS blocks the first launch. On macOS 15 and later, right-click > **Open** no longer bypasses this. Instead:

1. Try to open the app once, then dismiss the warning
2. Open **System Settings** > **Privacy & Security**
3. Scroll down to the blocked app message and click **Open Anyway**

If that button doesn't appear, remove the quarantine flag:

```bash
xattr -dr com.apple.quarantine /Applications/Nami.app
```

### Cask installation fails

Try clearing the Homebrew cache:

```bash
brew cleanup
brew install --cask <cask-name>
```

## Contributing

To request a new cask or report issues:

1. Open an issue on this repository
2. Or submit a pull request with the cask formula

---

## Maintainer Guide

### Updating a Cask for New Releases

When a new version is released, update the cask formula:

1. **Get the new SHA256 checksum:**

   ```bash
   VERSION=1.2.3  # the new release
   curl -sL "https://github.com/shkao/Nami/releases/download/v${VERSION}/Nami.zip" | shasum -a 256
   ```

2. **Update the cask file** (`Casks/nami.rb`):

   ```ruby
   cask "nami" do
     version "1.2.3" # Update version
     sha256 "new_sha256_here" # Update checksum
     # ... rest unchanged
   end
   ```

3. **Update this README** with the new version in the Available Casks table.

4. **Commit and push:**

   ```bash
   git add Casks/nami.rb README.md
   git commit -m "chore(nami): bump to v${VERSION}"
   git push
   ```

### Adding a New Cask

1. Create a new file in `Casks/<app-name>.rb`
2. Follow the [Homebrew Cask formula cookbook](https://docs.brew.sh/Cask-Cookbook)
3. Test it as in [Testing Casks Locally](#testing-casks-locally)
4. Add entry to the Available Casks table in this README

### Testing Casks Locally

```bash
# Homebrew 7 no longer loads casks from a file path, so copy your edit
# into the tapped clone first
cp Casks/nami.rb "$(brew --repo shkao/tap)/Casks/"
brew install --cask shkao/tap/nami

# Verify cask info
brew info --cask shkao/tap/nami

# Lint and audit (CI runs the same checks)
brew style shkao/tap/nami
brew audit --cask --strict --online shkao/tap/nami
```

## License

MIT License
