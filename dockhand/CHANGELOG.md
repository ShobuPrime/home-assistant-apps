# Changelog

## 1.0.62.1

_2026-12-31_

- Built with Go 1.27.5, which fixes known vulnerabilities in the HTTP code this app uses (GO-2026-6859, 7037, 7049, 7051, 7052).
- The filter that hides Home Assistant's containers has been checked against Docker 29.10, which Home Assistant OS 19.0 ships.

Same Dockhand as 1.0.62.

## 1.0.62

_2026-12-20_

> _Maintenance (2026-12-23):_ Dockhand would not start on base image 22.0.0 (`better_sqlite3.node: fcntl64: symbol not found`). That base's Alpine 3.25 has only Node 26, which `better-sqlite3` 11.7.0 does not compile on, and its npm skipped the rebuild with only a warning, leaving upstream's glibc build. Dockhand now runs on Node 24, the major upstream ships, and the build fails if the module does not load or upstream moves to another Node major. Installs made before 22.0.0 were not affected.

### Changed
- Updated Dockhand to version 1.0.62

Released: 2026-12-20

## Before you upgrade

This release changes behaviour you may need to check. Read the [upgrade notes for v1.0.62](https://github.com/Finsys/dockhand/blob/v1.0.62/src/lib/data/upgrade-notes.md#1062) before updating, also on [dockhand.pro](https://dockhand.pro/upgrade-notes.html#v1.0.62).

## What's new in v1.0.62

- ✨ images list shows and filters Docker Hardened Image status (hardened, ending soon, end of life)
- ✨ dedicated Docker Hardened Images browser, with catalog filters and per-image supply-chain details
- ✨ pick the Docker network the backup helper joins, to reach a repo on a user-defined network (#1942)
- ✨ review a git stack's changes before a manual deploy with git diff
- ✨ an in-place backup restore of a git stack keeps it linked to its repository (optional, on by default)
- ✨ set a static IP address on a container's primary network (#1170)
- ✨ stack containers get the same edit and actions as in the Containers view (#1989, PR#2026, `MagnanGG`)
- ✨ Vaultwarden as a secret provider: bulk pull of a folder or collection and bwv:// references (#2005, PR#2035, `jkoehler11`)
- 🐛 self-update works on hosts that keep the Docker store under a subvolume, such as UGREEN NAS (#2002)
- 🐛 self-update works on SELinux hosts that run with a label security option (#2003)
- 🐛 git stacks too large for a Hawser agent now fail with a clear message (#2008)
- 🐛 the selective-update button is no longer cut off on mobile (#2007)
- 🐛 locally built images on the containerd image store are no longer checked against a registry (#2009)
- 🐛 SFTP backups and connection tests work when Dockhand runs as a user with no passwd entry, such as on TrueNAS (#2012)
- 🐛 git stacks apply an additional env file kept outside the compose or context directory; check its values before updating (#1018)
- 🐛 Hawser deploys also apply the .env beside the compose file; check its values before updating
- 🐛 each user's dashboard layout is saved for that user, not shared (#2016)
- 🐛 start, stop and restart of a git stack keep its additional env file values
- 🐛 a change to only the additional env file redeploys from webhooks and scheduled syncs
- 🐛 the git stack view shows variables from the additional env file
- 🐛 changing a git stack's context directory removes the files the old one put on the host
- 🐛 deleting a git stack cleans up its stale clone
- 🐛 copy buttons work over HTTP when other hidden dialogs are on the page (#2023, PR#2024, `golden-willow`)
- 🐛 editing a backup created via the API with all volumes and an empty selection no longer turns off volume backups (#2027, PR#2028, `rmarinchev`)
- 🐛 the stack editor shows why a compose file could not be loaded and blocks saving, instead of opening empty (#2022)
- ✨ set a container's default terminal shell with a dockhand.shell label (#2036)
- 🐛 relative volume binds in a compose file with Windows line endings are now translated to host paths properly (#2041)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.62
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.61

_2026-12-14_

### Changed
- Updated Dockhand to version 1.0.61

Released: 2026-12-10

## What's new in v1.0.61

- ✨ view containers, stacks, images, volumes and networks from multiple environments in one view
- ✨ container and stack backups are enabled by default; set FEAT_BACKUPS_ENABLED=false to turn them off
- 🐛 batch and scheduled updates no longer fail for containers on the default bridge network with alias (#1957)
- 🐛 shows the ssh-keygen reason when an SFTP backup private key is rejected (#1981)
- 🐛 the SSO role-mapping claim field (groups vs roles) is editable in the provider form, for Azure AD app roles
- 🐛 scheduled and batch updates follow the new image's command and healthcheck (#1985)
- 🐛 container CPU on Podman matches podman stats instead of reading 10-15x too high (#1975)
- ✨ faster containers and images lists and shared container stats, for hosts with thousands of containers
- 🐛 accurate dashboard top containers and CPU tile on hosts with thousands of containers and on Podman
- 🐛 image pull, push and copy work with a registry saved without https:// (#1990)
- 🐛 secret values no longer appear in the container recreation diff log during auto-update (#1992)
- 🐛 compose file content is logged only with LOG_LEVEL=debug
- 🐛 validate an SFTP backup SSH key when the container runs under a UID not in /etc/passwd, such as on TrueNAS (#1993)
- 🐛 DISABLE_EVENTS and DISABLE_METRICS work on their own again, and the per-environment activity toggle stops event collection
- 🐛 notifications show the environment name once, and Telegram keeps its brackets (#2000)
- 🐛 webhook and Zabbix notification titles include the environment, like the other channels

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.61
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.60

_2026-12-01_

### Changed
- Updated Dockhand to version 1.0.60

Released: 2026-11-28

## What's new in v1.0.60

- ✨ re-pull a container's image from the edit modal (#1943, PR#1943, @vgezer)
- ✨ Bitwarden inline references with bws://<secret-UUID> (PR#1952, @tuvokian)
- ✨ EXTRA_STACK_ROOTS authorizes stack directories kept outside DATA_DIR (#1964)
- ✨ prune the Docker build cache from the images page and on a per-environment schedule (#1937)
- ✨ update a service's image tag in the compose file from the version popup (#1830, PR#1961, @OlliWare)
- ✨ Italian interface translation
- ✨ Dutch interface translation
- 🐛 host CPU is no longer underreported for Hawser edge environments (#1969)
- 🐛 clears a removed git stack env override from the local .env.dockhand (#1888, PR#1949, @Totopo27)
- 🐛 marking a variable as secret removes the stale plain-value .env from a Hawser host (#1954)
- 🐛 batch and scheduled updates no longer fail for containers on the default bridge network (#1957, PR#1958, @raetha)
- 🐛 newer-version count reflects the installed build, not the pinned tag (#1880)
- 🐛 serializes concurrent scans of the same scanner type so Trivy no longer fails on database lock errors (#1970)
- 🐛 an offline Hawser environment no longer floods the log with per-cycle connection errors (#1966, #1739)
- 🐛 a forced stack removal warns when compose down failed and volumes may be left behind (#1968)
- 🐛 a stack recreate no longer restarts every container afterwards, which killed network_mode: service dependents mid-startup (#1873)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.60
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.59

_2026-11-24_

### Changed
- Updated Dockhand to version 1.0.59

Released: 2026-11-22

## What's new in v1.0.59

- ✨ vulnerability counts per container, image or stack in one API call (#1916, PR#1923, @raetha)
- ✨ Bulgarian interface translation (PR#1919, @Bare7a)
- ✨ Japanese interface translation (PR#1931, @HUNTER-TA)
- ✨ container updates show on the Activity page (#1864, PR#1865, @peremunoz)
- 🐛 poll mode no longer misses container events between polls (#1886, PR#1922, @raetha)
- 🐛 Dockhand's own helper containers (scanners, backup helpers) no longer show in container lists (#1911, PR#1921, @raetha)
- 🐛 the compose editor shows the variable badge for a ${VAR} that follows escaped $$ (#1926)
- 🐛 scheduled and batch updates restore a missing compose service alias, so service-name DNS in the stack works again (#1928)
- 🐛 stack deploys retry an image pull the registry rate-limits, as container updates do (#1551)
- 🐛 additional permission and environment-variable hardening across settings and compose validation
- 🐛 update Node.js to 24.22.3 and docker-compose to 5.7.1-r1 for security fixes

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.59
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.58.2

_2026-11-20_

- **New option `hide_hassio_containers`, on by default.** The containers Home Assistant manages are left out of what Dockhand lists, checks for updates and prunes, so it works on your own. Your containers and stacks are not affected. Turn it off to see every container on the host.
- **Dockhand shows fewer containers after this update.** To see all of them again, turn the option off.
- It hides, it does not lock: a hidden container can still be reached by its ID.
- A container labelled `io.github.shobuprime.app-managed=true` is left out as well. An app that starts containers of its own can mark them this way.
- If you keep images with the label `dockhand.prune=false`, "prune unused images" is refused while the option is on, with a message that says why. See the documentation.
- An environment whose socket path is `/run/docker.sock` goes round the option; the log names it at start. Dockhand's default, `/var/run/docker.sock`, does not.
- If you are coming from 1.0.58, its notes are below and not shown here. In short: the sidebar panel works, stacks can be deployed, and the `port` option is gone. To reach Dockhand on another port, change the host port under the app's Network settings.
- **With `traefik_enable` on, Dockhand starts again, and the route leads to Dockhand.** The shared route helper stopped on a variable that was not set, and since bashio runs scripts strictly, that stopped the app. The route also named the ingress port, which is the panel's adapter now and is not published; it names Dockhand's own port as the host publishes it.

Same Dockhand as 1.0.58.

## 1.0.58.1

_2026-11-20_

- **The sidebar panel works.** Since 1.0.57 Dockhand forbids being shown in a frame, so the panel was empty. And its web interface asks for its data from the site root, which under the sidebar is Home Assistant itself. A small adapter now serves the panel: it allows Home Assistant, and nothing else, to frame Dockhand, and keeps the interface's requests inside the panel. Dockhand's own port is unchanged and still refuses framing.
- **Stacks can be deployed.** `docker compose` was missing from the app. It is included now, with `buildx` for stacks that build an image.
- **Dockhand starts the way its own image starts it.** The app started a different file than upstream does, without the part that serves the container shell. It now runs upstream's start script, so the shell works and the `puid` and `pgid` options do what they say.
- **The `port` option is gone.** Any value but 3000 left Dockhand unreachable and the app unhealthy, because the port Home Assistant publishes and checks is fixed. To reach Dockhand on another port, change the host port under the app's Network settings. A stored value is ignored.
- DOCS: a "First Start" section, since Dockhand begins with no environment, and the outdated "Known Limitations" are corrected.

Same Dockhand as 1.0.58.

## 1.0.58

_2026-11-17_

### Changed
- Updated Dockhand to version 1.0.58

Released: 2026-11-16

## What's new in v1.0.58

- ✨ DISABLE_FRAME_PROTECTION allows embedding Dockhand in a trusted iframe (#1867)
- ✨ Korean interface translation (PR#1910, @hw0603)
- 🐛 self-update starts correctly on podman with cgroup v2 (#1860)
- 🐛 reject an ssh git url paired with a username/password credential with a clear message (#1862)
- 🐛 renaming an environment no longer leaves its stacks showing an empty compose file (#1879)
- 🐛 no false 403 when opened by an address other than ORIGIN (#1878)
- 🐛 repository stats no longer time out behind a reverse proxy (#1874)
- 🐛 the disk usage panel no longer starts a new scan on every page load on slow storage (#1891, PR#1893, @elric667)
- 🐛 image ships docker-compose 5.7.0 and an updated restic, fixing CVE-2026-116591 (#1884)
- 🐛 stack deploys no longer write .env file contents to the log (#1890, PR#1894, @elric667)
- 🐛 scheduled updates honour the dockhand.skip.cooldown label instead of failing at the pull (#1895)
- 🐛 containerd image store: images no longer show as unused after a rebuild (#1896)
- 🐛 the git stack webhook secret field shows when a secret is already set (#1898)
- 🐛 the logs panel shows the container it is switched to while streaming is paused (#1889)
- 🐛 a webhook arriving during a running git sync no longer sends a false git sync failed notification (PR#1899, @Totopo27)
- 🐛 a running backup no longer writes tens of MB/s to the database (#1914)
- 🐛 the stack editor no longer shows variables from a SOPS-encrypted env file as missing (#1913)
- 🐛 hawser edge compose operations honour COMPOSE_TIMEOUT (#1915)
- 🐛 stacks under a DATA_DIR inside /root are no longer refused as "Compose path is not allowed" (#1912)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.58
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.57

_2026-11-05_

### Changed
- Updated Dockhand to version 1.0.57

Released: 2026-11-04

## What's new in v1.0.57

- ✨ OIDC back-channel logout ends a Dockhand session when the identity provider signals logout (#1835)
- ✨ Ukrainian interface translation (#1839, PR#1839, @TripShuti)
- ✨ Brazilian Portuguese interface translation (PR#1851, @lucasskluser)
- ✨ Turkish interface translation (PR#1853, @Gorke07)
- ✨ Infisical bulk pull now includes secrets from folder imports (#1829, PR#1844, @gorillka)
- ✨ convert a stack between local and git management without recreating it (#636, PR#795, @barrelltitor)
- 🐛 git stack files keep their executable bit when deployed to a Hawser remote host
- 🐛 a git stack webhook skips a push whose branch is not the one the stack tracks (#1790, PR#1796, @Totopo27)
- 🐛 the containers and stacks status filter survives a page refresh (#1842)
- 🐛 git stack files over 10 MB reach a Hawser agent instead of being dropped (#1845)
- 🐛 env vars used only as placeholders in other env values are no longer flagged unused (#1766, PR#1804, @Totopo27)
- 🐛 update bundled dependencies (nodemailer, undici)
- 🐛 detect a same-version rebuild of a floating multi-arch tag by the image the container actually runs (#1848)
- 🐛 stop sending a container exit notification for a non-terminating signal like a terminal resize (#1849)
- 🐛 view and download container files whose names contain characters like { } or =
- 🐛 always show the file action buttons on touch devices (#1776, PR#1854, @Totopo27)
- 🐛 widen the edit-backup dialog so bind-mount paths are not cut off, with the full path on hover (#1857)
- 🐛 security hardening: path-write guards, deploy-env filtering, origin checks and framing headers

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.57
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.56

_2026-10-31_

### Changed
- Updated Dockhand to version 1.0.56

Released: 2026-10-30

## What's new in v1.0.56

- 🐛 bitwarden bulk pull skips a key that is not a valid environment variable name (#1831)
- ✨ Spanish interface translation (PR#1811, @hugomon)
- ✨ Russian interface translation (PR#1809, @Kirill901)
- ✨ stack redeploy can respect each service's pull_policy and pull newer base images (#1800)
- 🐛 backups list shows a schedule's snapshots from every destination it has used (#1783)
- 🐛 scheduled updates retry a rate-limited pull (toomanyrequests) and honour the registry's retry-after (#1268)
- 🐛 pruning unused images works on older Docker engines (#1490)
- 🐛 the stacks page update check counts only containers that belong to a stack (#1803)
- 🐛 git stack deploys notify channels subscribed to stack events, once per deploy (#1295)
- 🐛 the git stack editor no longer lists a SOPS env file's metadata as variables (#1815)
- ✨ wildcard search (* and ?) in the containers and stacks search boxes (#1814)
- 🐛 self-update keeps a pinned IP and the MAC derived from it (#1816)
- 🐛 editing a container's env var no longer corrupts a command with embedded quotes (#1821)
- ✨ release notes for a held update are available during the cooldown (#1824)
- 🐛 git stacks over ssh keep the username from the repo url so they log in as the right user (#1828)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.56
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.55

_2026-10-24_

### Changed
- Updated Dockhand to version 1.0.55

Released: 2026-10-23

## What's new in v1.0.55

- ✨ start and stop a container on a schedule (#1178)
- ✨ the interface language is kept on the server, so it survives a browser that clears its data (#1795)
- 🐛 the actions column can be resized in every data grid (#1777, PR#1787, @Totopo27)
- 🐛 newer version tags are found on GHCR repositories with tens of thousands of tags (#1792)
- 🐛 a stack that bind-mounts a single file restores, also onto a host where the file is missing (#1793)
- 🐛 the log view's live streaming toggle shows its state like the other toggles (#1654)
- 🐛 backup history shows the destination each run used, not the schedule's current one (#1783)
- ✨ moved-digest reports on pinned images are now configurable, globally or per container (#1780)
- ✨ terminal button in the container details view (#1754, PR#1768, @Totopo27)
- 🐛 mobile layouts for the containers list and environment tabs (PR#1758, @ddeitterick)
- ✨ Psono bulk pull and inline references now read Environment Variables secrets (#1784)
- ✨ decrypt a git stack's SOPS-encrypted env file with a new SOPS (age) secret provider (#386, PR#1781, @oha-4)
- 🐛 update docker-compose to 5.6.0-r2 to pick up its CVE fixes
- 🐛 update Node.js to 24.22.1 to pick up its October 21, 2026 security fixes
- ✨ EXPORT_METRICS_PUBLIC makes /metrics endpoint public, off by default (#1698)
- ✨ -lsNNN and -rN tag bumps count as newer versions, with tag.transform and link.template labels (#1703)
- ✨ minimum image age visual improvements and dockhand.skip.cooldown label (#1725)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.55
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.54.1

_2026-10-22_

- The image requires Alpine's fixed CA bundle (`ca-certificates` 20261020-r0), which drops the emSign roots behind the compromised eMudhra intermediates (CVE-2026-111943).
- Node trusts the system CA bundle (`--use-openssl-ca`) instead of its compiled-in roots. The build also patches Dockhand's `tls.rootCertificates` to the system store, which covers remote environments with a custom CA.

These fixes first shipped as maintenance notes under 1.0.54, which needed a manual rebuild. This version number makes Home Assistant offer them as an update.

## 1.0.54

_2026-10-17_

> _Maintenance (2026-10-22):_ A remote environment with a custom CA no longer trusts Node's compiled-in roots, which still include the compromised eMudhra CAs (CVE-2026-111943). The build patches Dockhand's `tls.rootCertificates` to the system store, and fails if any use is left unpatched.

> _Maintenance (2026-10-22):_ The image now requires `ca-certificates-bundle>=20261020-r0` and `ca-certificates>=20261020-r0`, Alpine's bundle without the root behind the compromised eMudhra intermediates (CVE-2026-111943). This also forces a stale build cache to reinstall packages on the next rebuild. Rebuild the app to apply.

> _Maintenance (2026-10-22):_ Node now trusts the system CA bundle (`NODE_OPTIONS=--use-openssl-ca`) instead of its compiled-in one, which still includes the root behind the compromised eMudhra intermediates (CVE-2026-111943). Rebuild the app to apply; the rebuild also pulls Alpine's fixed `ca-certificates` 20261020. Also unpins `musl` so the build resolves again: the base image pins `musl=1.2.6-r2`, Alpine now ships `musl-dev` r3, and `g++` failed to install against the pin.

### Changed
- Updated Dockhand to version 1.0.54

Released: 2026-10-17

## What's new in v1.0.54

- 🐛 a version pattern with four or five parts is no longer refused, and an ignored pattern says why (#1702)
- 🐛 reading pages no longer fails behind an nginx reverse proxy that uses an upstream block (#1707)
- 🐛 image scans work again when the Docker daemon compresses its logs (PR#1715, @santacruz-usa)
- 🐛 a container with a long stop_grace_period updates instead of being left stopped
- ✨ the interface follows your language - translation engine and German (#494, PR#1706, PR#1709, PR#1718, PR#1719, PR#1722, PR#1726, PR#1734, PR#1736, PR#1738, PR#1742, @Hellraiser28)
- ✨ Simplified Chinese translation (#494, PR#1708, PR#1716, PR#1720, PR#1721, PR#1730, PR#1733, PR#1741, PR#1749, @maicent)
- ✨ French translations, for France and Canada (#494, PR#1714, PR#1717, PR#1727, PR#1728, PR#1729, PR#1732, PR#1735, PR#1746, PR#1747, PR#1748, @MagnanGG)
- ✨ Polish translation (#494)
- 🐛 a wider sidebar so translated labels fit (PR#1731, @MagnanGG)
- 🐛 a scheduled update is no longer blocked by a failed scan of an image the registry cannot name (#1737)
- ✨ Psono as a secret provider, with bulk pull and inline psono:// references
- ✨ the secret-provider banner collapses its key list when a stack loads many secrets (#1771)
- ✨ filter containers and stacks by "Untagged" (#1704, PR#1763, @Totopo27)
- 🐛 bulk operations on stacks over the API no longer fail every item (#1745)
- 🐛 a quoted value from a .env file no longer keeps its quotes in the form (#1750)
- 🐛 a dockhand.tags label stays on the container that carries it (#1740, PR#1743, @Totopo27)
- 🐛 the update check now reports a newer release on Kubernetes instead of giving up (#1710)
- 🐛 a moved digest on a pinned tag is now reported instead of silently ignored (#1755)
- 🐛 an unreachable environment no longer fills the log with errors for its own health checks (#1739, PR#1752, @Totopo27)
- 🐛 a git stack no longer recreates every container when a commit only touched files that do not affect them (#1761, #419, #364)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.54
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.53

_2026-10-11_

### Changed
- Updated Dockhand to version 1.0.53

Released: 2026-10-10

## What's new in v1.0.53

- 🐛 remove the 1.0.52 PUID change that could alter stack file ownership on upgrade (#1700, #1701)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.53
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.52

_2026-10-10_

### Changed
- Updated Dockhand to version 1.0.52

Released: 2026-10-10

## What's new in v1.0.52

- ✨ back up to an SFTP server with a dedicated SSH key and verified host keys (#1478, PR#1693, @ddeitterick)
- 🐛 a container started with PUID=1001 runs as that user instead of root (#1669)
- ✨ offer the compose file detected from container labels when adopting an external stack (#1612, PR#1617, @ondras)
- ✨ hold off automatic updates until a new image is older than a configurable minimum image age (#918, #1365, PR#1643, @TheDuffman85)
- ✨ a dockhand.name label sets the name a container is shown under (#1623)
- ✨ redeploy a stack without recreating every service, and choose how it redeploys (#148)
- ✨ sign in with a passkey instead of a password (#1431, PR#1431, @StefanSa, @timcappalli)
- 🐛 skip newer-version tags whose image is older than the one running (#1673)
- ✨ filter newer-version candidates per container (#1674)
- ✨ read per-stack resource totals from the API (#1626)
- ✨ show stack health on the stacks page, and filter by it (#1678)
- 🐛 find the stack folder when a nested bind shares a name with one at the root (#1679)
- 🐛 ordering one container with dockhand.order now moves it ahead of the unlabelled ones (#1117)
- 🐛 restore preview no longer reports an empty target for a stack whose files are there (#1681)
- 🐛 updating a Podman container started by podman-compose no longer leaves it stopped (#1692)
- 🐛 the next compose deploy no longer recreates a container Dockhand just updated (#1687)
- 🐛 a stack's bind directories are no longer left out of a backup when no volume covers them (#1696)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.52
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.51

_2026-10-03_

### Changed
- Updated Dockhand to version 1.0.51

Released: 2026-10-03

## What's new in v1.0.51

- ✨ drag to reorder environments (#1638)
- ✨ drag to reorder tags, and the grid groups follow that order (#1651)
- 🐛 compose validate no longer reports a volume path built from a variable as undefined (#1653)
- 🐛 sorting containers by uptime now orders an hour-old container correctly (#1652)
- 🐛 the vulnerability scan retention schedule saves and reloads correctly
- 🐛 the stack editor no longer re-queries the secret provider while it sits idle (#1646)
- 🐛 keepass:// and azurekv:// references are recognised in the stack editor
- 🐛 a git stack whose deploy fails is retried on the next sync instead of being marked in sync (#1660)
- 🐛 the scanner check now finds newer grype and trivy releases, not just a rebuild of the pinned tag (#1658)
- 🐛 default scanner images bumped to grype v0.119.0 and trivy 0.75.0 (#1658)
- ✨ containers can be tagged with a dockhand.tags label, with a colour and icon (#1655)
- ✨ containers optionally show the tags their stack carries (#1665)
- ✨ drag files onto the file browser to upload them (#1661, PR#1662, @Wardrop)
- 🐛 update docker-compose 5.5.1-r2, undici 7.30.0, devalue 5.9.3 and nodemailer 10.0.10 for security fixes

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.51
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.50

_2026-09-30_

### Changed
- Updated Dockhand to version 1.0.50

Released: 2026-09-30

## What's new in v1.0.50

- ✨ update a container straight from its details view when a newer image is available (#1588)
- ✨ duplicate a backup schedule to reuse its settings for another destination (#1578)
- ✨ mark a secret provider as default so new stacks start with it selected (#1609)
- ✨ optionally skip the login form, and sign out at the identity provider (#563, #562, #1318)
- ✨ dashboard disk usage segments link straight to images, volumes or containers (#1314)
- ✨ the container file browser opens at the container's working directory (#1285)
- ✨ mattermost notifications arrive as colour-coded cards, like the discord ones (#1607)
- ✨ container icons fall back to the image namespace when the name has none (#1624)
- ✨ tag groups are ordered alphabetically by tag name (#1625)
- 🐛 oidc sign-in survives a restart and works across multiple replicas (#1601)
- 🐛 cleaner image scan logs, and the real registry error (#1486, #1628, #1629)
- 🐛 compose validate no longer flags variables a secret provider supplies (#1621)
- 🐛 updating a container through the API keeps its secondary networks and their aliases
- 🐛 recreating a container no longer reuses its old auto-assigned MAC address (#1618)
- 🐛 podman's default bridge is no longer shown as an extra network on containers (#1619)
- 🐛 a scheduled container update clears its pending row, so update all no longer fails on it (#1632)
- 🐛 image prune no longer times out after 30s when filters are set (#1630)
- 🐛 exporting an image whose name contains a slash no longer fails (#1635)
- 🐛 percentage disk warnings are marked as unusable on hosts that report no total (#1631)
- 🐛 https now starts with certificates that have no subject, like newer let's encrypt ones (#1622)
- 🐛 dashboard keeps its top containers and recent events after a container event (#1608)
- 🐛 the secret provider selector is no longer lost on save in the env text view (#1620)
- 🐛 a git stack .env value can be quoted and refer to another variable (#1018)
- 🐛 update docker-compose 5.5.1-r1, devalue 5.9.2 and nodemailer 9.1.1 for security fixes

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.50
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.49

_2026-09-24_

### Changed
- Updated Dockhand to version 1.0.49

Released: 2026-09-23

## What's new in v1.0.49

- 🐛 select-all checkbox shows a partial state, not a full tick, for a partial selection (#1605)
- 🐛 a long backup no longer crashes the app when its log stream goes quiet (#1610)
- ✨ tag containers and stacks, then filter and group the grid by tag (#781, #870)
- 🐛 removing all of a stack's environment variables no longer leaves stale entries (#1598)
- 🐛 templates with duplicate names no longer stop the templates page from rendering
- 🐛 the container toolbar no longer clips its buttons on mobile (#1586)
- 🐛 use webp or png for selfh.st icons that have no svg (#1596)
- 🐛 don't report a newer version tag that resolves to the image you already run (#1572)
- 🐛 fix vulnerability scans failing on the containerd image store (#1569, #1350)
- 🐛 show CPU and memory for containers on Windows Docker hosts (#1574)
- 🐛 don't send container died/killed notifications for a container being updated (#68)
- 🐛 stop, start, restart and remove stacks that use secret providers, e.g. stop-during-backup (#1579)
- 🐛 check for image updates on a plain-HTTP registry (#1580)
- 🐛 send you to the login page when your session expires (#1577)
- 🐛 skip hidden folders like .snapshots when scanning for stacks to adopt (#1251)
- 🐛 updating a Podman container managed by a systemd Quadlet unit now works (#1529, #1559)
- 🐛 option to skip bind mounts when scheduling backups for a whole environment (#1570)
- 🐛 git stack env vars stay visible in the editor after saving (#1112)
- ✨ search and filter containers by label (#1372)
- ✨ editor themes: select from 40 themes with live preview (#1309)
- ✨ command palette searches stacks and containers across all hosts (#670)
- ✨ clear a search field with the X button in it (#1321)
- 🐛 clearing a container's command now reverts it to the image default (#1489)
- ✨ one-shot container exec API returning stdout, stderr and exit code (#1380)
- ✨ set and change file ownership in the container file browser (#224)
- 🐛 cut backup read transactions on S3/B2 by caching the restic index between runs (#1600)
- 🐛 dashboard no longer flashes zero running containers on a remote host (#1608)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.49
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.48

_2026-09-15_

### Changed
- Updated Dockhand to version 1.0.48

Released: 2026-09-14

## What's new in v1.0.48

- ✨ bulk-delete snapshots, and optionally forget a config's snapshots when you delete it (#1556)
- ✨ option to choose which stack operations show the full log (#1558)
- ✨ show the stack icon and name in stack action popups (#1526)
- 🐛 log in to registries over TLS on remote HTTPS environments (#1557)
- 🐛 vulnerability scans and alerts show the image tag, not just its digest (#1528)
- 🐛 resolve secret provider references when restoring a stack from a backup (#1521)
- 🐛 stop password managers from offering to save stack secret env-var fields (#1517)
- 🐛 repository stats no longer fail on the backups screen (#1561)
- 🐛 dashboard image disk usage no longer counts shared layers multiple times (PR#1461, @omggga)
- ✨ add a docker attach terminal mode (#1078, PR#1377, @ivanjx)
- 🐛 stack action buttons show for stopped and freshly created stacks, regression (#1565)
- 🐛 the update dialog no longer shows an unreleased version as the target (#1566)
- 🐛 update Go 1.26.8, docker-compose 5.5.0-r5, nodemailer 9.1.0, js-yaml 4.3.2 for security fixes

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.48
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.47

_2026-09-13_

### Changed
- Updated Dockhand to version 1.0.47

Released: 2026-09-12

## What's new in v1.0.47

- ✨ live compose output during deploys, plus a per-stack deploy history tab (#506, #1292, #1540, PR#1499, @strausmann)
- 🐛 back up stacks whose folder is bind-mounted over the data volume (#1533)
- 🐛 backup restore preview now works for view-only roles (#1534)
- ✨ warn before saving a stack whose compose file location won't survive a container recreate (#1524)
- 🐛 OpenAPI spec accuracy fixes (#1531, #1530, PR#1532, @strausmann)
- 🐛 "always redeploy" git stacks now force-recreate so config changes take effect (#1523)
- 🐛 resolve secret references (op://, keepass://, ...) pasted with surrounding quotes (#1521)
- 🐛 deleting a secret provider now warns which stacks it unbinds (#1522)
- 🐛 deploy a 1:1-mounted local stack by file so its compose path label is preserved (#1514)
- 🐛 store the compose path when a stack is created via the API without one (#1515)
- 🐛 Microsoft Teams (via Workflows) accepts the new Power Automate webhook URL format (#1512)
- 🐛 container shell sessions each keep their own live terminal when you switch between them (#1516)
- 🐛 sort container uptimes under a minute correctly instead of tying them (PR#1395, @wrlee)
- 🐛 load the web manifest through a Cloudflare tunnel by sending credentials (PR#1513, @Macleykun)
- 🐛 copy the restic password over plain HTTP (#1488)
- 🐛 scope stack backup snapshots to their own environment (#1546)
- 🐛 theme defaults in General settings now save and display correctly when auth is on (#1547)
- ✨ warn when a host's kernel has cgroup memory accounting disabled (#1549)
- 🐛 self-update no longer fails at the updater step on baseline (old x86_64) images (#1500)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.47
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.46

_2026-09-03_

### Changed
- Updated Dockhand to version 1.0.46

Released: 2026-09-02

## What's new in v1.0.46

- ✨ restart a stack in depends_on order, keeping the same containers (#1480)
- ✨ allow secret-less git webhooks via the ALLOW_WEBHOOKS_WITHOUT_SECRET env var
- ✨ optional STACKS_DIR flat layout for local stacks (#514, #778, PR#1482, @xd003)
- 🐛 faster incremental backups when multiple stacks share one repository (#1494)
- 🐛 "disable build cache" no longer errors on deploy (#1479, PR#1020, @He-Is-HaZaRdOuS)
- 🐛 test connection on a saved environment without re-entering the token (#1483)
- 🐛 populate environment variables again finds the repo's .env file (#1495)
- 🐛 POST /api/stacks honors the target environment in the body (#1491)
- 🐛 large image scans no longer fail when the scanner log rotates (#1496)
- 🐛 Compose Validate no longer false-flags a valid env_file (#1497)
- 🐛 cache app icons in one request so the containers and stacks pages load faster
- 🐛 upgrade svelte to 5.56.10 (#1476, PR#1477, @ThanatosDi)
- 🐛 refresh the bundled docker-compose (5.5.0-r2)
- 🐛 stricter per-environment access and permission checks across the API
- 🐛 redact secret values from compose command output and restrict backup restore targets
- 🐛 local-path backup destinations now reject a host path that isn't a Dockhand bind mount (#1506)
- 🐛 escape $ in env values when generating a compose file from a container (#1507)
- 🐛 clearer git permission errors that match the credential type (token vs SSH key) (#1509)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.46
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.45

_2026-08-27_

### Changed
- Updated Dockhand to version 1.0.45

Released: 2026-08-27

## ⚠️This is important security upgrade with a number of API hardenings. 

## What's new in v1.0.45

- 🐛 security hardening across the API
- ✨ KeePassXC as a secret provider - pull secrets from a .kdbx via keepassxc-cli, bulk or inline refs (#1460)
- ✨ compose generated from a container now captures network config and resource limits (#1464)
- ✨ compose validate flags a service with no healthcheck and a defined-but-unused named volume
- ✨ optional Webhook column on the stacks list with a git stack's webhook id and copy-URL button (#845)
- ✨ sort by Disk I/O and Net I/O - the header cycles read/write and down/up (#1111)
- ✨ option to disable the session timeout (#1302)
- 🐛 pausing or resuming a backup schedule no longer clears the retention policy (#1462)
- 🐛 emergency script to relocate stack paths after moving DATA_DIR (#651, #904)
- 🐛 git stacks can now set a custom icon (#1473)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.45
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.44

_2026-08-26_

### Changed
- Updated Dockhand to version 1.0.44

Released: 2026-08-25

## What's new in v1.0.44

- ✨ generate a compose file from any container - save as new or append to existing stack (#489)
- ✨ MQTT notification channel - publish events to a broker (#280)
- ✨ TLS backup repositories with a private CA and optional mutual TLS (#1451)
- ✨ custom stack and container icons, plus automatic container icons (#31)
- ✨ Azure Key Vault as a secret provider (bulk pull or inline azurekv:// references)
- ✨ Proton Pass inline references accept vault and item names, not just ids (pass://vault/item/field) (#1449)
- ✨ branch selector on git stack, with per-stack branch override (#649, PR#1343, @brx19)
- ✨ click the update icon in the image column to update a container (#1435)
- ✨ Pushover notifications can target specific devices (#1411)
- ✨ keep specific images from being pruned with a dockhand.prune=false label (#1391)
- 🐛 Infisical secret references now resolve to their value instead of the raw reference (#1447)
- 🐛 the version-update dialog no longer duplicates the old tag when the running image is digest-pinned (#1437)
- 🐛 a compose stack with a restarting container now shows a Stop action instead of Start (#1438)
- 🐛 optimize 1Password API calls on deploy (#1436)
- 🐛 direct-remote staging pulls the alpine helper image instead of failing when it's missing (#1442)
- 🐛 Proton Pass secrets now resolve on headless hosts with no system keyring (#1440)
- 🐛 fix switching an Infisical provider back to a static token (#1448)
- 🐛 fix backpressure in Docker streaming responses (PR#1445, @StefanSa)
- 🐛 sort IPv6 subnets and addresses numerically instead of randomly (#1453)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.44
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.43

_2026-08-21_

### Changed
- Updated Dockhand to version 1.0.43

Released: 2026-08-20

## What's new in v1.0.43

- 🐛 registry auth survives an http to https token realm redirect behind a TLS proxy (#1428)
- 🐛 security: update Go to 1.25.13 (8 HIGH stdlib CVEs) and update docker-compose to 5.5.0
- ✨ Compose validate - a preflight linter & validator for compose files
- ✨ Bitwarden Secrets Manager as a secret provider via an operator-installed bws client (PR#1416, @StefanSa)
- ✨ Proton Pass as a secret provider via an operator-installed pass-cli client
- ✨ Infisical: Universal Auth (Machine Identity) as well as a static token (#1398, @strausmann)
- ✨ detect newer version tags for pinned images and show them as a badge with release notes (#1176)
- ✨ OpenAPI spec at /api/docs with a Scalar viewer, opt-in via FEAT_API_DOCS (#814, PR#1342, @strausmann)
- ✨ Zabbix notification channel via the history.push API (PR#1419, @snesterkov)
- 🐛 concurrent git syncs sharing an SSH credential no longer fail on a missing temp key (#1413, PR#1143, @HoroTW)
- 🐛 backup notifications show a real title and message instead of "undefined" (#1414)
- 🐛 git stacks accept a compose/env path with a leading slash (#1355)
- 🐛 container update notifications now fire properly (#1424)
- 🐛 Infisical: the project ID is optional when using a service token - it's taken from the token (#1398)
- 🐛 API: adopting a stack rejects a compose path not on Dockhand's filesystem (#1375)
- 🐛 API: validating a stack's env vars no longer drops the environment id (#1423)
- 🐛 editing a secret provider no longer wipes its stored token (#1432)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.43
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.40

_2026-08-01_

### Changed
- Updated Dockhand to version 1.0.40

Released: 2026-07-31

## What's new in v1.0.40

- 🐛 git stack stop/down/remove now resolve panel environment variables (#1313, PR#1339, @strausmann)
- 🐛 the header clock falls back to the default TZ instead of UTC when the environment has none (#1340)
- 🐛 deleting a git stack no longer clears a same-named stack's variables on other environments (#1335)
- 🐛 Pangolin public URLs now default to https, honoring the ssl label (#1331)
- 🐛 disconnected environments can be deleted without timeout (#1319, PR#1320, @Solaris-star)
- ✨ Git stack source badge shows the deployed short commit hash, and git url, branch in tooltip (PR#1325, @brx19)
- 🐛 container and stack modals are centered with consistent margins, no longer shifting with the sidebar (#1308)
- 🐛 git stack webhooks now require a configured secret
- 🐛 local-path backup repos now work on a co-located socket-proxy env, and fail loudly on a remote host (#1316)
- 🐛 restoring a stack from a backup no longer drops its database-backed secret env vars (#1329)
- 🐛 restoring a stack now recreates it as a internal stack in the stacks dir, not from a tmp path
- 🐛 local-path backups are readable when Dockhand runs with a non-root PUID
- 🐛 bump docker-compose to 5.3.1-r3 (CVE-2026-56852, GHSA-hrxh-6v49-42gf, GHSA-jpjm-c3r5-q96r)
- 🐛 self-update check works on socket-proxy setups (#1203)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.40
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.39

_2026-07-27_

### Changed
- Updated Dockhand to version 1.0.39

Released: 2026-07-26

## What's new in v1.0.39

- 🐛 regression: stacks with relative bind mounts deployment fails (#1310)
- 🐛 redeploying a stack with pull now clears the dashboard pending-update badge for containers it updated (#1311)
- 🐛 stack backups no longer fail on deeply nested files whose path exceeds 100 bytes

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.39
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.38

_2026-07-26_

### Changed
- Updated Dockhand to version 1.0.38

Released: 2026-07-25

## What's new in v1.0.38

- ✨ container/stacks backups (beta), gated with FEAT_BACKUPS_ENABLED
- ✨ view a Git stack's compose YAML and dependency graph read-only by clicking its name (PR#1294, @nenad)
- 🐛 deploy on a plain internal stack no longer 500s when the request has no body (#1271)
- 🐛 wider Activity event details modal (#1277)
- 🐛 container updates refresh image-provided env vars and labels, overrides are kept (#1226, #1256)
- 🐛 private repos with a token credential and no username now authenticate (#1273)
- 🐛 dashboard CPU history no longer spikes past 100% on busy/churny hosts (#1279)
- 🐛 failed updates (e.g. Docker Hub limits) show a 'check failed' instead of silently reporting no update (#1255)
- 🐛 git stacks reject uppercase names upfront instead of leaving an orphaned clone (#1284)
- 🐛 scan all images now covers untagged digest-pinned images instead of skipping them (#1286)
- 🐛 registry containers stuck on a moved tag are no longer misread as "local" and skipped from updates (#1288)
- 🐛 bump docker-compose 5.2.0-r0 -> 5.3.1-r1 (CVE-2026-42505)
- 🐛 bump Go 1.25.11 -> 1.25.12 (patches 4 stdlib CVEs)
- 🐛 volume prune now removes named unused volumes, keeping scanner caches (#1289)
- ✨ DNS_RESULT_ORDER=verbatim enables IPv6 fallback for outbound requests on IPv4-broken hosts (#1293)
- 🐛 OIDC/network errors now show the underlying cause instead of a bare "fetch failed" (#1293)
- 🐛 ntfy webhook with a trailing slash on the topic no longer fails with a 404 (#1300)
- 🐛 stack deploy and git sync notifications now actually fire on real deploys (#1295)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.38
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.37

_2026-07-12_

> _Maintenance (2026-07-25):_ **Fix the app being SIGKILLed instead of shut down cleanly.** The AppArmor profile granted `signal (send) set=(...)` but not `receive`. AppArmor mediates signal *delivery* as well as sending, so s6's SIGTERM never reached the app: the graceful shutdown was skipped and the container was killed after the grace period (exit 137). The rule is now `signal (send,receive),`. Measured on one identical image with only this rule varied: no signal rule -> 13.2s/exit 137; `signal (send) set=(...)` -> 12.7s/exit 137 with no cleanup logged; `signal (send,receive),` -> 6.9s/exit 0 with the full s6 shutdown sequence. Now enforced by `.github/scripts/validate-apparmor.sh` (rule 4) and by the smoke test, which fails on exit 137 under confinement. Rebuild/reinstall the app to pick up the corrected profile.

### Changed
- Updated Dockhand to version 1.0.37

Released: 2026-07-11

## What's new in v1.0.37

- ✨ Prometheus metrics at /metrics for env state and internals, gated by EXPORT_METRICS (#339)
- ✨ export scan results as SARIF 2.1.0, manual export and API for DefectDojo/Dependency-Track/GitHub (#415)
- ✨ bump bundled docker-compose to 5.2.0-r0 to clear known CVEs
- ✨ Vulnerabilities dashboard: aggregated CVE findings (#1038)
- ✨ update container images directly from the Stack view (#1073)
- ✨ stacks list shows an update indicator for stacks with image updates (#504)
- 🐛 copying an image to another registry keeps its tag instead of defaulting to latest (#1243)
- 🐛 `more-than-current image` re-scans the current image so a stale cached scan doesn't block (#1022)
- ✨ application logs now include the log level (INFO/WARN/ERROR) in the prefix (#1166)
- ✨ option to suppress the "What's New" popup (#1235)
- 🐛 ntfy notifications now forward the `email` query parameter so ntfy can send email (#1231)
- ✨ default scanner images bumped to grype v0.115.0 and trivy 0.71.2 (#1241)
- 🐛 the "Latest" update-check result now stays visible and doesn't revert (#1019)
- ✨ a stack with container label `dockhand.adopt=false` excluded from adoption (#998)
- 🐛 dashboard daemon info shows the real host hostname, not Dockhand's container id (#1265)
- ✨ file editor prompts to save/discard unsaved changes before closing (#1264)
- 🐛 `GET /api/containers/check-updates` now lists pending updates (POST still triggers a check) (#1266)
- ✨ sidebar menu customizable (order and visibility of items) (#1252)
- 🐛 activity and audit date filters respect the configured timezone instead of UTC (#1269)
- ✨ git deploy progress shows the changed files before the deploy starts (#1260)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.37
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.36

_2026-06-28_

### Changed
- Updated Dockhand to version 1.0.36

Released: 2026-06-27

## What's new in v1.0.36

- ✨ sidebar shows an amber update indicator when a newer Dockhand image is available (#1146)
- 🐛 Tag image modal too narrow for images identified only by SHA (#1205)
- 🐛 self-hosted ntfy: accept raw `tk_...` access tokens in `?auth=` (#1209)
- 🐛 dashboard: a single failed DB stats query no longer poisons the whole environment tile (#1210)
- 🐛 UI dates and times now honor the configured default timezone instead of the browser's timezone (#1183)
- 🐛 add missing `reset-mfa.sh` emergency script referenced by the manual (#1214)
- 🐛 registry browser: copy between registries no longer duplicates the host (#1220)
- ⚡ published image carries standard OCI annotations (source, url, title, description, vendor, licenses) (#1217)
- ✨ scanner: configurable network mode and DNS servers for vulnerability scans (#1219)
- ✨ template tiles now show a `Project` link that opens the upstream project page (#1211)
- ⚡ cron picker: hour shows just `HH` (was `HH:00`), minute granularity bumped from 15 to 5 (#1198)
- ✨ grid buttons: configurable size and optional semantic colors (#1072)
- 🐛 copy buttons (git deploy logs, API tokens) now work over plain HTTP (#1222)
- 🐛 Podman pod-infra containers no longer trigger update-check warnings (#1221)
- 🐛 terminal exec works even when the browser sends a cookie with stray `%` characters (#1224)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.36
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.35

_2026-06-20_

### Changed
- Updated Dockhand to version 1.0.35

Released: 2026-06-19

## What's new in v1.0.35

- ✨ image prune skips Dockhand's scanner images (grype, trivy), configurable (#625)
- 🐛 "No archive" download format selection not persisted (#1180)
- 🐛 regression: vulnerability scans on direct-TCP envs (#1195)
- 🐛 Pangolin labels — recognise the real `public-resources` / `private-resources` namespaces (#2)
- 🐛 healthcheck uses HTTPS probe when HTTPS_MODE=on (#1191)
- 🐛 shell detection improved for containers with non-standard PATH or shell locations (#1189)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.35
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.34

_2026-06-18_

### Changed
- Updated Dockhand to version 1.0.34

Released: 2026-06-17

## What's new in v1.0.34

> [!Important]  
> This release closes [GHSA-f6q3-chhc-4hxm](https://github.com/Finsys/dockhand/security/advisories/GHSA-f6q3-chhc-4hxm)



- ✨ raw file download — no tar wrapping (#1180)
- 🐛 update modal stuck after closing mid-pull (#1094)
- 🐛 vulnerability scans on Podman hosts (direct TCP and Hawser) (#1076)
- 🐛 crash-looping containers now appear in the logs page list (#227)
- ✨ filter containers by "Update available" (#1063)
- ✨ show hostname / IP of the selected environment in the top header (#962)
- ✨ internal auth and validation hardening and dependency bumps
- ✨ Traefik and Pangolin integration — surface proxy URLs on container and stack panels (#2)
- ✨ release-notes link next to images with updates available (#538)
- ✨ lifecycle action buttons in the container details modal (#461)
- ✨ template library — browse and deploy compose templates from configurable sources (#48)
- 🐛 file browser fails on containers with ls in /usr/sbin (#1185)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.34
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.33

_2026-06-16_

### Changed
- Updated Dockhand to version 1.0.33

Released: 2026-06-15

## What's new in v1.0.33

- ✨ in-place container property updates without restart — restart policy, CPU/memory limits (#1153)
- ✨ clickable stack badge in container and volume inspect modals (#1121)
- ✨ clickable stack badge in volumes list row (#1122)
- ✨ volumes list shows driver_opts type (NFS, CIFS, etc.) with sort and filter (#1123)
- ✨ Bark iOS notifications (#1095, PR#1097, @undirectlookable)
- ✨ Signal notifications via signal-cli-rest-api (#1099)
- ✨ Apprise passthrough — forward to a self-hosted caronc/apprise-api server (#1099)
- 🐛 env editor flagged Docker/Compose built-ins as MISSING (#141)
- 🐛 YAML editor indentation was inconsistent when pressing Enter (#1156)
- ✨ `dockhand.update=false`, `dockhand.hidden=true` and `localhost/*` images skip registry polling (#1083)
- 🐛 registry authentication for image pulls (#1105)
- ✨ native HTTPS listener, off by default (#1102)
- 🐛 environments stuck "Failed" after VPN/Tailscale tunnel drops until agent restart (#1160)
- 🐛 health_status events flooding container_events table (#1165)
- 🐛 git stack sync removes files deleted from the repo (hash-verified) (#966, #1162)
- ✨ upload TLS/mTLS certificate files in environment editor (#125)
- ✨ syntax highlighting for shell, Dockerfile, TOML, INI/conf and .env files in the file browser viewer (#1055)
- ✨ Animated icons now configurable (#1169)
- 🐛 stack deploys ignored the env's configured socket path (#1172)
- 🐛 environment names with characters that break path resolution (e.g. `*`) are now rejected (#1179)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.33
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---



## 1.0.32

_2026-06-07_

> _Maintenance (2026-06-10):_ hassio-addons base 20.2.0 compatibility — migrated the Traefik helper scripts from the deprecated bashio::addon.* functions to bashio::app.*.

### Changed
- Updated Dockhand to version 1.0.32

Released: 2026-06-06

## What's new in v1.0.32

- ✨ container details tweaks: process count, label filter, copy all labels (#812)
- ✨ log improvements (#1130)
- 🐛 cleared Resources fields not persisted on container edit (#1119)
- 🐛 long container names overflowed in activity event details dialog (#1129)
- 🐛 git stack recreate and start operations ignored Dockhand-stored env vars (#1132)
- 🐛 dashboard stopped count reset to 0 after refresh for gracefully stopped containers (#1133)
- 🐛 auto-update preserves runtime `-e` env and `-l` label overrides (#1135)
- 🐛 git stack volume binds resolved to wrong host path when compose was in a subdirectory (#1139)
- 🐛 git stacks: subdir compose files now find their adjacent env files (#1136)
- ✨ env editor doesn't flag Docker/Compose built-in variables as unused (#141)
- ✨ container network mode: share another container's network namespace (#161)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.32
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.31

_2026-05-31_

### Changed
- Updated Dockhand to version 1.0.31

Released: 2026-05-30

## What's new in v1.0.31

- 🐛 502 Bad Gateway behind nginx-based reverse proxies — SvelteKit 2.51+ bloated the Link response header, pinned to 2.50.0 (#1114)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.31
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.29

_2026-05-19_
### Changed
- Updated Dockhand to version 1.0.29

Released: 2026-05-17

## What's new in v1.0.29

- ✨ optionally display internal (exposed) container ports alongside published ports (#193)
- ✨ show app version in sidebar with build info tooltip (#209)
- ✨ central label management — rename or delete labels across all environments (#661)
- ✨ find next available host port when creating or editing containers (#116)
- ✨ theme-aware scrollbar styling — scrollbars adapt to dark/light mode and color palettes (#462)
- 🐛 update buttons (single, selected, and all) now respect the "confirm dangerous actions" setting (#638, #751)
- ✨ custom URL labels - dockhand.url or dockhand.port.{port}.url to add links alongside container ports (#266)
- ✨ generate and copy token for Hawser Standard mode with run command hint (#337)
- 🐛 environment stack directory not cleaned up when environment is deleted (#1023)
- ✨ toggle to hide timestamps and container name prefix in log viewer (#124)
- 🐛 Podman containers health status not showing (#737)
- 🐛 containers with exit code 0 (init/migration) no longer cause stack "partial" status (#1026)
- 🐛 stats stream 400 on reconnect by skipping overlapping fetches (#1044)
- 🐛 env var validation false positive for values containing $ followed by text (#1048)
- 🐛 git-repos directory not cleaned up when environment is deleted (#1049)
- 🐛 webhook secret auto-generated when left empty despite hint saying otherwise (#1050)
- ✨ scan reports — combined or individual Grype/Trivy (#1056)

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.29
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.24

_2026-04-04_
### Changed
- Updated Dockhand to version 1.0.24

Released: 2026-04-03

## What's new in v1.0.24

- 🐛 browsing HTTP registries fails with SSL error (#868)
- 🐛 git stack deploy options (build, re-pull, force redeploy) not persisted in edit dialog

## Docker image

```bash
docker pull fnsys/dockhand:v1.0.24
```

Also available as `fnsys/dockhand:latest`

[View on Docker Hub](https://hub.docker.com/r/fnsys/dockhand)

---


## 1.0.21

_2026-03-14_
### Changed
- Updated Dockhand to version 1.0.21

Release date: 2026-03-13

Changes:
{
  "type": "feature",
  "text": "option to truncate port list (#702)"
}
{
  "type": "feature",
  "text": "log viewer supports ANSII 256 colors (#743)"
}
{
  "type": "fix",

---


## 1.0.20

_2026-03-07_
### Changed
- Updated Dockhand to version 1.0.20

Release date: 2026-03-02

Changes:
{
  "type": "fix",
  "text": "regression on Synology DSM"
}
{
  "type": "fix",
  "text": "Fix ARM64 regression: Go collector crashing on Raspberry Pi and other ARM devices"
}
{
  "type": "fix",

---


## 1.0.18

_2026-02-19_
### Changed
- Updated Dockhand to version 1.0.18

Release date: 2026-02-16

Changes:
{
  "type": "feature",
  "text": "Dockhand self-update from the UI"
}
{
  "type": "feature",
  "text": "Show freed disk space after image removal and pruning"
}
{
  "type": "feature",

---


All notable changes to this project will be documented in this file.

## 1.0.17

_2026-02-14_
### Changed
- Updated Dockhand to version 1.0.17

### Upstream Changes (1.0.11 - 1.0.17)

#### 1.0.17
- Fix scanner failure on rootless Docker
- Increase Hawser compose operation timeout
- Fix regression in stack container updates

#### 1.0.16
- Support Docker Compose override files when deploying stacks
- Fix Hawser stack deploy failing when compose file not present on remote host
- Fix .env variables not applied on save & redeploy
- Fix single Hawser node failure cascading offline state to all environments

#### 1.0.15
- Pull before update option for container auto-update
- Usage filter on images page by usage status
- Show repository name for untagged images
- Fix memory leaks in SSE event streams
- Fix vulnerability scans hanging indefinitely
- Fix static IP not preserved during container auto-update
- Many additional bug fixes

#### 1.0.14
- Fix environment variables in .env not interpolated during remote deployment
- Fix time format 12/24 setting not respected in header clock

#### 1.0.13
- Add DISABLE_LOCAL_LOGIN env var for SSO/LDAP configurations
- GPU device configuration in container create/edit/inspect
- Scheduled image pruning per environment
- Git stack env populate button
- Fix vulnerability scanning failing with rootless Docker

#### 1.0.12
- Add SKIP_DF_COLLECTION env var for NAS devices
- Fix terminal/shell connections to TLS environments
- Skip auto-update for SHA-pinned images

#### 1.0.11
- Encryption at rest for sensitive credentials (AES-256-GCM)
- Fix registry browsing for registries with organization paths

---

## 1.0.10

_2026-01-20_
### Added
- Initial release of Dockhand Home Assistant Add-on
- Docker container management (start, stop, restart, remove)
- Real-time log streaming with ANSI color support
- Terminal access to containers
- Docker Compose stack management
- Git repository integration for stacks
- Image management and vulnerability scanning
- Multi-environment support
- Home Assistant ingress integration
- AppArmor security profile
- Persistent data storage in `/data/dockhand`

### Known Limitations
- No container label filtering (cannot hide Home Assistant system containers)
- No CSP configuration options (not needed - Dockhand doesn't set restrictive headers)
- Limited to amd64 and arm64 architectures
