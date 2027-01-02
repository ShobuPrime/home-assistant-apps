#!/usr/bin/env bash
# Builds an app as a device would and scans it, and the images it pulls when
# it runs, with Trivy. Results go to <out> for `security_scan.py report`.
#
# Usage: scan-app-image.sh <app> <amd64|aarch64> <out>
set -euo pipefail

app="$1" arch="$2" out="$3"
here="$(cd "$(dirname "$0")" && pwd)"
# By digest: a tag can be moved to another image, and this one gets the Docker
# socket. 0.77.0.
TRIVY="${TRIVY:-ghcr.io/aquasecurity/trivy@sha256:6c905f47039ccead7e05e9c452b9a880e02d5a410d7eb6b70fa71fd9f7f54a36}"
work="$(mktemp -d)"
cache="${TRIVY_CACHE:-${work}/cache}"
mkdir -p "${cache}" "${out}"

retry() {
    local try
    for try in 1 2 3; do
        "$@" && return 0
        [ "${try}" = 3 ] || sleep $((try * 20))
    done
    return 1
}

# scan <image> <docker|remote> <json name> [option...]
scan() {
    docker run --rm --network host \
        -v /var/run/docker.sock:/var/run/docker.sock \
        -v "${cache}:/root/.cache" -v "${work}:/out" \
        "${TRIVY}" image --quiet --image-src "$2" --scanners vuln \
        --severity HIGH,CRITICAL --format json --timeout 15m "${@:4}" -o "/out/$3" "$1"
}

# scan_pulled <image> <n>. The mirror runs out of its own quota for images it
# does not hold yet, so Docker Hub is asked next. Several run at once, on the
# databases that are already here.
scan_pulled() {
    local opts=(--cache-backend memory --skip-db-update --skip-java-db-update)
    scan "$1" remote "$2.json" "${opts[@]}" || scan "${1#mirror.gcr.io/}" remote "$2.json" "${opts[@]}"
}

pulled() {
    if ! retry scan_pulled "$1" "$2"; then
        echo "::error::$1 could not be scanned"
        return 1
    fi
    "${here}/security_scan.py" image "${app}" "${work}/$2.json" --image "$1" --out "${out}"
}

base="$(sed -n "s/^  ${arch}:[[:space:]]*//p" "${app}/build.yaml" | head -1)"
[ -n "${base}" ] || { echo "::error::${app} has no ${arch} base image"; exit 2; }
version="$(sed -n 's/^version: *"\(.*\)"/\1/p' "${app}/config.yaml")"
args=(--build-arg "BUILD_FROM=${base}" --build-arg "BUILD_ARCH=${arch}" --build-arg "BUILD_VERSION=${version}")
while IFS= read -r arg; do
    args+=(--build-arg "${arg}")
done < <(sed -n '/^args:/,/^[^ #]/{/^  [A-Za-z_][A-Za-z0-9_]*:/p}' "${app}/build.yaml" \
           | sed -E 's/^  ([A-Za-z0-9_]+):[[:space:]]*/\1=/; s/[[:space:]]+$//; s/^([^=]+)="(.*)"$/\1=\2/')

image="security-scan/${app}:${version}"
if [ "${SKIP_BUILD:-}" != "true" ]; then
    retry docker build --network host "${args[@]}" -t "${image}" "./${app}"
fi
retry scan "${image}" docker app.json
"${here}/security_scan.py" image "${app}" "${work}/app.json" --out "${out}"

list="$("${here}/security_scan.py" images "${app}")"
[ -n "${list}" ] || exit 0
mapfile -t images <<< "${list}"
retry docker run --rm --network host -v "${cache}:/root/.cache" "${TRIVY}" image --quiet --download-java-db-only

status=0 jobs=()
for n in "${!images[@]}"; do
    # Four at a time.
    if [ "${n}" -ge 4 ]; then wait "${jobs[n - 4]}" || status=1; unset "jobs[n - 4]"; fi
    pulled "${images[n]}" "${n}" &
    jobs[n]=$!
done
for job in "${jobs[@]}"; do wait "${job}" || status=1; done
exit "${status}"
