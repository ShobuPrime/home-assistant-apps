# Changelog

## 3.6.0.1

_2026-12-31_

- Built with Go 1.27.5, which fixes known vulnerabilities in the HTTP code this app uses (GO-2026-6859, 7037, 7049, 7051, 7052).
- The filter that hides Home Assistant's containers has been checked against Docker 29.10, which Home Assistant OS 19.0 ships.

Same Arcane as 3.6.0.

## 3.6.0

_2026-12-31_

> [!NOTE]
> This release adds SFTP and Google Drive backup destinations, Bitwarden Secrets Manager as a built-in secret provider, an interactive agent installer, authenticator app two-factor sign-in, and a risk score threshold notification. It also makes many performance improvements and fixes a range of crashes, sync issues, and inconsistencies across the UI.

### Features

**Backups, secrets, and GitOps**
- Add SFTP and Google Drive backup destinations (#6049, `kmendell`)
- Add Bitwarden Secrets Manager as a built-in secret provider (#6055, `kmendell`)
- Set a refresh schedule for each secret provider (#6062, `kmendell`)
- Add the `ARCANE_GIT_COMMIT` variable for GitOps compose projects (#6046, `kmendell`)
- Add repository auto-discovery sync mode for GitOps (#6103, `friesoft`)

**Agents**
- Add an interactive agent installer (#6057, `kmendell`)
- Update standalone agent installs from Arcane (#6063, `kmendell`)

**Accounts and authentication**
- Support authenticator apps for two-factor sign-in (#6125, `kmendell`)
- Show how you sign in on the account page (#6126, `kmendell`)
- Sync the user avatar from the OIDC `picture` claim (#6061, `devoc09`)

**Images, vulnerabilities, and notifications**
- Remove a single image tag without deleting the image (#6069, `kmendell`)
- Show what uses a vulnerable image and whether swarm stack images are current (#6098, `NullishUsername`)
- Notify when the risk score reaches a threshold (#6132, `kmendell`)
- Show Running when a one-shot service has finished (#6102, `kmendell`)

**Interface**
- Show a configurable instance name in the browser title (#6047, `kmendell`)
- Use squircle rounded corners across the UI (#6053, `kmendell`)
- Add configurable table row action styles (#6056, `kmendell`)
- Add INI highlighting and improve Dockerfile highlighting (#6065, `kmendell`)

### Performance

**Vulnerabilities**
- Build the risk overview with less CPU and memory (#6086, `kmendell`)
- Count dashboard findings from the stored scan totals (#6085, `kmendell`)
- Export findings from several agents with one read per agent (#6088, `kmendell`)

**Projects, containers, and swarm**
- Make typing in large compose files faster (#6084, `kmendell`)
- Count and list projects with fewer file reads (#6076, `kmendell`)
- Fetch only the needed rows when listing all agents without a sort (#6077, `kmendell`)
- Load only a service's own tasks when opening it (#6071, `kmendell`)
- Load project backup options without querying Docker for every project's status (#6075, `kmendell`)
- Prune volumes without listing every container each time (#6073, `kmendell`)

**Backups, events, and authentication**
- Search large backups with less CPU (#6072, `kmendell`)
- Load events from several agents faster on SQLite (#6081, `kmendell`)
- Stop hashing the static admin API key every 15 seconds (#6080, `kmendell`)
- Check global admins faster on servers with many users (#6079, `kmendell`)

**GitOps and agent**
- Use less memory for git syncs from repositories with many tags (#6087, `kmendell`)
- Free about 6 MB of API documentation that agents never serve (#6078, `kmendell`)

**UI**
- Restyle only the cells when a table row is hovered or selected (#6083, `kmendell`)
- Spend less time on styles on table pages and live logs (#6089, `kmendell`)

### Bug Fixes

**Security**
- Keep secret provider credentials away from non-admins (#6059, `kmendell`)

**Projects and GitOps**
- Finish a redeploy when the old container is already gone (#6051, `kmendell`)
- Keep a Git sync running when the page is reloaded (#6054, `kmendell`)
- Set initial sync project directory permissions via the host path (#6092, `SaeedNassar`)
- Follow `pull_policy` from the compose file in the redeploy dialog (#6113, `kmendell`)
- Keep the right fields visible for custom secret providers (#6101, `kmendell`)
- Use Docker Hub when the registry URL is empty (#6100, `kmendell`)

**Logs**
- Stop Arcane from crashing when a busy log is closed (#6090, `kmendell`)
- Keep showing the newest lines while logs stream quickly (#6091, `kmendell`)

**Users and analytics**
- Send sign-in and creation times in UTC (#6108, `kmendell`)
- Show roles that come from groups (#6110, `kmendell`)
- Stop counting source builds as installations (#6123, `kmendell`)

**Podman and notifications**
- Show only the pod actions that fit its state (#6116, `kmendell`)
- Stop crash alerts when Podman containers are updated (#6117, `kmendell`)

**Interface consistency**
- Use the same header on every detail page (#6104, `kmendell`)
- Show unavailable agents the same way on every page (#6107, `kmendell`)
- Show the same agent status everywhere (#6119, `kmendell`)
- Show missing values with the same symbol everywhere (#6105, `kmendell`)
- Show dates the same way in every table (#6106, `kmendell`)
- Use the same words from the create button to the form (#6121, `kmendell`)
- Use correct singular and plural text (#6122, `kmendell`)
- Align five visual inconsistencies (#6124, `kmendell`)
- Correct five misleading labels (#6115, `kmendell`)
- Translate the Swarm menu and open new quadlets without a problem (#6118, `kmendell`)

**Dialogs and layout**
- Name the container or image in remove dialogs (#6109, `kmendell`)
- Name the item in the remaining confirm dialogs (#6112, `kmendell`)
- Keep the sidebar when a page fails to load (#6114, `kmendell`)
- Add search to webhooks and remove unused checkboxes on ports (#6120, `kmendell`)
- Keep hover cards open when moving into them (#6066, `kmendell`)

### Refactoring
- Move tests into the packages folder (d9304a5eb5e2562ff6b8c7029001588b419febf4, `kmendell`)
- Simplify derived scope resets in resource list page state (854d369ab562fc6cfc7e459068d3ff5273cfd7e7, `kmendell`)
- Publish API types as the ``getarcaneapp`/types` package (#6068, `kmendell`)

---


## 3.5.1

_2026-12-29_

> [!NOTE]
> This release fixes slow database queries and page loads, makes the interface and forms consistent across the app, and expands the CLI to cover most Arcane features. Registry passwords are now kept off plain HTTP unless a registry is marked insecure.

### Performance

- Load only the active language in the frontend (#5890, `kmendell`)
- Compress live streams (#5889, `kmendell`)
- Cache static assets on first use (#5888, `kmendell`)
- Load release notes only when they are shown (#5891, `kmendell`)
- Use time-ordered IDs for metric samples (#5892, `kmendell`)
- Stop checking for group tables on every request (#5893, `kmendell`)
- Drop database indexes that only slowed down writes (#5894, `kmendell`)
- Read only the rows needed for a vulnerability page (#5895, `kmendell`)
- Load job statuses in one query (#5896, `kmendell`)
- Stop re-reading activities after each write (#5897, `kmendell`)
- Halve database statements per scheduled run (#5898, `kmendell`)
- Bound reader-connection lifetime in the SQLite read pool (#5880, `robsiera`)
- Show database diagnostics (#5989, `kmendell`)

### Interface Consistency

- Make confirmations say and show what they do (#5905, `kmendell`)
- Give every dialog the same buttons and phone layout (#5904, `kmendell`)
- Use the same button style in every dialog and page (#5900, `kmendell`)
- Give swarm pages the same header as other detail pages (#5899, `kmendell`)
- Show empty, not found and loading states the same way everywhere (#5902, `kmendell`)
- Make swarm service pages match container pages (#5901, `kmendell`)
- Give create and edit pages the same layout and labels (#5903, `kmendell`)
- Line up the environment name with the page title (#5907, `kmendell`)
- Use the same icons, menus and form controls everywhere (#5906, `kmendell`)
- Say "agent" instead of "environment" (#6032, `kmendell`)
- Show `--` and other symbols as typed in logs and editors (#6042, `kmendell`)
- Save table options right away (#5944, `kmendell`)
- Return lists to page 1 when the environment filter changes (#5926, `kmendell`)
- Keep unsaved environment edits when the page refreshes (#5941, `kmendell`)
- Start each quadlet page with its own draft (#5937, `kmendell`)
- Open form sheets with fresh values (#5923, `kmendell`)
- Stop leftover timers from redirecting after you leave a page (#5945, `kmendell`)
- Make navigation controls real links (#5946, `kmendell`)
- Hide the gray bar track on dashboard stat widgets (#5968, `kmendell`)
- Stop table toolbar controls from overlapping (#5984, `kmendell`)
- Add comfortable letter spacing to interface text (#5985, `kmendell`)
- Stop page headers from squeezing and overlapping on phones (#5986, `kmendell`)
- Stop cut-off text in dialogs, panels and menus (#5987, `kmendell`)
- Remove backdrop blur from the shell glass to stop scroll flicker (#5982, `kmendell`)
- Stop the reclaimable space widget showing loading on background refresh (#6041, `kmendell`)
- Allow decimal CPU limits when creating or editing a container (#6044, `kmendell`)
- Line up the environment name with the page title (#5907, `kmendell`)

### Forms and Validation

- Validate sign-in and account forms with Zod schemas (#5953, `kmendell`)
- Use Zod schemas for the Swarm and Podman forms (#5958, `kmendell`)
- Validate access forms with their Zod schemas (#5949, `kmendell`)
- Use Zod schemas for the image, build and registry forms (#5950, `kmendell`)
- Reject cleared number fields in environment settings (#5952, `kmendell`)
- Validate container, volume and network forms with their Zod schemas (#5955, `kmendell`)
- Validate project and template forms with shared Zod schemas (#5951, `kmendell`)
- Validate GitOps, variable and webhook forms with Zod schemas (#5954, `kmendell`)
- Validate system settings and widgets with Zod v4 schemas (#5957, `kmendell`)
- Leave trimming of form values to the schemas (#5962, `kmendell`)
- Type `createForm` on object schemas and map errors with `flattenError` (#5948, `kmendell`)
- Stop saving an empty backup retention as "keep all" (#5961, `kmendell`)

### Containers, Compose and Projects

- Make "Convert to Compose" output deployable (#5980, `kmendell`)
- Keep static IPs when redeploying or editing a container (#5979, `kmendell`)
- Keep security options in generated Compose files (#6031, `kmendell`)
- Run commands with exec and return their exit code (#6017, `kmendell`)
- Keep file owners when renaming volumes and projects (#5978, `kmendell`)
- Delete projects whose compose file can't be loaded (#5977, `kmendell`)
- Stop reporting finished one-shot containers as failed deploys (#5943, `kmendell`)
- Stop project pages from syncing state through effects (#5932, `kmendell`)

### Registries, Security and Images

- Fall back to Podman libpod build cache prune on 404 (#5870, `lurui1997`)
- Show pruned patched images as removed (#5990, `kmendell`)
- Test insecure registries, list every repository and return clear errors (#6021, `kmendell`)
- Keep passwords off plain HTTP unless the registry is insecure (#6025, `kmendell`)
- Block leftover passwords over plain HTTP (#6027, `kmendell`)
- Keep registry passwords out of the image patching config (#6030, `kmendell`)
- Stop loading whole images into memory when patching (#6039, `kmendell`)
- Keep secrets out of CLI logs, protect files and accept agent names (#6022, `kmendell`)

### GitOps and Backups

- Pull `.env` changes in two-way syncs (#5994, `kmendell`)
- Keep other projects' file modes in git backups (#5995, `kmendell`)
- Remove deleted files from git backups instead of failing (#5996, `kmendell`)
- Fail fast when S3 is unreachable and make volume exports downloadable (#6019, `kmendell`)

### Swarm and Podman

- Unlock and leave locked swarms, honor autolock and clean up service logs (#6020, `kmendell`)
- Use shared components and drop the cards in the swarm panel (#6023, `kmendell`)
- Simplify Swarm node reconciliation and drop table remounts (#5934, `kmendell`)
- Stop partly running Podman pods, restart the filesystem watcher and keep log indentation (#6024, `kmendell`)
- Pull the agent image every time and show the enrollment token format (#6038, `kmendell`)

### CLI

- Fail on unknown subcommands (#6002, `kmendell`)
- Make command output and errors readable (#6005, `kmendell`)
- Stream logs, terminals and live stats (#6003, `kmendell`)
- Manage backup history, files, policies and volume contents (#6006, `kmendell`)
- Manage swarm clusters, nodes, services and stacks (#6009, `kmendell`)
- Manage project backups, revisions and files (#6004, `kmendell`)
- Patch images, browse registries and manage vulnerabilities (#6011, `kmendell`)
- Manage accounts, groups, MFA and SCIM (#6012, `kmendell`)
- Manage agents, plugins, diagnostics, branding and job runs (#6013, `kmendell`)
- Manage Podman, GitOps, containers and networks in full (#6015, `kmendell`)
- Use the same wording everywhere and watch live diagnostics (#6028, `kmendell`)
- Show a working example for `settings set` (#6033, `kmendell`)
- Find hidden settings in search and return clear errors (#6029, `kmendell`)
- Build swarm node requests in one struct literal (#6035, `kmendell`)
- Keep the terminal UI code out of the server binary (#6036, `kmendell`)

### Plugins, Updates and Other

- Clarify plugin store install, update and uninstall button labels (#6040, `kmendell`)
- Log the names of updated containers (#5993, `Profex`)
- Show "Projects whose one-shot containers finish" correctly in deploy status (#5943, `kmendell`)
- Publish shared UI components as ``getarcaneapp`/ui` (#6018, `kmendell`)
- Generate frontend API types from the OpenAPI schema (#6000, `kmendell`)
- Deps: bump kit modules for the Podman build and auto-update fixes (#5981, `kmendell`)
- Schedule Arcane and CLI next builds every six hours (#5988, `kmendell`)

### Frontend Internals

These changes make no visible difference and reduce effects, remounts and proxied state.

- Use SvelteKit 3 APIs in load functions and the app shell (#5910, `kmendell`)
- Measure table layout from attachments instead of effects (#5911, `kmendell`)
- Use style directives, class arrays and identity keys in shared components (#5918, `kmendell`)
- Drive log stream restarts from the stream subscription (#5916, `kmendell`)
- Remove needless remounts, mount effects and deep state in shared components (#5915, `kmendell`)
- Drop effects from list selection and the activity stream (#5912, `kmendell`)
- Use raw state and style directives in sheets and dialogs (#5925, `kmendell`)
- Stop proxying state that is only reassigned (#5920, `kmendell`, #5935, `kmendell`)
- Start OIDC login and build notices without effects (#5917, `kmendell`)
- Remove browser guards from code that only runs in the browser (#5919, `kmendell`)
- Derive values from props instead of reading them once (#5924, `kmendell`)
- Derive selections and filter options on the security and updates pages (#5931, `kmendell`)
- Remove state-syncing effects from the project pages (#5932, `kmendell`)
- Stop remounting the image, network and volume tables (#5933, `kmendell`)
- Start backup discovery and dashboard logs without effects (#5936, `kmendell`)
- Use raw state for data that pages only reassign (#5938, `kmendell`)
- Resolve links and use style directives on the remaining pages (#5939, `kmendell`)
- Use raw state for the remaining table and dialog values (#5947, `kmendell`)
- Read the app version from page data (#5956, `kmendell`)
- Read app settings from the query cache (#5959, `kmendell`)
- Read feature state from the query cache (#5965, `kmendell`)
- Read environments from the query cache (#5966, `kmendell`)
- Let the session query own sign-in state (#5964, `kmendell`)
- Derive selections and filter options on the security and updates pages (#5931, `kmendell`)
- Remove browser guards from code that only runs in the browser (#5919, `kmendell`)

### Tests and CI

- Shorten the race detector's exit wait in Go tests (#5913, `kmendell`)
- Lower linker and compiler memory in Go tests (#5921, `kmendell`)
- Reuse migrated databases in the migration tests (#5914, `kmendell`)
- Turn off backdrop blur in E2E pages (#5908, `kmendell`)
- Run E2E tests on 8 CPU runners (#5922, `kmendell`)
- Stop toasts and blur slowing the container and account specs (#5928, `kmendell`)
- Shorten the backup restore specs (#5927, `kmendell`)
- Skip unused page loads and waits (#5929, `kmendell`)
- Create project fixtures through the API (#5930, `kmendell`)
- Stop the restore and container specs from retrying (#5940, `kmendell`)

---


## 3.5.0

_2026-12-25_

> [!NOTE]
> This release adds plugins (preview), SCIM 2.0 user and group provisioning, a customizable navigation sidebar, and new notification options. It also fixes many issues across backups, Swarm, plugins, and projects, and includes a large round of performance work, especially in the frontend, GitOps, and LDAP sync.

## Features

### Plugins
- Add plugins and plugin registries (preview) (#5613, `kmendell`)
- Let plugins serve HTTP routes through Arcane (#5838, `kmendell`)

### Identity, Access, and Variables
- Add SCIM 2.0 user provisioning (#5469, `kmendell`)
- Add SCIM 2.0 group provisioning (#5619, `kmendell`)
- Add SSH public key export for git credentials (#5474, `kmendell`)
- Add built-in `ARCANE_AGENT_NAME` and `ARCANE_AGENT_IP` variables (#5475, `kmendell`)
- Show secret provider icons in variables tables (#5754, `kmendell`)

### Interface and Notifications
- Add a customizable navigation sidebar (#5757, `kmendell`)
- Show published ports in the projects table (#5784, `yurividal`)
- Send Discord notifications as embeds colored by severity (#5863, `kmendell`)
- Add an "Open Arcane" button to ntfy notifications (#5862, `kmendell`)
- Choose ntfy, Gotify, and Pushover priority from severity (#5865, `kmendell`)
- Format Matrix messages and allow self-signed homeservers (#5864, `kmendell`)

## Performance

### Frontend
- Use a Set for project selection lookups (#5607, `kmendell`)
- Use a Set for group member lookups (#5609, `kmendell`)
- Precompute conflicting variable keys in the form sheet (#5610, `kmendell`)
- Use raw state for backup file picker pages (#5611, `kmendell`)
- Parse attention event timestamps once (#5614, `kmendell`)
- Index failed activity groups by ID for job matching (#5612, `kmendell`)
- Scan the query cache once when checking updates (#5670, `kmendell`)
- Look up taken role environments once per change (#5669, `kmendell`)
- Speed up API key bulk selection with a Set lookup (#5665, `kmendell`)
- Batch feature refreshes into one store update (#5672, `kmendell`)
- Stop reparsing unchanged activity timestamps on every live update (#5663, `kmendell`)
- Parse failure times only for dashboard groups that can alert (#5666, `kmendell`)
- Parse the env file once per edit for compose variable hovers (#5664, `kmendell`)
- Look up selected users and roles by ID instead of scanning every row (#5722, `kmendell`)
- Keep backup and environment selection toggles under 2 ms with large lists (#5726, `kmendell`)
- Stop rebuilding activity search text on every keystroke (#5727, `kmendell`)
- Refresh reconnected environments without waiting on other cooldowns (#5721, `kmendell`)
- Stop formatting the day label for every activity row (#5724, `kmendell`)
- Stop loading the code editor on every page (#5746, `kmendell`)
- Stop building an unused HTML entity table at startup (#5744, `kmendell`)
- Open new projects and stacks from a template without waiting twice (#5739, `kmendell`)
- Open registry pages about 2x faster by loading details and contents together (#5743, `kmendell`)
- Stop reformatting every disk label on each dashboard update (#5750, `kmendell`)
- Keep long operation logs fast while they stream (#5751, `kmendell`)
- Stop recalculating every environment color for each label (#5790, `kmendell`)
- Stop loading the YAML parser on the dashboard (#5793, `kmendell`)
- Stop re-measuring the whole network diagram on every container change (#5794, `kmendell`)
- Show the login form sooner by loading its data in parallel (#5800, `kmendell`)
- Stop restyling everything inside a moved widget, split, or log row (#5802, `kmendell`)
- Load project tabs only when they are opened (#5804, `kmendell`)
- Stop tables saving unchanged preferences on every visit (#5817, `kmendell`)
- Load the containers page with one settings request per environment (#5810, `kmendell`)
- Stop the Updating badge border from using CPU while it moves (#5820, `kmendell`)
- Build tabs only when they are opened (#5815, `kmendell`)

### Backend and Data
- Apply runtime state to environments without extra copies (#5589, `kmendell`)
- Use page metadata to bound remote activity fetches (#5588, `kmendell`)
- Expire terminal publish seals on lookup and throttle sweeps (#5592, `kmendell`)
- Index backup paths in a map for scope checks (#5591, `kmendell`)
- Select only needed columns when exporting vulnerabilities (#5596, `kmendell`)
- Reuse the stream fingerprint for unfiltered subscribers (#5597, `kmendell`)
- Replace reflective DTO mapping in environments (#5599, `kmendell`)
- Batch-resolve push recipient permissions (#5593, `kmendell`)
- Decrypt global secrets once per sync instead of once per environment (#5662, `kmendell`)
- Load all pull counters in one query on the registries page (#5657, `kmendell`)
- Speed up live streams for restricted users with sorted ID lookups (#5659, `kmendell`)
- Decode resource search responses once, cutting memory by a quarter (#5660, `kmendell`)
- Load only the variable providers that apply to each environment (#5668, `kmendell`)
- Encode system stats once per sample instead of once per viewer (#5675, `kmendell`)
- Build agent resource permissions from actual grants (#5716, `kmendell`)
- Decode each shared role permission set once per bulk lookup (#5718, `kmendell`)
- Rank top risk findings without sorting every finding (#5711, `kmendell`)
- Cut SCIM list encoding allocations when no attributes are filtered (#5713, `kmendell`)
- Remove many SCIM group members at once (#5725, `kmendell`)
- Load the volume backup policy page without scanning every backup (#5745, `kmendell`)
- Load the project backup policy page without scanning every backup (#5791, `kmendell`)
- Open backup folders faster by listing files and types together (#5805, `kmendell`)
- Load the patching list without reading full scan results (#5818, `kmendell`)
- Load only each image's latest patch run on the patch targets page (#5728, `kmendell`)
- Open deep pages of the all-images findings list up to 4x faster (#5748, `kmendell`)
- Save job progress faster by checking only the run that changed (#5752, `kmendell`)
- Coalesce concurrent volume list calls in Docker (#5603, `kmendell`)
- Skip container listing in the updater when no records need expansion (#5600, `kmendell`)
- Sort scoped container IDs once per update run (#5656, `kmendell`)
- Load the templates list without deep-copying each template (#5741, `kmendell`)
- Open remote templates one round trip faster (#5797, `kmendell`)
- Skip compose parsing for templates without an icon (#5799, `kmendell`)
- Log in once per request when reading registry tags and attestations (#5798, `kmendell`)
- List webhooks without asking Docker for saved container names (#5795, `kmendell`)
- Send one environment status update per burst of health checks (#5813, `kmendell`)
- Speed up backend CI tests with sharding and caching (#5753, `kmendell`)
- Speed up E2E tests (#5756, `kmendell`)

### Projects, GitOps, and Swarm
- Cache registry tag lists per repository during updates (#5602, `kmendell`)
- Dedupe volume inspect calls during transfer planning (#5604, `kmendell`)
- Cache volume inspects when enriching Swarm service mounts (#5606, `kmendell`)
- Find restart dependents in one pass instead of rescanning every service (#5667, `kmendell`)
- Resume large project transfers without rescanning received chunks (#5673, `kmendell`)
- Stop blocking runtime env readers on an O(n²) secret scan (#5671, `kmendell`)
- Inspect each external network once per transfer preflight (#5719, `kmendell`)
- Back up edited workspace paths in 3 helper commands instead of one per path (#5717, `kmendell`)
- Skip unused file hashes and projects in the GitOps sync list (#5792, `kmendell`)
- Stop scanning the whole repository for every backed up file (#5738, `kmendell`)
- Load backup history without comparing the whole repo for each commit (#5801, `kmendell`)
- Speed up git backups by saving the index once (#5796, `kmendell`)
- Check build workspace revision without reading files (#5710, `kmendell`)
- List Swarm tasks about 2.5x faster by fetching services, nodes, and tasks in parallel (#5658, `kmendell`)
- Load the Swarm stack list about 2x faster by fetching services and engine info in parallel (#5729, `kmendell`)
- Load the Swarm nodes page faster by checking 32 agents at a time (#5814, `kmendell`)
- Check all agents at once when deleting a git repository or S3 destination (#5816, `kmendell`)
- Check environment agents in batches for all-environments pages (#5809, `kmendell`)
- Check environment health with fewer status updates (#5813, `kmendell`)

### Images, Registries, and Updates
- Check pending images in parallel before an update run (#5747, `kmendell`)
- Open the vulnerability all-images findings list faster on deep pages (#5748, `kmendell`)
- Look up updates only for untracked Compose containers (#5742, `kmendell`)
- Check build and pending updates in parallel where possible (#5747, `kmendell`)
- Restore performance on the image patch list by reading less data (#5818, `kmendell`)

### LDAP and Authorization
- Match each user's groups to role mappings once per sync (#5715, `kmendell`)
- Match each group member once per sync instead of once per group (#5749, `kmendell`)
- Skip database writes for LDAP users that did not change (#5740, `kmendell`)

### CLI, Podman, and Other
- Find a volume backup by ID without checking every volume (#5812, `kmendell`)
- Find names faster by searching agents in parallel (#5811, `kmendell`)
- Start, stop, and restart Podman containers without listing them all first (#5819, `kmendell`)
- Cut selective restore matching from 22 s to 12 ms (#5712, `kmendell`)
- Speed up plugin packaging by packing platforms in parallel (#5803, `kmendell`)
- Stop the frontend from loading unused code on startup (#5744, `kmendell`)

## Fixes

### Backups
- Protect Arcane containers during backup and restore (#5645, `kmendell`)
- Clean up volume backups when deleting containers (#5640, `kmendell`)
- Report remote failures when the manager backup succeeds (#5644, `kmendell`)
- Respect the S3 setting during backup retention (#5641, `kmendell`)
- Discover more than 32,766 backups on SQLite (#5714, `kmendell`)
- Keep the Docker socket proxy running during project backups (#5877, `kmendell`)
- Answer 400 for an unknown or repeated backup policy ID (#5638, `jmrplens`)
- Mark a system backup that matches no environment as skipped (#5824, `jmrplens`)
- Answer 400 when an uploaded volume backup is not a tar.gz archive (#5842, `jmrplens`)

### Projects and GitOps
- Prevent directory sync from modifying archived projects (#5643, `kmendell`)
- Prevent moving shared directories during project removal and rename (#5646, `kmendell`)
- Service updates no longer pull images set to `pull_policy: never` (#5626, `kmendell`)
- Let project renames move volumes open in the browser and keep their backup policies (#5686, `kmendell`)
- Keep sync variables removed after deleting them from a project's `.env` (#5837, `kmendell`)
- Gate git sync actions on GitOps permissions (#5594, `kmendell`)
- Keep project-scoped roles inside their own Compose stack (#5882, `kmendell`)
- Resolve container references before generating compose files (#5881, `kmendell`)
- Match Docker Compose's config hash when a bind source ends in a slash (#5867, `kmendell`)
- Answer 404 or 409 when restarting an unknown or busy project (#5855, `jmrplens`)
- Refresh git credential counts when repositories change (#5826, `jmrplens`)
- Name the failed action when branches or files cannot be read (#5853, `jmrplens`)
- Show why repository files could not be browsed (#5707, `jmrplens`)
- Keep untouched binary files when saving a Swarm stack (#5700, `jmrplens`)
- Keep the last working stack source when a Swarm deploy fails (#5685, `kmendell`)
- Keep untouched fields when editing a Swarm service (#5690, `jmrplens`)
- Refuse to enroll a second agent on an agent environment's own node (#5695, `jmrplens`)
- Cover an agent environment's own node by that environment, not environment 0 (#5655, `jmrplens`)
- Create one agent environment per node when asked by hostname (#5846, `jmrplens`)
- Verify Quadlet ownership before skipping auto-heal and updates (#5648, `kmendell`)
- Skip Quadlet-managed containers during pruning (#5684, `kmendell`)
- Stop git backups from using gigabytes of memory (#5835, `kmendell`)
- Escape job and Swarm node IDs in remote request paths (#5886, `kmendell`)
- Keep the deployed container's environment file and workspace untouched when a save is refused (#5869, `kmendell`)
- Leave workspace files untouched when a save is refused (#5869, `kmendell`)

### Swarm
- Wait for a stack's stop grace period before removing its resources (#5632, `jmrplens`)
- Answer 400 with the reason when a stack cannot be brought down (#5628, `jmrplens`)
- Answer 400 with the reason when Docker refuses a service change (#5832, `jmrplens`)
- Apply generic resource reservations when deploying stacks (#5731, `jmrplens`)
- Keep the mode of global services in the service answer (#5709, `jmrplens`)
- Accept configs and secrets created without labels (#5848, `jmrplens`)
- Sort tasks, stacks, services, and nodes by the column clicked (#5822, `jmrplens`)
- Block self-upgrade of Docker Swarm services (#5704, `kmendell`)
- Use the pairing permission for node agent deployment (#5883, `kmendell`)
- Replace large group memberships and role assignments on SQLite (#5720, `kmendell`)

### Containers, Images, and Prune
- Log lifecycle success after the action succeeds (#5642, `kmendell`)
- Drop expired auto-heal restart history for removed containers (#5661, `kmendell`)
- Remove scan records for images deleted by system prune (#5624, `kmendell`)
- Keep Arcane's tools and Rustic images on every prune path (#5691, `kmendell`)
- Stop scheduled pruning from deleting Podman's default network (#5681, `kmendell`)
- Drop the update of a tag that moved to another image (#5844, `jmrplens`)
- Clear a removed tag's update when checking a single image (#5866, `kmendell`)
- Fail container update and bulk start/stop when the action failed in the CLI (#5733, `jmrplens`)
- Answer 400 when Docker refuses a request as forbidden (#5636, `jmrplens`)
- Answer 400 with the reason when a container or resource reference is invalid (#5887, `kmendell`)
- Validate Docker resource references before lookups (#5887, `kmendell`)

### Notifications
- Set the title of Gotify and Pushover update notifications (#5702, `jmrplens`)
- Escape deployment notifications for Telegram (#5834, `jmrplens`)
- Explain Pushover emergency priority (#5860, `kmendell`)
- Stop notification sends when the caller cancels or times out (#5861, `kmendell`)
- Respect the Gotify header switch and use current shoutrrr TLS keys (#5859, `kmendell`)
- Let a saved ntfy provider drop its password and return to the default host (#5734, `kmendell`)
- Answer 400 when a notification config has fields of the wrong type (#5651, `jmrplens`)
- Stop general settings from saving job schedules that never reach the scheduler (#5687, `kmendell`)

### Plugins
- Accept uppercase checksums when installing from a registry (#5764, `kmendell`)
- Run after hooks when the user disconnects (#5765, `kmendell`)
- Stop plugins from deadlocking Arcane with `syncEnvironment` (#5769, `kmendell`)
- Install large plugins over slow connections (#5774, `kmendell`)
- Remove uninstalled plugins from disabled agents once enabled (#5777, `kmendell`)
- Stop plugins when their permissions are removed from the file (#5771, `kmendell`)
- Retry unavailable plugins when settings change (#5775, `kmendell`)
- Stop passing Arcane's secrets to plugin processes (#5772, `kmendell`)
- Treat an empty `plugins.yaml` like a missing one (#5768, `kmendell`)
- Keep hand-edited registries when changing a registry (#5766, `kmendell`)
- Keep a plugin running when a request is cancelled mid-write (#5763, `kmendell`)
- Stop retrying uninstalls on agents with a different plugin (#5767, `kmendell`)
- Remove plugin roles on uninstall and stop recreating deleted ones (#5776, `kmendell`)
- Update installed plugins without losing their settings (#5779, `kmendell`)
- Group plugin rows and UI across environments (#5786, `kmendell`)
- Keep only current-platform plugin binaries on agents (#5787, `kmendell`)
- Stop plugin frames from flickering while loading (#5808, `kmendell`)

### Dashboard, Metrics, and Environments
- Keep a disconnected stats sampler from overwriting newer stats (#5674, `kmendell`)
- Stop disconnected samplers from overwriting the CPU reading (#5723, `kmendell`)
- Compare container events with full Temporal.Instant precision (#5851, `tuandinh0801`)
- Fit the agent widget at 8x4 and stop showing a future "Last seen" (#5868, `kmendell`)
- Keep a remote environment's error status, reason, and field (#5807, `jmrplens`)
- Answer 503 with the reason when syncing an unreachable environment (#5630, `jmrplens`)
- Answer 400 when a federated credential names an unknown environment (#5653, `jmrplens`)
- Delete secret providers scoped only to a deleted environment (#5680, `kmendell`)
- Stop losing container samples when Docker stats are slow (#5878, `kmendell`)
- Keep variable sync status after resource and backup policy syncs (#5683, `kmendell`)
- Load the findings list when environments have thousands of findings (#5836, `kmendell`)
- Record cancelled image builds as failed (#5693, `jmrplens`)
- Report a failed run when any environment fails in a multi-environment update (#5682, `kmendell`)
- Skip target confirmation after a self-update trigger (#5608, `kmendell`)
- Recheck owner permissions before running webhook actions (#5647, `kmendell`)
- Drop the image pull planner that production never ran (#5625, `kmendell`)
- Route all Docker image pulls through one shared pull (#5621, `kmendell`)
- Resolve the volume helper image in one shared place (#5622, `kmendell`)
- Pull vulnerability-gated updates once (#5623, `kmendell`)
- Reuse the image service for local image checks in containers (#5620, `kmendell`)
- Pull project images through deployment image operations (#5616, `kmendell`)
- Create GitOps-linked projects in one transaction (#5618, `kmendell`)
- Block self-redeploy across all update paths (#5617, `kmendell`)
- Keep the stats file in place and fail cleanly when a container-level stats read fails (#5878, `kmendell`)
- Keep environment-level secret providers scoped to their environment (#5680, `kmendell`)
- Delete the unused system prune service method (#5678, `kmendell`)
- Use the image pull planner removal and the single shared path for pulls (#5625, `kmendell`)
- Decrypt provider state only when needed (#5668, `kmendell`)
- Keep Pushover and Gotify titles consistent (#5702, `jmrplens`)
- Stop plugin-triggered stats from writing unchanged values (#5675, `kmendell`)
- Keep the agent update dialog's log viewer in sync with the operation (#5703, `kmendell`)

### Frontend and API
- Remove the "check duplicate" option from network create (#5634, `jmrplens`)
- Accept editor autocomplete with Tab (#5679, `kmendell`)
- Accept editor autocomplete with Enter (#5875, `kmendell`)
- Keep untouched settings when saving a container edit (#5698, `jmrplens`)
- Count pasted env lines with an invalid key as unparsed (#5736, `jmrplens`)
- Widen the About dialog so the image digest fits (#5788, `kmendell`)
- Skip workspace rename when the name is unchanged (#5781, `Mczubi`)
- Show why an image upload failed and keep the file (#5830, `jmrplens`)
- Keep host temperatures when a single sensor fails (#5782, `GiulioSavini`)
- Run admin notifications commands once against the manager (#5828, `jmrplens`)
- Fix the WebSocket handlers' request context so they match REST (#5885, `kmendell`)
- Escape job and node IDs in remote request paths (#5886, `kmendell`)
- Use the pairing permission for node agent deployment (#5883, `kmendell`)
- Use the correct request context for WebSocket handlers (#5885, `kmendell`)
- Ignore malformed filters in the activity list (#5727, `kmendell`)
- Keep a moved sidebar widget's layout stable (#5802, `kmendell`)
- Keep the frontend in step with the backend's plugin state (#5770, `kmendell`)

## Refactors and Maintenance
- Use an updated constant with derived values (1f694d0, `kmendell`)
- Use class arrays instead of `class:` directives (6677e3b, `kmendell`)
- Redesign the agent update dialog with a log viewer (#5703, `kmendell`)
- Remove the unused plugin registry setting and message (#5773, `kmendell`)
- Handle plugin replies in one place (#5770, `kmendell`)
- Delete the unused system prune service method (#5678, `kmendell`)
- Drop the image pull planner that production never runs (#5625, `kmendell`)
- Document plugin code execution as out of scope in the security policy (#5761, `kmendell`)
- Add a vulnerability report template and prefer GitHub advisories (#5884, `kmendell`)
- Require the affected package in the vulnerability report template (fb9c617, `kmendell`)
- Move the affected package field to a note in the vulnerability template (9bc22af, `kmendell`)
- Prune flaky and low-value backend tests (#5874, `kmendell`)

---


## 3.4.2

_2026-12-21_

> [!NOTE]
> This release fixes slow paths across the frontend, backend, and database, with most changes reducing redundant queries, repeated lookups, and unnecessary re-renders. It also resolves bugs in agent tunnels, Swarm operations, backups, volumes, secret variables, and API error responses.

### Frontend

- Memoize container table selection lookups (#5496) (`kmendell`)
- Compare root revalidation against cached query data (#5498) (`kmendell`)
- Apply saved container preferences on first list request (#5501) (`kmendell`)
- Share workspace tree grouping and sorting (#5502) (`kmendell`)
- Batch diagnostic log updates per animation frame (#5505) (`kmendell`)
- Render log HTML lazily per row (#5536) (`kmendell`)
- Track container stats history only when needed (#5515) (`kmendell`)
- Batch unavailable feature marking across environments (#5514) (`kmendell`)
- Batch feature store updates across environments (#5558) (`kmendell`)
- Drop feature state for removed environments (#5518) (`kmendell`)
- Sweep stale virtualizer item size cache entries (#5517) (`kmendell`)
- Use TanStack rowsById for table display entries (#5538) (`kmendell`)
- Avoid duplicate row copies in grouped container lists (#5527) (`kmendell`)
- Rebuild activities once per snapshot refresh (#5519) (`kmendell`)
- Index activities by id during snapshot reconcile (#5545) (`kmendell`)
- Cache effective permissions per user snapshot (#5525) (`kmendell`)
- Cache parsed compose YAML per editor document (#5528) (`kmendell`)
- Reuse shared podman status query on dashboard (#5531) (`kmendell`)
- Dedupe podman kube sources with a Set (#5562) (`kmendell`)
- Parse SSE stream chunks by line instead of by character (#5557) (`kmendell`)
- Match project query events without scanning cache (#5556) (`kmendell`)
- Invalidate only affected container update queries (#5544) (`kmendell`)
- Invalidate change queries in a single pass (#5560) (`kmendell`)
- Invalidate environment settings queries in one pass (#5561) (`kmendell`)

### Database and Queries

- Add lower(email) index on users (#5503) (`kmendell`)
- Add events environment/severity index (#5511) (`kmendell`)
- Add index and union query for recent events by type (#5522) (`kmendell`)
- Map event records inline when paginating (#5530) (`kmendell`)
- Batch insert events in one query (#5566) (`kmendell`)
- Use static SQL for container and project history (#5529) (`kmendell`)
- Index vulnerability ignore match columns (#5564) (`kmendell`)
- Skip total recount for unfiltered vulnerability list (#5568) (`kmendell`)
- Preallocate merged environment page slice (#5500) (`kmendell`)
- Prune activity store state for removed activities (#5497) (`kmendell`)

### Metrics and Environments

- Batch project ID lookups when sampling container metrics (#5499) (`kmendell`)
- Re-query oldest metric sample each prune pass (#5565) (`kmendell`)
- Skip relaying unchanged environment change cursors (#5563) (`kmendell`)
- Load global admins once per LDAP sync (#5504) (`kmendell`)

### Docker, Swarm, and Podman

- Check swarm hostname access once per batch (#5508) (`kmendell`)
- Reuse status query for environments selection (#5513) (`kmendell`)
- Fetch nodes, networks, and tasks concurrently (#5571) (`kmendell`)
- Coalesce concurrent network list calls (#5569) (`kmendell`)
- Coalesce concurrent runtime detection probes (#5533) (`kmendell`)

### Projects, GitOps, and Templates

- Share status and count persistence (#5540) (`kmendell`)
- Reuse planned checkout for bidirectional push (#5535) (`kmendell`)
- Share one variable load across sync batches (#5537) (`kmendell`)
- Skip unchanged local template syncs (#5506) (`kmendell`)
- Share image inspects and skip redundant compose pulls (#5524) (`kmendell`)

### Images, Builds, and Vulnerabilities

- Cache source build lookups per container inventory (#5507) (`kmendell`)
- Filter protected builds in memory when pruning history (#5520) (`kmendell`)
- Cache image platform inspections per scan (#5526) (`kmendell`)
- Filter already-patched scans in a single query (#5523) (`kmendell`)
- Prioritize unchecked CVEs in EPSS sync query (#5539) (`kmendell`)
- Reuse image inventory for environment summary (#5541) (`kmendell`)

### Backups and Volumes

- Reuse snapshot listing from repository open (#5510) (`kmendell`)
- Use set lookup when discovering known snapshots (#5532) (`kmendell`)
- Use map lookups when finding orphaned backups (#5567) (`kmendell`)
- Read workspace files into a presized buffer (#5512) (`kmendell`)

### Notifications

- Batch scan live activities and delay short ones (#5570) (`kmendell`)

### Fixes

- Resolve projects by name before fetching details in the CLI (#5509) (`kmendell`)
- Forget agent tunnel state when an environment is deleted (#5543) (`kmendell`)
- Send Live Activities for all environments (#5542) (`kmendell`)
- Skip client certificate requests for browser TLS handshakes (#5572) (`kmendell`)
- Keep secret variables in memory only (#5573) (`kmendell`)
- Validate the user form password against the configured minimum length (#5559) (`kmendell`)
- Name the manager user when an agent activity is cancelled (#5553) (`jmrplens`)
- Refuse an invalid swarm stack name before saving its source (#5547) (`jmrplens`)
- Name swarm tasks and report only their real errors (#5549) (`jmrplens`)
- Keep the reason when swarm init or leave fails (#5576) (`jmrplens`)
- Read the agent's deploy stream in remote project webhooks (#5578) (`jmrplens`)
- Ignore idle browse helpers when reporting a volume in use (#5551) (`jmrplens`)
- Answer 503 with the reason when a tested environment is unreachable (#5555) (`jmrplens`)
- Answer 404 for a backup of a volume that does not exist (#5580) (`jmrplens`)
- Answer 409 when a group IdP mapping already exists (#5584) (`jmrplens`)
- Upload empty files to the build workspace (#5582) (`jmrplens`)

---


## 3.4.1

_2026-12-19_

> [!NOTE]
> This release fixes GitOps sync limits, secret provider refreshes, image update checks, log viewing, S3 uploads, and several platform issues, and it adds a broad set of performance improvements to lists, logs, and database queries.

### GitOps and Secrets

- Apply configured sync limits to existing syncs (#5458) (`kmendell`)
- Refresh secret providers on a schedule (#5462) (`kmendell`)
- Add a "refresh all providers" button to the secrets page (#5468) (`kmendell`)

### Images and Updates

- Check every local image tag alias for updates (#5473) (`kmendell`)
- Allow selecting the tools image version (#5471) (`kmendell`)

### Logs and Frontend

- Virtualize operation watch log lines to cap memory use (#5476) (`kmendell`)
- Resume project watch logs after reconnect (#5477) (`kmendell`)
- Hide recovered repeated failures from the attention list (#5464) (`kmendell`)

### Agents, Storage, and Platform

- Resync agent variables immediately on tunnel reconnect (#5467) (`kmendell`)
- Reclaim leftover actor host registration on startup (#5459) (`kmendell`)
- Send MD5 checksums for S3 uploads to support Object Lock (#5470) (`kmendell`)
- Report volume workspace ACFS check failures as 503 (#5472) (`kmendell`)
- Disable disk usage and stats by default on QNAP Docker (#5466) (`kmendell`)
- Copy the scanned map when replacing the compose name cache (#5463) (`kmendell`)

### Performance

Backend:

- Add an activity list order index (#5480) (`kmendell`)
- Stream vulnerability risk rows instead of loading them all (#5478) (`kmendell`)
- Cache slim inspect metrics for container resources (#5481) (`kmendell`)
- Bound project runtime image inspections across projects (#5483) (`kmendell`)
- Batch user list role, group, and permission queries (#5482) (`kmendell`)
- Load image update records for the current page only (#5484) (`kmendell`)
- Decode Rustic snapshot listings in a single pass (#5485) (`kmendell`)
- Return volume container names in the detail response (#5486) (`kmendell`)
- Batch role and group count queries in list endpoints (#5488) (`kmendell`)
- Batch image update notified writes (#5489) (`kmendell`)
- Reuse the known total when paginating GitOps syncs (#5490) (`kmendell`)

Frontend:

- Build log viewer display entries incrementally (#5479) (`kmendell`)
- Derive environment store values once (#5487) (`kmendell`)

---


## 3.4.0

_2026-12-18_

> [!NOTE]
> This release adds metrics history, host temperature monitoring, threshold alerts, compose revision history with restore, automated image patch refresh and deploy, GitOps drift checks, and notifications for container OOM kills, crashes, and failing health checks. This release also fixes security hardening across API keys, WebSocket origins, webhooks, and project file access, along with registry retry behavior and Podman and Quadlet compatibility.

### Agents and monitoring
- Add metrics history, host usage in the agents list, and threshold alerts (#5254) (`cristhianwon`)
- Add a dedicated agent listener and agent URL settings (#5353) (`kmendell`)
- Track the swarm manager for worker agents and retire departed ones (#5358) (`kmendell`)
- Show live host stats in the agents table (#5363) (`kmendell`)
- Let the agents table name column size to its content (#5361) (`kmendell`)
- Add host CPU, memory, and disk temperature monitoring (#5354) (`thiagoalcav`)
- Notify on container OOM kills, crashes, and failing health checks (#5326) (`Mczubi`)
- Report the live swarm state in swarm status (#5372) (`jmrplens`)
- Add a dashboard network widget and disk thresholds (#5410) (`kmendell`)
- Add column visibility to the dashboard environments table (#5384) (`kmendell`)

### Containers and images
- Attach to the container main process terminal (#5355) (`kmendell`)
- Add automated image patch refresh and deploy (#5366) (`kmendell`)
- Prune the old image after a successful update (#5393) (`kmendell`)
- Keep the local image when a service pull fails (#5349) (`kmendell`)
- Prevent failed patch deployments from auto-redeploying (#5418) (`kmendell`)
- Retry image pulls on registry rate limits (#5412) (`kmendell`)
- Use exponential backoff for short registry retry-after values (#5409) (`kmendell`)
- Skip the registry fallback on daemon DNS lookup errors (#5364) (`kmendell`)

### Projects, GitOps, and backups
- Add compose revision history with restore (#5382) (`kmendell`)
- Add GitOps drift checks, git credentials, and webhook targets (#5389) (`kmendell`)
- Add a custom commit message and default backup folder for GitOps syncs (#5444) (`kmendell`)
- Honor the compose override in directory git syncs (#5350) (`kmendell`)
- Push the new branch when the backup commit is empty (#5344) (`kmendell`)
- Back up external bind mounts in project backups (#5385) (`kmendell`)
- Add external secret sources for variables (#4861) (`kmendell`)
- Support the raw env_file format in compose projects (#5443) (`kmendell`)
- Stop volume helpers before removing project volumes (#5378) (`jmrplens`)
- Create the default builds directory at startup (#5368) (`jmrplens`)
- Match exact bind mount options and dotdot-prefixed child paths (#5439) (`751836594`)

### Podman and Quadlet
- Add Quadlet preview, journal, and editor checks (#5390) (`kmendell`)
- Copy rustic secrets into the secrets volume on Podman (#5351) (`kmendell`)
- Reload systemd when a Quadlet unit is not loaded (#5432) (`kmendell`)
- Use pod network mode for backup containers on Podman (#5433) (`kmendell`)
- Translate group_add keep-groups for Podman compose (#5431) (`kmendell`)

### Security and authentication
- Require project export permission to read upload chunks (#5341) (`kmendell`)
- Cap generic webhook response body reads (#5343) (`kmendell`)
- Invalidate the token cache when passkey MFA changes (#5345) (`kmendell`)
- Validate WebSocket origin scheme and host (#5342) (`kmendell`)
- Relax scheme checks in WebSocket origin validation (#5416) (`kmendell`)
- Block service accounts from interactive-only auth features (#5347) (`kmendell`)
- Bind environment API keys to their own environment (#5359) (`kmendell`)
- Attribute proxied agent actions to the manager user (#5408) (`kmendell`)
- Reject Quadlet edits outside the Podman install directory (#5411) (`kmendell`)
- Prevent whitespace from bypassing Trivy token re-entry (#5445) (`kmendell`)
- Move generated TLS certs and push signing to ML-DSA-87 (#5365) (`kmendell`)
- Handle legacy mobile push keys and surface a repair warning (#5417) (`kmendell`)

### Notifications and settings
- Add custom HTML templates for notification emails (#5397) (`cristhianwon`)
- Prepend the default scheme to schemeless webhook URLs (#5448) (`751836594`)
- Strip S3 endpoint URL schemes case-insensitively (#5449) (`751836594`)
- Add build defaults and a panel layout to environment settings (#5399) (`kmendell`)
- Revamp automations settings into per-job panels (#5398) (`kmendell`)

### User interface
- Link the image on the container detail overview (#5339) (`MaxWang007`)
- Link event log resources to their detail pages (#5325) (`Mczubi`)
- Redesign the updates overview with an activity chart and failures (#5446) (`kmendell`)
- Reorder project tabs and improve the workspace layout on smaller screens (#5383) (`kmendell`)
- Prevent the project compose editor from collapsing at high zoom (#5392) (`ptyork`)
- Give icon-only buttons accessible names and tooltips by default (#5401) (`ptyork`)
- Prevent the update status popover from clipping on narrow screens (#5436) (`kmendell`)

### API, logging, and reliability
- Return 400 when an API key, template, or webhook name is missing (#5374) (`jmrplens`)
- Keep early cancels of handler activities from being lost (#5371) (`jmrplens`)
- Take the sort column from the model field (#5376) (`jmrplens`)
- Parse RFC3339 offset timestamps and empty timestamped log lines (#5450) (`751836594`)

### Internal
- Migrate git operations to go-git v6 (#5362) (`kmendell`)
- Migrate cenkalti/backoff from v5 to v7 (23edf7d) (`kmendell`)
- Replace stretchr testify with go-openapi testify (#5388) (`kmendell`)
- Bump kit modules and use their consolidated types (#5394) (`kmendell`)
- Bump the builds module to v0.6.5 (#5386) (`kmendell`)
- Alias internal domain imports as `<domain>Internal` (#5387) (`kmendell`)
- Reduce backend test memory by releasing services and DBs (#5360) (`kmendell`)

---


## 3.3.1

_2026-12-11_

> [!NOTE]
> This release fixes project deployment and volume handling, along with several storage and container list issues. It also refreshes the UI with new fonts, icons, and consistent page headers.

### Projects

- Honor the `build` directive when deploying projects (#5336) (`kmendell`)
- Copy project volumes before moving the project directory (#5330) (`kmendell`)

### Containers and Storage

- Keep disk usage fresh and speed up container list paging (#5320) (`kmendell`)
- Replace stale Trivy containers that block slot names (#5328) (`kmendell`)
- Remove backup progress banners and simplify storage stats (#5321) (`kmendell`)

### Releases

- Show the GitHub release notes link when no release is found (#5329) (`kmendell`)

### UI

- Use the Mona Sans Display and Mona Sans Mono fonts (#5327) (`kmendell`)
- Use the Solar icon set across frontend icons (#5332) (`kmendell`)
- Update the Docker brand icon to the simple-icons logo (#5335) (`kmendell`)
- Make page header padding and titles consistent (#5337) (`kmendell`)

---


## 3.3.0

_2026-12-10_

> [!NOTE]
> This release adds a global quick search palette, a global agent filter, an update history overview, group-by-environment for the containers table, force updates for swarm services and stacks, and backup and restore for PostgreSQL system databases.
> It also fixes a broad set of issues across auto-update, GitOps, swarm, Podman, and authentication, and adds unsaved-changes and confirmation prompts throughout the UI.

### Navigation and search

- Added a global quick search palette that searches all resources, with a sidebar button to open it (#5291, #5295, #5298, `kmendell`)
- Added a global agent filter in the sidebar, moved beside the logo as an icon button, with agents toggled individually and the agent column hidden when only one agent exists (#5282, `kmendell`; 4467bc598f, 022e7cff6a, `kmendell`)
- Filter containers by status from the stat cards (#5286, `kmendell`)
- Added group by environment to the containers table and moved group-by options into their own menu (#5296, #5301, `kmendell`)
- Apply the environment filter to events and add a clear-all option (#5313, `kmendell`)

### Logs and terminals

- Pause log autoscroll when scrolled up (#5285, `kmendell`)
- Wrap long log lines instead of overflowing (#5271, `kmendell`)
- Raise the log line cap to match the tail setting (#5272, `kmendell`)
- Show log search on mobile (#5287, `kmendell`)
- Colorize the agent update log viewer (#5297, `kmendell`)
- Keep container logs, swarm logs, quadlet logs, and the container shell session across tab switches (#5289, #5312, #5275, `kmendell`)
- Keep the server logs stream open past entries it cannot encode (#5251, `jmrplens`)

### Updates and images

- Added an overview tab summarizing container update history (#5227, `kmendell`)
- Added hover tooltips to the updates trend chart (#5233, `kmendell`)
- Show row actions as inline icon buttons and remove the summary stat cards from the updates page (#5200, #5306, `kmendell`)
- Show affected stacks and containers for images (#5122, `ahlner`)
- Drop deleted containers from Needs attention (#5221, `MaxWang007`)
- Flag release-tag agents behind the manager as updatable (#5252, `kmendell`)
- Freeze the newest digest and skip opted-out containers in auto-update (#5182, `kmendell`)
- Pass image check results into the auto-update apply step (#5235, `kmendell`)
- Keep auto-update busy while source updates are pending (#5245, `kmendell`)
- Skip up-to-date environments in update all (#5205, `kmendell`)
- Pull the latest image tags during redeploy under the missing pull policy (#5230, `kmendell`)
- Rebuild Git-built images when their upstream changes (#5218, `EthanC`)
- Use Docker daemon registry mirrors for image lookups (#5269, `kmendell`)

### Containers and volumes

- Resolve stale network mode when recreating containers (#5274, `kmendell`)
- Copy Rustic secrets through a holder volume (#5201, `kmendell`)
- Keep Arcane's internal volumes when deleting a container with its volumes (#5250, `jmrplens`)
- Keep other instances' volume helpers in the startup cleanup (#5262, `jmrplens`)
- Remove another instance's abandoned Rustic secrets volumes (#5284, `jmrplens`)
- Cache volume sizes and measure them in the background (#5147, `neurekadev`)
- Keep Windows bind mount paths intact in compose loading (#5270, `kmendell`)
- Reject unknown system prune modes (#5261, `jmrplens`)

### Podman

- Fetch disk usage without the dead state filter (#5198, `kmendell`)
- Normalize disk usage image rows (#5231, `kmendell`)
- Detect Podman containers and prefer agent labels for self lookup (#5268, `kmendell`)

### GitOps

- Added a redeploy policy with a never option (#5202, `kmendell`)
- Keep the sync baseline when switching to a descendant branch or when the branch switch check fails (#5232, #5257, `kmendell`)
- Name the unwritable projects directory in sync errors (#5234, `kmendell`)
- Allow tag updates for bidirectional GitOps projects (#5276, `kmendell`)
- Keep git repositories used by gitops syncs when syncing from the manager (#5249, `jmrplens`)
- Reject unknown git repository auth settings (#5263, `jmrplens`)

### Swarm

- Keep image platforms when a stack update reuses its digest (#5214, `Laval13`)
- Decode service update specs with duration nanoseconds (#5228, `kmendell`)
- Load global variables and COMPOSE_FILE into stacks, and honor COMPOSE_FILE and env files in stack deploys (#5215, #5240, `Laval13`, `kmendell`)
- Cap the stack table preference keys and payload size (#5255, `kmendell`)
- Added force update for swarm services and stacks (#5314, `kmendell`)

### Backups

- Show backup storage statistics on the backups page (#5065, `neurekadev`)
- Verify a recovery key against every backup repository (#5112, `neurekadev`)
- Back up and restore PostgreSQL system databases (#5316, `kmendell`)
- Allow removing S3 destinations whose bucket is gone (#5281, `kmendell`)

### Security, authentication, and agents

- Sign agent mTLS and TLS certificates with ML-DSA-87 (#5229, `kmendell`)
- Sanitize agent certificate DNS names to a single label (#5267, `kmendell`)
- Lock legacy agent CA retirement and end trust on restart (#5253, `kmendell`)
- Invalidate the user cache after passkey MFA changes (#5241, `kmendell`)
- Sync OIDC name and email on every login (#5256, `kmendell`)
- Refuse disabled users before passkey, recovery, and OIDC logins (#5280, `jmrplens`)
- Drop the runtime identity in-process instead of re-executing (#5187, `kmendell`)
- Enable template registries created without the enabled field (#5279, `jmrplens`)

### Unsaved changes and confirmations

- Warn before leaving pages with unsaved edits, including volume, Podman kube and quadlet, and role editors (#5266, #5307, #5311, #5305, `kmendell`)
- Guard unsaved group edits and confirm IdP mapping deletes (#5309, `kmendell`)
- Confirm before removing mobile notification devices, template registries, and destructive swarm node actions, and before leaving swarm or rotating join tokens (#5273, #5304, #5303, #5302, `kmendell`)
- Return to login when cancelling the OIDC MFA challenge (#5308, `kmendell`)
- Show pull policy in the project redeploy confirmation (#5290, `kmendell`)

### Interface and configuration

- Store UI preferences on the user account in the database (#5193, `kmendell`)
- Accept host:port in ARCANE_LISTEN (#5226, `kmendell`)
- Adjust shell background and glass tint (#5181, `kmendell`)
- Add system font fallbacks before CJK in font stacks (#5188, `kmendell`)
- Seed the project editor from cached project detail (#5189, `kmendell`)
- Disable editor popups on touch devices (#5288, `kmendell`)
- Always name environments in the containerd store warning (#5310, `kmendell`)
- Show role and environment names on the account page (#5315, `kmendell`)
- Prevent double saves on role edits (#5305, `kmendell`)

---


## 3.2.1

_2026-12-01_

> [!NOTE]
> This release fixes security hardening across auth, agents, and project paths, along with backup reliability, GitOps redeploys, and frontend responsiveness. It also includes performance work and removes dead code.

## Security

- Block self password changes through the user update endpoint (#5083) (`kmendell`)
- Rate limit password change, reauth, OIDC device code, and token endpoints (#5093, #5119) (`kmendell`)
- Sign OIDC state and require a nonce on callback (#5104) (`kmendell`)
- Compare cached agent tokens in constant time (#5089) (`kmendell`)
- Limit unauthenticated agent tunnel register message size (#5084) (`kmendell`)
- Keep Rustic secrets out of the container environment (#5085) (`kmendell`)
- Enforce the upload size limit on legacy multipart uploads (#5088) (`kmendell`)
- Reject git repository URLs with embedded passwords (#5090) (`kmendell`)
- Reject project paths outside configured roots (#5135) (`kmendell`)
- Refuse to remove the projects root when destroying a project (#5133) (`kmendell`)
- Close websockets when their session is revoked (#5120) (`kmendell`)
- Answer invalid proxy actions with 400 instead of 403 (#5050) (`WTFitsmemyself`)
- Answer 404 or 405 for unmapped proxied routes instead of 403 (#5109) (`kmendell`)

## Backups

- Exclude buildx volumes from volume backup schedules (#5063) (`neurekadev`)
- Let global project backup schedules exclude volumes (#5057) (`neurekadev`)
- Bump Rustic to v0.12.0 for its prune data-loss fix (#5077) (`neurekadev`)
- Pass OPENDAL_ENABLE_VIRTUAL_HOST_STYLE to Rustic (#5108) (`aloneangel45`)
- Apply the SELinux label=disable fallback to the system recovery helper (#5145) (`aloneangel45`)
- Time out env restore after a cancelled validation (#5087) (`kmendell`)
- Run global project backups on remote environments (#5106) (`kmendell`)

## Agents and Environments

- Serve the agent health check over a unix socket (#5072) (`kmendell`)
- Show agents that fail requests as not responding (#5126) (`kmendell`)
- Keep the first agent disconnect reason and record lost connections (#5130) (`kmendell`)
- Stop the websocket fallback on agent registration rejection (#5142) (`kmendell`)
- Include all containers in environment automations (#5160) (`kmendell`)
- Mark row environment fields read-only in the API schema (#5170) (`jmrplens`)
- Warn when the projects directory is not mounted into the container (#5173) (`kmendell`)

## Projects, GitOps, and Scheduling

- Resolve ECR registry credentials for the image update check (#5053) (`btajuddin`)
- Try every matching registry credential when pulling images (#5080) (`kmendell`)
- Respect the pull policy when redeploying projects (#5116) (`kmendell`)
- Redeploy GitOps projects after pushing local compose edits (#5110) (`kmendell`)
- Skip disabled repositories in GitOps syncs (#5172) (`kmendell`)
- Finish project rollback when the request is cancelled (#5132) (`kmendell`)
- Delete project image updates when destroying a project (#5098) (`kmendell`)
- Skip auto-heal restarts for containers being updated (#5095) (`kmendell`)
- Validate cron schedules the way the scheduler parses them (#5086) (`kmendell`)
- Reschedule cleanup jobs when their intervals change (#5094) (`kmendell`)
- Prune old image patch history during event cleanup (#5099) (`kmendell`)
- Allow dot-prefixed file names in git path validation (#5100) (`kmendell`)
- Record local activity tracking and align project update permissions in webhooks (#5049) (`aloneangel45`)
- Report compose load errors in the project update check (#5169) (`jmrplens`)
- Store explicit zero sync limits and backupOnSave on create (#5168) (`jmrplens`)

## Frontend

- Defer and frame-budget table row mounting to cut navigation and click lag (#5105, #5113) (`kmendell`)
- Open backups pages without waiting for backup history (#5061) (`neurekadev`)
- Match the markdown preview toggle to editor controls (#5079) (`neurekadev`)
- Allow deleting binary files in workspaces (#5125) (`neurekadev`)
- Keep a later edit from being hidden by a deleted new file (#5137) (`neurekadev`)
- Keep an edit to a file renamed into a deleted path (#5157) (`fuadsn`)
- Stage edited text on every overwrite upload of a file (#5158) (`fuadsn`)
- Show a message when a log stream has no output yet (#5162) (`kmendell`)
- Warn when image patching lacks the containerd store (#5174) (`kmendell`)

## Performance

- Dedupe compose file and env reads in project details (#5144) (`kmendell`)
- Batch container icon metadata and update info per page (#5152) (`kmendell`)
- Remove the stale topology cache and batch volume and sync lookups (#5153) (`kmendell`)
- Speed up slow e2e tests (#5151) (`kmendell`)

## Refactors, Tests, and Docs

- Remove dead auth, environment, OIDC, and agent tunnel code (#5103, #5140) (`kmendell`)
- Remove unused scheduler Reschedule methods (#5101) (`kmendell`)
- Remove unused CLI client and endpoint helpers (#5102) (`kmendell`)
- Remove unused ExtractRegistryHost and reuse retention days (#5118) (`kmendell`)
- Remove unused failure messages from project operations (#5143) (`kmendell`)
- Build project metadata env once per request (#5141) (`kmendell`)
- Embed the manager URL in agent enrollment tokens (#5131) (`kmendell`)
- Split timeouts into individual settings (#5161) (`kmendell`)
- Move the compose diagnostics helper into test utils (#5149) (`kmendell`)
- Consolidate shared frontend editors and byte formatting (#5148) (`kmendell`)
- Back up and restore volumes, projects, and the system with exact file checks in e2e tests (#5092) (`neurekadev`)
- Have agents read the contributing guidelines (#5117) (`neurekadev`)

---


## 3.2.0

_2026-11-27_

> [!NOTE]
> This release adds project and system backups that include volumes, group-based RBAC with resource-level permissions, and an opt-in mode for auto-update and auto-heal. It also fixes bugs across image updates, GitOps sync, and permission checks, and improves performance for image update scans and page loads.

### Backups
- Back up and restore projects with their volumes (#4995) by `neurekadev`
- Export and import projects with their volumes (#4888) by `neurekadev`
- Schedule project backups per project or globally (#4996) by `neurekadev`
- Back up Arcane only in system backups (#4997) by `neurekadev`
- Discover local backups after Arcane's data volume is lost (#4966) by `neurekadev`
- Retry locked project snapshots during GitOps backup (#5044) by `kmendell`
- Route project export, import, and transfer through the shared backup capture (#4999) by `neurekadev`
- Route volume backup and restore through the shared backup engine (#5000) by `neurekadev`
- Route Arcane backup and restore through the shared backup engine (#5001) by `neurekadev`
- Keep all backup schedules in the shared policy table (#5002) by `neurekadev`

### Access Control
- Add user groups and group role assignments (#5028) by `kmendell`
- Add resource-level permissions and edge forwarding (#5029) by `kmendell`
- Add OIDC/LDAP group claim mappings and a project picker (#5030) by `kmendell`
- Check upgrade permission in every environment an upgrade job targets (#4979) by `kmendell`
- Require permission in every environment for multi-environment actions (#4980) by `kmendell`
- Explain permission errors when project files are not writable (#5043) by `kmendell`

### Image Updates and Registries
- Add opt-in mode for auto-update and auto-heal (#4947) by `Tim-Sc`
- Speed up image update scanning across registries (#4970) by `kmendell`
- Reuse digests and cache registry auth during update checks (#4972) by `kmendell`
- Skip update tags that have no matching platform (#4991) by `kmendell`
- Update projects from webhooks and the CLI only when a new image exists (#4982, #4985) by `neurekadev`
- Cap the daemon digest fallback to half the remaining deadline (#5023) by `kmendell`
- Report rejected registry credentials as bad requests (#4968) by `kmendell`
- Skip pulling images that Compose builds produce (#4953) by `kmendell`
- Update image tag variables in .env instead of rewriting compose.yaml (#5009) by `neurekadev`
- Update follower services when an image variable changes (e93232a) by `kmendell`

### GitOps and Projects
- Harden webhook pagination, volume restores, and sync error handling (#4912) by `kmendell`
- Skip GitOps sync runs when the remote branch is unchanged (#4969) by `kmendell`
- Allow bidirectional GitOps sync without an existing project (#4987) by `kmendell`
- Clone build git refs, including tags, custom refs, and SHAs (#4950) by `kmendell`
- Support labeled project URLs in x-arcane.urls (#4931) by `kmendell`
- Create .env and override files from the file dialog (#4956) by `kmendell`
- Send only changed project files on save (#5008) by `TRPostma`
- Stop blocking Compose updates on schema validation errors (#5019) by `kmendell`
- Include restart dependents when namespacing Compose projects (#5046) by `kmendell`
- Render markdown files in workspace views (#5011) by `neurekadev`

### Containers and UI
- Add container terminal user and automatic shell selection (#4936) by `kmendell`
- Pretty-print well-known container and service labels (#4941) by `kmendell`
- Show Swarm task hostnames in the container list (#5012) by `martincortina`
- Add a build history shortcut to the build image page (#5014) by `huzky-v`
- Add missing bulk image pull and project destroy actions (#4914) by `kmendell`
- Show one summary toast for batched update results (#4937) by `kmendell`
- Show the first error in bulk action toasts (#5022) by `kmendell`
- Send Slack notifications through the shoutrrr service (#4938) by `kmendell`
- Move the update banner click handler to the tooltip trigger (#4935) by `kmendell`
- Stop project and container pages from reading stale route data (#4939) by `kmendell`
- Restore container-backed "used by" display for images (#4951) by `ahlner`
- Show processes on Podman when ps is missing (#4986) by `kralonur`
- Disambiguate duplicate PIDs in process table rows (#4976) by `kralonur`
- Skip running container sizes when loading disk usage (#4957) by `kmendell`
- Keep code editor text selection usable on touch devices (#4958) by `kmendell`
- Size the environments widget for the cards board view (#5027) by `kmendell`
- Detect the Arcane container on TrueNAS via mountinfo (#4959) by `kmendell`

### Platform and Performance
- Let the manager run without its own Docker with ARCANE_LOCAL_DOCKER_ENABLED (#4993) by `DominikZublasing`
- Harden Postgres schema timestamps and API key uniqueness (#4960) by `kmendell`
- Skip manager-only middleware, routes, and services on agents (#4992) by `kmendell`
- Lazy load editor language packs and split frontend chunks (#4973) by `kmendell`
- Batch image update activity messages and release links (#4978) by `kmendell`
- Reduce job status memory allocation spikes (#5041) by `kmendell`
- Cache disk usage and skip redundant Compose tag reconciliation (#5042) by `kmendell`
- Parallelize page loads and patch target inspection (#5048) by `kmendell`

### Dependencies and Refactors
- Bump copacetic to v0.3.0 (#4934) and v0.3.1 (#4961) by `kmendell`
- Remove duplicate function wrappers and update dependencies (7417206) by `kmendell`
- Use the kits semver module (0de0f9b) by `kmendell`
- Clean up UI elements (695d770) by `kmendell`

---


## 3.1.1.1

_2026-11-20_

- **`hide_hassio_containers` now does what it says.** The option existed and did nothing: Arcane listed every container on the host, checked Home Assistant's images for updates, and "Update All" or a prune could reach them. With the option on, which is the default, the containers Home Assistant manages are left out of Arcane's lists, events, update checks and bulk actions, and a prune spares them.
- **Arcane shows fewer containers after this update.** To see all of them again, turn the option off.
- It hides, it does not lock: a hidden container can still be reached by its ID.
- A container labelled `io.github.shobuprime.app-managed=true` is left out as well. An app that starts containers of its own can mark them this way.
- **With `traefik_enable` on, Arcane starts again, and the route leads to Arcane.** The shared route helper stopped on a variable that was not set, and since bashio runs scripts strictly, that stopped the app. And since 3.1.0.1 the route named the panel's internal port, which nothing outside the app can reach. It now names Arcane's own port as the host publishes it.

Same Arcane as 3.1.1.

## 3.1.1

_2026-11-20_

> [!NOTE]
> This release fixes several backup, container, and project issues, including overlapping scheduled backups now running in turn instead of being skipped. It also includes frontend fixes and refactors, including removing the ky HTTP client and migrating E2E tests to vite-plus.

### Backups and volumes

- Run overlapping scheduled system backups in turn instead of skipping them (#4876) (`neurekadev`)
- Run overlapping scheduled backups of the same volume in turn (#4879) (`neurekadev`)
- Restore a new volume's root owner and mode from the archive (#4887) (`neurekadev`)
- Skip missing volumes in project transfer and archive validation (#4893) (`kmendell`)
- Mount the Rustic CA bundle from the data directory instead of copying it into the container (#4875) (`neurekadev`)

### Containers, images, and environments

- Skip update checks for Podman localhost images (#4873) (`kmendell`)
- Clear the pending redeploy when Arcane refuses to redeploy itself (#4905) (`astronaute77`)
- Show unreachable picked environments inline instead of erroring (#4908) (`kmendell`)

### Projects

- Support Compose job runs in projects (#4877) (`kmendell`)

### Frontend

- Quote download filenames and fix the share download flow (#4871) (`kmendell`)
- Align table row action button and hover corners (#4882) (`kmendell`)
- Align container create and edit page headers (#4892) (`kmendell`)
- Set up frontend telemetry reactively instead of blocking load (#4891) (`kmendell`)

### Refactors

- Clean up frontend queries and remove the ky HTTP client (5 commit 4fbe070017b6bc82119aeabd6ee0003dd4544125) (`kmendell`)
- Migrate Playwright E2E tests to the vite-plus test runner (#4896) (`kmendell`)

---


## 3.1.0.2

_2026-11-19_

> _App changes:_ Creating a project works again on installs from early 2026. Those had `/opt/arcane/data/projects` stored as the projects directory, a folder Arcane can no longer create: the log read `mkdir /opt/arcane/data: permission denied` and creating a project failed. On its first start this release changes that stored path to `/app/data/projects`, where Arcane keeps projects today, and says so in the log. A path you chose yourself is left alone. `/builds`, where Arcane prepares image builds, now exists too. Nothing changes for newer installs. Arcane itself is unchanged at 3.1.0.

## 3.1.0.1

_2026-11-19_

> _App changes:_ The sidebar panel works. Arcane expects to sit at the top of a site and has no setting for anything else, so inside Home Assistant the panel stayed blank (#55). A small proxy on the ingress port now adapts the page. Port 3552 still goes straight to Arcane. The panel has its own sign-in, separate from the direct address, so you sign in there once. What it cannot do is listed under "Sidebar panel" in the documentation. Arcane itself is unchanged at 3.1.0.

## 3.1.0

_2026-11-18_

> _App changes:_ The first Arcane 3 release this app ships; the notes for 3.0.0 and 3.0.1 follow below. Arcane 3 only starts with its settings under new `ARCANE_` names, which the app now passes. The database is upgraded in place on the first start and everything encrypted in it stays readable. You will need to sign in again. Projects and templates are now kept under `/data/arcane/data`, so they survive restarts and are in backups. A new install no longer starts with `arcane` / `arcane-admin`: Arcane generates the password and the app log shows it as `First login: ...`. Agents connected directly under Arcane 2 must be enrolled again from Arcane.

> [!NOTE]
> This release adds LDAP login with user sync, project copy and move between environments, and an adjustable background image blur. It also fixes agent request stalls, stricter API validation, and image update and prune handling.

### Features

- Add LDAP login and user sync (#4822) (`kmendell`)
- Add project copy and move between environments (#4838) (`kmendell`)
- Create missing external resources during project transfer (#4858) (`kmendell`)
- Add adjustable background image blur (#4865) (`kmendell`)
- Read image attestations from the local daemon first (28f9491) (`kmendell`)
- Track agent readiness with renewable leases (#4804) (`kmendell`)
- Aggregate environment data for remaining endpoints (#4829) (`kmendell`)

### Performance

- Reuse cached data for instant detail navigation (#4818) (`kmendell`)

### API

- Return 400 for malformed image references in the update check (#4815) (`jmrplens`)
- Return 400 for unknown updater scope types (#4814) (`jmrplens`)
- Return 400 for invalid swarm address pools and specs (#4816) (`jmrplens`)
- Return 400 for API key grants on unknown environments (#4813) (`jmrplens`)
- Compress JSON API responses with gzip (#4827) (`zichen0116`)
- Document GitOps sync and Git repository request fields (#4805) (`jmrplens`)
- Sort database lists by JSON field names (#4809) (`jmrplens`)

### Agents and Environments

- Unblock agent requests stalled by database cursors and environment lookups (#4832) (`kmendell`)
- Keep encoded path segments when proxying to agent environments (#4807) (`jmrplens`)
- Open the SQLite read pool in agent mode (#4855) (`kmendell`)
- List only environments with updates in the update-all plan (#4836) (`kmendell`)

### Image Updates and Pruning

- Retry short registry rate limits and remove schedule jitter (#4802) (`kmendell`)
- Tolerate already-removed images during prune (#4834) (`kmendell`)
- Refresh the version stream on image update events (#4860) (`kmendell`)
- Resume unsettled auto-update targets on retry (#4864) (`kmendell`)
- Fall back to the KEV mirror when the CISA feed fails (#4835) (`kmendell`)

### GitOps and Projects

- Preserve executable mode in GitOps backups (#4833) (`kmendell`)
- Skip rewriting unchanged Compose files on environment-only project save (#4850) (`MaxWang007`)

### Authentication

- Match federated issuers whose `iss` ends with a slash (#4811) (`jmrplens`)

### User Interface

- Prevent update-all dialog title text overlap (#4853) (`kmendell`)
- Wrap resource card footer metadata in grid view (#4854) (`kmendell`)
- Show specific labels for activity center entries (#4859) (`kmendell`)

### CI and Release

- Re-enable the GoReleaser announce step on release (#4798) (`kmendell`)
- Sync Crowdin translations through main before release (#4839) (`kmendell`)

---


## 3.0.1

_2026-11-15 upstream. Not shipped by this app: 3.1.0 carries its changes._

> [!NOTE]
> This release fixes agent-mode startup and performance problems, tightens certificate and update verification, and corrects several Docker, Swarm, and backup behaviors. Agents now skip manager-only work, and updates are always verified.

### Agent mode

- Skip manager-only scheduled jobs in agent mode (#4779, `gongloo`)
- Skip manager-only RBAC and OIDC backfills on agent startup (#4776, `gongloo`)
- Avoid redundant SQLite prepared statement cache and read pool on agent (#4778, `gongloo`)
- Strip CR and LF from agent tunnel values in logs (#4771, `kmendell`)

### Security and updates

- Reject legacy edge SPIFFE client certificates (#4795, `kmendell`)
- Remove the `newSelfUpdater` preview and always verify updates (#4773, `kmendell`)
- Bump `kit.getarcane.app/acfs` to v0.10.3 (#4796, `kmendell`)

### Docker and containers

- Time out Docker disk usage requests (#4774, `kmendell`)
- Match digest-strategy containers to tag update records (#4772, `kmendell`)
- Pass enabled features into Docker backend builds (#4793, `kmendell`)

### Stacks and configuration

- Keep stack `.env` across git syncs and editor saves (#4783, `NullishUsername`)
- Skip global env file writes when unchanged or read-only (#4794, `kmendell`)

### Backups

- Copy Rustic CA bundle into the container before start (#4797, `kmendell`)

### Build

- Exclude the embedded Scalar bundle when building without the frontend (#4777, `gongloo`)

---


## 3.0.0

_2026-11-14 upstream. Not shipped by this app: 3.1.0 carries its changes._

> [!NOTE]
> This release adds a redesigned dashboard and activity center, live upgrade progress, customizable views, and expanded backup and GitOps capabilities. It also brings substantial performance, security, agent, and interface improvements, alongside breaking changes to legacy protocols and configuration.

### Upgrades, updates, and image security
- Stream upgrade progress and logs for individual and all-environment upgrades, aggregate activity across environments, improve update status popovers, and finalize upgrade jobs after external manager upgrades (`743a49e`, `387b17c` (#4539), `8fbf5b8`, `e63f8f5`; `kmendell`).
- Improve update details with commit notes for next-channel updates, image release notes, image creation dates and versions, detail-page update status and pull actions, and Docker Hardened Image status. Add vulnerability-based update blocking and improve risk scoring (`b55472a`, `948386d`, `163f854` (#4665), `2e00ddc` (#4708), `0d8373f` (#4692), `0fbfac4` (#4760), `835b5ca`; `kmendell`).
- Add queued-agent updates and update counts to Update all; configure parallel agent upgrades and move the all-environments limit into environment settings (`494e56e` (#4766), `74f9187`, `f01697e`; `kmendell`).
- Fix update handling for pending self-updates, scoped update deadlines and partial results, and image digest parsing. Improve scanning by resolving images to their repository digest and scanning selected images by ID (`2330877` (#4661), `7960d6a`, `bbb7fa8`, `df5a590` (#4724), `3471a4b` (#4719); `kmendell`).

### Dashboard and interface
- Add customizable, saved dashboard layouts, a free-form widget grid, per-environment reclaimable space, and configurable widgets with label filters. Add grid views to lists (`5dcfc6c`, `d0f0cf1`, `9cde649`, `8d4223f`, `fdc093c`; `kmendell`).
- Redesign the activity center and refresh the overall layout, tabs, badges, and tables. Add status-badge animations, a redesigned loading bar and log viewer, and improved update views (`32acf02`, `5a3fc6b`, `617f012`, `5442a9f` (#4543), `6b7ac72`, `4c8a574`, `ccb052b`; `kmendell`).
- Improve dashboard and container status details with health icons, memory usage rings, centered stat rings, and clearer container/project labels. Hide disabled environments and show the update section on beta builds (`3910558`, `29072e3`, `66aae0d`, `7d04b16`, `da69ea6`, `f4c615b`, `0c7978a` (#4728); `kmendell`).
- Add account preferences for toast position and typography, environment color swatches and custom colors, and custom theme and brand-asset uploads. Hide sensitive values and improve the theme picker (`4bf7909`, `a0abd9b`, `6163994`, `b8a5b76` (#4666), `136c903`, `fe88cbd` (#4746), `704c5ee`, `12650c6`, `128ed88`; `kmendell`).
- Improve navigation, settings organization, sidebar and page-header layouts, mobile actions, and mobile code-editor behavior. Hide navigation from users without permissions (`58b6c3e`, `f8613a1`, `b27f503`, `c628b0f`, `e6b98a5`, `f3f0e3a` (#4738, `Mczubi`), `029c86a` (#4737, `neurekadev`)).
- Improve project and stack headers, editor controls, workspace context menus, and build workspace views. Add syntax-highlighted code blocks and configurable editor tab width (`86584e7`, `5fdd04d`, `40696ed`, `611e826`, `18017b8`, `a5c97ea`, `057c794`, `9547293`; `kmendell`).
- Stabilize tables and log rendering, improve list loading and cached frontend data, and reduce frontend bundle size (`dc4b0c1`, `ece3b0a`, `1b0051b` (#4726), `afd6162` (#4729); `kmendell`).

### Backups, projects, and GitOps
- Expand system backups to remote environments, improve volume backup retention and pruning, restore volume workspace files, and back up on save without requiring auto-sync (`4d7c69e` (#4715), `478f59d` (#4673, `neurekadev`), `ac709be` (#4674, `neurekadev`), `bb38da8` (#4675, `neurekadev`), `deb583e` (#4687, `neurekadev`), `64c2d63` (#4682); `kmendell` for other listed changes).
- Improve backup reliability and restore behavior: list backups across environments, return clear client errors, optimize restore selection checks, and tune scheduled disk-usage and repository pruning (`37b2c3b` (#4649), `79b2410` (#4672, `jmrplens`), `156c987` (#4688, `neurekadev`), `6801314`, `0971972`, `478f59d` (#4673, `neurekadev`), `ac709be` (#4674, `neurekadev`); `kmendell` for other listed changes).
- Improve GitOps sync and backup workflows with repository and branch defaults, synced-commit recovery, Compose override selection, sync environment variables, linked-project backup pulls, and Swarm stack-name validation (`8f97870`, `a8f5813` (#4644), `5512cc3` (#4718, `NullishUsername`), `307e0d6` (#4763), `1286248` (#4659, `NullishUsername`); `kmendell` for other listed changes).
- Support multiple project directories, Git repository provider links, and substitution-only global variables. Fix archived-project deletion and workspace file persistence (`82aa75b` (#4740), `6a1ebbd` (#4710), `71288d9` (#4651, `Dim145`), `bc945f0` (#4703), `1070cd9`; `kmendell` for other listed changes).
- Load project and volume workspace folders on demand, improve volume folder listing and staged rename paths, and fix project file permissions and environment-file display (`3387e5a` (#4689, `neurekadev`), `2f60193` (#4690, `neurekadev`), `b349514` (#4768), `f93a51d`, `36cf97c`; `kmendell` for other listed changes).

### Agents, containers, and operations
- Rename edge agents to Arcane agents, remove the polling agent, and migrate agents to reusable enrollment tokens. Improve agent connection recovery, tunnel restarts, host details, mTLS enrollment, and upgrade transport performance (`41e0699`, `8da6084` (#4646, `NullishUsername`), `1fd0dc2`, `8378277`, `d52ad50`, `43d2cb5`, `97fe8e3` (#4742), `7954f76` (#4720), `162c5c0` (#4733); `kmendell` for other listed changes).
- Improve agent tunnel and HTTP/2 configuration, proxy performance, response-header filtering, and hostname forwarding. Dispatch notifications over the tunnel and improve notification version details (`83f46c9` (#4662), `f505fb7`, `d7f6065`, `22fbc2c`, `6ea76d7`; `kmendell`).
- Improve container stats sampling and CPU sorting, Docker list caching, and Podman Quadlet/systemd handling. Fix container exec terminal sizing and event names (`8ff8359` (#4658, `somaz94`), `08659b1`, `cdd8179`, `1cd0a1b` (#4700, `Mczubi`), `8953c4b` (#4759, `jmrplens`); `kmendell` for other listed changes).
- Improve job-run details and history, scheduler lease recovery and efficiency, and cleanup of orphaned workflow cancellation jobs (`4701c63`, `13bb0dd`, `7b689c9`, `421c145` (#4707), `9b6b054` (#4725); `kmendell`).
- Prevent overlapping auto-heal runs while keeping recovery active after errors, and fix runtime identity handling (`d4a2aa1`, `51f9bb4`; `kmendell`).

### Security, configuration, and reliability
- Strengthen password-change enforcement, password-policy settings, and account controls. Add default admin credentials through environment configuration and block email changes when OIDC account merging is enabled (`3e27477`, `a588d62` (#4747), `7171251` (#4709), `5879713` (#4741); `kmendell`).
- Harden security headers, WebSocket limits, proxy protocol handling, and path validation. Patch Echo’s IP-header spoofing issue and sanitize denied-request logging (`e840114` (#4743), `054aa6b`, `f20f081`, `e91e96c`, `9181ec8` (#4712), `ea0f187` (#4713); `kmendell`).
- Improve API-key validation, reduce duplicate telemetry, and shut down the telemetry provider cleanly. Return field-level validation errors and correct invalid-input responses (`0f45f14`, `796f04f`, `353ab2a`, `17ce4ad`; `kmendell`).
- Fix authentication token-refresh timing, permission-dependent event queries, and page loading after query errors. Add copy actions to error and warning toasts (`eddb9f2` (#4745), `21a014c`, `7174532`, `631fae1` (#4749); `kmendell`).

### Platform and developer changes
- Consolidate types, prefix configuration variables with `ARCANE_`, bump modules to v3, and replace SQL migrations with Goose migrations and a v2 baseline. Remove legacy image tags, protocols, migration paths, CLI flags, and configuration fallbacks (`94c1413`, `7242793`, `10a60d1`, `4790e9c`, `2952f6b`, `f5ffa8e`, `2033389`, `844d6f7`, `4e9c354`, `11c0bfa`, `df23008`, `d04e6cb` (#4540), `4cff77a` (#4589), `8fe5a39`; `kmendell`).
- Speed up startup, first load, list queries, SQLite operations, and API responses; reduce memory use, optimize vulnerability pagination, and improve cached list loading (`9eeddc4` (#4534), `a2b2e95`, `0f45f14`, `08659b1`, `c4e8477`, `afd6162` (#4729); `kmendell`).
- Modernize backend routing, dependency injection, filesystem operations, cron syntax, and frontend route/query organization (`563517d`, `36851d3`, `ca7ab2b`, `ec4a261`, `bece2b4`, `8bae251`, `a34a154`, `f6aad86`, `a52a9d1`, `f52756d`, `e3bd5b7`, `9333270`, `0127a27`, `d354220` (#4660), `d8d47cb` (#4705), `b5f8497` (#4704); `kmendell`).
- Fix CLI health checks when TLS is enabled, numeric project ulimits, scheduler snapshot overhead, and Postgres idle connections (`d51ad43`, `39ab229` (#4706), `7b689c9`; `kmendell`).
- Document API request fields for S3 destinations, container create/edit, and Swarm; fix negative GitOps limits and backup restore/upload client errors (`90f48fd` (#4757), `be7ef7d` (#4762), `ae830e7` (#4766), `0d2ea58` (#4756), `79b2410` (#4672, `jmrplens`); `kmendell` for other listed changes).
- Update end-to-end tests for project creation and project-update actions, and cache the pnpm store in CI (`a60d6f2`, `711f017`, `5ff12c2`, `0e30356`; `kmendell`).

---

## 2.17.3

_2026-11-04_

> [!NOTE]
> This release fixes image update planning and Compose image reporting, improves container sorting, and hardens request logging and startup behavior.

### Containers and images
- Sort containers by name without regard to case. (#4620, `kmendell`)
- Show the configured image for Compose services. (#4638, `kmendell`)
- Drop stale image-level pending updates before planning. (#4637, `kmendell`)

### Reliability and security
- Warn at startup when using direct agent mode. (#4619, `kmendell`)
- Redact secrets from logged request paths. (#4623, `kmendell`)
- Mount the CA bundle into the Rustic container using a staged volume. (#4621, `kmendell`)
- Skip cancellation of a superseded workflow when its instance is missing. (#4624, `kmendell`)

---


## 2.17.2

_2026-11-01_

> [!NOTE]
> This release fixes API error handling and Git-sync redeploys, and improves image uploads, vulnerability links, and backup behavior.

### API and proxy
- Return 4xx responses for build workspace path errors (#4595, `jmrplens`), unknown records and invalid requests (#4596, `jmrplens`), and Docker not-found and conflict errors on more routes (#4598, `jmrplens`).
- Return 404 for manager-side routes targeting an unknown environment (#4597, `jmrplens`).
- Keep proxied request bodies readable while the agent responds (#4592, `jmrplens`).

### Images and deployments
- Allow Safari uploads of `.tar.gz` and `.tar.xz` images ([3bf2c362f56439b19853d0576d96b87b0aafa7bb], `kmendell`).
- Skip stored update state for digest-pinned images (#4610, `kmendell`).
- Build project images before redeploying after Git sync (#4611, `kmendell`).
- Warn when deprecated Arcane images are running (#4585, `kmendell`).
- Snapshot the service spec before saving changes in the service editor (#4603, `kmendell`).

### Security, backups, and documentation
- Link vulnerability IDs to their advisory databases (#4583, `kmendell`).
- Skip local Rustic pruning when no local backups exist (#4584, `kmendell`).
- Serve the Scalar API reference from the frontend instead of a CDN (#4613, `kmendell`).

---


## 2.17.1

_2026-10-26_

> [!NOTE]
> This release fixes manual job and updater behavior, improves Compose and workspace handling, and resolves a Rustic container certificate issue.

### Jobs and updates
- Require jobs to be enabled in saved settings before allowing manual runs (#4550, `grootbro`).
- Allow manual updater runs to proceed even when updates are opted out (#4564, `kmendell`).
- Resolve orphaned job run activities on startup (#4572, `kmendell`).

### Compose and workspaces
- Respect the name set in a Compose file instead of the project name (#4561, `kmendell`).
- Use mount-time environment and volume settings in the workspace cache listener (#4563, `kmendell`).

### Backups
- Trust Arcane’s CA roots inside the Rustic container (#4554, `Mczubi`).

---


## 2.17.0

_2026-10-22_

> _Maintenance (2026-10-22):_ The image now requires `ca-certificates-bundle>=20261020-r0` and `ca-certificates>=20261020-r0`, Alpine's bundle without the root behind the compromised eMudhra intermediates (CVE-2026-111943).

> [!NOTE]
> This release adds native Podman support, hostname configuration, and a delay option for new image auto-updates. It also improves performance and hardens Docker operations, projects, backups, and authentication.

### Features
- Add native Podman support and align its UI with the existing interface ([fd125ecc81692f3bda7c7e5e3eb7772458c7bd23](#), #4514; [7f06db1250ac0bf0dd3a5f338df2be7ebb6c3f90](#); `kmendell`).
- Add hostname configuration ([d34c04623f3ea75cde0774715eefa8ebab74f158](#), #4391; `RobLoach`).
- Add a delay before automatically updating newly available images ([c8fda2bd4459233ad47463618d2d195c76f717d9](#), #4459; `kmendell`).

### Docker, images, and projects
- Fix interrupted image updates, preserve pulled image digests when tagging, include tagged images in age-based pruning, and count default networks as in use ([8928c098a978cb79cc4386707daabb7c2deb2f4f](#); [e68c9081ab86fd30e8568e5e4fdcad3b222319c3](#), #4482; [48539a169acedea1c012a07cb1011107becbffa0](#), #4477; [351fdfffc07df47eeef0ccf8e14d69779b13fb4f](#), #4476; `kmendell`).
- Fix project updates to skip locally built services, use grouped pending paths, run bulk updates sequentially, and lock updates per project ([a1745df4cd0941184db548bb561a234d5279b1bc](#), #4499; [e46ccd526d959cdb094b4d62c83e5ddf21d0f25d](#), #4513; [4c98ef8f3938d43a6d47649bbb5d0415a32fb1a1](#), #4524; [c8ab0db42b45c44b295c86c40e32c7d06dd25cc3](#), #4520; `kmendell`).
- Improve project workspace browsing with level-by-level traversal and a truncation alert; hide lifecycle actions for archived projects and return the correct status for project detail errors ([ecc20dfc46738c5ab9376b3917225455a84d3c8a](#), #4479; [4ebc8433987780626057b80ee819909bb2bd9510](#), #4502; [d2b14125858704b7aca85d378250086f9d055010](#); `kmendell`).
- Improve Swarm manager unlocking, duration handling, and stack source and deletion behavior ([78a02e10082a20e5c0de62a7391f7acf1100fb85](#), #4505; `jmrplens`).
- List networks with bare-address IPAM ranges ([6c4196ea3214d93cc8e888e25272ecb26baa1b29](#), #4498; `kmendell`).
- Fix container redeploys, exec sessions, and streams ([a7812907535f79639abad968763508df60ee157b](#), #4488; `kmendell`).
- Pass container IDs when preparing recreate host configuration in the CLI ([59b36160137a5498c7ce4a2655a7732bbe5e2929](#); `kmendell`).

### Reliability, security, and backups
- Harden authentication and authorization, preserve browser sessions across tabs, and keep a global admin when roles are updated or deleted ([0e0a1d1fdd8f694a5f5534def32bf1e2b0ab73ad](#), #4492; [32a0ca34b25402ef8eb36d0ced8fdf4dec953f6b](#), #4472; `kmendell`, `jmrplens`).
- Make backup restores and recovery-key changes data-safe; skip volume backup pruning when the local repository hasn’t been created, and exclude GitOps scratch clones from system backups ([c2d8e8d6cab0b5d33a2c118028b7c437f75c44f7](#), #4487; [1ff65354b874d37372356651f74b83936dace463](#), #4448; [46742508904cf045a0a48d42544f999abf4c4072](#), #4519; `kmendell`, `GiulioSavini`).
- Recover scheduled runs whose completed result wasn’t recorded, and bound shutdown waits while hardening scheduler lifecycle ([01e67e9f787c2c003d0a42d6f9bc96a47c1275c9](#), #4458; [10ee66bbc4d2269eb768e57ad5e4cad11d7571c9](#), #4493; `kmendell`).
- Harden edge environment access and health checks; keep pending edge environments pending on heartbeat ([edb390d61c7def6bf74fb9c196404fdf2d2a280b](#), #4489; `kmendell`; [903a83a3b763a3c5906f3f6f1ae4867244e26482](#), #4507; `jmrplens`).
- Improve backend stability and attestation fetches ([dac409fc372bb1ddd46ab9a3de9185d0a8bfa6df](#), #4491; `kmendell`).
- Return 4xx responses for not-found and conflict errors ([efc38c1d8fa5288fc527a44fc7403b37efd078e8](#), #4506; `jmrplens`).
- Send prune and update notifications even after context cancellation ([a41e677e7b7518b92f83acf24bcdf966033ef221](#), #4501; `kmendell`).

### UI, templates, and integrations
- Use the opened resource’s environment in tab titles when all environments are enabled; compact table pagination on mobile ([a509628d4287d0abcc75ae0856ed4a5bfd17210b](#), #4450; [4d194f183d5ca6d77e217fb8a377a4c8a4db89d1](#), #4503; `DominikZublasing`, `kmendell`).
- Preserve folder templates and require `templates:create` permission to download them ([6f866ff60aa9ba5905031a0f4a7e4c5690b0a165](#), #4473; `jmrplens`).
- Stream build workspace file downloads ([dfda96fef16a3fba848dedfd38b76568fb9f28fe](#), #4508; `jmrplens`).
- Apply search and sorting to ignored vulnerabilities ([cc64070128b6e7f2f6e128dd1cbf25dc5ab25b04](#), #4509; `jmrplens`).
- Keep the create button visible and accept unchanged environment values; update end-to-end tests for editor errors ([4d28457c19f2cf77d78da244521b657297994c08](#); [52b2eedf1c1fd91536061ebde508dcae4f76c092](#); `kmendell`).
- Default password fields to `new-password` autocomplete ([161ac88b978d633db8f2be8f75fe9bed4e705438](#), #4485; `kmendell`).
- Honor `update-check` in `x-arcane` Compose metadata ([aa5e3862de266dff4db21b151d38881cb0351eeb](#), #4457; `kmendell`).
- Remove the `Accept-Encoding` header for GCS compatibility and default Rustic’s S3 signing region to `us-east-1` ([f9052166a72a5cd881bb83c5e35f4b230f985d03](#), #4446; [a0edb5bb4b0970c4a1eaeeab3acd725db1c2d344](#), #4478; `mbegerau`, `kmendell`).

### Performance and internal improvements
- Batch queries and cache service hot paths; share stats sampling and dashboard producers, and back off idle job scans ([a6b79438f328e8ee3c395d2c634ac3a776ab7770](#), #4438; [b31fae3c7543fa8c2ca3d5c24db8317eedc25c16](#), #4486; `kmendell`).
- Refactor vulnerability, job, container, environment, network, updater, and image migrations to composite literals; remove dependency-injection nil checks ([9d10c2a543556868fa2af92498843c09126ca6b2](#); [d2b4166dfbb66f5e67c0801ceb0725825c7b79c2](#); [40365984a0b77645418f075026562ef00ad5432b](#); `kmendell`).
- Rework the Docker boundary and image ownership logic ([fd742f3ee59451ecfa35198b26017116c439dd6d](#), #4484; `kmendell`).
- Inline notification email templates in Go ([5b8c14016d11af356bcbeff4e1f6a5830c34a258](#), #4517; `kmendell`).
- Update the updater dependency to v0.11.10 ([011a81e9c8628ae2913a065643f65560bd3aa60a](#), #4512; `kmendell`).

---


## 2.16.1

_2026-10-15_

> [!NOTE]
> This release fixes backup handling across older Docker daemons and S3, improves health and scheduler reliability, and reduces live-stats rendering costs.

### Backups and storage
- Bind-mount volume subpaths when backing up on daemons older than API 1.45. (#4399) `kmendell`
- Send S3 request checksums only when required, improving GCS compatibility. (#4401) `kmendell`
- Write S3-only system backups directly to S3 without a local repository. (#4400) `kmendell`
- Include the absolute path and UID in project-directory permission errors. (#4404) `kmendell`

### Containers, projects, and scheduling
- Report Francis as down when its host exits and extend its health-check deadline. (#4402) `kmendell`
- Exclude Swarm task containers from the standalone-container filter. (#4405) `kmendell`
- Preserve build image references when Compose fails to load, and document the update-check label. (#4406) `kmendell`
- Reset invalid cron settings to defaults at startup. (#4425) `kmendell`
- Clear caches when refreshing a workspace. (#4427) `kmendell`
- Allow manual updates for services with the updater disabled. (#4430) `kmendell`

### Registries, updates, and access
- Retry digest lookups after TLS handshake timeouts. (#4428) `kmendell`
- Remove the stale digest name left behind when a frozen pull is tagged. (#4409) `kmendell`
- Stop resending image-update push notifications on every poll. (`cd7c39cfcb6c364751d4b55bab887c11b5ebd859`) `kmendell`
- Restrict SSH host-key algorithms to entries in `known_hosts`. (#4403) `kmendell`
- Match user email lookups without regard to case. (#4429) `kmendell`

### Interface and performance
- Fix virtualized table cells being clipped by locking column widths in pixels. (#4407) `kmendell`
- Localize settings backup cards and role presets, and prevent long labels from overflowing. (#4408) `kmendell`
- Batch live stats by environment to reduce table rendering costs. (`3330f4e0f53bb152cc4720be8ae724cdb1bd8cbb`) `kmendell`

### Maintenance
- Merge all-environment resource lists on the server. (#4419) `kmendell`
- Simplify registry helpers with composite literals and inline helpers. (`00daf4441a6724cc9ff991f2927d73dcd61f4b89`) `kmendell`
- Simplify project construction, merge duplicates, and remove dependency-injection nil checks. (`a432f2c80c44017d1cba7042cf971bb03a63c410`) `kmendell`
- Simplify system construction and remove dependency-injection nil checks and mappers. (`cdfe49e8cbe0110e60e582aba3a4ce93c8fdb962`) `kmendell`

---


## 2.16.0

_2026-10-14_

> [!NOTE]
> This release adds OpenTelemetry support, a redesigned multiplexed edge tunnel, and useful CLI previews and self-update tooling. It also improves container and project workflows while fixing issues across authorization, databases, and connectivity.

### Interface and container workflows
- Prevent duplicate role assignments from causing a 500 in the user editor. (#4332; `DominikZublasing`)
- Recognize JSON in container logs. (20c2438; `kmendell`)
- Virtualize large tables, confirm before loading all vulnerabilities, and keep table height within the viewport. (#4340; 011d2cc; 7d8b207; `kmendell`)
- Reuse unclaimed project directories when creating projects. (#4343; b80f1bc; `kmendell`)
- Remember the last-used shell for each Compose service. (#4348; 8176ee5; `kmendell`)
- Confirm before bulk-updating containers or projects. (#4347; f5672c9; `kmendell`)
- Close editor tabs with a middle-click and save projects with Ctrl/Cmd+S. (#4333; a7f16c9; `DominikZublasing`)
- Support `icon_url` in remote template registries. (#4350; a78fc13; `kmendell`)
- Add development/beta version branding. (2158fe7; `kmendell`)
- Fix action button overflow and make menus more compact. (94b1658; `kmendell`)

### Jobs, storage, and reliability
- Enforce SQLite foreign keys and remove orphaned authorization records. (#4339; 33bdd33; `kmendell`)
- Allow schedules to be updated for disabled jobs. (e7317f0; `kmendell`)
- Prune local backup repositories daily to free space from deleted backup data. (#4235; 2ecc763; `GiulioSavini`)
- Migrate jobs to fan-out workflows. (#4356; 1cb7577; `kmendell`)
- Stop the app if the Francis host fails during bootstrap. (#4371; e9b8ee1; `kmendell`)
- Keep SQLite tuning on the Francis actor store and stop syncing on commit. (#4372; a4376c5; `kmendell`)

### Edge, security, and observability
- Stream edge responses, pool proxy connections, and clean up the edge package. (#4354; df80491; `kmendell`)
- Mark direct agents online when the dashboard can reach them. (8b3756c; `kmendell`)
- Add OpenTelemetry metrics, traces, and logs. (#4367; f3bfc28; `kmendell`)
- Report environment counts only from the manager. (17c223a; `kmendell`)
- Add a multiplexed edge tunnel and redesigned connection view. (#4375; 70c2954; `kmendell`)
- Extract client IPs only from configured `TRUSTED_PROXIES`. (#4351; ceab1a7; `kmendell`)
- Skip API-path auto-login checks when auto-login is disabled. (64eb4d3; `kmendell`)
- Require a verified email before merging OIDC accounts. (#4381; bc6547f; `kmendell`)
- Gate actions on variable permissions rather than `templates:update`. (#4382; ccb06ea; `kmendell`)
- Prevent stale user writes from overwriting profiles. (ae7641d; `kmendell`)
- Match Trivy scans by layer diff IDs. (ebb5a1f; `kmendell`)
- Allow self-upgrade helpers through the Wollomatic socket proxy. (#4383; 9e2e9f4; `kmendell`)

### CLI and integrations
- Add an all-environments preview to the CLI and UI. (c8ec324; 298c8cf; `kmendell`)
- Refactor CLI commands around constructors, generic helpers, and shared types. (0d07bea; `kmendell`)
- Display JSON stream output and correctly formatted configuration in the CLI. (ace2c8d; e8b83db; `kmendell`)
- Store CLI authentication settings in a separate `auth.json` file. (#4379; 517cd55; `kmendell`)
- Add a Sigstore-verified self-update preview to the CLI. (#4380; 2a7673a; `kmendell`)
- Let ECR registries use the AWS default credential chain. (#4357; fc18c60; `Guik`)
- Improve ntfy notification formatting. (#4336; 1899f0b; `maghuro`)
- Standardize on `github.com/docker/go-units`. (#4377; aafcfb4; `kmendell`)
- Disable Gravatar by default and make it configurable. (#4349; 75996ec; `kmendell`)

---


## 2.15.1

_2026-10-07_

> [!NOTE]
> This release fixes Compose path and image handling, improves backup and update reliability, and adds a setting for Signal notifications.
> It also includes fixes for remote environments, authentication, and environment navigation.

### Compose and updates
- Interpolate variables in Compose include paths (#4298) — `kmendell`
- Preserve Compose image spelling during project updates and self-updates (#4330) — `kmendell`
- Keep the selected tag during self-updates and refresh stale project update status (commit `e862615fc4e47c8bf7fbfc089254bf509d0a82c7`) — `kmendell`

### Environments, notifications, and authentication
- Resolve webhook target names in remote environments (#4299) — `kmendell`
- Default `notifySelf` to `true` and add a setting for Signal notifications (#4302) — `Shraymonks`
- Prevent logout from hanging on permission errors after OIDC login (#4309) — `kmendell`
- Navigate to the selected environment on environment-scoped routes (#4320) — `kmendell`

### Backups and maintenance
- Prevent system backups from failing when project files are in use (#4311) — `kmendell`
- Allow deleting backups when their S3 repository no longer exists (#4319) — `kmendell`
- Report accurate reclaimed space in scheduled pruning (#4317) — `kmendell`
- Store Francis actor state in its own SQLite database (commit `93a740597df7a6aa47d5925d9d8dc5499934af05`) — `kmendell`
- Use persistent Git storage for SSH host keys on native installs (#4300) — `kmendell`

### Interface and platform
- Remove table header blur (commit `4d9bca092d6006b7265a6ce07928860b47ab84a5`) — `kmendell`
- Release `arcane-cli` only for Apple Silicon (arm64), dropping amd64 support (commit `b3acb52dd02f39e39489203ce04ab316b47de8f6`) — `kmendell`

### Internal changes
- Move the Docker utils package to `go.getarcane.app/docker` (#4296) — `kmendell`
- Inline logic in project services (commit `73b43dba1e83f9a630b81e21381b533e50cdc57d`) — `kmendell`

---


## 2.15.0

_2026-10-05_

> [!NOTE]
> This release adds registry browsing, mobile table sorting, and project deployment feedback. It also fixes issues with project and GitOps workflows, remote agents, job processing, and application reliability.

### Features and interface

- Browse repositories and tags in configured registries. (#4162) `Laval13`
- Add mobile sorting to the shared table menu. (#4225) `kmendell`
- Add unsaved-changes warnings when deploying or redeploying projects. (`32f1e335`) `kmendell`
- Add actor statuses to the diagnostics page. (`01a8964d`) `kmendell`
- Make several UI/UX improvements, support backup login, and show both digest values. (#4271) `kmendell`
- Update the dashboard header design. (#4269) `kmendell`
- Refresh the login screen layout. (`32262306`) `kmendell`
- Clean up crowded action buttons. (#4233) `kmendell`

### Fixes and reliability

- Handle `.env` directories in project scans, environment saves, and workspaces. (#4213) `Mczubi`
- Honor `*_FILE` settings on the environment-managed settings path. (#4203) `mortencombat`
- Reduce manager polling and config-sync egress to remote agents. (#4218) `kmendell`
- Align editor themes with the selected application theme and prevent overlapping columns in virtualized tables. (#4219, #4220) `kmendell`
- Avoid duplicate deployment events on project redeploy. (`1b31dd9c`) `kmendell`
- Prevent GitOps directory sync from copying unrelated project data and stop loaded associations from overwriting repository updates. (#4222, #4243) `kmendell`
- Allow project redeploys with restricted bind sources. (#4260) `kmendell`
- Prevent volume detail-page errors when navigating away. (#4229) `kmendell`
- Include ECR Public in the Docker image list. (`0d3cd419`) `kmendell`
- Omit SQL parameters from query logs to prevent oversized logs. (#4221) `kmendell`
- Automatically clean up upgrade logs according to configurable retention. (#4230) `kmendell`
- Show upgrade status for Arcane self-upgrades. (#4278) `kmendell`
- Reject events from cancelled stream connections, and harden stream cleanup against stale cache fills. (#4241, #4267) `kmendell`
- Remove manual job review, fix Francis scheduling, and recover oversized legacy job histories on startup. (#4268, #4270) `kmendell`

### Performance and internal improvements

- Reduce database queries and simplify frequently used queries. (#4239) `kmendell`
- Switch log streaming from JSON lines to SSE. (#4276) `kmendell`
- Simplify the JSON serializer. (`b47a8b90`) `kmendell`
- Adopt `go.getarcane.app` for common utilities. (#4223) `kmendell`
- Use Francis for distributed actors. (#4261) `kmendell`
- Standardize on Go standard-library errors. (#4263) `kmendell`
- Standardize domain package layouts. (`7d41c588`) `kmendell`
- Remove Viper config loading from the CLI in favor of raw YAML marshalling. (`e4c1c0a3`) `kmendell`
- Regroup CLI commands and add loading states. (`0f6591f7`) `kmendell`

---


## 2.14.0

_2026-09-26_

> [!NOTE]
> This release adds bulk actions for vulnerability findings, a redesigned risk-based security view, container process visibility, and search in the template selector.
> It also improves update workflows, Compose handling, backups, Easy Join, and activity processing while resolving several access and configuration issues.

## Security and vulnerability management

- Added bulk ignore and restore actions for vulnerability findings — `8dd49f1ac48b6dc1a17c960e08287338934eb33f` (#4158) (`kmendell`)
- Redesigned the risk-based security view — `cac682df3161e4228b5217fc3c9361700485c280` (#4204) (`kmendell`)
- Improved the risk score model — `0238e1414138788e1b674b1ae9d1ffc5b65adc38` (#4205) (`kmendell`)
- Fixed environment-admin resource pages requesting globally protected data — `91825a6865e1e3a5a5913c0dfb938dc4093dbfe6` (#4151) (`kmendell`)
- Accepted Safari’s unrequested `appid=false` value during passkey assertions — `a7db1aeafd3aff1e5e3161780dd37d117ac0084a` (#4208) (`kmendell`)

## Containers, projects, and updates

- Added a container processes tab — `bbc70f7d6007b3532c1bc103e30e1cb9222ef6fe` (#4187) (`kmendell`)
- Routed container updates through the activity system — `2e35dfda39ed51e692fb4b00c944fd1ba6ceb6e5` (#4167) (`kmendell`)
- Resolved pending update status consistently across containers, projects, and the dashboard — `aaac10a0d5e1105edfa01a0708f4cdbaf6e96375` (#4189) (`kmendell`)
- Preserved Compose formatting when applying tag updates — `b9d64a9f116f700f64fa30ebc04d5816e3174f20` (#4172) (`kmendell`)
- Recreated namespace dependents when updating Compose services — `33216715407a75a2b2ce499d228dab68a847ac87` (#4179) (`kmendell`)
- Preserved pinned Compose tags unless enabled by the updater strategy — `72532defe45ac340d07aaf01b6d6a9e393972d87` (#4180) (`kmendell`)
- Continued checking for updates for containers excluded from automatic updates — `4eeb7d43d3c4aea469803ea6f94645ab94f8de1c` (#4181) (`kmendell`)
- Logged project updates during Git sync only when content changed — `439aee51db0e19769928e68454d610f2cb53cfcd` (#4206) (`kmendell`)
- Skipped symlinked external bind sources when preparing project updates — `bcaa9d447b5aa044c60a9aa657179b8000dfa2d7` (#4207) (`kmendell`)
- Kept the project Save action mounted to maintain a stable toolbar layout — `dd37ce953c0e673776f7a843fabff612fa928147` (#4157) (`kmendell`)

## Environments, backups, and configuration

- Allowed token re-entry when changing an agent API URL — `af4dab5f00980e34c3870deffae636eb4a498793` (#4160) (`kmendell`)
- Allowed deleting backup records for missing snapshots — `b30e617cfa403d91fd6306dfe88bdd2133a8dcb6` (#4161) (`kmendell`)
- Surfaced Docker join errors and added a manager-address override to Easy Join — `e2312137c99ff400f8473265780816d6bf9cab3f` (#4191) (`kmendell`)
- Allowed dots and hyphens in `.env` variable names — `144d7acced1ba23e0661148ce29b3db107732b58` (#4199) (`DominikZublasing`)
- Added search to the template selection dialog — `4bbcbfea6274e149a57daa386a57543df688f380` (#4183) (`kmendell`)
- Forwarded proxy configuration to Trivy scan containers — `85b9b16baa0d79edc7ab3d01df98dcd3d811a1d1` (#4168) (`kmendell`)

## Activity processing

- Isolated activity subscriber payloads to prevent concurrent writes — `9fc00866b9107366824b91cdd887de54c8b089d6` (#4159) (`kmendell`)

---


## 2.13.1

_2026-09-22_

> [!NOTE]
> This release fixes project directory creation, container update, and upgrade workflows.
> It also improves backup coverage and updates the Compose example configuration.

### Project and Compose fixes

- Create missing project bind directories as the runtime user — `8bcb59d538a28bcd149b42bcbb9e096d10eb1059` (#4138) (`kmendell`)
- Update the Compose example to include `DISTRIBUTION=1` — `1b21e5c3594d3e60d8f8a449981a078a989790d6` (`kmendell`)

### Container update and backup fixes

- Allow manual updates for containers excluded from automatic updates — `6c227d02de0f412371f4124214934af2933fe7f5` (#4139) (`kmendell`)
- Preserve data volumes when recreating containers during upgrades — `75f6ddb2bb8cee8cec52259d11d5123fe7b97f4d` (#4141) (`kmendell`)
- Include separately mounted projects in system backups — `081e638de8000ec033a7fe4b4ac036ff8571e238` (#4144) (`kmendell`)

---


## 2.13.0

_2026-09-20_

> [!NOTE]
> This release adds richer log controls, Telegram topic destinations, bulk container updates, retained logs, and project editor preferences.
> It also improves update workflows, registry handling, UI behavior, and performance across projects, activity, and image updates.

## Features

- Added a stream label toggle for distinguishing STDOUT and STDERR in logs. (#3976, `4f10dee49f7a3c4b32a695cc9f05584403ea674d`) — `kmendell`
- Added Telegram topic destinations for notifications. (#3978, `e47164421a22b8a9f12714a923be566889d2cbe1`) — `kmendell`
- Added a timestamp toggle to the log viewer controls. (#3979, `9fa57c867b1085a7142d7e755f87ddd9318b1a1d`) — `kmendell`
- Added personal defaults for the project editor layout. (#3986, `67b34b9c032d8f56379ed60322839d39dc5af855`) — `kmendell`
- Added bulk updates for selected containers. (#3971, `0365c6861d50ef5fc5aaf7f816e370955eadc398`) — `mewajda`
- Added retained log viewing for stopped projects. (#4097, `b350d394cd19027e90bb8dd581474de54745c434`) — `kmendell`

## Fixes and UI improvements

- Nested Compose services and networks under their respective sections in the outline. (#3985, `f4573188664d88d6d3a8ac0427c34611211dcb72`) — `angst911`
- Let the backend generate run IDs for manually submitted jobs. (#3987, `af96a6e99b3fdc0b64cd8b26552e624be7732e54`) — `kmendell`
- Added a separate tag-listing timeout for large registries. (#3990, `5262d2f33af966b856a10b8572c061bf7ba8fc18`) — `kmendell`
- Updated the sidebar update item. (#4003, `476d8b17fc4f695e90a2758740fa77acf8ab42aa`) — `kmendell`
- Sorted containers globally by live CPU and memory usage. (#4099, `18e4e3f5b1b2d8abf3999008cf3a0934bae6d4f3`) — `kmendell`
- Surfaced Update All startup errors and adopted already-running jobs. (#4104, `dc89ea0b1920f4f2d6eefb92f2cafb9b528822ca`) — `kmendell`
- Sorted network subnet and gateway columns numerically. (#4119, `324adf3585ece4ecd1f4f3317875521398028ea7`) — `kmendell`
- Prevented header actions from overlapping badges and added per-device layout modes. (#4121, `9454ce57db6763263e4628cc58a4c2e1c169183d`) — `kmendell`
- Included container image references in update discovery. (#4126, `e0357ec8468fadb8a8daba7804ec20594092d3b0`) — `kmendell`
- Displayed project-scoped versions instead of image digests. (#4127, `ddead64b8b96e0929a0e79acd8d1a4f350e2f5a3`) — `kmendell`

## Performance

- Skipped repeated per-message visibility reads and source lookups on the local activity stream. (#4105, `423cd549b74271f8a4b3992cf04e5920d6a06dc5`) — `kmendell`
- Resolved GitOps Compose paths once per project list request. (#4106, `f5d6f37dba1c9cab72271d6e9d183cbe1f7fd79e`) — `kmendell`
- Enriched filtered project lists after pagination. (#4108, `92349aa97949e54ee2409a1c4a3c35758df60e8a`) — `kmendell`
- Deduplicated and parallelized container tag checks. (#4109, `57812f8f0511e9f2d3f6b6fa17242da6db98d592`) — `kmendell`
- Replaced repeated update-record scans with indexed lookups. (#4110, `109f22402d059167b079f735b19b72e4029ca4ef`) — `kmendell`

---


## 2.12.0

_2026-09-16_

> [!NOTE]
> This release adds more flexible Git-based backups, improved vulnerability scanning, and expanded container and network visibility. It also fixes several authentication, permissions, deployment, and agent-related issues.

## Backups and Git sync

- Added **Back up to Git** sync mode and the ability to link existing projects to syncs — `dadf87f93d9214dcd741c7ed503dfbf504c9df54` (#3932) (`kmendell`)
- Added configurable Git identity for pushes — `372f168940702645d63d34d0d6d80b742a7cb8da` (#3935) (`kmendell`)
- Added an explicit environment-backup switch with a warning for project backups — `9ba395d5272ee5a3506682e61b9d1e06c4752f16` (#3937) (`kmendell`)
- Added support for binary files in Git backups and reused the editor file tree in the sync dialog — `b80880fab4146572c02f071126d44751391031b9` (#3946) (`kmendell`)
- Preserved pre-deploy hooks and deployment options when importing GitOps syncs — `da22a65fac881f7b6ff6048bae91399608d2eeab` (#3952) (`kmendell`)
- Added S3 backup discovery and re-keyed volume backups to the recovery key — `02208f5cd24e028dfb0e2221305febbf3ee58837` (#3885) (`neurekadev`)

## Security and vulnerability scanning

- Added CSV export to the security vulnerabilities table — `af5538dde929bcc0e94053fd9ad4f3d263820da7` (#3936) (`kmendell`)
- Added a **Fix available** filter to the security vulnerabilities table — `bf48ce6eebebca249607b02dcebb7df37079ab90` (#3944) (`kmendell`)
- Added vulnerability-count sorting to the images table — `9f89ceefbfcd6dd16581cf520b40d4b201d41801` (#3945) (`kmendell`)
- Added Trivy configuration and ignore-file settings for vulnerability scans — `eff16eb5688e981b36847f55995d92990d02d30c` (#3949) (`kmendell`)
- Added support for decimal CPU limits in Trivy scans — `02225a2d03529ef14ec7e4009f6f4b746feca2b6` (#3972) (`kmendell`)

## Containers and networks

- Added subnet and gateway columns to the networks table — `146b4b9658d163c1290453203172b3cd286bdf3f` (#3942) (`kmendell`)
- Added IPv6 addresses for containers and network members — `8345e5669ac2580a0b67385fbb9868ab6468e97e` (#3957) (`kmendell`)
- Added optional IP ranges when creating networks — `38d3ed8c19faea20e4d9457395519196f074ce6a` (#3959) (`kmendell`)
- Linked container overview volume and network counts to their respective tabs — `f9988528d1a94e3440d2d295bfcd1c658aff1798` (#3958) (`kmendell`)
- Added support for downloading container logs — `9a83c5ac02944dc72c3fc4a39691eb8a1a832403` (#3960) (`kmendell`)

## Interface and settings

- Added Shift-select range support to selectable tables — `472b01f5855c642afe192be448fe6339f6a6f74c` (#3943) (`kmendell`)
- Clarified ntfy token authentication, required Matrix credentials, and cleaned up test menu labels — `e68ab5ab4b8e3df7528b6f365846c383a49d381e` (#3951) (`kmendell`)
- Updated theme colors and added support for inheriting theme colors — `eee8a84bd5d467ca5f1f6dac4ca20768a377dcf4` (#3965) (`kmendell`)

## Authentication, permissions, and reliability

- Surfaced OIDC and settings errors, allowed clearing the OIDC secret, and required it while OIDC is enabled — `70cf8a2596d32f2fd84685e5827bc79f95e2a3b7` (#3954) (`kmendell`)
- Hid the Automations tab and stopped job polling without `jobs:manage` permission — `94d6d79d533cd941d46d2cacaba391167d570c96` (#3963) (`kmendell`)
- Updated the legacy `users.roles` backfill to run only once — `a4ae1a0f20463c7dc018f7bae4996e3cab2e34ac` (#3964) (`kmendell`)

## Agents and edge tunnel

- Fixed Docker snippets to use the port number from the agent address input — `2c34ade39db5f8686f73e7f76bb8df691f39cebc` (#3955) (`tinkrynite`)
- Added missing job commands to the edge tunnel — `6af4589a12376f7fe40a9f1d8778fbbe6e5afbf4` (`kmendell`)

---


## 2.11.1

_2026-09-14_

> [!NOTE]
> This release fixes authentication, vulnerability-management, and Docker compatibility issues.
> It also improves file-mode preservation, project navigation, notifications, and dashboard reliability.

## Authentication and notifications

- Align first-login password validation with the configured policy — `b71892d0902480a5e430bf4c10439d167508301c` (`kmendell`)
- Prevent passkey MFA failures caused by reactive options — `95e5a3bc14706e69a9a366794d92706c55a53a7f` (#3926) (`kmendell`)
- Preserve notification event subscriptions during partial settings updates and warn when none are subscribed — `817444abbd7984401e9f2e3ef59447e474f8d97b` (#3925) (`kmendell`)

## Vulnerability management and Docker compatibility

- Fall back to `cpuset` for Trivy when the Docker host lacks CFS quota support — `41eae6334d8807d7fd7c159b73f157b28422e2a8` (#3910) (`kmendell`)
- Allow vulnerability management to be disabled per environment — `4e432b30a69458c2077f9eac5ceb1a83709282b6` (#3914) (`kmendell`)
- Pull pre-deploy runner images using configured registry credentials — `989e160ec544842d0db69ade182037cd2976b310` (#3918) (`kmendell`)
- Fail image patching early when Docker lacks the containerd image store — `6fdcf37c2dba690a227d09e1bf5aaf3a3c632330` (#3928) (`kmendell`)

## Projects and GitOps

- Preserve existing file modes when saving project and global environment files — `c92f3932cca1597c3d3fe3484b3d9a1e41289216` (#3919) (`kmendell`)
- Preserve configured directory modes for GitOps directory-sync project roots — `31081659de472c06a639bd53e1615dff5077b5ac` (#3920) (`kmendell`)
- Treat identity bind mounts as mapped when re-resolving escaped relative Compose paths — `7b19b854ace736bedafd0a632e8cb54f3420696a` (#3924) (`kmendell`)
- Sort projects by live status instead of the stale persisted status — `0b594d1fd17c50285d9e7956f7bc8a488200c27b` (#3923) (`kmendell`)

## Interface and dashboard

- Keep the environment detail page stable when navigating back to the list — `73d478211ebe090dc5afe38c098361e2b5770472` (#3921) (`kmendell`)
- Prevent the project log panel from recursing on the viewer stop callback — `e8cc329c1042b896669ae091d64e6a8cbd15bf0f` (#3927) (`kmendell`)
- End dashboard statistics loading on stream failure and retry on refresh — `16b7b59d5e6442bd8d2e0181356fb8f5d6488ebc` (#3930) (`kmendell`)

---


## 2.11.0

_2026-09-13_

> [!NOTE]
> This release adds durable job execution, Docker event streaming, label-based container management, non-UTF-8 workspace uploads, and improved backup recovery. It also improves synchronization, auto-update recovery, project workflows, frontend performance, and error reporting.

### Features and improvements

- Added durable job execution with offline recovery (`58823c2ac4afd674f88bccee38b5da9e985da335`, #3863) (`kmendell`).
- Streamed Docker daemon events to the Arcane event log (`2a61718a3af98393ddcdef40d02d30fe416c70ec`, #3862) (`kmendell`).
- Added tag-based container updates (`f8f456a62b866108b3c8c433cb04f8d6f6c119bb`, #3865) (`kmendell`).
- Added filtering for containers and projects by labels, plus support for hiding containers through labels and Compose metadata (`5dfd281c628bac0b4880c465bd629040d94a301e`, #3874; `6006dbefd64e437e4935c80e38006b96d53c4b93`, #3875) (`kmendell`).
- Added support for uploading non-UTF-8 workspace files (`a38a0a2fbff09efeeda6430be15c933af00719fe`, #3859) (`neurekadev`).
- Linked Git-managed projects and synced files to their repositories (`6eed748e3fc976ebeaa8a227239ec8b7565ad86d`, #3879) (`FusselTV`).
- Added backup recovery key import and reset confirmation controls (`16db5a33747b49350407073aa0040baa5e151947`, #3884) (`neurekadev`).
- Improved environment synchronization by surfacing failures and recording manual sync activity (`c6ad1016d913efd100260967dc1a5da8cacb7e32`, #3854) (`kmendell`).
- Improved auto-update recovery, job activity integration, and per-container outcome reporting (`5d055f66d796ca79aabf59adfd3d4b7c3986404e`, #3867; `472b50ed15b7d550eee0173e01f1f77a129601bb`, #3872) (`kmendell`).
- Improved user validation and password policy feedback (`832cf6eca30be8fbf5f3eb19786f5d8a16c43751`, #3851) (`baejihoon`).
- Improved frontend table scrolling while preserving glass effects (`ca9917fc5cbdd462734754409c5657908bd30475`) (`kmendell`).
- Improved Easy Join discovery on non-manager environments (`436e20bcee37138fc369eecf02eab6b5f682ace2`, #3902) (`kmendell`).
- Improved diagnostics for projects with unreadable `.env` files (`e8c92c5e6bae99251268749c4d16c53ecbebd16f`, #3909) (`kmendell`).

### Fixes

- Surfaced JWKS initialization errors instead of readiness timeouts (`eeb79a68e86702825eca2531b933c9bd801d6201`) (`kmendell`).
- Normalized identity and display text with Kit struct tags (`b51613f2c6d389e20be507be5db1f53f48600ac6`, #3856) (`kmendell`).
- Detected missing S3 repositories and paused remote backups (`4ff83971e1a20c80ceceba27153549047461898d`, #3869) (`kmendell`).
- Enforced administrator requirements for environment tokens (`4fe4c7ed9483dff7d43e3c4bee6a92037ce886b4`, #3881) (`kmendell`).
- Added missing edge tunnel routes (`88514f756319179e407c96a5b9226825944ccdc0`) (`kmendell`).
- Clarified credential requirements when changing repository URLs (`2081406e035b0f761533fa23fdae5e5c810ecdb7`, #3886) (`kmendell`).
- Fixed mobile navigation label stacking (`de66d6330d6cf19584b38aa201ae56f8047ebda1`) (`kmendell`).

### Refactoring

- Centralized Compose workflows and consolidated project files (`9b45fd5572e59b0696ebfcb61a7d7a983ea0b4ce`, #3860) (`kmendell`).
- Consolidated frontend components (`1ad4f285c5a2b8ac471c9fa1b1100b1ab773d5fa`, #3864) (`kmendell`).
- Adopted Echo request IDs and SPA static middleware (`f8e4f75473950f4772bb141a8554ce22d9d99393`, #3873) (`kmendell`).
- Replaced `svelte-check-rs` with the official `svelte-check` (`3dac10c2d53e2cae90e63b18e468c9263347c693`) (`kmendell`).
- Cleaned up effect usage and adopted proper Svelte reactivity (`5df09ed475c4bac4ab6f54e1b9bdde1ac1c55105`, #3904) (`kmendell`).
- Aligned frontend stores and attachments with Svelte best practices (`2d0ac4a8c93c04d5657a7c3c5880b739703bc8cd`, #3907) (`kmendell`).

### Dependencies

- Updated `go.getarcane.app/acfs` to v0.6.0 (`5ba5ad4d20d8302051112c9c18ad29edc90c2d9f`, #3857) (`kmendell`).
- Updated `charm.land/log/v2` from 2.0.0 to 2.0.1 (`57bd14795309fe11901cef510dc1cf8332c9a984`, #3890) (`dependabot`[bot]).
- Updated `github.com/containerd/containerd/v2` from 2.3.4 to 2.3.5 (`a8bf2eee2bf1f197cd254b356e89d80c3df08e3f`, #3895) (`dependabot`[bot]).
- Updated `golang.org/x/time` from 0.15.0 to 0.16.0 (`34e73a4648f34205a86f3bb460b0626307d72c8e`, #3894) (`dependabot`[bot]).
- Updated `golang.org/x/sys` from 0.47.0 to 0.48.0 (`987548b2a807d8d0916592faab55c589abb74a68`, #3889) (`dependabot`[bot]).
- Updated `golang.org/x/oauth2` from 0.36.0 to 0.37.0 (`6a9ff7aa64fbec74e379b5dc9622699189093d73`, #3892) (`dependabot`[bot]).
- Updated `golang.org/x/sync` from 0.22.0 to 0.23.0 (`a50ab984528cf443c07e1a58052a09af2632dd63`, #3893) (`dependabot`[bot]).
- Updated `golang.org/x/mod` from 0.40.0 to 0.41.0 (`a423806a3f1c99073382c6e3b0ce5184aecdd52b`, #3888) (`dependabot`[bot]).
- Updated `modernc.org/sqlite` from 1.57.0 to 1.58.0 (`da6712ddfee61340f5286aa9982fd5f8f87bc647`, #3891) (`dependabot`[bot]).

---


## 2.10.2

_2026-09-05_

> [!NOTE]
> This release adds performance improvements across authentication, Docker calls, scheduled scans, project loading, and CVE serving. It also fixes container shell handling, scheduler overlap, image digest display, authentication flows, agent reconnection, and several UI and integration issues.

## Fixes

- Surface container shell close reasons and disable WebSocket compression — `30e1bb590a34d9aeded744a71d39e8709b3b7b33`, `b9b8c813f6d3735770f2bc1bf5c80b4967eb7e26` / #3814 (`kmendell`)
- Skip overlapping scheduled cron job runs — `51cf6bb6a1049a01596a5933ddb2508de6938dea`, `5232b4d04bfb482ed9d3ec869f30ec2fee03ca30` / #3815 (`kmendell`)
- Refactor image digest inspection logic — `d256fc2787efd18341d84e63e59e7cd38300e99d` / #3826 (`jdrouhard`)
- Keep the first-login password dialog open and clear its flag after an admin password change — `6f90da73f3606e42e58a0f00c98208f5817c27c9` / #3831 (`kmendell`)
- Allow the frontend to recover from stale chunks after a redeploy — `8c294a7316f3616a704edfec366f4adccd91a577` (`kmendell`)
- Keep edge agents on gRPC after a manager restart — `4febf6d0dcf64997b53cba7743d082b4c7550979` (`kmendell`)
- Show digest-pinned image references — `5c0592994278ac9ab4600966dcdb460ecbef857b` / #3836 (`kmendell`)
- Hide passkey login when no credentials are registered — `b7b568e1a6911bf1b8369de129af792fb0f23e4e` (`kmendell`)
- Honor SSH usernames in Git repository URLs — `837fe10c92ddbb2391d7b13475d475a68f7fca2c` (`kmendell`)
- Support host memory accounting for Docker inside LXC — `416e93a4be282a5d26025f9fd00f3ae56c70bb71` / #3846 (`kmendell`)
- Load project digests automatically when entering the Updates page — `8d5eaeb9dda0072736eb67272de4d7d781d7472b` (`kmendell`)
- Sort environments by name while placing the current selection first — `4e0f1dcfc074a4562b59ef03ee49dabbd68f40f5` (`kmendell`)
- Rate-limit webhook triggers by token instead of client IP — `de1e978810a490fd7930a634bd4df765a50f65b2` / #3742 (`ohOgil`)
- Run backups in an activity instead of locking the UI — `dd16fd942afaed4db4d63ad4fa787bce20251f8d` / #3847 (`kmendell`)

## Performance

- Serve cached authentication token state — `65fcfa637919992c81b373396265455a1f08ae3c`, `5e8ecabd4f0c2aa3c3011baab6761dc13aabc96f` / #3816 (`kmendell`)
- Route Docker daemon calls through singleflight callers — `64c2500b669f343451f2541a045b578e10ee172b` / #3818 (`kmendell`)
- Share one stream producer across all clients — `db9878d01dccfed0406cee7c5e573a7f2c8637fe` / #3819 (`kmendell`)
- Look up Copa targets by digest instead of issuing database queries — `ddcd50530759ed0b31d2f717e7d82a213bfd655d` / #3821 (`kmendell`)
- Validate the projects metadata cache by file modification time and resolve entries in parallel — `0b44e8dd5e16131015e18c70601c79b1c2cad9a9` / #3823 (`kmendell`)
- Serve the CVE list from a normalized table — `31a9896dfb052ece34d7ba4c14d8347b9ad8a8b5` / #3825 (`kmendell`)
- Bound scheduled scans, skip unchanged images, and avoid remounting during navigation — `8299a56c5430f9a04ee132b15f58a9e46f810dc0` / #3829 (`kmendell`)
- Dispatch notification providers concurrently — `767992dc34a4b98d35fb220425bf51ea9b123961` / #3820 (`kmendell`)

## Improvements and refactoring

- Allow selecting registries for Arcane Tools and Trivy databases — `b85caceeef0ba5dd094ce1fcb82805acfd2a6445` / #3830 (`kmendell`)
- Clean up duplicate HTTP client logic — `8a74c1b729e6bd0b02e1bcf17a824cc445cb2eb3` (`kmendell`)

## Dependency updates

- Bump `react-email` from 6.9.2 to 6.9.3 — `0cbb2590792d935ff2c7a20468e91edc3b318304` (`dependabot`[bot]); `8dd0210aec7303fa506cdf77e235804961107a7d` / #3806 (`kmendell`)
- Update the `tanstack-table` group with two updates — `f58bc47404cbc61ca0c2a62a4d48436e5b2b5688` (`dependabot`[bot]); `0a7ea50401c95aff42f90b94172b0c2f42ece4cb` / #3799 (`kmendell`)
- Bump `ky` from 2.0.2 to 2.1.0 — `5700fb7f52a95e3e21ab0fce8d5a7e453cb0201c` (`dependabot`[bot]); `ab3eaae5751c0abe8ae326b35b565b43f2ed678f` / #3802 (`kmendell`)
- Bump `svelte` from 5.56.10 to 5.57.0 — `3db4f4a591fd43aff54d5d9ca679780f6d9c5e35` (`dependabot`[bot]); `efb72f212b9795ecccfcf3b792a0e76dedebb1c6` / #3808 (`kmendell`)
- Bump ``tanstack`/svelte-query` from 6.1.43 to 6.1.48 — `917e6c267748da315f93855dadbea3444466f12c` (`dependabot`[bot]); `242744189b8e1065be494d5cd25c8a97ecb511c0` / #3807 (`kmendell`)
- Bump `pnpm` to v12.2.1 — `7d33837fd5a2d8bfd9617dabe7347f1ea06ca1c2` (`kmendell`)
- Bump ``xyflow`/svelte` from 1.6.3 to 1.6.5 — `1829e66194ca404bd8ff4b211e693a7d149ac184` / #3810 (`dependabot`[bot])
- Bump `github.com/nicholas-fedor/shoutrrr` from 0.18.0 to 0.19.0 in `/backend` — `343dc2020f10c610f81bb5834bcc5b858377afbe` / #3840 (`dependabot`[bot])
- Bump `golang.org/x/crypto` from 0.55.0 to 0.56.0 in `/backend` — `37226ae35749563489551c840ca2b1620e07e3e6` / #3844 (`dependabot`[bot])
- Bump `github.com/coreos/go-oidc/v3` from 3.20.0 to 3.21.0 in `/backend` — `504e5b6dda7ea16bdab84eb6b72c1da47e90414d` / #3845 (`dependabot`[bot])
- Bump `github.com/pressly/goose/v3` from 3.27.3 to 3.28.0 in `/backend` — `d6271ea3045682a063b516ea0f1d71fc2f7e4a64` / #3841 (`dependabot`[bot])
- Bump `github.com/klauspost/compress` from 1.19.2 to 1.20.0 in `/backend` — `71d866fefdd79552afd4db123fd01cbd29199753` / #3843 (`dependabot`[bot])
- Bump `github.com/mattn/go-runewidth` from 0.0.28 to 0.0.29 in `/cli` — `5137b5dcb4efe2e6107adc7d316af4ec9132f01b` / #3838 (`dependabot`[bot])

---


## 2.10.1

_2026-09-02_

> [!NOTE]
> This release fixes browser session cookie size issues and missing sidebar usernames.
> It also updates the gopsutil and zod dependencies.

### Fixes

- Issue compact browser session cookies instead of the larger ML-DSA access JWT — `df7c24c85e9d4fa9d380532db928ecc3aa13dc17` (`kmendell`); `e874390f6b4ca611a4b5f733868cca1e01138aca` / #3813 (`kmendell`).
- Fall back to the username when the display name is unset in the sidebar user menu — `0c7174f1089079d79535563ac2d54b032ea6914a` (`kmendell`).

### Dependencies

- Bump `github.com/shirou/gopsutil/v4`, including 4.26.7 to 4.26.8 — `c9ad2e6f9f9751764e5608128b7e55abf9349b88` (`dependabot`[bot]); `dd02c011c575c298dbd3f3167e4ba291edc06c59` / #3798 (`kmendell`).
- Bump `zod` from 4.4.3 to 4.5.4 — `d95764cf15a2867e2ac573f8cf6f78654da597d7` / #3812 (`dependabot`[bot]).

---


## 2.10.0

_2026-09-01_

> [!NOTE]
> This release adds selective system restores, scheduled volume backups, Convert to Compose, direct image patching, Apple push notifications, and ML-DSA-87 signing for authentication and edge mTLS.
> It also improves upgrade reliability, image update discovery, project logs, Swarm access, backup downloads, and UI performance.

## Backups and recovery

- Add selective system restores and harden recovery — `874134cfedc2e8ae44e6f0cd7e957e87bc760988` (#3708) (`neurekadev`)
- Add system-managed volume backup scheduling — `53a959f93e26193c6c9ac4bb4053555f18e8b2ff` (#3737) (`neurekadev`)
- Reduce S3 backup download amplification — `538350af6c72d0e6d80164f6aacb3b8dd02cd1bd` (#3773) (`kmendell`)

## Containers, images, and projects

- Add experimental Convert to Compose for running containers — `9aef34e4ea703cbee29d31a4338413018ce54f34` (#3746) (`kmendell`)
- Add direct Copacetic image patching — `3617720518f0bdfc4282a7b5844508f3b7da60ec` (#3744) (`kmendell`)
- Restrict Copa patches to OS-level issues — `e95c55326a59a615993113e0ee809df734a40b0a` (`kmendell`)
- Store raw Trivy reports in the database and fix patch-target pagination — `53e7e82715bfebd9ed0d1a27dc0b777d0bbd68b0` (`kmendell`)
- Honor UI container exclusions during image update discovery — `b9b2092c0e36d3eaba66335e003b7ecd5e858540` (#3763) (`kmendell`)
- Stop checking Arcane-built local images against registries — `8d10b7db2d34aefa44f0f9a684f3b84b2ae355d7` (`kmendell`)
- Query image update information directly instead of caching it per container listing — `509c6e81babef8c3ac0b4bf9c418c1d3115c50a8` (`kmendell`)
- Resolve upgrade target images for blank-target self-upgrades — `8bbd157a2963874998c481487d132f460cb15b1c` (#3772) (`kmendell`)
- Honor `COMPOSE_FILE` and other predefined environment variables in projects — `6e1dbb2d22858014970f3b235b73acea0fc70ad5` (#3709) (`kmendell`)
- Forward registry authentication when deploying Swarm stacks from Git Sync or source edits — `1570a1da7a00e20012dcdf3d5496e2d9f39f732f` (#3787) (`elfensky`)

## Reliability and operations

- Return HTTP 200 from the environment health check — `6b46c36a237328fc0728ac8fd02e8bc79a149986` (`kmendell`)
- Write workspace files using the volume’s runtime identity instead of root — `f4958ae8c8318bd921ef5be4ae9a6436309b0cd5` (#3745) (`kmendell`)
- Match Docker CLI memory accounting for cgroup v1 containers — `4c479f1c5b01ae6932e2de2ad91ca79aa6874edc` (`kmendell`)
- Purge leftover Git clone scratch directories — `d57d18f1136c1e518be656615f6e2df01d777e34` (#3771) (`kmendell`)
- Preserve stderr streams and Docker timestamps in project logs — `cac8a9090baea3b44aa2868d195cd21c3dcf62f0` (#3770) (`kmendell`)
- Allow the Viewer role to browse Swarm resources — `3f205dea94fa6d40189cf80eec665e39c5131e60` (#3779) (`kmendell`)
- Trigger agent self-upgrades asynchronously and pass the manager’s resolved target version — `d857910d9b08f96e7739c679415b18fd192a01b4` (#3786) (`kmendell`)
- Serialize explicit empty values in partial-update DTOs with `omitzero` — `24592561d9154da35d7fecd380e12c50e3c5783a` (`kmendell`)

## Authentication and notifications

- Add native Apple push notifications for the iOS app — `4b1abefec6b9b93ea331e1259e061c6862025a11` (#3783) (`kmendell`)
- Sign and verify sessions, OIDC, passkeys, and edge mTLS with ML-DSA-87 — `2993fd316d41fafc110476370870a49b9202969c` (#3785) (`kmendell`)
- Accept display names in email notification From addresses — `034e7e7efd4e756f0c3145099f24f2afe0bc7596` (#3776) (`ohOgil`)

## User interface

- Improve table-scrolling performance across all views — `1243d8e0bafdc110b8443ef710d999e5104ce632` (`kmendell`)
- Keep dialog widths within the content area — `5e7acb61d3bb6ef4bc60a80266c424f1d40d02c2` (`kmendell`)
- Move frontend files into a more maintainable structure — `938882a174322a1bbc6fe50fe926a4c61820797b` (`kmendell`)

## Dependencies

- Bump `github.com/aquasecurity/trivy` from 0.69.3 to 0.72.0 in `/backend` — `29784fead298d740fb07db2754d53ff55e3bb9c4` (#3748) (`dependabot`[bot])
- Bump `github.com/sirupsen/logrus` from 1.10.0 to 1.10.1 in `/backend` — `be4220fa2cc44c348177de5c39354b716a517413` (#3753) (`dependabot`[bot])
- Bump `github.com/quay/claircore` from 1.5.52 to 1.5.53 in `/backend` — `611b5d7ff298ccd51b0675874354282aa117356c` (#3747) (`dependabot`[bot])
- Bump `github.com/samber/hot` from 0.13.0 to 0.13.1 in `/backend` — `cecdb777ec0f3487ab442f2bd1a45dc1120f0564` (#3754) (`dependabot`[bot])
- Bump `charm.land/bubbles/v2` from 2.2.0 to 2.2.1 in `/cli` — `b631dd67c34ef642c3bb177ad3d9df09c0974b0d` (#3752) (`dependabot`[bot])
- Bump ``tanstack`/svelte-query` from 6.1.39 to 6.1.43 — `55762896904d9453f2c2cbeb26645b6e0f6818a2` (#3761) (`dependabot`[bot])
- Bump `github.com/google/go-containerregistry` from 0.21.9 to 0.22.0 in `/backend` — `3c0aac7c557ace8a15ffbd60dd6dc4448ec43a93` (#3755) (`dependabot`[bot])
- Bump `marked` from 18.0.10 to 18.0.11 — `201a3ff183a0f07e342398d0b1b12ca3847777a5` (#3759) (`dependabot`[bot])

## Refactoring

- Use generics to eliminate redundant logic — `671ebef57234c40acba287925c5ee6ac9efdd399` (#3683) (`kmendell`)
- Migrate JWT and JWKS handling to jwx v4 — `45b063a074f521f45591f58c7b1d89b4395dc267` (#3790) (`kmendell`)

---


## 2.9.0

_2026-08-26_

> [!NOTE]
> This release adds automated S3 backups, standalone container editing, batched container-update notifications, and GitOps redeployment for stopped projects.
> It also expands the CLI with commands for vulnerabilities, activities, and webhooks while improving project handling, OIDC support, and API behavior.

## Features

- Add automated S3 backups — `555c5dfbac478e7bbe336fff29cfe4d6277b2d6d` (#3459) (`affeldt28`)
- Batch container-update notifications — `0239f62b45c7b2d485285a54fc54e44b6a0721e8` (#3650) (`wyx1818`)
- Add the ability to edit standalone containers — `24894fc7310b747e95d2b5d59e0a5100bb8bf12f` (#3646) (`kmendell`)
- Add renaming for unused volumes — `1e413ada2f2413fa2a7c97798288b73ddb9d6b6c` (#3704) (`neurekadev`)
- Pull and redeploy images after GitOps sync for stopped projects — `f17e84412ae41dac1945f5b6896bafce8c244bb9` (#3698) (`ohOgil`)
- Add CLI commands for the latest server features and adopt hyphen-free command naming — `d84511b8d67bef5fe3117832c9173ecc987e38da` (`kmendell`)
- Add CLI commands for vulnerabilities, activities, and webhooks with end-to-end coverage — `f4f9df0e8f1373a9e7fcba145383fcda8b4b3fc2` (`kmendell`)

## Fixes

- Ensure stable ordering for page walks without an explicit sort — `bf783a828ef816acf789851dffb2b8b8ed249450` (#3648) (`kmendell`)
- Percent-decode API path parameters before use — `c469305cdacf49b80f7f5639f00eef597c1ca102` (#3682) (`kmendell`)
- Show Git-synced project files as read-only instead of hiding them or crashing — `da21e2694754434d9b6b936834aed44173378ef1` (#3690) (`kmendell`)
- Send the build directive for projects from the backend — `53017c67cf91656965d667bf23e80dc0b46bd482` (#3691) (`kmendell`)
- Allow assigning roles to OIDC users and handle username collisions during OIDC login — `c38c2580fb14f8a8f15f74ef9203bfdb9896c466` (#3692) (`kmendell`)
- Make the update-all dialog scroll correctly with large fleets — `b7a619b2c7f8f08f05cc78f3db51ac6aa63e9ef4` (`kmendell`)
- Validate cgroup-derived container IDs during self-detection with `network_mode: service` — `c24013107eff0adba0813b66b50350a03a487895` (#3710) (`kmendell`)
- Handle updates to discovered Compose projects — `275aface140f0d41e67adef402859f8a2a6ba207` (#3711) (`kmendell`)

## Refactoring

- Upgrade to Go 1.27.0 — `b22edb6909c5497f3e72e27d4570551c7fb2fe91` (#3680) (`kmendell`)
- Use native Temporal for time and date parsing — `60c2dee13cd9405175b6e0a5d65053724bb005cd` (#3714) (`kmendell`)
- Use AI generation for GitHub release notes — `2240e8f0c7a49331f3ba7e385d7b793b844fbcaa` (#3739) (`kmendell`)

## Dependency updates

- Bump ``sveltejs`/kit` from 3.0.0-next.21 to 3.0.0-next.23, then to 3.0.0-next.25 — `cd8c48b36c926a5342a5b83f373269e4ec4093a1` (#3672), `70475a2cf7ca52f2d017422551ce645e4507aaa4` (#3727) (`dependabot`[bot])
- Bump `svelte` from 5.56.8 to 5.56.9, then to 5.56.10 — `d4d83941e2685a2273a6437670d17b71816d5620` (#3666), `1478dd7df710c42161b16f7cb07be79193e7570b` (#3724) (`dependabot`[bot])
- Bump `svelte-sonner` from 1.1.1 to 1.2.1 — `39ce639ebe506fb4b825fd08335a98bc55a7efd1` (#3670) (`dependabot`[bot])
- Bump ``xyflow`/svelte` from 1.6.2 to 1.6.3 — `a59e1e8cdc38513921dc01c4e686581e208fd10d` (#3668) (`dependabot`[bot])
- Bump `charm.land/lipgloss/v2` from 2.0.5 to 2.0.6 in the CLI — `98f5cac2359a4b5dd42355b9c4da24ebc1a1739d` (#3662) (`dependabot`[bot])
- Bump ``codemirror`/view` from 6.43.8 to 6.43.9 — `f2f34fac879a920afa772c0a6f0b509b7a74c478` (#3664) (`dependabot`[bot])
- Bump the AWS SDK for Go v2 dependency group with five updates in the backend — `ffc1f128f487d1942f56c636c1daeba757649e57` (#3731) (`dependabot`[bot])
- Bump `github.com/samber/slog-echo/v2` from 2.0.0 to 2.1.0 in the backend — `6c3f58f2b29acfb341d2071857e089b68f69529d` (#3735) (`dependabot`[bot])
- Bump `go.getarcane.app/acfs` from 0.4.1 to 0.4.2 in the CLI and backend — `65b97153f05e20107ca04c70c60f3c1210409ac3` (#3722), `8087a444b343b9e8099df3a40d3a6fbb67c85441` (#3732) (`dependabot`[bot])
- Bump `github.com/mattn/go-runewidth` from 0.0.27 to 0.0.28 in the CLI — `3f43202a9c7550d087f60077a53ae59616b925f7` (#3719) (`dependabot`[bot])
- Bump `go.getarcane.app/updater` from 0.7.2 to 0.7.3 in the backend — `d9b58268878a9a3de48013a6aa6d1f2b1681112b` (#3733) (`dependabot`[bot])
- Bump `go.getarcane.app/docker/convert` from 0.1.0 to 0.2.0 in the backend — `8d52e7a704f675fcc01a31a72b29b9a8e5799011` (#3734) (`dependabot`[bot])
- Bump `charm.land/bubbletea/v2` from 2.0.8 to 2.0.9 in the CLI — `f012dbf16a2473a78fa9c44e6b2e7c384e522679` (#3720) (`dependabot`[bot])
- Bump `charm.land/bubbles/v2` from 2.1.1 to 2.2.0 in the CLI — `29c5dc6afd682d08a26185ec5aa07a88e17ac6f9` (#3721) (`dependabot`[bot])
- Bump ``tanstack`/svelte-query` from 6.1.38 to 6.1.39 — `d200e9f73555d23b26a7e80270283fa3a9302213` (#3725) (`dependabot`[bot])
- Bump `bits-ui` from 2.18.1 to 2.19.0 — `3646524258861b2f6d67f7bd67be4b96a830e0c0` (#3728) (`dependabot`[bot])
- Bump `marked` from 18.0.9 to 18.0.10 — `82a2771040785fd68d44d1c66d8691543b3c4d7a` (#3729) (`dependabot`[bot])
- Bump `vite-plus` to 0.3.0 — `f3002cbd30db67f0bd4e05feaf9dec830b1b35a3` (`kmendell`)
- Bump ``tanstack`/virtual-core` from 3.17.7 to 3.17.8 — `ea1ab4b086e857166bdff9f43fabb92f7cdb7360` (#3723) (`dependabot`[bot])

---


## 2.8.1

_2026-08-21_


### Bug fixes

* report never-pulled image refs as a distinct 'not pulled' state instead of failing the update check ([#3631](https://github.com/getarcaneapp/arcane/pull/3631) by `kmendell`)
* localize category cards ([#3596](https://github.com/getarcaneapp/arcane/pull/3596) by `InfinityPacer`)
* coalesce concurrent Docker image/container list calls to cut duplicate decodes ([#3635](https://github.com/getarcaneapp/arcane/pull/3635) by `kmendell`)
* gate project archiving on live Docker state instead of stale persisted status([c487936](https://github.com/getarcaneapp/arcane/commit/c487936819c6dfbc8ed651293f149d89bf76edfd) by `kmendell`)
* use stored credentials for non-Docker Hub registries ([#3639](https://github.com/getarcaneapp/arcane/pull/3639) by `BobzTH`)
* add missing options to project redeploy dropdown([f7cb885](https://github.com/getarcaneapp/arcane/commit/f7cb8856213112e994132dbf8380bfca91dd4ecf) by `kmendell`)
* go1.26.6 h2c ReadHeaderTimeout regression([6d4f222](https://github.com/getarcaneapp/arcane/commit/6d4f222389cfa48e52d575bc3ae4a459904053cc) by `kmendell`)
* use errors.Is(err, fs.ErrNotExist) for acfs error checks ([#3647](https://github.com/getarcaneapp/arcane/pull/3647) by `rohitkumbhar`)
* unblock git sync workspaces and pre-deploy hooks on permission edges ([#3637](https://github.com/getarcaneapp/arcane/pull/3637) by `kmendell`)

### Dependencies

* bump the aws-sdk-go-v2 group in /backend with 3 updates ([#3616](https://github.com/getarcaneapp/arcane/pull/3616) by `dependabot`[bot])
* bump golang.org/x/mod from 0.38.0 to 0.39.0 in /backend ([#3618](https://github.com/getarcaneapp/arcane/pull/3618) by `dependabot`[bot])
* bump the tanstack-table group across 1 directory with 2 updates ([#3613](https://github.com/getarcaneapp/arcane/pull/3613) by `dependabot`[bot])
* bump github.com/docker/compose to v5.5.0 ([#3643](https://github.com/getarcaneapp/arcane/pull/3643) by `kmendell`)
* bump to go v1.26.6([ce37184](https://github.com/getarcaneapp/arcane/commit/ce371847f03e061e4adabdbaf36b52933512b9cb) by `kmendell`)

### Other

* move models into standalone domain packages ([#3636](https://github.com/getarcaneapp/arcane/pull/3636) by `kmendell`)



**Full Changelog**: https://github.com/getarcaneapp/arcane/compare/v2.8.0...v2.8.1

---


## 2.6.0

_2026-07-30_


### New features

* raw docker CLI output for all operations + interactive watch mode ([#3376](https://github.com/getarcaneapp/arcane/pull/3376) by `kmendell`)
* clickable dashboard tiles, volumes tile, and default landing page ([#3383](https://github.com/getarcaneapp/arcane/pull/3383) by `kmendell`)
* add row, bulk, and Update All actions to the updates page ([#3398](https://github.com/getarcaneapp/arcane/pull/3398) by `kmendell`)

### Bug fixes

* harden gRPC tunnel reliability and request lifecycle ([#3325](https://github.com/getarcaneapp/arcane/pull/3325) by `kmendell`)
* prevent image update checks from getting stuck in a running state ([#3327](https://github.com/getarcaneapp/arcane/pull/3327) by `kmendell`)
* preserve IPAM fields in network inspect responses ([#3335](https://github.com/getarcaneapp/arcane/pull/3335) by `kmendell`)
* remove full stack trace from logging([1bed071](https://github.com/getarcaneapp/arcane/commit/1bed0714fc36f9bd0d0c170f0fcedd1bfe33e380) by `kmendell`)
* cor

---


## 2.5.0

_2026-07-21_


> _Maintenance (2026-07-25):_ **Fix the app being SIGKILLed instead of shut down cleanly.** The AppArmor profile granted `signal (send) set=(...)` but not `receive`. AppArmor mediates signal *delivery* as well as sending, so s6's SIGTERM never reached the app: the graceful shutdown was skipped and the container was killed after the grace period (exit 137). The rule is now `signal (send,receive),`. Measured on one identical image with only this rule varied: no signal rule -> 13.2s/exit 137; `signal (send) set=(...)` -> 12.7s/exit 137 with no cleanup logged; `signal (send,receive),` -> 6.9s/exit 0 with the full s6 shutdown sequence. Now enforced by `.github/scripts/validate-apparmor.sh` (rule 4) and by the smoke test, which fails on exit 137 under confinement. Rebuild/reinstall the app to pick up the corrected profile.

### New features

* unify swarm node agent deployment and easy join swarm agent/nodes ([#3279](https://github.com/getarcaneapp/arcane/pull/3279) by `kmendell`)
* replace scheduled image polling with Docker event-driven update checks ([#3290](https://github.com/getarcaneapp/arcane/pull/3290) by `kmendell`)
* redesigned events view to remove bulky dialog ([#3301](https://github.com/getarcaneapp/arcane/pull/3301) by `kmendell`)
* redesigned templates browser and view ([#3304](https://github.com/getarcaneapp/arcane/pull/3304) by `kmendell`)
* redesign global variables with environment scoping and secrets ([#3311](https://github.com/getarcaneapp/arcane/pull/3311) by `kmendell`)
* rework activity center ui/ux and backend lifecycle ([#3313](https://github.com/getarcaneapp/arcane/pull/3313) by `kmendell`)

### Bug fixes

* preserve tag when saving update records for tag`digest-pinned` images ([#3242](https://github.com/getarcaneapp/arcane/pull/3242) by `pkoutsovasilis`)
* tab routing for all pages ca

---


## 2.4.0

_2026-07-11_


### New features

* restart dependent services on project-level service restart ([#3103](https://github.com/getarcaneapp/arcane/pull/3103) by `pkoutsovasilis`)
* support for docker override files ([#3104](https://github.com/getarcaneapp/arcane/pull/3104) by `kmendell`)
* increase max session timeout limit to 1 year ([#3222](https://github.com/getarcaneapp/arcane/pull/3222) by `OlziYT`)
* localized timezone based on current locale ([#3238](https://github.com/getarcaneapp/arcane/pull/3238) by `kmendell`)

### Bug fixes

* scope project update backup to changed files and lazy-load file tree ([#3158](https://github.com/getarcaneapp/arcane/pull/3158) by `kmendell`)
* workspace editor showing stale file content after save ([#3188](https://github.com/getarcaneapp/arcane/pull/3188) by `kmendell`)
* don't overwrite good image update records on registry rate-limit errors ([#3190](https://github.com/getarcaneapp/arcane/pull/3190) by `kmendell`)
* skip SMTP auth without full credentials and add none aut

---


## 2.3.2

_2026-07-05_


### Bug fixes

* dialog now owning there own close states, cause mutiple to show at one time([d253fc5](https://github.com/getarcaneapp/arcane/commit/d253fc5d7c081ca43c1385d13da2e127d8bc9e3e) by `kmendell`)
* hide phantom projects from showing in the frontend when deleted ([#3136](https://github.com/getarcaneapp/arcane/pull/3136) by `kmendell`)
* keep modals and menus opaque in dark mode when Glass & Blur is off ([#3139](https://github.com/getarcaneapp/arcane/pull/3139) by `othyn`)
* nested compose files discovery permission issues ([#3096](https://github.com/getarcaneapp/arcane/pull/3096) by `kmendell`)
* ntfy tls regression, image update notifcation flag not be recognized ([#3143](https://github.com/getarcaneapp/arcane/pull/3143) by `kmendell`)
* notification sending rework for reliability ([#3144](https://github.com/getarcaneapp/arcane/pull/3144) by `kmendell`)
* use explicit context for notifications([6987b5e](https://github.com/getarcaneapp/arcane/commit/6987b5e046c3a00c54c88ee54219dc8f

---


## 2.3.1

_2026-07-03_


### Bug fixes

* discard env_file when loading projects to match compose CLI config-hash ([#3100](https://github.com/getarcaneapp/arcane/pull/3100) by `pkoutsovasilis`)
* set explicit gorm LRU cache TTL to avoid constantly rising heap memory ([#3102](https://github.com/getarcaneapp/arcane/pull/3102) by `kmendell`)
* only display memory usage thats non-reclaimable ([#3105](https://github.com/getarcaneapp/arcane/pull/3105) by `kmendell`)

### Dependencies

* bump prettier from 3.9.0 to 3.9.3 ([#3116](https://github.com/getarcaneapp/arcane/pull/3116) by `dependabot`[bot])
* bump `tanstack`/svelte-query from 6.1.35 to 6.1.36 ([#3115](https://github.com/getarcaneapp/arcane/pull/3115) by `dependabot`[bot])
* bump golangci/golangci-lint-action from 9.2.1 to 9.3.0 ([#3106](https://github.com/getarcaneapp/arcane/pull/3106) by `dependabot`[bot])
* bump the tanstack-table group across 1 directory with 2 updates ([#3126](https://github.com/getarcaneapp/arcane/pull/3126) by `dependabot`[bot])
* bump githu

---


## 2.3.0

_2026-07-02_


### New features

* add appearance toggles for blur and interface animations ([#3091](https://github.com/getarcaneapp/arcane/pull/3091) by `othyn`)

### Bug fixes

* edge tunnel go routine leak ([#3073](https://github.com/getarcaneapp/arcane/pull/3073) by `kmendell`)
* users with env only scopes unable to access the UI ([#3081](https://github.com/getarcaneapp/arcane/pull/3081) by `kmendell`)
* use correct disabletlsverification parameter for ntfy ([#3084](https://github.com/getarcaneapp/arcane/pull/3084) by `kmendell`)
* dont create trivy cache in server/client mode ([#3087](https://github.com/getarcaneapp/arcane/pull/3087) by `kmendell`)
* stop phantom and duplicate projects from broken syncs ([#3088](https://github.com/getarcaneapp/arcane/pull/3088) by `kmendell`)
* image polling notifications context being canceled early or not registered at all ([#3089](https://github.com/getarcaneapp/arcane/pull/3089) by `kmendell`)

### Dependencies

* bump svelte from 5.56.3 to 5.56.4 ([#3067](https:/

---


## 2.2.0

_2026-06-29_


### New features

* system mode for light/dark mode ([#2994](https://github.com/getarcaneapp/arcane/pull/2994) by `kmendell`)
* allow use of remote trivy server, and only show fixable cves ([#2999](https://github.com/getarcaneapp/arcane/pull/2999) by `kmendell`)
* preserve managed volumes on project rename ([#2919](https://github.com/getarcaneapp/arcane/pull/2919) by `NeurekaSoftware`)
* show attestations panel for images when supported ([#3036](https://github.com/getarcaneapp/arcane/pull/3036) by `kmendell`)
* add missing kill/pause container actions ([#3037](https://github.com/getarcaneapp/arcane/pull/3037) by `kmendell`)
* add image history, tagging, registry search and local comitting ([#3039](https://github.com/getarcaneapp/arcane/pull/3039) by `kmendell`)
* allow custom profile pictures ([#3023](https://github.com/getarcaneapp/arcane/pull/3023) by `OlziYT`)
* add pre-deploy hook for GitOps project syncs ([#3022](https://github.com/getarcaneapp/arcane/pull/3022) by `peitschie`)

### Bug 

---


## 2.1.0

_2026-06-19_


### New features

* add project file tree management ([#2893](https://github.com/getarcaneapp/arcane/pull/2893) by `NeurekaSoftware`)
* upgrade all environments button ([#2941](https://github.com/getarcaneapp/arcane/pull/2941) by `kmendell`)
* add support for riscv64 ([#2949](https://github.com/getarcaneapp/arcane/pull/2949) by `kmendell`)

### CLI - New features

* add registries create command ([#2874](https://github.com/getarcaneapp/arcane/pull/2874) by `manawenuz`)

### Bug fixes

* fix tables rows not flex redering to use the full table width ([#2928](https://github.com/getarcaneapp/arcane/pull/2928) by `kmendell`)
* add missing healthcheck cli command ([#2929](https://github.com/getarcaneapp/arcane/pull/2929) by `kmendell`)
* allow setting the data directroy for non docker installs ([#2931](https://github.com/getarcaneapp/arcane/pull/2931) by `kmendell`)
* fix dind path mappings for projects and swarm ([#2939](https://github.com/getarcaneapp/arcane/pull/2939) by `kmendell`)
* projects d

---


## 2.0.3

_2026-06-12_


### Bug fixes

* self updater not restarting container properly ([#2897](https://github.com/getarcaneapp/arcane/pull/2897) by `kmendell`)
* dashboard env counts not displaying in a timley manner ([#2901](https://github.com/getarcaneapp/arcane/pull/2901) by `kmendell`)
* user based api keys are capped at users permissions check ([#2918](https://github.com/getarcaneapp/arcane/pull/2918) by `kmendell`)
* serve webhooks from the manager and close edge command allowlist gaps ([#2922](https://github.com/getarcaneapp/arcane/pull/2922) by `kmendell`)
* compose updater not correctly falling back to standalone container update ([#2923](https://github.com/getarcaneapp/arcane/pull/2923) by `kmendell`)
* dont check image updates on locally built images ([#2924](https://github.com/getarcaneapp/arcane/pull/2924) by `kmendell`)

### Dependencies

* bump github.com/nicholas-fedor/shoutrrr from 0.15.1 to 0.16.0 in /backend ([#2867](https://github.com/getarcaneapp/arcane/pull/2867) by `dependabot`[bot])
* bump

---



## 2.0.2

_2026-06-10_

> _Maintenance (2026-06-10):_ hassio-addons base 20.2.0 compatibility — migrated the Traefik helper scripts from the deprecated bashio::addon.* functions to bashio::app.*.

### App build fix

* Fix the image build failing at the Alpine package step on base `20.2.0` (both aarch64 and amd64). The base pins `libcrypto3`/`libssl3` in apk `world` at an exact older revision; once the repo moved to `openssl 3.5.7-r0` (which requires `libcrypto3`/`libssl3=3.5.7-r0`), `apk add openssl` could not resolve against the held libs. Now `apk add --no-cache --upgrade openssl libcrypto3 libssl3 ...` rewrites those world entries and upgrades the whole TLS stack to the repo version in one transaction — no version pinning. (Under apk-tools 3, `apk upgrade --available` does not override an exact world pin, so the libs are listed explicitly.)

### Bug fixes

* update dockerfiles to use correct linker path for version details([725c003](https://github.com/getarcaneapp/arcane/commit/725c0034680aa366dbc8a5e02e827d1057f34ffb) by `kmendell`)
* newly synced git content does not show without a refresh ([#2870](https://github.com/getarcaneapp/arcane/pull/2870) by `kmendell`)
* incorrect height on dashboard cards on smaller screens ([#2878](https://github.com/getarcaneapp/arcane/pull/2878) by `kmendell`)
* add missing swarm-identity endpoint in edge tunnel ([#2886](https://github.com/getarcaneapp/arcane/pull/2886) by `kmendell`)
* activities stream using main context causing app to hang at certain places ([#2887](https://github.com/getarcaneapp/arcane/pull/2887) by `kmendell`)
* x-arcane.icon-light/icon-dark overwriting service-level icons ([#2888](https://github.com/getarcaneapp/arcane/pull/2888) by `kmendell`)
* bind mounts fail to update after git syncs ([#2891](https://github.com/getarcaneapp/arcane/pull/2891) by `kmendell`)
* normalize

---


## 2.0.1

_2026-06-08_


### Bug fixes

* update gomodule imports to /v2([6cb4913](https://github.com/getarcaneapp/arcane/commit/6cb491328f928532213d8efb846e96714dfd4f23) by `kmendell`)
* decrypting of notification tokens failing ([#2850](https://github.com/getarcaneapp/arcane/pull/2850) by `kmendell`)

### Dependencies

* bump updater module to new module name([50c0847](https://github.com/getarcaneapp/arcane/commit/50c084717deeb78179857e52768994d87a3690ac) by `kmendell`)



**Full Changelog**: https://github.com/getarcaneapp/arcane/compare/v2.0.0...v2.0.1

---


## 1.20.0

_2026-06-05_


### New features

* add removeOrphans option to project deploy/redeploy ([#2785](https://github.com/getarcaneapp/arcane/pull/2785) by `khanhx`)
* prune idle volume browser helper containers ([#2767](https://github.com/getarcaneapp/arcane/pull/2767) by `Zgrill2`)

### Bug fixes

* slog-go nil pointer dereference ([#2781](https://github.com/getarcaneapp/arcane/pull/2781) by `lohrbini`)
* dashboard card buttons paddings overlaps([c1a0bda](https://github.com/getarcaneapp/arcane/commit/c1a0bda6735a6c50ae989f7e4643ffb09b2edb75) by `kmendell`)
* disable schema display on text selection([058f062](https://github.com/getarcaneapp/arcane/commit/058f062c17329eb43f1968717eff73e715459b79) by `kmendell`)
* clear / check for default jwt secret([ae914bd](https://github.com/getarcaneapp/arcane/commit/ae914bdced852b4c5446a15c1dfbcbd5d6dd50e8) by `kmendell`)

### Dependencies

* bump date-fns from 4.2.1 to 4.3.0 ([#2745](https://github.com/getarcaneapp/arcane/pull/2745) by `dependabot`[bot])
* bump `sveltejs`/ki

---


## 1.19.5

_2026-05-26_


### Bug fixes

* improve environment proxy error handling ([#2649](https://github.com/getarcaneapp/arcane/pull/2649) by `kmendell`)
* align local BuildKit load/push exporter ([#2650](https://github.com/getarcaneapp/arcane/pull/2650) by `kmendell`)
* PUID and PGID being set on project subfolder on every startup ([#2656](https://github.com/getarcaneapp/arcane/pull/2656) by `kmendell`)
* system upgrade doesnt support non unix socket docker hosts ([#2651](https://github.com/getarcaneapp/arcane/pull/2651) by `kmendell`)
* resizing window discards edits in compose editors ([#2719](https://github.com/getarcaneapp/arcane/pull/2719) by `kmendell`)
* only validate project name if it has changed ([#2720](https://github.com/getarcaneapp/arcane/pull/2720) by `kmendell`)
* make Arcane reverse-proxy aware to resolve connection issues ([#2717](https://github.com/getarcaneapp/arcane/pull/2717) by `kmendell`)
* tolerate undefined typed env vars in GitOps sync ([#2721](https://github.com/getarcaneapp/arcane/pu

---


## 1.19.4

_2026-05-19_
### Bug fixes

* block unsafe compose include file reads ([#2630](https://github.com/getarcaneapp/arcane/pull/2630) by `kmendell`)
* add missing gRPC/ws tunnel commands ([#2636](https://github.com/getarcaneapp/arcane/pull/2636) by `kmendell`)
* unable to use templates due to 'not found' error ([#2634](https://github.com/getarcaneapp/arcane/pull/2634) by `kmendell`)
* retry rate limited update checks ([#2639](https://github.com/getarcaneapp/arcane/pull/2639) by `kmendell`)
* prevent projects from disappearing when projects folder is unreadable ([#2641](https://github.com/getarcaneapp/arcane/pull/2641) by `kmendell`)
* release notes not populated for manager instance ([#2643](https://github.com/getarcaneapp/arcane/pull/2643) by `kmendell`)

### Other

* publish manager and agent image tags ([#2645](https://github.com/getarcaneapp/arcane/pull/2645) by `kmendell`)
* use trivy-db mirrors from arcane-tools ([#2646](https://github.com/getarcaneapp/arcane/pull/2646) by `kmendell`)



**Full Changelog

---


## 1.16.4

_2026-03-24_
### Bug fixes

* pin and enforce trivy scanner digest([7975270](https://github.com/getarcaneapp/arcane/commit/7975270059a36e40eb6a2a7fc1d7203f90198bf4) by `kmendell` )



**Full Changelog**: https://github.com/getarcaneapp/arcane/compare/v1.16.3...v1.16.4

---


## 1.16.3

_2026-03-16_
### Bug fixes

* docker container creation on api 1.44 attach primary network then remaining networks ([#2053](https://github.com/getarcaneapp/arcane/pull/2053) by `kmendell`)
* add configurable security options for trivy scans ([#2072](https://github.com/getarcaneapp/arcane/pull/2072) by `kmendell`)
* allow configuring whether to prune trivy cache or not ([#2075](https://github.com/getarcaneapp/arcane/pull/2075) by `kmendell`)
* use configured DOCKER_HOST for trivy containers ([#2076](https://github.com/getarcaneapp/arcane/pull/2076) by `kmendell`)
* add missing arcane labels for auto updater ([#2079](https://github.com/getarcaneapp/arcane/pull/2079) by `kmendell`)
* unable to edit env when synced from git ([#2069](https://github.com/getarcaneapp/arcane/pull/2069) by `kmendell`)
* image update inspection fallback to manual vs using mobys distribution inspect ([#2080](https://github.com/getarcaneapp/arcane/pull/2080) by `kmendell`)

### Dependencies

* bump charm.land/lipgloss/v2 from 2.0.0 

---


## 1.16.2

_2026-03-14_
### Bug fixes

* forward and validate origin header in websocket tunnel ([#2003](https://github.com/getarcaneapp/arcane/pull/2003) by @kmendell)
* containers on user created networks not restarted when updated ([#2006](https://github.com/getarcaneapp/arcane/pull/2006) by @kmendell)
* avoid restoring offline environment on app init ([#2011](https://github.com/getarcaneapp/arcane/pull/2011) by @timwedde)
* incorrect volume mount in agent snippets ([#2027](https://github.com/getarcaneapp/arcane/pull/2027) by @kmendell)
* strip `TE: trailers` header to prevent false grpc requests ([#2026](https://github.com/getarcaneapp/arcane/pull/2026) by @kmendell)
* allow yaml merge syntax ([#2033](https://github.com/getarcaneapp/arcane/pull/2033) by @kmendell)
* dialogs in light mode showing too dark([8a29abc](https://github.com/getarcaneapp/arcane/commit/8a29abc4364565e286b43e98c8e49bd079f8315e) by @kmendell)
* build workspace panels using incorrect colors([e46f445](https://github.com/getarcaneapp/a

---


## 1.16.1

_2026-03-12_
### Bug fixes

* explicitly set docker api version based on daemon api version ([#1964](https://github.com/getarcaneapp/arcane/pull/1964) by @kmendell)
* dockerfile_inline builds not working from projects ([#1965](https://github.com/getarcaneapp/arcane/pull/1965) by @kmendell)
* allow rolling back migrations via ALLOW_DOWNGRADE env ([#1966](https://github.com/getarcaneapp/arcane/pull/1966) by @kmendell)
* allow remote git build contexts ([#1968](https://github.com/getarcaneapp/arcane/pull/1968) by @kmendell)
* env variables not resolving in volumes and labels  ([#1970](https://github.com/getarcaneapp/arcane/pull/1970) by @nargotik)
* last used date not being updated for environment api keys([b1f3287](https://github.com/getarcaneapp/arcane/commit/b1f3287efb985f08f4e8dc3e131591486db713b3) by @kmendell)

### Dependencies

* bump github.com/go-git/go-git/v5 from 5.16.5 to 5.17.0 in /backend ([#1917](https://github.com/getarcaneapp/arcane/pull/1917) by @dependabot[bot])
* update frontend d

---


## 1.16.0

_2026-03-07_
### New features

* add grpc support to edge agent tunnel ([#1730](https://github.com/getarcaneapp/arcane/pull/1730) by @kmendell)
* add auto-heal job to restart unhealthy containers ([#1780](https://github.com/getarcaneapp/arcane/pull/1780) by @garrett-edwards)
* editor enhancements, switch back to code mirror editor ([#1861](https://github.com/getarcaneapp/arcane/pull/1861) by @kmendell)
* updated dashboard layout with action items ([#1761](https://github.com/getarcaneapp/arcane/pull/1761) by @kmendell)
* support direct https setup via environment variables ([#1877](https://github.com/getarcaneapp/arcane/pull/1877) by @kmendell)
* selectable trivy container network ([#1896](https://github.com/getarcaneapp/arcane/pull/1896) by @kmendell)
* image build support ([#1687](https://github.com/getarcaneapp/arcane/pull/1687) by @kmendell)
* show template icons based on x-arcane labels ([#1933](https://github.com/getarcaneapp/arcane/pull/1933) by @kmendell)
* oled dark theme ([#1937](https://

---


## 1.15.3

_2026-02-24_
### Bug fixes

* use cpuset instead of cpusnano on synology devices ([#1782](https://github.com/getarcaneapp/arcane/pull/1782) by @kmendell)
* clear image update records by image ID not just repo/tag ([#1809](https://github.com/getarcaneapp/arcane/pull/1809) by @kmendell)
* clear update records by image ID and fail closed on used-image discovery errors ([#1810](https://github.com/getarcaneapp/arcane/pull/1810) by @kmendell)
* bound environment health sync concurrency and prevent overlapping runs ([#1813](https://github.com/getarcaneapp/arcane/pull/1813) by @kmendell)
* track active updates in status maps and bound error-event logging path ([#1817](https://github.com/getarcaneapp/arcane/pull/1817) by @kmendell)
* dont force pull images on project start and respect pull policy ([#1820](https://github.com/getarcaneapp/arcane/pull/1820) by @kmendell)
* registry syncing to environments not running on initially pairing ([#1822](https://github.com/getarcaneapp/arcane/pull/1822) by @kmendell)

---


## 1.15.2

_2026-02-19_
### Bug fixes

* git test connection not using default branch ([#1766](https://github.com/getarcaneapp/arcane/pull/1766) by @kmendell)
* missing settings making env settings not able to be saved ([#1775](https://github.com/getarcaneapp/arcane/pull/1775) by @kmendell)
* change notification logs to TEXT instead of VARCHAR(255) ([#1779](https://github.com/getarcaneapp/arcane/pull/1779) by @kmendell)
* allow trivy container limits to be configured ([#1778](https://github.com/getarcaneapp/arcane/pull/1778) by @kmendell)
* convert cron expressions from utc into TZ var timezone ([#1781](https://github.com/getarcaneapp/arcane/pull/1781) by @kmendell)
* image size mismatch on details page ([#1790](https://github.com/getarcaneapp/arcane/pull/1790) by @kmendell)
* use non-http context for jobs ([#1770](https://github.com/getarcaneapp/arcane/pull/1770) by @kmendell)
* silently refresh token on version mismatch instead of forcing logout ([#1791](https://github.com/getarcaneapp/arcane/pull/1791) by

---


## 1.15.0

_2026-02-14_
### New features

* sync .env files from git repositories ([#1632](https://github.com/getarcaneapp/arcane/pull/1632) by @Icehunter)
* updated table UX, additional 'all' rows option ([#1547](https://github.com/getarcaneapp/arcane/pull/1547) by @cabaucom376)
* container image vulnerability scanning ([#1657](https://github.com/getarcaneapp/arcane/pull/1657) by @kmendell)
* implement container exclusion and prune notifications ([#1635](https://github.com/getarcaneapp/arcane/pull/1635) by @spupuz)
* allow configurable LISTEN address ([#1685](https://github.com/getarcaneapp/arcane/pull/1685) by @kmendell)
* add support for Matrix notifications ([#1679](https://github.com/getarcaneapp/arcane/pull/1679) by @singularity0821)
* inline container exclusion list ([#1693](https://github.com/getarcaneapp/arcane/pull/1693) by @spupuz)
* show projects and containers used by images column ([#1715](https://github.com/getarcaneapp/arcane/pull/1715) by @kmendell)
* move port mappings to networks tab for container details ([#1723](https://github.com/getarcaneapp/arcane/pull/1723) by @kmendell)

### Bug fixes

* ssh git repos commit hash links incorrect ([#1643](https://github.com/getarcaneapp/arcane/pull/1643) by @kmendell)
* x-arcane metadata not allowing variable interpolation ([#1654](https://github.com/getarcaneapp/arcane/pull/1654) by @kmendell)
* inject agent token headers in edge tunnel proxy path ([#1680](https://github.com/getarcaneapp/arcane/pull/1680) by @dathtd119)
* abnormal cpu load climbing over time ([#1652](https://github.com/getarcaneapp/arcane/pull/1652) by @kmendell)
* adjust database connection pool settings ([#1690](https://github.com/getarcaneapp/arcane/pull/1690) by @user00265)
* scan all vulnerabilities causing lag/freezing ([#1694](https://github.com/getarcaneapp/arcane/pull/1694) by @kmendell)
* only send prune summary when resources are pruned ([#1703](https://github.com/getarcaneapp/arcane/pull/1703) by @kmendell)
* OIDC_ENABLED=false not disabling frontend switch ([#1719](https://github.com/getarcaneapp/arcane/pull/1719) by @kmendell)
* table sorting not persisting across reloads ([#1721](https://github.com/getarcaneapp/arcane/pull/1721) by @kmendell)

### Addon fixes

* fix Alpine package version conflict (libcrypto3/libssl3 vs openssl) by upgrading base packages before install
* add default value for BUILD_FROM ARG to silence Docker warning

**Full Changelog**: https://github.com/getarcaneapp/arcane/compare/v1.14.1...v1.15.0

---

## 1.14.1

_2026-02-11_
### Bug fixes

* incorrect backgrounds on lightmode ui elements([635e5d0](https://github.com/getarcaneapp/arcane/commit/635e5d0e5f98b0b7001ee2bac51dac155ac3a9dd) by @kmendell)
* align view options dropdown to right side([adac953](https://github.com/getarcaneapp/arcane/commit/adac953ec3853482f8e6ec0ad128792ff6a9e68f) by @kmendell)
* duplicated project/container logs when refreshing log viewer ([#1620](https://github.com/getarcaneapp/arcane/pull/1620) by @kmendell)
* unable to save oidc auto redirect setting([889fb65](https://github.com/getarcaneapp/arcane/commit/889fb65b79a61c3b101e5ea02bd7c089b16b4b00) by @kmendell)
* allow enabling and disabling keyboard shortcuts ([#1623](https://github.com/getarcaneapp/arcane/pull/1623) by @kmendell)
* keyboard shortcuts dont work for non qwerty layouts ([#1624](https://github.com/getarcaneapp/arcane/pull/1624) by @kmendell)
* sync timeout settings to all environments ([#1628](https://github.com/getarcaneapp/arcane/pull/1628) by @kmendell)

### Dep

---


## 1.13.2

_2026-01-20_
> [!IMPORTANT]
> Huge shoutout to @PvtSec for reporting GHSA-2jv8-39rp-cqqr, We recomend upgrading arcane to this version ASAP to fix that issue. 

### Backend - Bug fixes

* apply auth check before proxying request to environments ([#1532](https://github.com/getarcaneapp/arcane/pull/1532) by @kmendell)
* allow HTTP_PROXY and HTTPS_PROXY environment variables ([#1534](https://github.com/getarcaneapp/arcane/pull/1534) by @kmendell)
* use image pull timeout for project pull ([#1533](https://github.com/getarcaneapp/arcane/pull/1533) by @kmendell)
* update color of port badge to be more distinguishable([b0e8b54](https://github.com/getarcaneapp/arcane/commit/b0e8b54ec7c416ef089476106f23c365a74724cd) by @kmendell)

### Dependencies

* bump go version to 1.25.6([501baaf](https://github.com/getarcaneapp/arcane/commit/501baaf7708e8fc83b030650abd04919880da2e4) by @kmendell)
* bump pnpm to 10.28.1([c5ef93e](https://github.com/getarcaneapp/arcane/commit/c5ef93e54db76e44b932953af9f8303

---


## 1.13.1

_2026-01-19_
### Backend - Bug fixes

* ability to resize editor panels horizontally ([#1500](https://github.com/getarcaneapp/arcane/pull/1500) by @kmendell)
* allow oidc endpoints to be defined manually ([#1510](https://github.com/getarcaneapp/arcane/pull/1510) by @kmendell)
* remove file line from db debug logs([fbe204c](https://github.com/getarcaneapp/arcane/commit/fbe204c5ce919282a65313cfc0c889b763eebd64) by @kmendell)
* self update binary path for remote envrionments([974c675](https://github.com/getarcaneapp/arcane/commit/974c675550a0d5408f662d13fe3f8b07edb2267e) by @kmendell)
* generic webhooks do not allow ports ([#1517](https://github.com/getarcaneapp/arcane/pull/1517) by @kmendell)
* logo color not applying on refreshes([fe53985](https://github.com/getarcaneapp/arcane/commit/fe539851d621a35c1ebaa08217151e65bbaae64c) by @kmendell)

### Dependencies

* bump @sveltejs/kit from 2.49.4 to 2.49.5 in the npm_and_yarn group across 1 directory ([#1492](https://github.com/getarcaneapp/arcane/pull/1

---


## 1.12.2

_2026-01-14_
> [!IMPORTANT]
> Sorry for the double release, this release however should fix the path issues by making all projects directories absolute paths instead of relative paths.

### Backend - Bug fixes

* template editor heights being cutoff([7057deb](https://github.com/getarcaneapp/arcane/commit/7057deb42174cef218c623b1c431546c4a771396) by @kmendell)
* double label text on template buttons([6316833](https://github.com/getarcaneapp/arcane/commit/6316833c79f5b3e17c194c701ddc1446cab0b038) by @kmendell)
* use full absolute path for projects directory ([#1409](https://github.com/getarcaneapp/arcane/pull/1409) by @kmendell)
* editor cursor misalignment ([#1412](https://github.com/getarcaneapp/arcane/pull/1412) by @kmendell)



**Full Changelog**: https://github.com/getarcaneapp/arcane/compare/v1.12.1...v1.12.2

---


## 1.11.3

_2026-01-04_
### Initial Release

- Initial Home Assistant addon release
- Based on Arcane v1.11.3
- Features:
  - Container management with real-time stats
  - Docker Compose stack management
  - Resource monitoring with graphs
  - Image, volume, and network management
  - Automatic container image updates
  - Modern, mobile-friendly UI
  - Home Assistant ingress integration
  - Persistent data storage

### Arcane v1.11.3 Release Notes

For full upstream release notes, see: https://github.com/getarcaneapp/arcane/releases/tag/v1.11.3

---
