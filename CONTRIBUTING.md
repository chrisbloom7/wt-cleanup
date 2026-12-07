# Contributing

Thanks for your interest in contributing to `wt-cleanup`.

## Before you start

- **Bugs:** search existing issues, then open one with steps to reproduce, what you expected and what
  happened.
- **Features and larger changes:** open an issue or a discussion first so we can agree on the approach
  before you spend time on a pull request.
- **Questions:** use the repository's Discussions tab rather than an issue.

By participating you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Sending a pull request

1. Fork the repository and create a branch from the default branch.
2. Make a focused change. Keep unrelated cleanups in separate pull requests.
3. Add or update tests and run `./run-tests` (see [Development setup](#development-setup)).
4. Update the README (and the `--help` text, see below) if behavior changes, and add a line to
   `CHANGELOG.md` under `[Unreleased]`.
5. Write clear commit messages in the imperative mood ("Add X", not "Added X").
6. Open the pull request and fill in the template. Mark it as a draft if it is not ready for review.

CI runs on pull requests from forks only after a maintainer approves it.

## Development setup

`wt-cleanup` is a bash front end (`bin/wt-cleanup`) plus a Ruby helper (`libexec/wt-cleanup/`, standard
library only). To run it you need [Worktrunk](https://worktrunk.dev) (`wt`), [fzf](https://github.com/junegunn/fzf),
Ruby and bash 4 or newer (macOS ships 3.2: `brew install bash`).

To run the tests you need [bats-core](https://github.com/bats-core/bats-core) (`brew install bats-core`)
and Ruby. `wt` and `fzf` are stubbed in the tests, so neither needs to be installed.

```shell
./run-tests                                   # bats tests plus Ruby specs
./run-tests tests/bin/wt-cleanup.bats         # one bats file
./run-tests tests/helpers/wt_cleanup_helper_spec.rb   # one Ruby spec
./run-tests --filter "symlink"                # tests matching a pattern
```

Tests live in `tests/`: `tests/bin/wt-cleanup.bats` covers the CLI and
`tests/helpers/wt_cleanup_helper_spec.rb` covers the Ruby helper. CI also runs ShellCheck at
`--severity=warning` on every shell script, so run `shellcheck` on any bash you change.

The leading comment block of `bin/wt-cleanup` is the `--help` text. Keep it and the README usage section
in step.

## Changelog

Add a short entry to `CHANGELOG.md` under `## [Unreleased]` for any user-visible change, in the
[Keep a Changelog](https://keepachangelog.com/en/1.0.0/) style used there (Added, Changed, Fixed). The
maintainer rotates it when cutting a release.

## Review

I review pull requests as time allows and may ask for changes. A pull request that sits with no activity
for a while may be closed; you are welcome to reopen it.

## License of contributions

Unless a repository says otherwise, you agree that your contribution is licensed under the same license
as the repository.
