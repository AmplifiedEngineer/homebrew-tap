# Release automation

This page explains how the formulas follow releases of `amplifiedengineer/playbook` and `amplifiedengineer/aetop`. Do not edit the URLs or checksums in `Formula/` by hand.

## Overview

There are two tracks. The playbook release workflow owns the `playbook` formula. The scheduled `release` workflow bumps aetop from its own releases, and the playbook release workflow does not touch it.

Each `v` release of `amplifiedengineer/playbook` updates the `playbook` formula. playbook 0.46.0 removed `pbtop`: its release pull request deletes `Formula/pbtop.rb`, and `bump-formula.sh` drops the `pbtop` link, conflict and test from `Formula/playbook.rb`. Two paths update the formulas:

1. The playbook release workflow opens a pull request here. This is the normal path.
2. The `release` workflow here checks on a schedule. This is the fallback.

## Normal path: the playbook release

1. The playbook release workflow opens a `release/vX.Y.Z` pull request here.
2. It updates both formulas with `.github/scripts/bump-formula.sh` and turns on auto-merge.
3. When the pull request merges, the `release-tag` workflow waits for `release-gate` on the merge commit and tags it `vX.Y.Z`. GitHub refuses the tag while CI is red.
4. It then publishes a release that lists the formula versions.

The `release-tag` workflow acts only on a merged pull request that meets all of these:

- It comes from the `igorjs[bot]` app.
- Its branch is `release/v*`, in this repository.
- It changes only `Formula/*.rb` files.
- The merge commit is on `main`.

It uses only `GITHUB_TOKEN`. Retired, disabled and deprecated formulas are left out of the release notes.

## Fallback: the `release` workflow

Triggers:

- A schedule, every 30 minutes.
- `workflow_dispatch`, by hand.
- A `tool-released` `repository_dispatch` event. The sender needs its own token.

For each formula (`playbook`, then `aetop`, one at a time) the job does this:

1. Reads the latest release with `.github/scripts/latest-release.sh`.
2. Compares it with the version in the formula. It never downgrades.
3. Stops if the playbook release path owns the update (`playbook` only). That is the case while the `release/vX.Y.Z` pull request is open. A run that was not started by hand also waits for the first hour after the release.
4. Rewrites the URLs and checksums from that release's `SHA256SUMS`. `bump-formula.sh` refuses to write a formula when a checksum is missing.
5. Commits to a `bump/<formula>-v<version>` branch through the GitHub API, so GitHub signs the commit.
6. Opens a pull request as the `igorjs` app and turns on auto-merge. The merge queue merges it when `pr-gate` passes. A red pull request stays open.

An open bump pull request is left alone by later runs.

Steps 5 and 6 use a token of the `igorjs` app, made from the organization secrets `BOT_APP_CLIENT_ID` and `BOT_APP_PRIVATE_KEY`. GitHub starts no checks for a pull request that the built-in token opens.

## aetop track

aetop publishes its own releases in `amplifiedengineer/aetop`. A release uses the tag `vX.Y.Z`. It has one `aetop-<version>-<target>.tar.gz` asset per target, each holding the single `aetop` binary, and a `SHA256SUMS` asset. The three targets are `aarch64-apple-darwin`, `aarch64-unknown-linux-musl` and `x86_64-unknown-linux-musl`.

The scheduled `release` workflow handles `aetop` like any other formula in its matrix, with these differences:

- It has no `release/vX.Y.Z` pull request to wait for, so it does not defer to the playbook release path.
- It opens a `bump/aetop-vX.Y.Z` pull request titled `chore(deps): bump aetop to X.Y.Z`.
- The `release-tag` workflow ignores that branch, so an aetop bump does not tag or publish a tap release. The tap release notes leave `aetop` out.

The `aetop` formula test runs `aetop --version`.

## Caveats text

The caveats of each formula end with one line that links the release notes of the installed version. It is built from `#{version}`.

`bump-formula.sh` owns the whole caveats block of the `playbook` formula. Every bump replaces the block with one copy from the `playbook_caveats` function in that script, or adds the block when the formula has none. A hand edit to `Formula/playbook.rb` caveats does not survive the next bump, so change the text in the script and its tests instead. The block names the binaries the release installs (`pbdoc` and `pbsync` only when the release ships them), the `playbook setup` command, the plugin `playbook@amplifiedengineer` and the marketplace `amplifiedengineer/marketplace`. It keeps the uninstall line for `playbook-hooks@pragmatic-engineer` until the bump to 0.42.0, the next minor release, and the script comment marks the line to remove then.

The `aetop` formula gets its caveats from its template at the first release. Later bumps keep that text and rewrite only the release notes line.

## Tests

The `tests` workflow runs on every push to `main`, every pull request, each night, and by hand. Its main jobs:

- `syntax`: `brew test-bot --only-tap-syntax`.
- `bump-script`: runs `.github/scripts/test-bump-formula.sh`, then a style check of the `playbook` formula a release writes.
- `install`: `brew audit --strict --online`, `brew install` and `brew test` on Linux (arm64 and x86_64) and macOS (arm64). The macOS job does not block a merge, and it does block a release tag.

The `install` job also runs `aetop --version` after the test. A disabled or deprecated formula is only audited. Bottles are not built, because the formulas install prebuilt binaries.

## If a formula is behind

Check the latest `release` run in this repo.
