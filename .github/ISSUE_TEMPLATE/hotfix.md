---
name: Hotfix
about: Track a hotfix for the latest release of JBird
title: 'Hotfix Version ___'
labels: task
assignees: vsanthanam

---

A hotfix releases the next patch of the latest final release. It contains that release and the commits cherry-picked onto it, and nothing else from `main`. A successful release closes this issue.

**Commits**
The commits on `main` to cherry-pick, in order.

**Instructions**

1. Merge each fix into `main`, and list its commit above.
2. Run `git fetch --tags`, then preview the release with `mise run release:plan hotfix`.
3. Run [Release: Hotfix](https://github.com/vsanthanam/JBird/actions/workflows/release-hotfix.yaml) from `main` with the commits and the number of this issue.

The commits must apply cleanly to the latest release, and cannot break its API.
