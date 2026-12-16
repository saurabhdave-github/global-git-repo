# global-git-repo

Pillar-only repo shared by every application.

| Use | Git source settings |
|---|---|
| `git_pillar` | root directory `pillar`, assigned to all masters |

| Pillar file | Keys | Used by |
|---|---|---|
| `global_fim.sls` | `global_fim:interval`, `global_fim:mask` | the application beacon pillars (`<app>_beacons.sls`) |
| `global_settings.sls` | `global_settings:owner`, `global_settings:log_level` | the `<app>_config` states |

Applications may override single keys, for example `global_settings:log_level`.
