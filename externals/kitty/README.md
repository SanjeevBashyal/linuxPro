# Kitty

Install and optionally apply the reference configuration:

```bash
bash externals/kitty/00-install.sh
bash externals/kitty/10-configure.sh
```

The configuration is copied to `~/.config/kitty/kitty.conf`. An existing file
is backed up once as `kitty.conf.before-linux-pc`.

Useful commands:

```bash
kitty
kitty --directory /path/to/project
kitty tmux new-session -A -s main
kitty lazygit
```

Use Kitty tabs for local work and tmux primarily for persistent remote or HPC
sessions.

