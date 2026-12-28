# Wax canary tap

This tap tests delivery of [Wax Canary](https://github.com/uinaf/wax-canary)
across GitHub owners. The [installation check](trial/release.sh) compares
each installed executable with its immutable release asset on Apple silicon,
Linux arm64 and Linux x64.

Create `wax-review` at the current main commit before an update. Dispatch
[Update canary formula](.github/workflows/formula.yml) on main with the latest
stable version without `v`. Review the signed commit and open a PR.

A rerun verifies an existing push. If signing never started, confirm the branch
still points to main before a fresh dispatch. After merge, dispatch the same
version to verify current history without writing.
