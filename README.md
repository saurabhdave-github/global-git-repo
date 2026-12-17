# global-git-repo

Pillar data and beacon modules shared by every application.

| Use | Git source settings |
|---|---|
| `git_pillar` | root directory `pillar`, assigned to all masters |

| Pillar file | Keys | Used by |
|---|---|---|
| `global_fim.sls` | `beacons:inotify` item `interval` | merged into every application's inotify beacon (needs `pillar_merge_lists: True` on the masters) |
| `global_settings.sls` | `global_settings:owner`, `global_settings:log_level` | the `<app>_config` states |

Applications may override single keys, for example `global_settings:log_level`.

## Shared beacon modules

`states/_beacons/` holds the inotify beacon modules of the applications (`workday_inotify.py`, `owa_inotify.py`,
`slack_inotify.py`). Salt syncs custom beacons from the root of the environment, so the application repositories, whose
gitfs sources use a mount point, cannot ship them. This repository is served by its own gitfs source (root `states`, no mount point).
