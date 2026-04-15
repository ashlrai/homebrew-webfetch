# homebrew-webfetch

The official Homebrew tap for [webfetch](https://getwebfetch.com) — the license-first image layer for AI agents and humans.

## Install

```bash
brew tap ashlrai/webfetch
brew install webfetch
```

After install:

```bash
webfetch --help
webfetch search "drake portrait" --license safe-only
```

## Updates

This formula auto-bumps on every webfetch npm release via [`mislav/bump-homebrew-formula-action`](https://github.com/mislav/bump-homebrew-formula-action) — typically within ~5 minutes of the npm publish.

## License

MIT — see the [main repository](https://github.com/ashlrai/webfetch).
