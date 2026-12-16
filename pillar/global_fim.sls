# Company-wide beacon interval (seconds between checks) for every application's inotify beacon.
# Application repositories define the rest of the beacon (module and files); the masters merge the two lists
# (pillar_merge_lists: True), so this one item sets the frequency for every watched file of every application.
beacons:
  inotify:
    - interval: 10
