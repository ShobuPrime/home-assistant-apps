# Changelog

## 2.45.6.1

_2026-12-31_

- **Fewer writes to the device's storage.** The health check used an address Portainer has deprecated, and Portainer logged a warning each time, twice a minute.

Same Portainer as 2.45.6.

## 2.45.6

_2026-12-17_

## Known Issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot
- kubectl port-forward fails with Portainer kubeconfig in some configurations

### Known issues with Podman

- Podman 5 and 6 are supported in rootful mode only
- Auto onboarding a Podman environment defaults to "Standard" and not "Podman"
- It’s not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)

## Changes

### Improved features

#### Security

- Restricted network prune to administrators
- Fixed LDAP and OAuth logins so an external username can only sign in as the Portainer user with exactly that name 
- Fixed the five-minute lockdown of an uninitialised Portainer instance so it also applies to all API requests 
- Added access control enforcement on container commit, so users can only commit containers they can access 
- Updated Go dependencies across all Go modules 
    - Go toolchain to 1.26.12 (CVE-2026-97044, CVE-2026-97047, CVE-2026-97048, CVE-2026-97049, CVE-2026-97053)
    - golang.org/x/net to 0.64.0 (CVE-2026-97044, CVE-2026-97047)
    - golang.org/x/crypto to 0.60.0 (GO-2026-5932)
    - github.com/go-openapi/swag/yamlutils to 0.27.1 (CVE-2026-85280)

#### Bug Fixes

- Fixed Edge environments that had never connected showing as associated, with the Edge information panel and Disassociate button 
- Fixed `--edge-trust-on-first-connect` not trusting Edge environments that were already waiting for approval 
- Fixed every Swarm stack redeploy waiting 30 seconds when the stack had a finished one-shot service, such as `restart_policy: none`, `replicated-job` or `global-job` (affects 2.44.0 and later) 
- Fixed finished global one-shot services and global jobs showing as Running in Swarm stacks, which also reported failed deploys as successful 
- Fixed logout sending internal users, including the initial administrator, to the OAuth provider’s logout URL 
- Fixed the Docker proxy on local environments holding back streamed responses, such as `/docker/events`, until about 4 KB had built up 
- Fixed volume browser uploads over an existing file keeping the end of the old file when the new one was shorter 
- Fixed renaming a team to another team’s name, in any letter case. A team can still be renamed to a different case of its own name 
- Fixed the GitOps Workflows and Sources pages showing an empty status bar as a stray separator when there are no workflows or sources 
- Fixed Helm application pages failing to load when Portainer uses a custom TLS certificate

## Deprecated and removed features

None

---


## 2.45.5

_2026-12-10_

## Known Issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot
- kubectl port-forward fails with Portainer kubeconfig in some configurations

### Known issues with Podman

- Podman 5 and 6 are supported in rootful mode only
- Auto onboarding a Podman environment defaults to "Standard" and not "Podman"
- It’s not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)

## Changes

### Breaking changes

- **Custom templates now follow their access control, including for the user who created them.** In CE and BE, a non-administrator who created a custom template no longer sees it in the templates list, and can no longer re-fetch it from Git, once its access control is set to administrators only, or restricted to other users or teams. Templates that are public, or shared with the user or one of their teams, work as before. Administrators still see every custom template. In BE, so do Edge administrators, and users whose role lets them update environment settings, such as Environment administrators, now see every template in the templates list too. To give a creator access again, an administrator adds the creator, or one of their teams, to the template's access control 
- **Consoles and shells can fail to open behind an HTTPS reverse proxy that rewrites the `Host` header.** In CE and BE, if users reach Portainer over HTTPS through a reverse proxy that passes Portainer its own address as the `Host` header (for example nginx `proxy_pass` without `proxy_set_header Host $host`), console, attach and kubectl shell sessions no longer open in Chrome, Edge and other Chromium-based browsers, and Portainer logs `CSRF check failed: cookie-authenticated WebSocket upgrade`. Proxies that strip the `Origin` header break these sessions too, even with `CSRF_ALLOW_NO_ORIGIN`. Set `TRUSTED_ORIGINS` to the address users browse to, such as `https://portainer.example.com`, or forward the original `Host` header. Setups that already set `TRUSTED_ORIGINS` are not affected 
- **Edge IDs can no longer contain path operators such as slashes.** In CE and BE, an Edge agent whose Edge ID contains path operators is refused when it first connects, so no environment is created or associated for it; change the agent's `EDGE_ID` and redeploy it. Devices that were already associated before the upgrade keep connecting and deploying Edge stacks. In BE, per-device configs matched by Edge ID are no longer applied to those devices, while configs matched by Edge group still are; to restore them, re-add the device as a new environment with an Edge ID that has no path operators. Devices using the Edge ID that Portainer generates are not affected 

### Improved features

#### Security

- Added enforcement of the deploying user's permissions on Kubernetes stack deployments to Agent and Edge Agent environments
- Added enforcement of origin checks on cookie-authenticated WebSocket connections. Console, exec, attach and shell WebSocket upgrades that use the session cookie must now carry an `Origin` that is the Portainer origin or a trusted origin (`TRUSTED_ORIGINS`), and get 403 otherwise. Connections authenticated with an API key are unchanged 
- Stopped forwarding the Portainer session cookie to the agent on console, exec, attach and shell connections to Agent and Edge Agent environments 
- Added access control enforcement on container recreate 
- Added enforcement of target environment access on stack migration. `POST /api/stacks/{id}/migrate` now returns 403 unless the user can access the target environment and manage stacks on it, and the legacy `endpointId` query parameter is ignored. In BE, `GET /api/stacks/{id}/images_status` now also checks environment and stack access 
- Added access control enforcement to custom template Git re-fetch 
- Stopped returning Edge credentials to users who are not administrators (in BE, administrators or Edge administrators). `GET /endpoints` and `GET /endpoints/{id}` now return an empty `EdgeKey` and `EdgeID` as `[REDACTED]` to them, and ignore sorting by `EdgeID`. In BE, `PUT /endpoints/{id}` and `PUT /endpoints/{id}/settings` responses are masked the same way and no longer include Azure credentials 
- Hid stack webhook IDs from users who cannot update the stack. `GET /api/stacks`, and in BE also `GET /api/stacks/{id}`, now return an empty webhook to these users 
- Restricted the workflows listed for a GitOps source to those the user can access. `GET /api/gitops/sources/{id}/workflows` now drops stacks on environments, Docker resources or Kubernetes namespaces the user cannot access, and in BE shows edge stack workflows only to administrators and edge administrators 
- Replaced raw Git errors with short messages (authentication failed, access denied, repository not found, untrusted TLS certificate or repository unreachable) in GitOps file preview and connection test, Git stack deployments and other Git lookups. The original error is logged 
- Git Helm stacks, the Git Helm dry run and Helm Edge stacks now reject `file://` chart dependencies outside the Git repository. See Breaking Changes
- Tightened the UI's Content Security Policy: scripts, stylesheets, fonts and connections now load only from Portainer itself, frames and plugins are blocked, and images can still load from any HTTP or HTTPS host. In CE, Get a license opens portainer.io in a new tab instead of an embedded form. `--no-csp` still turns the policy off 
- Hardened Edge ID validation on Edge agent connections. On upgraded installs, we recommend enabling *Enforce use of Portainer generated Edge ID* (Settings → Edge Compute), then deleting and recreating any Edge environment that has not yet completed its first connection. 
- Added access control enforcement on the container GPU settings route 
- Restricted Podman's own API to administrators, so environment security settings now apply on Podman environments 
- Docker Compose stacks that declare a `provider` service are now rejected 
- Restricted the post-login redirect to Portainer pages. Browser sessions can no longer open workload proxy, exec, attach, port-forward or WebSocket streams through Portainer's environment proxy 
- Restricted the agent's own websocket routes through the Docker proxy to administrators 
- Added enforcement of environment access when listing the registries bound to a Kubernetes environment's `default` namespace 
- Changed the agent to verify a caller's signature before trusting its public key. Portainer and the agent now log a warning at startup when `AGENT_SECRET` is not set 
- Restricted changing a Public resource control to a non-public one to administrators 
- Closing an Edge tunnel now revokes its credentials 
- Edge IDs that contain path operators are now rejected. See Breaking Changes 
- Changed the Kubernetes agent to act as its own service account only for requests Portainer signs as administrator, internal or kubectl shell work (and node shell work in BE), and to refuse requests with neither a signed reason nor a user token. Shell requests can only exec into Portainer's own shell pods. This needs both Portainer and the agent on 2.45.5, and Portainer logs a warning for each older agent 
- Changed session and kubeconfig tokens to be signed with HMAC-SHA384 instead of HMAC-SHA256. Kubeconfig files issued before the upgrade keep working, and a `KubeSecretKey` set through `PUT /settings` must now be at least 48 bytes 
- Changed the self-signed TLS certificates that Portainer and the agent generate to use ECDSA P-384 keys, replacing P-256 on the server and RSA-2048 on the agent. Existing server certificates are kept, while non-Edge agents generate a new one at every start 
- Updated kubectl in the kubectl shell image to v1.37.3, fixing CVE-2026-56857 (Critical), CVE-2026-56866, CVE-2026-78659, CVE-2026-78660, CVE-2026-78667, CVE-2026-78669, CVE-2026-94439, CVE-2026-94440, CVE-2026-97031 and CVE-2026-97032 (High). Upgraded installs get it once the kubectl shell image is set to `portainer/kubectl-shell:2.45.5` 
- Updated Helm in the kubectl shell image to v4.3.3, taking its Go toolchain to 1.27.4 and `golang.org/x/net` to 0.62.0, fixing CVE-2026-78661 (High), CVE-2026-97045, CVE-2026-97054 and CVE-2026-111943 (Medium)
- Rebuilt the kubectl shell image on Alpine 3.25 with OpenSSL 3.5.10, fixing CVE-2026-107493, CVE-2026-107494, CVE-2026-107496, CVE-2026-121482, CVE-2026-124709, CVE-2026-84786, CVE-2026-88823, CVE-2026-95691, CVE-2026-95692 (High), CVE-2026-120666, CVE-2026-84785 and CVE-2026-88822 (Medium) 
- Updated `github.com/containerd/containerd/v2` to 2.2.10, fixing CVE-2026-95837, CVE-2026-95839 (High), CVE-2026-53493, CVE-2026-53495 and CVE-2026-95838 (Medium) 
- Updated `golang.org/x/net` to 0.62.0, fixing CVE-2026-78661 (High) and CVE-2026-97045 (Medium) 
- Updated `github.com/klauspost/compress` to 1.20.2, fixing CVE-2026-116591 (High) 
- Updated `github.com/containerd/containerd` to 1.7.36, fixing CVE-2026-53493, CVE-2026-53495 and CVE-2026-95838 (Medium) 
- Updated `github.com/moby/sys/user` to 0.4.1, fixing CVE-2026-61801 (Medium) 
- Updated `go.opentelemetry.io/otel` to 1.47.0, fixing CVE-2026-128085, CVE-2026-128086 (Medium) and CVE-2026-81870 (Low) 
- Updated Go to 1.26.11, fixing CVE-2026-97054 (Medium) 

#### Features

- Improved Kubernetes UI response times, mainly for Edge environments on high-latency links. Edge requests no longer check the tunnel before every call and reuse more idle connections, namespace and application lists fetch their resources in parallel, and one user's token fetch no longer holds up users whose token is cached 
- Added a note under Pending environments on an Edge stack's Environments tab saying it is waiting for the agent, with the agent's last check-in and whether the environment is down. Long errors in that table now show two lines with Show more 

#### Bug Fixes

- Fixed the Environment Groups list showing every group as "Empty" even when environments were assigned to it. The list now shows each group's platform and environment count
- Fixed Swarm stack updates being marked as failed (e.g. `deployment failed: task: non-zero exit (137)`) when a service had an older failed task in its history, even though Swarm had applied the update (affects 2.44.0 and later) 
- Fixed creating a Kubernetes namespace with a registry selected sometimes leaving the namespace without the registry while reporting success. Granting a registry now waits up to 10 seconds for the namespace's `default` service account, and the namespace form shows an error if a registry or ingress controller update fails 
- Fixed the Portainer server crashing when several custom template git fetches ran at the same time 
- Fixed Swarm stacks pulling images without registry credentials (tasks failing with `No such image`) when the registry URL saved in Portainer included a project path, such as harbor.example.com/team-a 
- Fixed UI controls sharing the same id. On pages with two tables, such as Team details, clicking one table's "Items per page" label no longer changes the other table, and external stacks on the Stacks list each get their own id instead of `external-stack_NaN` 
- Removed a dead `html5shim.googlecode.com` script reference from the Portainer web page, which could make Chrome flag Portainer instances as dangerous 
- Fixed the Kubernetes applications list showing a Deployment once per ReplicaSet when pods from an earlier rollout were still in the cluster. Each Deployment is now listed once, built from its current pods 
- Fixed Kubernetes Edge stacks whose image can't be pulled reporting only `failed to wait for status: context deadline exceeded`. The error now adds why containers are still waiting, such as `ImagePullBackOff` with the image, listing up to three distinct reasons 
- Fixed custom templates created or updated through the API without `Variables` showing a blank page when opened to deploy or edit them. Portainer now treats missing template variables as an empty list 
- Fixed the GitOps source fetch interval accepting day units such as `7d`, which the server then rejected on save. The field, and in BE the Edge stack Helm timeout, now accepts units up to hours only, for example `168h` 
- Fixed Edge Stack errors showing raw Docker log frame bytes instead of readable container logs 
- Fixed field labels in repeatable form rows rendering taller than the input beside them 

## Deprecated and removed features

None

---


## 2.45.4.1

_2026-11-20_

- **`hide_hassio_containers` hides all of Home Assistant's containers again.** It matched a fixed list of container types, and Home Assistant has added one since, so many of its containers were shown. It now matches the mark Home Assistant itself puts on every container it starts, which a new type cannot slip past.
- A container labelled `io.github.shobuprime.app-managed=true` is hidden as well. An app that starts containers of its own can mark them this way.
- The option's text and DOCS say what it is: Portainer's own "Hidden containers" list. It hides, it does not lock; switching it off leaves Portainer's stored list in place.
- README: the first visit asks for Portainer's setup token, which is printed in the app's log.
- **With `traefik_enable` on, Portainer starts again.** The shared route helper stopped on a variable that was not set, and since bashio runs scripts strictly, that stopped the app. With `ssl` on as well, the route now uses HTTPS on 9443, as it was meant to; the setting never reached the helper.

Same Portainer as 2.45.4. The new list applies at the next start; nothing to do by hand.

## 2.45.4

_2026-11-19_

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

### Breaking changes

- **`curl` removed from the kubectl shell image.** `curl` and its libraries were removed from the kubectl shell image to cut the OS-package vulnerabilities they brought in. Upgraded installs keep their existing kubectl shell image until it is updated with `--kubectl-shell-image` (or `KUBECTL_SHELL_IMAGE`) or through `PUT /api/settings`; new installs get the new image. Anyone who runs commands or scripts in the kubectl shell that call `curl` now gets `curl: not found`. Use `wget` instead, which is still included through busybox, or point `--kubectl-shell-image` at your own image if you need `curl`
- **Stacks can only use networks the user has access to.** Non-administrators could previously attach containers and stacks to Docker networks they had no access to, which bypassed network access control. Now, a non-administrator's Compose or Swarm stack that uses such a network (as `external`, through `network_mode`, or as a build `network`) fails on start, update, Git redeploy and auto-update. A container create that names the network fails with "forbidden to join this network". This mostly affects stacks that use a shared network created by an administrator or outside Portainer. Grant the users or teams access to the network through its access control, or have an administrator deploy the stack
- **In-app updates pull a specific version.** In-app updates on Docker standalone and Swarm used to pull the `latest` tag, which on Kubernetes could report success without changing anything. They now pull the exact Portainer version tag, for example `portainer/portainer-ee:2.45.4`. Installs that pull images through a private registry mirror or proxy need that version tag mirrored, or the update fails. `POST /api/system/update` now returns 500 when no newer version is available or the release feed can't be reached
- **GitOps source connection tests need write access.** A user with only read access to a GitOps source could run its connection test against a different repository URL, which sent the source's stored credentials there. In CE and BE, `POST /gitops/sources/{id}/test` now requires write access to the source to change any field other than name or interval, and read-only users get a 403 if they try. Give users who need to test with different settings write access to the source
- **Kubernetes permissions follow each user's role (since 2.45.0).** Portainer used to carry out some Kubernetes actions with the agent's cluster-wide permissions, so a user's role wasn't always enforced. It now uses each user's own ServiceAccount, limited to the namespaces their role covers.
    - **Who is affected:** users other than administrators and environment administrators.
    - **What fails:** these actions now fail with a Kubernetes "forbidden" error if they include cluster-scoped resources, custom resources that Portainer's roles don't grant (for example a cert-manager `Certificate`), or resources in namespaces the user can't access:
        - manifest stack deploys, updates and removals;
        - Git and webhook redeploys;
        - application rolling restarts;
        - Helm charts deployed from Git.
    - **Stacks created before the upgrade** are affected when they're updated or redeployed.
    - **Access outside their namespaces:** Operators, Helpdesk, Read-only and Standard users also lose access they previously had outside their namespaces, including to system namespaces.
    - **Read-only and Helpdesk users can no longer view secret values** in the UI or the API, or read secrets with kubectl or a kubeconfig. Helm release values, manifests and notes are hidden from them, and the helm CLI no longer works to list releases.
    - **What to do:** for deployments that fail with “forbidden”, have an administrator deploy those resources, or grant the extra permissions in the cluster. For Read-only and Helpdesk users who need to read secrets, give them a role that allows it in that namespace, such as Standard user or Operator. See [Kubernetes roles and bindings](https://docs.portainer.io/advanced/kubernetes-roles-and-bindings) for the current roles and how to extend them.
   
### Improved features

#### Security

- Fixed `GET /stacks` returning stacks from environments the user cannot access. Non-admin users could list Public stacks, including their stored environment variables and Git configuration, on any environment; the list is now filtered by environment access as well as stack access control
- Fixed non-administrators being able to mount the Docker socket through the Compose `use_api_socket` option. The stack validator now rejects it when bind mounts are disabled for regular users
- Fixed the Compose stack validator skipping services that use `profiles:` and not checking `include:`. Non-administrator stack restrictions now apply to every service whatever its profile and `include` is rejected when bind mounts are disabled for regular users; in BE, the SSRF policy checks on build-context and image-registry URLs, including for Edge stacks, also cover profiled services
- Fixed stack updates authorizing against a caller-chosen environment. `PUT /stacks/{id}`, `POST /stacks/{id}/git` and `PUT /stacks/{id}/git/redeploy` now return 403 when `endpointId` differs from the environment the stack already belongs to, so users can no longer update, re-source or redeploy stacks on environments they cannot access
- Fixed Git stack redeploy disclosing another environment’s stored stack environment variables. `PUT /stacks/{id}/git/redeploy` now rejects an `endpointId` that differs from the environment the stack already belongs to, so a user can no longer redeploy a stack they cannot access and read its stored `Env` values in the response  
- Restricted joining Docker networks to users with access to them. Non-administrators can no longer attach to a network they cannot access through container create (`HostConfig.NetworkMode`, `NetworkingConfig.EndpointsConfig`), service create and update, image build (`networkmode`), or Compose and Swarm stack create, update, start, migrate, Git redeploy and auto-update (external networks, stack networks whose name matches an existing network, `network_mode` and build `network`)
- Fixed Docker network connect and disconnect checking only the network in the URL. Non-administrators now also need access to the container named in the request body, so they can no longer connect or disconnect containers they cannot access
- Fixed Docker network authorization ignoring `EndpointSettings.NetworkID`. Container create and network connect now also check the network named by `NetworkID`, so non-administrators can no longer use it to join a network they cannot access 
- Fixed Docker proxy access checks using the wrong resource ID when the URL has extra path segments. Container, network (including connect and disconnect) and volume requests with a slash in the ID, and config and secret updates, are now authorized against the full ID instead of being skipped or checked against the last path segment
- Fixed the `/websocket/attach` and `/websocket/exec` endpoints bypassing container access control. Non-administrators can now attach to or exec into only the containers they can access, and are refused with a 403 otherwise
- Fixed `PUT /endpoints/{id}/forceupdateservice` skipping the service's resource control. Non-administrators can now force-update only the Swarm services they can access, and get a 404 for both inaccessible and missing services
- Fixed stack start and stop acting on a different environment from the one authorized. `POST /stacks/{id}/start` and `POST /stacks/{id}/stop` now return 403 when `endpointId` is not the stack's own environment, except for administrators (in BE, also edge administrators) acting on orphaned stacks, so users can no longer stop or overwrite same-named stacks elsewhere
- Fixed a flaw letting a user with only read access to a GitOps source point its connection test at an attacker-controlled repository URL, sending the source's stored git credentials there. Testing a source now requires write access to send any field other than name and interval
- Restricted GitOps workflows to environments and namespaces the user can access. `GET /gitops/workflows`, `/gitops/workflows/summary`, `/gitops/workflows/{id}` and source workflow counts no longer show workflows on inaccessible environments (including through the `default` namespace fallback) and Kubernetes workflows require access to every namespace they deploy into; in BE, edge administrators detaching or destroying a workflow on a non-Edge environment also need access to that environment, permission to delete stacks there and access to the stack or its namespace
- Prevented deleting or demoting the last administrator. Delete and update now return 409, in BE OAuth and LDAP role sync keeps the administrator role, and concurrent user changes can no longer be lost
- Stopped registry responses returning the stored access token Portainer holds for ECR. Every registry list, inspect, create and update response and the environment registries list now clear it, including for administrators, and non-administrators no longer receive `AccessTokenExpiry` either

#### Bug Fixes

- Fixed stack webhooks silently doing nothing for inactive (stopped) Git stacks since 2.44.0. Invoking a webhook now redeploys the stack even when it is stopped, while scheduled automatic updates still skip inactive stacks
- Fixed Helm chart installs by a standard user failing when the release namespace already existed, because Helm's automatic namespace creation tried to patch it despite the user lacking permission. Namespace creation is now skipped whenever the namespace already exists
- Fixed the Atomic option being ignored on a Helm chart's first install. A failed first install with Atomic set is now rolled back and removed instead of being left in a failed state, and its default timeout is raised from 15 to 30 minutes as for upgrades [BE-13621]
- Team leaders can no longer remove themselves from, or change their own role in, a team they lead. `DELETE` and `PUT /team_memberships/{id}` return 403 for a non-admin's own membership, and their own row hides the Remove button
- Fixed the Users list never loading for team leaders, caused by a call to the admin-only settings endpoint
- The Users page's New User form, row selection and bulk delete are now shown to administrators only, not to team leaders who can't use them
- Fixed the git auto-update toggle on a Workflow or stack edit page showing enabled just because a poll interval was set, even with no webhook configured. Fixed the displayed webhook URL always using the regular stack endpoint, including for Edge Stacks, which need the Edge Stack webhook URL instead
- Fixed the container console shrinking to a single line. The attach and exec consoles now fill the available window height, with a minimum height so the terminal always stays usable
- Fixed deleting a network from the Docker network details screen showing an error toast alongside the success toast. Portainer no longer refetches the deleted network and only refreshes the network list
- Fixed the success toast appearing twice when removing environments from the environments list or hiding Edge devices from the waiting room 

## Deprecated and removed features

None

---


## 2.45.3

_2026-10-22_

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

### Breaking changes

- Portainer no longer trusts TLS certificates issued by eMudhra (emSign), following the compromise of eight eMudhra intermediate CAs (CVE-2026-111943). Connections to services that present an affected certificate, including OAuth/OIDC and LDAPS providers, registries and Git hosts, will fail after the upgrade. If your single sign-on or LDAP provider is affected, only the initial admin will be able to sign in. Check your services before upgrading. [See this FAQ for details.](https://hubs.li/Q04B-qY30)

### Security improvements

- Rejected Compose and Swarm stacks using `volumes_from` when non-administrators create, update, start or redeploy them with `Hide bind mounts for non-administrators` enabled, which let them inherit another container's host bind mounts
- Updated the Go toolchain to 1.26.10, fixing CVE-2026-56857 and CVE-2026-78663 (both Critical), along with CVE-2026-111943, CVE-2026-97032, CVE-2026-97031, CVE-2026-94440, CVE-2026-94439, CVE-2026-78669, CVE-2026-78667, CVE-2026-78660, CVE-2026-78659, CVE-2026-56866, CVE-2026-94448 and CVE-2026-97030
- Removed the eMudhra emSign root certificates from the CA bundle in Linux images, and rejected certificate chains that contain the compromised eMudhra intermediates (CVE-2026-111943). [See this FAQ for details.](https://hubs.li/Q04B-qY30)
- Updated [golang.org/x/net](http://golang.org/x/net) to 0.60.0, fixing CVE-2026-78663 (Critical), CVE-2026-97032, CVE-2026-78669, CVE-2026-78660 and CVE-2026-78659 (all High)
- Updated helm in the kubectl shell image to v4.3.1, taking its Go toolchain to 1.27.2 and oras.land/oras-go/v2 to 2.6.2, fixing CVE-2026-39821 (Critical) and CVE-2026-50163 (High)
- Restricted kubeconfig tokens to the /api/endpoints/{id}/kubernetes proxy, so they are rejected with a 403 on every other API route, including admin-only routes and the Docker proxy. Kubeconfigs downloaded after upgrading carry a separate token per environment, limited to that environment 

### Bug fixes

- Fixed starting a container with an empty request body failing with a 400 error on Docker standalone and Swarm agent environments 
- Fixed GitOps sources starting a new poll while the previous one was still running, which could pile up overlapping redeploys on slow repositories. A poll that is still running now causes the next scheduled poll to be skipped
- Fixed GitOps workflows showing the Git reference and file path status as unknown after a stack was manually redeployed from Git. A manual redeploy now records these statuses for the stack's workflow artifact
- Fixed the YAML tab on the Kubernetes node details page going blank after switching tabs or refocusing the browser, and restored the missing gap between the tab content and the Applications table
- Fixed DockerHub pull rate limits and agent version detection failing on Docker engines newer than API 1.47, and, in BE, non-admin users with environment access getting 403 errors on `/agent/docker` and `/agent/host` routes, which left Swarm node selectors empty
- Fixed the search box on the Authentication logs page not filtering events by username

## Deprecated and removed features

None.

---


## 2.45.2.1

_2026-10-22_

- The image requires Alpine's fixed CA bundle (`ca-certificates` 20261020-r0), which drops the emSign roots behind the compromised eMudhra intermediates (CVE-2026-111943).

These fixes first shipped as maintenance notes under 2.45.2, which needed a manual rebuild. This version number makes Home Assistant offer them as an update.

## 2.45.2

_2026-10-08_

> _Maintenance (2026-10-22):_ The image now requires `ca-certificates-bundle>=20261020-r0` and `ca-certificates>=20261020-r0`, Alpine's bundle without the root behind the compromised eMudhra intermediates (CVE-2026-111943). This also forces a stale build cache to reinstall packages on the next rebuild. Rebuild the app to apply.

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

#### Security

- Fixed a bypass of the "Hide bind mounts for non-administrators" setting. When it is enabled, Compose files deployed by non-administrators can no longer reference host files outside the stack directory (for example in configs, secrets or env_file), and include is disabled for them. 
- Fixed a denied, failed or dry-run Kubernetes namespace deletion still removing Portainer's namespace access policies, stack records and registry bindings. These records are now removed only after Kubernetes accepts the deletion
- Fixed in-cluster HTTPS connections to the Kubernetes API server skipping TLS certificate verification during stack deploy and removal, on both the server and the agent 

#### Features

- Added a Node group column to the Kubernetes cluster node list for clusters using EKS, GKE, AKS, Karpenter or kops node pools, plus optional Instance type, Labels and Taints columns that can be turned on from the column menu 

#### Bug Fixes

- Fixed the GitOps Sources page failing to load with "Object not found inside the database (bucket=workflows)" when a stack referenced a deleted workflow. Orphaned references are now skipped, and deleting a stack now unlinks it from its workflow in the same save 
- Fixed deleting a Kubernetes stack with a namespace leaving behind objects whose manifest names no namespace
- Fixed Kubernetes Edge agents retrying removal of workload-less Edge stacks forever, which delayed new deployments and check-ins 
- Fix the issue where the Docker dashboard volume count excludes volumes that restricted users have access to
- Fix the issue where the Async Edge dashboard includes container statistics for resources that Standard users cannot access
- Fix the issue where Compose stack undeploy operations do not respect the overall deployment timeout or cancellation context 
- Fixed the default Unassigned environment group being renameable. It is now read-only, and a group that was already renamed can be reset to "Unassigned"

## Deprecated and removed features

**Deprecated features**
- None

**Removed features**
- None

---


## 2.45.1

_2026-09-17_

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Hardened outbound requests against SSRF. Helm chart resolution and Git HTTP/HTTPS operations now go through the SSRF-aware transport, and the static rules that enforce this now match by type rather than by import alias, so an aliased import can no longer slip past them
- Certificate-based authentication for Azure Blob backups is now disabled in FIPS mode
- Added build-time static analysis that catches FIPS violations before they ship
- Removed unused non-FIPS code paths from FIPS builds
- Updated golang.org/x/mod to 0.40.0, fixing CVE-2026-56865 and CVE-2026-56864
- Updated golang.org/x/crypto to 0.56.0, fixing CVE-2026-56854 (High), CVE-2026-78662 and CVE-2026-56855
- Updated google.golang.org/grpc to 1.83.2, fixing CVE-2026-84304
- Updated kubectl in the kubectl shell image to v1.37.0, which removes golang.org/x/net 0.49.0 entirely — fixing CVE-2026-39821 (Critical) along with 2 High and 5 Medium findings
- Updated helm in the kubectl shell image to v4.2.4, taking golang.org/x/net to 0.56.0 and fixing CVE-2026-46600 (High)
- Upgraded the Alpine packages in the kubectl shell image, taking openssl/libssl3 to 3.5.8-r0, libcurl to 8.22.0-r0 and jq to 1.8.2-r0. Clears 2 Critical findings (CVE-2026-63073 and CVE-2026-75803) plus 9 High, 11 Medium and 1 Low
- Simplified the stat cards on the environment list
- Renamed the GitOps “Edit git settings” button to “Edit stack settings”, which reflects what it actually changes 
- The --secret-key-name help text now documents the BE secret path as well as the CE one
- Fixed the Swarm network list failing to render, showing “Cannot read properties of undefined (reading 'NodeRole')” and staying empty even after a network was created
- Fixed the node details Applications section listing pods that are not running on that node
- Fixed a registry personal access token continuing to be used after it was changed. The Helm registry cache is now flushed when credentials change 
- Fixed the Edge Updater status page failing to load because of a broken status sort 
- Added an info box to Edge stacks explaining that the GitOps source polling interval does not apply to them

## Deprecated and removed features

**Deprecated features**
- None

**Removed features**
- None

---


## 2.45.0

_2026-08-27_

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

### New and improved features

- Added advanced Kubernetes node drain options with agent failover
- Added native Portainer APIs for writing Kubernetes secrets, configmaps, deployments and persistent volume claims, replacing direct kube-apiserver proxy calls
- Added a generic Kubernetes manifest dry-run API
- Edge Compute settings can now be configured during initial setup and via cli flags
- Authentication events now record the real client IP from X-Forwarded-For when the request comes through a trusted proxy
- The namespace YAML tab now shows every resource quota in the namespace
- Added GetCharts() support to the async Edge agent, so chart data syncs on agent startup
- Edge agent connectivity checks now report progress while probing, and wait longer before failing
- Creating a git source now skips the source type selection step
- The source form now explains git polling versus webhook triggers, and exposes the polling interval setting that was missing from the UI
- Removed the redundant single-tab handle from the workflow details view
- Reworded the registry creation tooltip to make the default behaviour obvious
- Clarified that Portainer supports Podman through its Docker-compatible API only

### Security improvements

- Fixed a critical Docker proxy authorization bypass. Unrecognised API version prefixes like /v1.47.0/ or /v01.47/ skipped access control entirely, letting non-admin users reach the Docker API directly
- Closed a remaining gap in the CVE-2026-44849 (GHSA-5fxq-qcf3-244w) fix and broadened bind-mount restrictions for non-admin users, now including Compose and Swarm stack deployments
- Single-namespace Kubernetes endpoints now check the caller’s namespace authorization instead of running as admin
- Read-only and Helpdesk users can no longer view Kubernetes secret data
- Standard users can no longer manage registry access
- Kubernetes authorization denials now return HTTP 403 instead of 500
- Fixed a Kubernetes shell authorization flaw. Caller-supplied query parameters could override the server's pod target, letting a standard user run commands in any pod on Agent-managed Kubernetes environments
- Updated the Go toolchain to 1.26.6, fixing CVE-2026-39821 (Critical, 9.6), an IDNA validation bypass of hostname-based access controls, along with CVE-2026-42505, CVE-2026-39822, CVE-2026-56862, CVE-2026-56860, CVE-2026-56859, CVE-2026-56858, CVE-2026-56853, CVE-2026-46600 and CVE-2026-33818
- Updated oras.land/oras-go/v2 to 2.6.2, fixing CVE-2026-50163
- Updated github.com/go-git/go-git/v5 to 5.19.2, fixing CVE-2026-71556 and CVE-2026-71557
- Updated go.opentelemetry.io/otel to 1.44.0, fixing CVE-2026-41178
- Updated github.com/klauspost/compress to 1.18.7, fixing GHSA-259r-337f-4rfw
- Upgraded libcurl to 8.21.0-r0 in the kubectl-shell image to address the following CVEs: CVE-2026-11856, CVE-2026-10536, CVE-2026-11564, CVE-2026-12064, CVE-2026-11586, CVE-2026-11352, CVE-2026-9547, CVE-2026-9546, CVE-2026-9545, CVE-2026-9080, CVE-2026-9079, CVE-2026-8932, CVE-2026-8927, CVE-2026-8926, CVE-2026-8925, CVE-2026-8924, CVE-2026-8458, and CVE-2026-8286.
- Upgraded c-ares to 1.34.8-r0 in the kubectl-shell image to address CVE-2026-33630

### Bug fixes

- Removing a stack now uninstalls the underlying Helm release, which used to be left running
- Fixed Edge stack workloads staying up after deletion on Kubernetes. The entry file and namespace are now sent on removal
- Fixed collisions during Edge stack removal and reassignment. The old stack is now removed before the new one deploys
- Fixed `Lstat /data/edge_stacks/<id>/v1: no such file or directory` on Kubernetes async agents by persisting the artifact commit hash before creating the Edge stack
- Fixed Azure Blob backup settings not saving, by resolving redacted credentials on write
- Fixed manual team-membership sync diverging from login-time sync by sharing a single implementation
- Fixed server-managed API key metadata fields being wiped on policy update
- Fixed spaces in setup policy names causing Kubernetes label errors
- Fixed the Policies card on the Kubernetes dashboard not counting all applied policy types
- Policy operations now return a meaningful error when the policy isn’t found, instead of a bare 404
- Fixed the Edit button being disabled for a Helm chart stack deployed from GitHub
- Fixed the browser title bar staying stuck on “Loading” after a page refresh
- Fixed multiple error toasts appearing for a metrics time range over 31 days, and stopped the request over-retrying
- Fixed alert modal validation desyncing from the input
- Fixed the “Open in OneUptime” navigation using an incorrect URL
- Fixed the Uninstall button being enabled in the add-on list but disabled in the detail view while an install was running
- The Restart button is no longer shown for failed add-on installs

## Deprecated and removed features

### Deprecated features

None.

### Removed features

None

## Community contributions since 2.39.0 LTS

A huge thank you to all our community contributors.
This LTS release rolls up work from the 2.40 to 2.44 STS releases, including fixes and improvements contributed by these community members:

- Nguyen Quang Minh ([`minhng99`](https://github.com/minhng99)) - corrected the OAuth scope placeholder format
- Zach ([`zacxihu`](https://github.com/zacxihu)) - relative env_file: paths now resolve against the compose file's directory, fixing Git sub-directory stacks
- Rian Moraes ([`rshmdev`](https://github.com/rshmdev)) - env var descriptions now shown as tooltips in application templates
- Siddam Vinay ([`siddamvinay2001`](https://github.com/siddamvinay2001)) - truncated published-port lists with a show-more badge, and made early async Swarm deploy failures surface instead of reporting success
- Immanuel Tikhonov ([`immanuwell`](https://github.com/immanuwell)) - fixed a registry cache type mismatch that meant the cache never hit
- [`ferreiraborgesaxel-design`](https://github.com/ferreiraborgesaxel-design) - fixed reversed markdown link syntax in the contributing docs
- Ion Jaureguialzo Sarasola ([`ijaureguialzo`](https://github.com/ijaureguialzo)) - fixed a Kubernetes crash on malformed web-editor manifests
- Du Feilong ([`dfldylan`](https://github.com/dfldylan)) and Jerry ([`jerry-yuan`](https://github.com/jerry-yuan)) - added Docker --security-opt support and Swarm cluster self-heal after manager reap
- SRIKANTH K ([`srikanth-karthi`](https://github.com/srikanth-karthi)) - Portainer now tolerates malformed OAuth Content-Type headers from resource endpoints

---


## 2.39.6

_2026-08-21_

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

### Security improvements

- Implemented an SSRF protection mechanism with a configurable allow-list in settings (off / audit / enforce modes)
- Changed a default setting to enforce server-side EdgeID on first connection
- Fixed path traversal in the swarm compose deployer, where configs/secrets file paths escaped the project root
- Upgraded the Go toolchain from 1.25.11 to 1.25.12 to address the following CVEs:
    - CVE-2026-42505
    - CVE-2026-39822
- Upgraded `github.com/go-git/go-git/v5` to 5.19.2 to address the following CVEs:
    - CVE-2026-71556
    - CVE-2026-71557
- Upgraded `oras.land/oras-go/v2` to 2.6.2 to address CVE-2026-50163
- Upgraded `go.opentelemetry.io/otel` to 1.44.0 to address CVE-2026-41178
- Upgraded `github.com/klauspost/compress` to 1.18.7 to address GHSA-259r-337f-4rfw
- Upgraded `golang.org/x/net` to 0.56.0 and `golang.org/x/text` to 0.39.0 in the Portainer updater to address the following CVEs:
    - CVE-2026-46600
    - CVE-2026-56852
- Upgraded `github.com/containerd/containerd` (v1) to 1.7.33 to address the following CVEs:
    - CVE-2026-53488
    - CVE-2026-47262
    - Upgraded `google.golang.org/grpc` to 1.82.1 to address GHSA-hrxh-6v49-42gf

### Bug fixes

- Fixed a user's direct environment access being incorrectly removed when a team they belonged to was deleted
- Fixed multiple "Cannot read properties of undefined (reading 'message')" error toasts appearing on Kubernetes application pages when an API call failed without a response (e.g. while pods are restarting after a redeploy)
- Fixed an "Invalid Swarm ID" / `503` error when creating a stack from a Swarm worker node
- Fixed Kubernetes Ingress service ports always showing `0`
- Fixed `kubectl port-forward` failing with "error upgrading connection" against Agent 2.35+ on older Kubernetes clusters
- Fixed "This node is not a swarm manager" errors when starting/stopping a Swarm stack from within the swarm itself
- Fixed Docker image builds failing with `unauthorized` against private registries referenced in a Dockerfile's `FROM` line (both the UI's "Build a new image" flow and the `/docker/build` API proxy)
- Fixed Swarm stack deployments failing to re-pull private Docker Hub images on a forced re-pull, even with valid registry credentials configured
- Fixed request-handler panics being logged as unexpected crashes when a client disconnected mid-request (e.g. a long-poll on a Kubernetes Jobs watch)

## Deprecated and removed features

### Deprecated features

None.

### Removed features

None

---


## 2.39.5

_2026-07-14_

> _Maintenance (2026-07-31):_ **Fix "Failed starting container: starting container with non-empty request body was deprecated since API v1.22 and removed in v1.24".** Every attempt to start a container from the Portainer UI failed with this. dockerd rejects any `POST /containers/{id}/start` whose body length is unknown, and Portainer's Docker-API proxy forwards whatever transfer encoding it received — chunked, coming through Home Assistant's streaming ingress. The check runs in dockerd's HTTP handler *before* it looks at the container, so the message describes none: sending the same malformed request at an already-running container returns the identical 400. That made it a mask as well as a bug — it replaced whatever the real per-container start error was (in the production case that prompted this, an IPv6 address collision) and sent the investigation the wrong way. Portainer EE is a closed binary and HAOS's dockerd is not configurable, so the app now proxies Portainer through nginx (`rootfs/etc/nginx/docker-shim.conf`), which drops the request body on the lifecycle verbs where one is never legal (`start`, `stop`, `restart`, `kill`, `pause`, `unpause`, `wait`) and passes everything else through untouched — hijacked exec/attach consoles, log and event streams, and multi-megabyte image builds included. **No migration is needed.** Portainer's environment address lives in its database and `--host` only seeds it on first init, so rather than move Portainer to a new socket (which would mean re-creating your environment by hand and orphaning its stacks), `/var/run/docker.sock` — the address every install already has — now resolves to the shim. Rebuild/reinstall the app to pick this up. Guarded by the smoke test, which reproduces the 400 on the raw socket and then requires the same request to succeed through the shim.

> _Maintenance (2026-07-25):_ **Fix the app being SIGKILLed instead of shut down cleanly.** The AppArmor profile granted `signal (send) set=(...)` but not `receive`. AppArmor mediates signal *delivery* as well as sending, so s6's SIGTERM never reached the app: the graceful shutdown was skipped and the container was killed after the grace period (exit 137). The rule is now `signal (send,receive),`. Measured on one identical image with only this rule varied: no signal rule -> 13.2s/exit 137; `signal (send) set=(...)` -> 12.7s/exit 137 with no cleanup logged; `signal (send,receive),` -> 6.9s/exit 0 with the full s6 shutdown sequence. Now enforced by `.github/scripts/validate-apparmor.sh` (rule 4) and by the smoke test, which fails on exit 137 under confinement. Rebuild/reinstall the app to pick up the corrected profile.

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed a 2.39.4 regression where a relative `env_file:` in a Git stack whose compose file lives in a repository sub-directory was resolved against the project root instead of the compose file's own directory, deploying stacks with an empty environment or failing outright
- Improved Edge tunnel reliability over high-latency links (satellite/VSAT): the server no longer tears down a half-established tunnel on timeout, keep-alive and unlimited background retries were added on the agent, and the ping timeout was raised from 3s to 8s
- Fixed standard users not seeing all of their te

---


## 2.39.4

_2026-06-25_

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot
- kubectl port-forward fails with Portainer kubeconfig in some configurations

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Added an API endpoint to refresh Team/Group membership for a user
- Fixed an issue where users with no environment access are able to enumerate Kubernetes resources
- Fixed ecr token pre-validation error with warning log
- Fixed the way a standard user could not redeploy team stack or delete registry image
- Fixed the restore endpoint allowing admin takeover for uninitialised Portainer instances
- Fixed link on timed out page
- Replaced docker binary with libstack
- Fixed the volume label drop

---



## 2.39.3

_2026-06-04_

> _Maintenance (2026-06-10):_ hassio-addons base 20.2.0 compatibility — migrated the Traefik helper scripts from the deprecated bashio::addon.* functions to bashio::app.*.

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Support for only CentOS 9, Podman 5 rootful
- Auto onboarding a Podman environment defaults to "Standard" and not "Podman"
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)

## Changes

- Fixed a panic in Chisel
- Bumped in-toto-golang to 0.11.0 to address GHSA-pmwq-pjrm-6p5r
- Fixed a team access escalation via AuthorizedResourceControlUpdate logic flaw
- Fixed a full-read server-side request forgery (SSRF) vulnerability in the GitLab Registry Proxy endpoint that could be exploited via the X-Gitlab-Domain header
- Bumped github.com/go-git/go-git/v5 to 5.18.0 to address the following CVEs:
  - CVE-2026-34165
  - GHSA-3xc5-wrhm-f963
  - CVE-2026-33762
- Bumped golang.org/x/net to >= 0.53.0 to address the following CVEs:
  - CVE-2026-27141

---


## 2.39.2

_2026-05-09_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed an issue where the kubectl-shell-image flag only takes effect on the first Portainer run 
- Fixed an issue where deleting a kube edge stack results in a downed environment
- Fixed an issue where Edge stack deployment retries stopped working
- Fixed an issue with saving Git credentials 
- Fixed a Docker API proxy authorisation bypass that allowed regular users to circumvent deny-plugin restrictions
- Changed a default setting to enforce server-side EdgeID on first connection
- Fixed a bind mount restriction bypass via HostConfig.Mounts during container creation
- Fixed a bi

---


## 2.33.8

_2026-05-07_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed a Docker API proxy authorisation bypass that allowed regular users to circumvent deny-plugin restrictions
- Changed a default setting to enforce server-side EdgeID on first connection
- Fixed a path traversal vulnerability in custom template handling
- Fixed unauthorized access to custom template file contents via a direct API endpoint
- Removed the option to pass a JWT token as a query string parameter
- Removed the possibility to clone Git repositories that contain symlinks
- Fixed a bind mount restriction bypass via HostConfig.Mounts during container creation 
-

---


## 2.39.1

_2026-03-20_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed an issue where a Git-based Docker stack from GitLab failed validation for non-admin users
- Re-enabled image registries for FIPS
- Fixed an issue where groups were missing after an upgrade
- Fixed an issue where not all containers for a service were shown in v2.39.0 Alpine
- Fixed an issue where users could not add new environments to an existing group when the group already contained a large number of environments
- Fixed an issue where the Edit this application button was disabled for non-admin users
- Fixed an issue where custom template file content was accessib

---


## 2.39.0

_2026-02-26_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Auto onboarding a Podman environment defaults to "Standard" and not "Podman"
- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed an issue preventing environment group changes for Kubernetes standard agents from the environment details view
- Addressed security vulnerability disclosure
- Updated form behavior to only show errors after the input has been touched/visited or submitted
- Improved HTTP response code handling via the Portainer API
- Added default alphabetical sorting to the namespace dropdown list
- Fixed a UI issue where the dropdown form elements were overlapping with the footer
- Updated styling of sh

---


## 2.33.7

_2026-02-11_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed an issue where clicking the Update stack button would do nothing
- Fixed an issue that would cause the Containers page to not load
- Fixed an error when updating Edge Stacks
- Fixed a panic in Edge Group creation
- Fixed a deadlock in the auto onboarding
- Fixed a problem that prevented the loading of the Containers page
- Fixed a problem in Edge Stacks and GitOps when the entry file name was not at the repository root
- Upgraded compose to v2.40.3 to fix a nil pointer error
- Resolved the following CVEs:
	- CVE-2025-61726
	- CVE-2025-68121

## Deprecated and 

---


## 2.33.6

_2025-12-18_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Fixed an issue where a standard stack could not pull private images from a private registry during a GitOps update (polling/webhook) when "Re-pull image" was enabled and a relative path was configured
- Fixed an issue where starting a Stack failed when a private image referenced by the Stack had been removed from the environment
- Fixed an issue where empty Docker snapshot could cause issues
- Fixed an issue where Duplicate/Edit Container adds persistent MAC address causing Network issues
- Fixed an issue where Docker Compose configs were not injected into containers for st

---


## 2.33.5

_2025-11-28_
## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes
- Added support for Docker v29

# Breaking change
- Removed the optional raw snapshot response from some endpoint requests 

## Deprecated and removed features

**Deprecated features**
- None

**Removed features**
- None

---


## 2.33.3

_2025-11-01_
# Release 2.33.3 LTS

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## Changes

- Improved stability by attempting to compact using a read-only database
- Fixed an issue where WebSocket upgrade failed with Portainer generated `kubeconfig`
- Fixed an issue where a memory leak occured during Kubernetes stack auto redeployment
- Fixed missing dependency versions displayed in the popup
- Fixed an issue where adding a team access to a namespace threw a panic error
- Fixed typos in Content-Security-Policy
- Resolved CVE-2025-62725

## Deprecated and removed features

**Deprecated features**

- None

**Removed features**

- N

---


## 2.34.0
### Add-on Changes

**IMPORTANT FIX:** Added `CSP=false` environment variable to fix Home Assistant ingress/iframe compatibility. Portainer 2.33.0+ introduced Content-Security-Policy headers that block iframe embedding, preventing access through Home Assistant's ingress. This fix disables those restrictive headers to restore functionality.

If you're experiencing issues accessing Portainer through Home Assistant after updating to 2.34.0, you'll need to rebuild and restart the add-on for this fix to take effect.

## Portainer 2.34.0 Release Notes

## Known issues

- On Async Edge environments, an invalid update schedule date can be displayed when browsing a snapshot

### Known issues with Podman support

- Podman environments aren't supported by auto-onboarding script
- It's not possible to add Podman environments via socket, when running a Portainer server on Docker (and vice versa)
- Support for only CentOS 9, Podman 5 rootful

## New in this release

- Increased Content-Security-Policy restrictions
- Added enforcement of a minimum polling interval value for GitOps
- Fixed environment type detection for the image status indicator
- Fixed an access control bug in Custom Templates
- Fixed inaccurate display of healthy containers count in environment listing
- Implemented higher priority for interactive database transactions over background processes like edge agent polling
- Fixed a data race in the job scheduler
- Removed the password from the response of the registry update request
- Fixed a problem that pr

---

For full release notes, see: https://github.com/portainer/portainer/releases/tag/2.34.0
