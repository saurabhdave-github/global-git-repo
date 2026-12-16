base:
  '*':
    - global_settings
  'application:*':
    - match: grain
    - global_fim
