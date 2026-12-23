# GNOME keyboard configuration

These scripts target GNOME on Wayland. Run them from a graphical GNOME session,
not over a non-graphical SSH login.

```bash
bash configurations/gnome/00-show-current-settings.sh
bash configurations/gnome/10-backup-settings.sh
bash configurations/gnome/20-workspaces.sh
bash configurations/gnome/30-application-shortcuts.sh
bash configurations/gnome/40-window-shortcuts.sh
bash configurations/gnome/90-verify-shortcuts.sh
```

The application-shortcut script refuses to replace an unknown custom-shortcut
list. This protects shortcuts added outside this repository.

Configured workflow:

| Shortcut | Action |
| --- | --- |
| `Super+T` | Default terminal |
| `Super+E` | Files |
| `Super+F` | FSearch |
| `Super+C` | VS Code, when the `code` command is installed |
| `Super+B` | Browser |
| `Super+G` | LazyGit in Kitty |
| `Super+Alt+1…5` | Switch workspace |
| `Super+Alt+Shift+1…5` | Move window |

Existing notification, window-menu, and input-source shortcuts are preserved.
`Super+Space` continues to switch input sources if that is already your binding.

Restore a backup by selecting the required dump from
`~/.local/state/linux-pc/gnome/` and running, for example:

```bash
dconf load /org/gnome/desktop/wm/ < wm-TIMESTAMP.dconf
```

