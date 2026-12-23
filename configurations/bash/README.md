# Bash configuration

These scripts add small marked blocks instead of replacing the entire
`~/.bashrc`. Run them in order:

```bash
bash configurations/bash/00-backup-bashrc.sh
bash configurations/bash/10-history.sh
bash configurations/bash/20-path.sh
bash configurations/bash/30-aliases.sh
bash configurations/bash/40-functions.sh
bash configurations/bash/50-tool-initialization.sh
```

Open a new shell after applying changes:

```bash
exec bash
```

Validate the file without loading it:

```bash
bash -n "$HOME/.bashrc"
```

The scripts preserve existing Conda, Mamba, Julia, NVM, Pixi, Go, and project
configuration. Review `language-managers.sh` before optimizing those blocks.

`bashrc-reference.sh` is a compact example for a future clean installation. It
is not installed automatically.

