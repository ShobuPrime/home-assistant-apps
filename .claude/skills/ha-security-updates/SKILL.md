---
name: ha-security-updates
description: Find and fix known vulnerabilities in the ShobuPrime/home-assistant-apps repository. Use this skill whenever the user asks for security updates, dependency bumps, CVEs or vulnerability scans, when a "Security scan" issue opens, when govulncheck fails a PR, when bumping Go, Node, npm packages, GitHub Actions or an image an app pulls at runtime, and before calling any new app or dependency change finished.
---

# Security Updates

## What runs by itself

| Check | When | On a finding |
|---|---|---|
| `security-scan.yml` | daily, 5:30 AM UTC, or by hand | opens, updates or closes the one `security-scan` issue, assigned to the owner |
| "Known vulnerabilities in changed Go modules" in `pr-validate.yml` | PRs that touch an app's Go code or Dockerfile | the PR fails |
| Dependabot alerts (a repository setting) | always | alert on `go.mod` and `package-lock.json` |

The daily scan builds every app fresh and scans the image, the images it pulls
at runtime and its Go code. Nothing is fixed automatically. The issue also
lists an app that could not be built or scanned.

## Where versions are pinned

| What | Where |
|---|---|
| Go | `golang:` in the Dockerfiles (or `ARG GO_VERSION`), the `go` line in `go.mod`, `go-version` in `pr-validate.yml` |
| Go packages | `go.mod`; the shared helpers have none |
| Node and npm packages | the app's Dockerfile and its `package-lock.json` |
| Alpine packages | nothing pinned: `apk upgrade` at build time |
| Base image | `build.yaml`, bumped daily by its own workflow |
| Images pulled at runtime | the app's compose template |
| GitHub Actions | `uses:` in the workflows |

List them all before starting: `git grep -nE 'golang:|GO_VERSION|go-version|node:|^go 1|uses:|image:'`

## Fixing

1. **Scan first and keep the numbers.** `security_scan.py go` for Go,
   `scan-app-image.sh <app> amd64 <out>` for an image, both in
   `.github/scripts/`. Scan before and after with the same command: a scan
   with other options once reported 0 critical where there were 5.
2. **Bump to the release that fixes it.** Read the release notes of every
   version in between. Copies of a shared helper change together.
3. **Test that it still works.** Run the smoke test. For anything that stores
   data (a database, Elasticsearch), open data written by the shipping version
   with the new one, and say in the changelog when there is no way back.
4. **Ship it as a version.** `X.Y.Z.N`, or a patch for an app with no
   upstream, with a changelog entry. Without a version bump no device gets it.
   Alpine fixes also reach a device only when its app is built again.
5. **Scan the image you will ship**, not one built earlier.

## When only upstream can fix it

Add a line to `.github/security-upstream.txt`: app, file or image, worst
severity accepted, a date, the reason. The finding is then counted but opens
no issue. Anything worse than the accepted severity does, and so does
everything once the date has passed.

- First check that there is no newer upstream release or tag.
- Where the version is chosen here (a tag in a compose template), name that
  version in the line, so a bump is looked at afresh. A Go binary built
  here from upstream's source is ours: raise the library in the build.
- Accept `critical` only where one exists today. It also hides the next one.
- When a date passes, look again before moving it.

Read a finding before spending time on it: a package the app never runs can
often be left out of the image, which also makes it smaller.
