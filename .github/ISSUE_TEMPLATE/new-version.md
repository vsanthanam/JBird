---
name: New Release
about: Track a new release of JBird
title: 'Release Version ___'
labels: task
assignees: vsanthanam

---

Releases are published by the release workflows, which update every version string, check for breaking changes, run CI, publish the release, and update the website. This issue tracks one version from its first pre-release to its final release, and the final release closes it.

**Instructions**

1. Merge everything the release needs into `main`. If performance has changed since the last release, re-record the benchmarks with `mise run benchmark:record` first.
2. Run `git fetch --tags`, then preview the release with `mise run release:plan new <major|minor|patch> [beta|rc]`.
3. Run [Release: New Version](https://github.com/vsanthanam/JBird/actions/workflows/release-new.yaml) from `main` with the bump, the train, and the number of this issue.
4. For a release on the beta or rc train, run [Release: Increment Revision](https://github.com/vsanthanam/JBird/actions/workflows/release-revision.yaml) to publish another revision, and [Release: Increment Train](https://github.com/vsanthanam/JBird/actions/workflows/release-train.yaml) to move from beta to rc and from rc to the final release. Pass the number of this issue each time.

Leave `main` alone while a run is in progress. The release fails if `main` moves before it is published.
