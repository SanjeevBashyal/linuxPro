# Yazi

Keyboard-driven terminal file manager. Ubuntu 26.04 does not currently provide
it through APT, so it is intentionally excluded from the default setup.

Review the Cargo installer before using it:

```bash
bash externals/yazi/00-install-with-cargo.sh
```

The Bash functions script installs a `y` wrapper when Yazi is available. The
wrapper returns the shell to the directory selected when Yazi exits.

```bash
y
```

- `q`: quit and change to the selected directory.
- `Q`: quit without changing the shell directory.
- `F1` or `~`: help.

