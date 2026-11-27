# nillebco Homebrew tap

Homebrew formulae and casks for [nillebco](https://github.com/nillebco) tools.

```sh
brew tap nillebco/tap
brew install <formula>
```

## Formulae

| Formula | Description |
|---|---|
| [`varda`](https://github.com/nillebco/varda) | Routes markdown tasks to AI agents (Claude, Codex, Copilot) and tracks their lifecycle |

## Casks

| Cask | Description |
|---|---|
| [`pressto`](https://pressto.app) | Keyboard palette over the macOS accessibility tree |
| [`tessera`](https://github.com/nillebco/tessera) | Window manager built around real Mission Control Spaces |

Both casks install a Developer ID signed, notarized app, so Gatekeeper does not
need a bypass and the Accessibility / Screen Recording grants survive upgrades.

## Updating

```sh
brew update && brew upgrade varda
brew upgrade --cask pressto tessera
```

Formulae are generated and pushed automatically by each project's release
workflow ([cargo-dist](https://opensource.axo.dev/cargo-dist/)) — don't edit them by hand.

Casks are hand-edited: each release bumps `version` and `sha256` (the release
notes print the checksum of the zip). `brew livecheck pressto tessera` reports
what the GitHub releases offer.
