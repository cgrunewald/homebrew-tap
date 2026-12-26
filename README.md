# Homebrew tap for cgrunewald

Command-line tools for macOS and Linux:

| Tool | Install | What it does |
| --- | --- | --- |
| [lab](https://github.com/cgrunewald/homelab-cli) | `brew install cgrunewald/tap/sr cgrunewald/tap/homelab-cli` | Manage Proxmox VMs and other Linux machines over SSH |
| [sr](https://github.com/cgrunewald/sr) | `brew install cgrunewald/tap/sr` | Run Claude Code, Codex, Antigravity and Grok Build across multiple accounts |

Homebrew adds the tap automatically.

## lab

```sh
brew install cgrunewald/tap/sr cgrunewald/tap/homelab-cli
lab init
```

`lab` needs sr, and Homebrew installs only what you name from a tap, so name both. The `lab` in Homebrew's own collection is a
different tool, for GitLab. Only one of the two can be installed. See the
[lab quickstart](https://github.com/cgrunewald/homelab-cli#quickstart).

## sr

```sh
brew install cgrunewald/tap/sr
sr --help
```

Homebrew builds sr with Go. Install the provider CLIs you use separately. The supported commands are
`claude`, `codex`, `agy` and `grok`. See the [sr setup guide](https://github.com/cgrunewald/sr#install).

On macOS, Homebrew checks the standalone Command Line Tools before building.
If an update is pending, you can also download a [prebuilt sr binary](https://github.com/cgrunewald/sr/releases/latest).

## Upgrade

```sh
brew update
brew upgrade cgrunewald/tap/homelab-cli cgrunewald/tap/sr
```

## Maintain the tap

Add each new tool in its own file under `Formula/`. To release an update to
a tool, push a new version tag in its repository. Update the archive URL and
SHA-256 checksum in its formula and open a pull request.
CI installs and tests the proposed formulae on macOS.

## License

[MIT](LICENSE)
