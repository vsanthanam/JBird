---
name: Unrelease
about: Track the retraction of the latest release of JBird
title: 'Unrelease Version ___'
labels: task
assignees: vsanthanam

---

An unrelease retracts the latest release. Its GitHub release and tag are deleted, its commit is kept under a `yanked/<version>` tag, and its version is never used again. Version strings on `main` return to the release before it, but code on `main` is not reverted. A successful unrelease closes this issue.

**Reason**
Why the release is being retracted.

**Instructions**

1. Run `git fetch --tags`, then preview the unrelease with `mise run release:plan unrelease <version>`.
2. Run [Release: Unrelease](https://github.com/vsanthanam/JBird/actions/workflows/release-unrelease.yaml) from `main` with the version and the number of this issue.
3. Fix or revert the problem on `main`, then open a new release issue for its replacement.
