# Changelog

## 0.7.426.5

_2026-12-31_

- **Newer versions of three services Huly runs on, for their security fixes:** nginx 1.21.3 to 1.30.9, Elasticsearch 7.14.2 to 7.17.28, Kafka 4.1.1 to 4.3.2. The old ones are from 2021 and 2025 and had 48 critical entries in a scan between them, the new ones have 6 (five in Elasticsearch, whose 7.17.28 is the last 7.17 release, one in Kafka).
- The first start after this update takes longer: the new images are downloaded, and Elasticsearch converts its data. After that it cannot go back to 7.14.2, so make a backup first if you may want to return to an older version of this app.

Same Huly as 0.7.426.

## 0.7.426.4

_2026-12-18_

- **The app no longer leaks Docker volumes.** Each restart of the stack left two empty anonymous volumes behind from the Kafka image. On one device a restart loop left 52,716 in eight days. Stopping the stack now removes them. Volumes already left behind stay until you run `docker volume prune`.
- **A damaged CockroachDB no longer loops.** When CockroachDB has stopped on a corrupt read, the app logs one clear error and stops, instead of rebuilding the whole stack every 30 seconds. DOCS.md, "CockroachDB refuses to start", explains how to check the data and start again.
- After three failed starts in a row, the app stops and logs which service failed and its last lines.
- The app takes the host path of its data folder from Docker as is. It used to try prefixed guesses first and accept the first one without checking it, which on some Docker hosts gave a path that did not exist, so nginx could not start. This also ends the test volume it created and deleted on every start.
- Startup no longer logs "Cleaning up legacy Redpanda data directory" every time. Kafka keeps its data inside its own container, so that folder was always empty.

Same Huly as 0.7.426.

## 0.7.426.3

_2026-11-20_

- The containers of the stack are labelled `io.github.shobuprime.app-managed=true`. A Docker manager that goes by this label leaves them out of its lists: they are this app's to start and stop, and stopping one from outside breaks Huly.
- **With `traefik_enable` on, Huly starts again.** The shared route helper stopped on a variable that was not set, and since bashio runs scripts strictly, that stopped the app.

Same Huly as 0.7.426. The label is applied the next time the stack starts.

## 0.7.426.2

_2026-11-07_

- Backups now stop Huly while they run (about a minute). Live copies of the databases could fail to restore, or leave Huly out of a full backup with no visible error.
- Shutdown logs an error if any Huly container is still running.

Backups taken before this update may be inconsistent; take a new one after updating.

## 0.7.426.1

_2026-10-22_

> _Maintenance (2026-10-22):_ `kvs` no longer restarts on startup. It connected to CockroachDB about 4 seconds before it was listening and exited on the refused connection. CockroachDB now has a readiness healthcheck, and every service that uses it waits for it. Rebuild the app to apply.

- The image requires Alpine's fixed CA bundle (`ca-certificates` 20261020-r0), which drops the emSign roots behind the compromised eMudhra intermediates (CVE-2026-111943).
- The upstream Huly services (Debian images with a 2023 CA bundle) now get this app's bundle mounted over `/etc/ssl/certs`. Their Node processes use it via `--use-openssl-ca` and `SSL_CERT_FILE`. Before this, Node trusted its compiled-in roots, and OpenSSL followed Debian's hash links to emSign ECC Root CA - G3.
- nginx no longer restarts several times on startup. It resolves every upstream it proxies to once at start and exited while `account` did not exist yet. It now waits for all of them.

The CA bundle requirement first shipped as a maintenance note under 0.7.426, which needed a manual rebuild. This version number makes Home Assistant offer it, and the fixes above, as an update.

## 0.7.426

_2026-07-05_

> _Maintenance (2026-10-22):_ The image now requires `ca-certificates-bundle>=20261020-r0` and `ca-certificates>=20261020-r0`, Alpine's bundle without the root behind the compromised eMudhra intermediates (CVE-2026-111943). This also forces a stale build cache to reinstall packages on the next rebuild. Rebuild the app to apply.

> _Maintenance (2026-10-01):_ **Images come through `mirror.gcr.io`, and MinIO is now `pgsty/silo`.** `minio/minio` is no longer on Docker Hub, so the next version change, which re-pulls every image, would have failed with `Failed to pull Huly images` and crash-looped. Upstream huly-selfhost made the same swap (#336). Silo is a MinIO fork that reads existing MinIO data: an object written by MinIO read back byte-for-byte, and the `mc ready local` healthcheck passes. The mirror is Google's cache of Docker Hub, serving the same digests without Docker Hub's anonymous pull limit, which had failed every CI smoke test since 2026-09-28. After a rebuild, the next start recreates the containers under the new image names, reusing layers already on disk, and downloads silo once. Data is untouched.

> _Maintenance (2026-08-01):_ **Resolve the app's own container under Supervisor's new name.** Supervisor 2026.07.4 renamed app containers from `addon_<slug>` to `app_<slug>`. Both places that construct that name as a fallback — `cont-init.d/huly.sh` (host data-path resolution) and `services.d/huly-bridge/run` (attaching the app to the compose network) — now try `app_` first and keep `addon_` for older Supervisors. The primary path still reads the real container ID from `/proc/self/mountinfo`, so this only affected installs where that lookup fails.

Updated to Huly version 0.7.426

> _Maintenance (2026-07-19):_ **Fix the stack still failing to start on HAOS 18.1 — AppArmor profile flattened.** The 2026-07-18 socket-path fix below was necessary but not sufficient: HAOS 18.1's kernel (6.18) denies AF_UNIX socket connects from processes confined by **nested child profiles** regardless of the rules they contain. Verified empirically on-device — the identical ruleset connects fine as a flat profile and is denied as a child profile, with both AppArmor parser 3.1.7 (HAOS) and 4.1.7. The `docker` child profile (and its `cx ->` transitions) is therefore folded into the main profile, matching the flat Portainer/Arcane/Dockhand profiles, which were unaffected. Rebuild/reinstall the add-on to pick up the corrected profile.

> _Maintenance (2026-07-18):_ **Fix the entire stack failing to start on HAOS 18.1+** (`permission denied while trying to connect to the docker API at unix:///var/run/docker.sock`, crash-looping every second with the watchdog restarting the add-on every 3 minutes). The AppArmor child profile that confines `docker-compose` only allowed the socket at `/var/run/docker.sock` — but the Supervisor mounts it at `/run/docker.sock` (`/var/run` is a symlink to `/run`), and AppArmor matches the **resolved** path, so the rule never applied. HAOS 18.1 (kernel 6.18) began enforcing this. The rule is now `/{,var/}run/docker.sock rw,`, matching the repo's Portainer/Arcane/Dockhand profiles, which were unaffected. Rebuild/reinstall the add-on to pick up the corrected profile.

---



## 0.7.423

_2026-05-10_

> _Maintenance (2026-06-10):_ hassio-addons base 20.2.0 compatibility — migrated the Traefik helper scripts from the deprecated bashio::addon.* functions to bashio::app.*.

### App build fix (2026-06-10)

* Fix the image build failing at the Alpine package step on base `20.2.0`. The base pins `libcrypto3`/`libssl3` in apk `world` at an exact older revision; once the repo moved to `openssl 3.5.7-r0` (which requires `libcrypto3`/`libssl3=3.5.7-r0`), `apk add openssl` could not resolve against the held libs. Now `apk add --no-cache --upgrade openssl libcrypto3 libssl3 ...` rewrites those world entries and upgrades the whole TLS stack in one transaction — no version pinning.

Update to v0.7.423 (#299)

Signed-off-by: Artem Savchenko <armisav@gmail.com>
Add front url for print (#298)

Signed-off-by: Artem Savchenko <armisav@gmail.com>
Disable auto-translate and mailboxes (#294)

* Disable auto-translate and mailboxes

Signed-off-by: Artem Savchenko <armisav@gmail.com>

* Clean up

Signed-off-by: Artem Savchenko <armisav@gmail.com>

---------

Signed-off-by: Artem Savchenko <armisav@gmail.com>
Describe how to skip workspace initial content (#288)

---


## 0.7.382

_2026-03-07_
refactor: simplify - docker compose autogenerates container names (#275)

also, this makes it easier to identify which stack a container belongs to in docker ps -a when you run multiple docker compose stacks on the same host
Add troubleshooting section (#274)

* Add troubleshooting section

Signed-off-by: Artem Savchenko <armisav@gmail.com>

* Clean up

Signed-off-by: Artem Savchenko <armisav@gmail.com>

---------

Signed-off-by: Artem Savchenko <armisav@gmail.com>
Update to version 382 (#276)

* Update to version 382

---

## 0.7.375

_2026-03-01_
### Initial Release
- Initial Home Assistant addon for Huly self-hosted
- Full Huly platform stack with all 14 services
- Ingress integration for Home Assistant sidebar access
- WebSocket support for real-time updates
- Automatic secret generation on first run
- Persistent data storage included in Home Assistant backups
- Configurable instance title, language, and display preferences
- Docker Compose orchestration of the complete Huly stack

---

For full release notes, see: https://github.com/hcengineering/huly-selfhost
