# Homebrew tap for cgrunewald

Install [sr](https://github.com/cgrunewald/sr) to run Claude Code, Codex, Antigravity and Grok Build
across multiple accounts on macOS or Linux.

```sh
brew install cgrunewald/tap/sr
sr --help
```

Homebrew adds the tap automatically and builds sr with Go. Install the provider CLIs you use separately. The supported commands are
`claude`, `codex`, `agy` and `grok`. See the [sr setup guide](https://github.com/cgrunewald/sr#install).

On macOS, Homebrew checks the standalone Command Line Tools before building.
If an update is pending, you can also download a [prebuilt sr binary](https://github.com/cgrunewald/sr/releases/latest).

## Upgrade

```sh
brew update
brew upgrade cgrunewald/tap/sr
```

## Maintain the tap

Add each new tool in its own file under `Formula/`. To release an update to
sr, push a new version tag in the sr repository. Update the archive URL and
SHA-256 checksum in [Formula/sr.rb](Formula/sr.rb) and open a pull request.
CI installs and tests the proposed formula on macOS.

## License

[MIT](LICENSE)
