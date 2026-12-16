# Company-wide defaults for file-integrity (inotify) beacons. Applications read these in their own beacon pillar
# (pillar/<app>_beacons.sls), so changing the interval here changes it for every application at once.
global_fim:
  interval: 10
  mask:
    - modify
    - create
    - delete
    - attrib
