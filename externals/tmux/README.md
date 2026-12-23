# tmux

Persistent terminal sessions, especially useful over SSH.

```bash
bash externals/tmux/00-install.sh
bash externals/tmux/10-configure.sh
```

Common commands:

```bash
tmux new-session -A -s main
tmux list-sessions
tmux attach-session -t main
tmux kill-session -t main
```

With the included configuration:

- `Ctrl+A`, then `|`: split horizontally.
- `Ctrl+A`, then `-`: split vertically.
- `Ctrl+A`, then `h/j/k/l`: select a pane.
- `Ctrl+A`, then `c`: new window.
- `Ctrl+A`, then `d`: detach.
- `Ctrl+A`, then `r`: reload the configuration.

