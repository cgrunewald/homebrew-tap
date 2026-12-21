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

If Git can read both repositories but Homebrew reports “Repository not
found”, a token for another account may be overriding your GitHub login.
Use the active GitHub CLI account for this install by running
`env -u HOMEBREW_GITHUB_API_TOKEN brew install cgrunewald/tap/sr`.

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
