# Repository Automation

This repository uses GitHub Actions to automate app updates, validation, and merging.

## Workflows

### 1. Portainer Version Updates

**Files:**
- [`.github/workflows/update-portainer-lts.yml`](workflows/update-portainer-lts.yml)
- [`.github/workflows/update-portainer-sts.yml`](workflows/update-portainer-sts.yml)

**Trigger:** Daily at 2 AM UTC (or manual via workflow_dispatch)

**What it does:**
1. Checks for new Portainer releases via GitHub API — LTS/STS is read from the
   release *name*, and the **highest** matching version wins, not the most
   recently published one: Portainer patches two LTS lines at once (2.39.8 LTS
   went out two hours before 2.45.1 LTS on 2026-09-16), so publish order would
   have proposed a downgrade
2. Compares with current version in `config.yaml`
3. If update available:
   - Updates version in `config.yaml`, `build.yaml`, `Dockerfile`
   - Updates version references in `README.md` and `DOCS.md`
   - Prepends changelog to `CHANGELOG.md`
   - Creates a PR with detailed information

**Labels applied:** `automated`, `portainer`, `lts`/`sts`, `update`

### 2. PR Validation + Auto-merge

**File:** [`.github/workflows/pr-validate.yml`](workflows/pr-validate.yml)

**Trigger:** When a PR is opened, synchronized, or reopened

**Checks performed:**

#### Structure Validation
- Verifies all required files exist (`config.yaml`, `Dockerfile`, `README.md`, `DOCS.md`, `CHANGELOG.md`)
- Validates `config.yaml` has required fields (name, version, slug, description, arch)
- Validates version format follows semver (X.Y.Z)
- Checks Dockerfile has FROM instruction

#### Changelog Validation
- Ensures CHANGELOG.md is updated when app files are modified
- Verifies CHANGELOG.md contains an entry for the current version

#### AppArmor Profile Validation
- Runs [`validate-apparmor.sh`](scripts/validate-apparmor.sh) over every app's `apparmor.txt`
- Profiles must compile (`apparmor_parser -QK`) and be **flat** — nested child profiles / `cx ->` transitions are rejected (HAOS 18.1's kernel denies AF_UNIX socket connects under child profiles; see the AppArmor Profile Rules section in the root `CLAUDE.md`)
- Docker-socket profiles must allow the resolved path `/run/docker.sock` and carry a bare `network,` rule

#### YAML Linting
- Runs yamllint on all `.yaml` and `.yml` files
- Enforces consistent formatting

#### Build Testing
- Validates Dockerfile syntax for changed apps

**On success:** Adds `validation-passed` label, then attempts auto-merge if eligible

**On failure:** Posts a comment with detailed errors

#### Primary Auto-merge (built into PR Validation)

After all validation jobs pass, an `auto-merge` job runs directly within the PR Validation workflow. This is the **primary merge path** and avoids the GitHub limitation where `GITHUB_TOKEN`-triggered label events cannot trigger other workflows.

The auto-merge job:
1. Checks the PR was created by `github-actions[bot]`
2. Verifies `automated` label is present and no blocking labels exist
3. Waits for the Builder workflow to complete successfully (polls for up to 10 minutes)
4. Verifies the PR is mergeable
5. Performs a squash merge

If the Builder fails, the job comments on the PR and requests a review from the
repository owner, so the failure reaches an inbox instead of sitting on the PR.

#### Superseded update PRs

Each release gets its own branch (`update-<app>-<version>`), so a newer release
opens a second PR. The `close-superseded` job in PR Validation closes the older
bot PR for the same app, with a `Superseded by #N` comment, and deletes its
branch. It only acts on PRs opened by `github-actions[bot]`.

#### Skipped releases

When a bump skips releases (a parked PR is overtaken by the next release), the
Lemonade and Arcane update scripts append each skipped release's notes under
its own `## <version>` heading (`skipped_release_notes` in `upstream-lib.sh`).
CHANGELOG.md then covers the whole range, and Lemonade's breaking-changes check
reads the skipped releases too.

### Auto-merge Flow

```
Update Workflow (scheduled/manual)
    |
    v
Creates PR with 'automated' label (peter-evans/create-pull-request)
    |
    v
Fires repository_dispatch 'automated-pr-created' with PR details
    |
    +---> PR Validation runs (structure, changelog, YAML lint)
    |         |-- On success: adds 'validation-passed' label
    |         |-- Auto-merge job: polls for Builder completion, then merges
    |
    +---> Builder runs (Docker image build test)
```

**Why `repository_dispatch`?** PRs created via `peter-evans/create-pull-request` use
`GITHUB_TOKEN`, and GitHub suppresses downstream `pull_request` workflow triggers from
`GITHUB_TOKEN` events. The `repository_dispatch` event is explicitly exempted from this
restriction, so it reliably triggers both PR Validation and Builder workflows.

### HAOS Release Watch

**File:** [`.github/workflows/haos-release-watch.yml`](workflows/haos-release-watch.yml)

**Trigger:** Daily at 4:15 AM UTC (or manual via workflow_dispatch)

**What it does:** Checks the latest `home-assistant/operating-system` release and opens a per-release tracking issue (label `haos-update`) with an on-device verification checklist. CI runners do not run the HAOS kernel, so kernel/AppArmor/Docker behavior changes can only be caught on the device — HAOS 18.1 broke the Huly add-on's Docker socket access while all CI was green. Deduped by issue title, so each release gets exactly one issue.

When it opens an issue for a new release, it closes the older `haos-update` issues that nobody has commented on: once the device has moved on, their checklist can no longer be run. An older issue with comments records a finding, so it stays open and the new issue links to it.

### Security Scan

**File:** [`.github/workflows/security-scan.yml`](workflows/security-scan.yml)

**Trigger:** Daily at 5:30 AM UTC (or manual via workflow_dispatch; from another branch it writes only the run summary)

**What it does:**
1. Runs govulncheck on every Go module, against the Go version in its app's Dockerfile
2. Builds every app and scans the image with Trivy, and the images named in compose templates (high and critical, only what has a fix)
3. Leaves out what only upstream can fix, listed in [`security-upstream.txt`](security-upstream.txt) with a worst severity and an end date
4. Opens or updates one issue (label `security-scan`, assigned to the owner), and closes it when nothing is left. It comments only when the list changes

An app that cannot be built or scanned is listed too. It would not install on
a device either, and nothing else notices that after a merge.

PR Validation runs the govulncheck part on the Go modules of apps whose Go
code or Dockerfile a PR changes, and fails on a finding. Images are not
scanned in PRs, so an upstream finding never holds back an update.

### Huly upstream compose watch

**File:** [`.github/workflows/update-huly.yml`](workflows/update-huly.yml), job `upstream-compose`

The Huly version check reads only `HULY_VERSION`. Upstream also edits
`huly-selfhost/compose.yml` between versions, and `huly/rootfs/opt/huly/compose.yaml.tmpl`
is a copy of it. Every upstream commit to that file after the one recorded in
[`upstream/huly-compose.ref`](upstream/huly-compose.ref) opens a `huly-upstream` issue
(one per upstream commit, assigned to the owner) with the commits, a diff link and a
checklist. After applying what matters, put the new SHA on the ref file's first line.
Added after upstream's #336 (`minio/minio` left Docker Hub; replaced by `pgsty/silo`)
went unnoticed.

### Lemonade review gates

**File:** [`.github/workflows/update-lemonade.yml`](workflows/update-lemonade.yml)

Lemonade releases weekly (a candidate is cut each Wednesday and promoted to
stable the following week: 2026.39.1 was a candidate on 09-16, stable on 09-23)
and lists breaking changes on nearly every release, so its update PRs carry
three extra checks. Any one adds `needs-review`, which blocks auto-merge, and
requests the repo owner's review so GitHub notifies you. The PR body says
which check fired and why.

1. **Migration page** (`.github/scripts/check-lemonade-migration.sh`): flags
   when [upstream's Migration wiki page](https://github.com/lemonade-sdk/lemonade/wiki/Migration)
   documents a migration anywhere in the crossed version range, or cannot be
   fetched.
2. **Breaking Changes section** (`.github/scripts/check-lemonade-breaking.sh`):
   flags when a backtick-quoted identifier in the release's "Breaking Changes"
   section — an env var, config key, path or flag — occurs verbatim in the
   app's code (`config.yaml`, `rootfs/`, `Dockerfile`, `apparmor.txt`, the
   bridge, the smoke test). Docs are not searched. Each hit shows the
   identifier, the files and upstream's sentence. Added after 11.9.0
   deprecated `LEMONADE_ALLOWED_ORIGINS` with no Migration-page entry and
   auto-merged.
3. **Version scheme** (inline in the workflow): flags when the leading version
   component jumps by more than one — a numbering change or a skipped major.
   Upstream replaced `X.Y.Z` with `YYYY.WW.N` after 11.9.0, so the first
   calver bump reads `11.9.0 → 2026.NN.N`; the PR body then carries a
   checklist (whole-range notes, HA ordering, Dockerfile URL/tag layout,
   `lemonade/CLAUDE.md`). Steady-state calver (`2026.52 → 2027.1`) never
   fires. Candidate builds are GitHub *prereleases* under `candidate-v*` tags,
   which `releases/latest` ignores, so they are never proposed.

The checks re-run every day while the PR is open. When all three pass, the
workflow removes a `needs-review` it added itself, so a flag that was wrong
(the breaking-changes script crashed on 2026.40.0 and parked #44) clears on
its own. A `needs-review` a person added is never removed.

To merge a flagged PR: read the hits, translate them to the container
(`lemonade/CLAUDE.md`, "Version Updates"), fix what needs fixing on the PR
branch, then merge it.

## Preventing Auto-merge

To prevent a PR from being auto-merged, add one of these labels:
- `do-not-merge` - Completely blocks merging
- `needs-review` - Indicates human review is required
- `on-hold` - Temporarily holds the PR

## Manual Triggering

You can manually trigger the update workflows:

1. Go to **Actions** tab
2. Select the workflow (e.g., "Update Portainer EE LTS")
3. Click **Run workflow**
4. Select branch and click **Run workflow**

## Customizing Validation

### Adding Custom Checks

Edit [`.github/workflows/pr-validate.yml`](workflows/pr-validate.yml) and add a new job:

```yaml
custom-check:
  name: My Custom Check
  runs-on: ubuntu-latest
  steps:
    - name: Checkout
      uses: actions/checkout@v4

    - name: Run check
      run: |
        # Your validation logic here
        echo "Running custom validation..."
```

Then add it to the `needs` array in the `summary` job.

### Modifying Auto-merge Behavior

In `pr-validate.yml`, modify the `auto-merge` job's conditions and script. Adjust Builder polling timeout via `maxAttempts` and `pollInterval`.

## Documentation Update Strategy

The update script (`.github/scripts/update-portainer.sh`) uses conservative regex patterns to update documentation:

**What gets updated:**
- "Currently running Portainer X.X.X" statements
- "running version X.X.X" statements
- Version badges/shields

**What does NOT get updated:**
- Section headers (e.g., "Portainer 2.33+ Ingress Compatibility")
- Generic "Portainer" references without version numbers
- Historical changelog entries

This prevents unintended modifications to documentation that references specific version requirements or compatibility notes.

## Troubleshooting

### Validation Failing

Check the PR comments for specific error messages. Common issues:
- Missing CHANGELOG.md entry
- Invalid version format
- YAML syntax errors

### Auto-merge Not Triggering

If PRs are not being merged:

1. **Check the PR Validation workflow**:
   - Look at the `Auto-merge if eligible` job in the PR Validation workflow run
   - Verify it ran and check its logs for skip reasons

2. **Common causes**:
   - PR missing `automated` or `validation-passed` label
   - Blocking label present (`do-not-merge`, `needs-review`, `on-hold`)
   - Builder workflow failed or hasn't completed
   - PR was not created by `github-actions[bot]`
   - PR has merge conflicts (not mergeable)

### Update Script Issues

The `Check for updates` step fails with a `::error::` annotation and one
`GET <url>: HTTP <status> <message>` line per attempt in the log — e.g.
`HTTP 403 API rate limit exceeded for 13.105.x.x`. Every `api.github.com`
call goes through `gh_api` in [`scripts/upstream-lib.sh`](scripts/upstream-lib.sh),
which the workflows authenticate with `GITHUB_TOKEN` (1,000 req/h per repo);
the anonymous budget is 60 req/h per IP, shared by every GitHub-hosted runner
on that address, and exhausting it is what failed the Portainer LTS check on
2026-09-20 — silently, because `set -e` killed the script before its error
branch. A failed check is not retried until the next scheduled run; re-run
the workflow by hand if it matters today.

`Refusing downgrade` means upstream's newest matching release sorts below the
version this app ships (a yanked release, or a selection bug). The script
exits 1 rather than opening a PR that would move devices backwards.

### Two red `pull_request` runs on every bot PR

Every automated PR shows a failed `PR Validation` and a failed `Builder` run
with **zero jobs**, both triggered by `pull_request`. These never ran:
GitHub creates the run object for a `GITHUB_TOKEN`-created PR but parks it
as `action_required`, and flips it to `failure` the second the PR is merged
(run `updated_at` == PR `merged_at`, every time since #15). The real gating
is the `repository_dispatch` pair, which the update workflow fires itself.
Nothing is broken when you see these; a red run **with jobs** is the one to
read.

## Security Considerations

- Auto-merge only works for PRs created by `github-actions[bot]`
- Both Builder and PR Validation must pass before merge
- Validation checks prevent malformed apps from being merged
- Manual review can be forced with the `needs-review` label
- All workflows use `GITHUB_TOKEN` with minimal required permissions
