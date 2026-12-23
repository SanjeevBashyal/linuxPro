# Configuration index

- [Bash](bash/): history, PATH, aliases, functions, and tool initialization.
- [GNOME](gnome/): five workspaces, application launchers, and window keys.
- [Git](git/): non-personal defaults and Delta integration.
- [SSH](ssh/): reusable host configuration template.

Configuration is kept separate from package installation so each block can be
reviewed, copied, applied, or skipped independently.

The scripts create backups where they replace a file. GNOME settings should be
exported with `gnome/10-backup-settings.sh` before applying shortcut changes.

