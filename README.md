# Homebrew tap for cgrunewald

Install [sr](https://github.com/cgrunewald/sr) to run Claude Code and Codex
across multiple accounts on macOS or Linux.

```sh
brew install cgrunewald/tap/sr
sr --help
```

Homebrew adds the tap automatically and builds sr with Go. Install the
`claude` or `codex` CLI separately for each provider you use.

On macOS, Homebrew checks the standalone Command Line Tools before building.
If an update is pending, you can also download a [prebuilt sr binary](https://github.com/cgrunewald/sr/releases/latest).

## Upgrade

```sh
brew update
brew upgrade cgrunewald/tap/sr
```

## Maintain the tap

Add each new tool in its own file under `Formula/`. To release an update to
sr, push a new version tag in the sr repository and update both `tag` and
`revision` in [Formula/sr.rb](Formula/sr.rb). Get the commit ID in the sr
checkout with `git rev-list -n 1 <tag>`.

## License

[MIT](LICENSE)
