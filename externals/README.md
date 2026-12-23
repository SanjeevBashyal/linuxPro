# External applications

Simple Ubuntu-packaged applications are installed together:

```bash
bash externals/install.sh
```

The combined installer contains bat, direnv, duf, eza, fd, FSearch, fzf,
git-delta, LazyGit, ncdu, ripgrep, trash-cli, and zoxide. Useful aliases
and shell initialization are handled under `configurations/bash/`.

The optional GitLab CLI install command is at the end of
[`install.sh`](install.sh). For apps with their own setup, start with the
matching folder below. Files starting with `00-` install the app and
files starting with `10-` apply an optional configuration or integration.

| Application | Purpose |
| --- | --- |
| [Atuin](atuin/) | Searchable shell history and configuration |
| [CopyQ](copyq/) | Optional clipboard history and shortcut |
| [Kitty](kitty/) | Terminal installation and configuration |
| [NCV](ncv/) | NetCDF file association |
| [tmux](tmux/) | Persistent terminal installation and configuration |
| [Yazi](yazi/) | Optional Cargo installation |

See the [Thunderbird extension list](thunderbird/extensions/extensions.txt)
for optional email add-ons.

