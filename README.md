# Homebrew tap for cgrunewald

Install [sr](https://github.com/cgrunewald/sr) to run Claude Code and Codex
across multiple accounts on macOS or Linux.

Git needs HTTPS read access to this repository and `cgrunewald/sr`. If you
use the GitHub CLI, run `gh auth login` and `gh auth setup-git` once.

```sh
brew install cgrunewald/tap/sr
sr --help
```

Homebrew adds the tap automatically and builds sr with Go. Install the
`claude` or `codex` CLI separately for each provider you use.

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
