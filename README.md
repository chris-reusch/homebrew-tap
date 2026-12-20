# chris-reusch/homebrew-tap

Small macOS apps, for macOS 14 or later on Apple Silicon.

```sh
brew install --cask chris-reusch/tap/peek
brew install --cask chris-reusch/tap/lumen
brew install --cask chris-reusch/tap/yonder
```

| App | What it is |
|---|---|
| [Peek](https://github.com/chris-reusch/peek) | Window previews for the Dock, and a ⌘Tab switcher that shows every window |
| [Lumen](https://github.com/chris-reusch/lumen) | A menu-bar screenshot tool: capture a region, mark it up, copy or save |
| [Yonder](https://github.com/chris-reusch/yonder) | A break reminder for your eyes: a 15-second break every 20 minutes |

The apps are signed but not notarized by Apple (that needs a paid developer
account), so each cask clears macOS's "downloaded from the internet" flag
after installing; otherwise macOS would refuse to open them the first time.
The source of each app is in its repository, linked above.

Update with `brew update && brew upgrade --cask <app>`; remove with
`brew uninstall --cask <app>` (add `--zap` to remove its settings too).
