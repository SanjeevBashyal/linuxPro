# Setup order

This index was updated for the linuxPro folder layout. Run the examples from
the folder that contains the main README. If you are new to the project, see
[Start here](../README.md#start-here) for the corresponding terminal commands.

| Step | What it does |
| --- | --- |
| [00 · System base](00-system-base.sh) | Shows system info, refreshes the package list, and installs common prerequisites |
| [10 · External tools](10-external-tools.sh) | Installs command-line tools for finding files, navigating directories, and working with Git |
| [20 · Terminal](20-terminal.sh) | Installs and configures Kitty, tmux, and Atuin and adds Bash settings |
| [30 · Desktop keyboard](30-desktop-keyboard.sh) | Backs up GNOME settings and applies workspaces and keyboard shortcuts |
| [90 · Verify](90-verify.sh) | Reports current GNOME and language-manager settings |

Each numbered file lists the smaller scripts it runs. Run those individually
from the repository root if you only want one change. To launch a numbered
script from another directory, pass Bash its absolute path.

## Optional steps

- [40 · Development](40-development.sh) installs tools such as Git, compilers,
  and ShellCheck, then applies generic Git defaults.
- [50 · Scientific](50-scientific.sh) installs climate, geospatial, and Fortran
  tools. Each group can be installed on its own.
- [60 · HPC](60-hpc.sh) installs local SSH and file-transfer utilities. The
  [HPC guide](../workflows/hpc/) explains how to set up a host and connect manually.

```bash
bash __setup__/40-development.sh
bash __setup__/50-scientific.sh
bash __setup__/60-hpc.sh
```

