#!/bin/bash
# Script to check and update Lemonade version
# Used by GitHub Actions workflow

set -e

# gh_api (authenticated, retried, one diagnostic line on failure) and ver_lt.
source "$(dirname "${BASH_SOURCE[0]}")/upstream-lib.sh"

# Configuration
APP_PATH="${APP_PATH:-.}"
CHECK_ONLY="${CHECK_ONLY:-false}"
JSON_OUTPUT="${JSON_OUTPUT:-false}"

UPSTREAM_REPO="lemonade-sdk/lemonade"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to log messages
log() {
    if [ "$JSON_OUTPUT" != "true" ]; then
        echo -e "$@"
    fi
}

# Function to get latest version with retry logic
get_latest_version() {
    local retries=3
    local delay=2
    local version=""

    for i in $(seq 1 $retries); do
        version=$(gh_api "https://api.github.com/repos/${UPSTREAM_REPO}/releases/latest" | \
            jq -r '.tag_name // empty' 2>/dev/null) || version=""

        if [ -n "$version" ]; then
            # Remove 'v' prefix if present
            version="${version#v}"
            echo "$version"
            return 0
        fi

        [ $i -lt $retries ] && log "Retry $i/$retries..." >&2
        sleep $delay
    done

    return 1
}

# Function to verify the release actually ships the assets this app installs.
#
# The app builds from the "embeddable" archives, one per architecture. Upstream
# occasionally publishes a release before every asset is uploaded, and has
# renamed assets across major versions. Bumping the version on a release that
# lacks them would produce a PR that only fails at image-build time, so check
# here instead.
assets_present() {
    local version="$1"
    local retries=3
    local delay=2
    local assets=""

    for i in $(seq 1 $retries); do
        assets=$(gh_api "https://api.github.com/repos/${UPSTREAM_REPO}/releases/tags/v${version}" | \
            jq -r '.assets[]?.name // empty' 2>/dev/null) || assets=""

        if [ -n "$assets" ]; then
            break
        fi

        [ $i -lt $retries ] && log "Retry $i/$retries (assets)..." >&2
        sleep $delay
    done

    if [ -z "$assets" ]; then
        SKIP_REASON="Could not list the assets of release v${version}"
        return 1
    fi

    local arch
    for arch in arm64 x64; do
        if ! echo "$assets" | grep -qx "lemonade-embeddable-${version}-ubuntu-${arch}.tar.gz"; then
            SKIP_REASON="Release v${version} is missing lemonade-embeddable-${version}-ubuntu-${arch}.tar.gz"
            log "${RED}${SKIP_REASON}${NC}" >&2
            return 1
        fi
    done

    resolve_webui_tag "$version"
}

# Commit a tag points at (GitHub peels annotated tags for /commits/<ref>).
tag_commit() {
    gh_api "https://api.github.com/repos/${UPSTREAM_REPO}/commits/$1" | jq -r '.sha // empty'
}

# HTTP status of upstream's container image at a tag.
ghcr_code() {
    curl -s -o /dev/null -w "%{http_code}" \
        -H "Authorization: Bearer $1" \
        -H "Accept: application/vnd.oci.image.index.v1+json,application/vnd.docker.distribution.manifest.list.v2+json" \
        "https://ghcr.io/v2/lemonade-sdk/lemonade-server/manifests/$2" 2>/dev/null
}

# Sets WEBUI_TAG: the image tag the Dockerfile's `webui` stage copies the web
# UI from (it is not in the embeddable archive). Normally v<version>. Upstream
# promotes a release by tagging the candidate's commit, so when the v<version>
# image build failed (2026.51.5: apt error upstream, never re-run) the
# candidate-v<version> image is the same source and is used instead, but only
# when both tags name the same commit.
resolve_webui_tag() {
    local version="$1" token release_sha candidate_sha
    WEBUI_TAG="v${version}"

    token=$(curl -s "https://ghcr.io/token?scope=repository:lemonade-sdk/lemonade-server:pull&service=ghcr.io" 2>/dev/null | jq -r '.token // empty')
    if [ -z "$token" ]; then
        log "${YELLOW}Could not reach ghcr.io to verify the web UI image tag — continuing${NC}" >&2
        return 0
    fi
    [ "$(ghcr_code "$token" "v${version}")" = "200" ] && return 0

    if [ "$(ghcr_code "$token" "candidate-v${version}")" = "200" ]; then
        release_sha=$(tag_commit "v${version}") || release_sha=""
        candidate_sha=$(tag_commit "candidate-v${version}") || candidate_sha=""
        if [ -n "$release_sha" ] && [ "$release_sha" = "$candidate_sha" ]; then
            log "${YELLOW}No v${version} image; using candidate-v${version} (same commit ${release_sha:0:9})${NC}" >&2
            WEBUI_TAG="candidate-v${version}"
            return 0
        fi
    fi

    SKIP_REASON="Release v${version} has no container image (v${version}, or candidate-v${version} on the same commit) to take the web UI from"
    log "${RED}${SKIP_REASON}${NC}" >&2
    return 1
}

# Function to get changelog for a specific version
get_changelog() {
    local version="$1"
    local changelog=""

    local release_info
    release_info=$(gh_api "https://api.github.com/repos/${UPSTREAM_REPO}/releases/tags/v${version}") \
        || release_info=$(gh_api "https://api.github.com/repos/${UPSTREAM_REPO}/releases/tags/${version}") \
        || release_info=""

    if [ -n "$release_info" ]; then
        changelog=$(echo "$release_info" | jq -r '.body // "No changelog available"' 2>/dev/null)

        # Not truncated. CHANGELOG.md carries the upstream release notes in
        # full — a byte cap here used to cut them mid-word (Portainer 2.39.5
        # ended at "...not seeing all of their te"). The PR body is clamped
        # separately in the workflow, because GitHub hard-caps that field.
        # @mentions become code spans so automated PRs never ping upstream.
        changelog=$(echo "$changelog" | sed 's/\r//g' | sed 's/@\([a-zA-Z0-9_-]*\)/`\1`/g')

        if [ -n "$changelog" ] && [ "$changelog" != "null" ]; then
            echo "$changelog"
        else
            echo "No changelog available for version $version"
        fi
    else
        echo "Could not fetch changelog for version $version"
    fi
}

# Function to get current version from config.yaml
get_current_version() {
    if [ ! -f "$APP_PATH/config.yaml" ]; then
        log "${RED}Error: config.yaml not found at $APP_PATH!${NC}" >&2
        exit 1
    fi
    grep "^version:" "$APP_PATH/config.yaml" | sed 's/version: *"\(.*\)"/\1/' | strip_revision
}

# Function to update files
update_files() {
    local new_version="$1"
    local app_path="$2"
    local webui_tag="$3"

    # Update config.yaml
    sed -i "s/^version: \".*\"/version: \"$new_version\"/" "$app_path/config.yaml"
    log "${GREEN}${NC} Updated config.yaml"

    # Update build.yaml
    if [ -f "$app_path/build.yaml" ]; then
        sed -i "s/LEMONADE_VERSION: .*/LEMONADE_VERSION: $new_version/" "$app_path/build.yaml"
        sed -i "s/LEMONADE_WEBUI_TAG: .*/LEMONADE_WEBUI_TAG: $webui_tag/" "$app_path/build.yaml"
        log "${GREEN}${NC} Updated build.yaml"
    fi

    # Update Dockerfile
    if [ -f "$app_path/Dockerfile" ]; then
        sed -i "s/ARG LEMONADE_VERSION=.*/ARG LEMONADE_VERSION=$new_version/" "$app_path/Dockerfile"
        sed -i "s/ARG LEMONADE_WEBUI_TAG=.*/ARG LEMONADE_WEBUI_TAG=$webui_tag/" "$app_path/Dockerfile"
        log "${GREEN}${NC} Updated Dockerfile"
    fi

    # Update README.md - conservative: only the explicit version sentence, so
    # section headings and model names containing digits are left alone.
    if [ -f "$app_path/README.md" ]; then
        sed -i "s/Currently running Lemonade [0-9][0-9.]*/Currently running Lemonade $new_version/g" "$app_path/README.md"
        log "${GREEN}${NC} Updated README.md"
    fi
}

# Function to update changelog
update_changelog() {
    local new_version="$1"
    local app_path="$2"
    local changelog_content="$3"

    if [ -f "$app_path/CHANGELOG.md" ]; then
        local temp_file=$(mktemp)
        cat > "$temp_file" << EOF
# Changelog

## $new_version

_$(date +%Y-%m-%d)_

$changelog_content

---

$(tail -n +2 "$app_path/CHANGELOG.md")
EOF
        mv "$temp_file" "$app_path/CHANGELOG.md"
    else
        cat > "$app_path/CHANGELOG.md" << EOF
# Changelog

## $new_version

_$(date +%Y-%m-%d)_

$changelog_content

---

For full release notes, see: https://github.com/${UPSTREAM_REPO}/releases/tag/v$new_version
EOF
    fi
    log "${GREEN}${NC} Updated CHANGELOG.md"
}

# Main execution
main() {
    log "=== Lemonade Version Updater ==="

    if [ ! -f "$APP_PATH/config.yaml" ]; then
        log "${RED}Error: config.yaml not found at $APP_PATH!${NC}" >&2
        exit 1
    fi

    log "Checking current version..."
    CURRENT_VERSION=$(get_current_version)
    log "Current version: ${YELLOW}$CURRENT_VERSION${NC}"

    log "Checking for latest release..."
    LATEST_VERSION=$(get_latest_version) || LATEST_VERSION=""

    if [ -z "$LATEST_VERSION" ]; then
        if [ "$JSON_OUTPUT" = "true" ]; then
            echo "{\"error\": \"Could not fetch latest version from GitHub\", \"update_available\": false}"
        else
            log "${RED}Error: Could not fetch latest version from GitHub${NC}" >&2
        fi
        exit 1
    fi

    log "Latest version: ${GREEN}$LATEST_VERSION${NC}"

    if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
        if [ "$JSON_OUTPUT" = "true" ]; then
            echo "{\"current\": \"$CURRENT_VERSION\", \"latest\": \"$LATEST_VERSION\", \"update_available\": false}"
        else
            log "${GREEN}Already up to date!${NC}"
        fi
        exit 0
    fi

    # Never propose a version below the one shipping — see ver_lt in upstream-lib.sh.
    if ver_lt "$LATEST_VERSION" "$CURRENT_VERSION"; then
        echo "Refusing downgrade: upstream's newest release is $LATEST_VERSION, this app ships $CURRENT_VERSION" >&2
        if [ "$JSON_OUTPUT" = "true" ]; then
            echo "{\"current\": \"$CURRENT_VERSION\", \"latest\": \"$LATEST_VERSION\", \"update_available\": false, \"error\": \"upstream's newest release $LATEST_VERSION is older than $CURRENT_VERSION\"}"
        fi
        exit 1
    fi

    # Don't propose a bump to a release that doesn't ship the archives we build from
    # A fresh release may still be uploading, so skip quietly for a day; after
    # that, fail the run. A green run that skipped 2026.51.5 for six days hid
    # that no update was coming.
    if ! assets_present "$LATEST_VERSION"; then
        local published age_h=0 status=0
        published=$(gh_api "https://api.github.com/repos/${UPSTREAM_REPO}/releases/tags/v${LATEST_VERSION}" | jq -r '.published_at // empty') || published=""
        if [ -n "$published" ]; then
            age_h=$(( ($(date +%s) - $(date -d "$published" +%s)) / 3600 ))
        fi
        [ "$age_h" -ge 24 ] && status=1
        if [ "$JSON_OUTPUT" = "true" ]; then
            jq -nc --arg c "$CURRENT_VERSION" --arg l "$LATEST_VERSION" --arg e "${SKIP_REASON} (released ${age_h}h ago)" \
                '{current: $c, latest: $l, update_available: false, error: $e}'
        else
            log "${YELLOW}${SKIP_REASON} (released ${age_h}h ago) — skipping${NC}"
        fi
        exit $status
    fi

    log "${YELLOW}Update available: $CURRENT_VERSION -> $LATEST_VERSION${NC}"

    CHANGELOG=$(get_changelog "$LATEST_VERSION")
    # Releases this bump skips: their notes belong in CHANGELOG.md too, and
    # their Breaking Changes sections in the check that reads this.
    CHANGELOG="${CHANGELOG}$(skipped_release_notes "${UPSTREAM_REPO}" "$CURRENT_VERSION" "$LATEST_VERSION")"

    if [ "$CHECK_ONLY" = "true" ]; then
        if [ "$JSON_OUTPUT" = "true" ]; then
            ESCAPED_CHANGELOG=$(echo "$CHANGELOG" | jq -Rs '.')
            echo "{\"current\": \"$CURRENT_VERSION\", \"latest\": \"$LATEST_VERSION\", \"update_available\": true, \"changelog\": $ESCAPED_CHANGELOG}"
        fi
        exit 0
    fi

    log "\n${YELLOW}Applying update...${NC}"
    update_files "$LATEST_VERSION" "$APP_PATH" "$WEBUI_TAG"
    update_changelog "$LATEST_VERSION" "$APP_PATH" "$CHANGELOG"

    log "\n${GREEN}Update complete: $CURRENT_VERSION -> $LATEST_VERSION${NC}"

    if command -v ha &> /dev/null; then
        log "Reloading Home Assistant Supervisor..."
        ha supervisor reload || true
    fi
}

main "$@"
