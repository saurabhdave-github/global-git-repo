# global-git-repo

Pillar-only repo shared by every application.

| Use | Git source settings |
|---|---|
| `git_pillar` | root directory `pillar`, assigned to all masters |

Keys: `global_settings` (log level, NTP, banner) and `global_compliance`.
Applications may override single keys, for example `global_settings:log_level`.
