# Atuin

Searchable shell history with timing, directory, host, and exit-status context.

```bash
bash externals/atuin/00-install.sh
bash externals/atuin/10-configure.sh
bash configurations/bash/50-tool-initialization.sh
```

Import existing Bash history once:

```bash
atuin import auto
atuin stats
```

`Ctrl+R` opens history search. The normal Up arrow remains unchanged. Sync is
not enabled automatically because it requires an account and a personal
decision about where command history is stored.

