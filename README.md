# linuxPro

Readable Bash scripts for setting up an Ubuntu workstation and working faster
with the keyboard. Use the numbered setup or pick only the commands you need.

## Start here

Open Terminal and change to the `linuxPro` folder you cloned or downloaded.
The examples below start in that folder, where this README lives. The scripts
target Ubuntu 26.04, and the desktop steps use GNOME on Wayland.

1. **Check your system.** This shows your Ubuntu version and desktop session.

   ```bash
   bash system/show-system-info.sh
   ```

2. **Install the basics.** Run each line separately and review what it does
   before continuing. Package installs may ask for your password through `sudo`.

   ```bash
   bash __setup__/00-system-base.sh
   bash __setup__/10-external-tools.sh
   ```

3. **Choose what to configure.** The terminal step installs Kitty, tmux, and
   Atuin and adds Bash settings. The desktop step is optional. It backs up
   GNOME settings before applying shortcuts and should be run from your
   graphical GNOME session. Open a fresh terminal to use the new Bash settings.

   ```bash
   bash __setup__/20-terminal.sh
   bash __setup__/30-desktop-keyboard.sh
   ```

4. **Review the result.** This reports current shortcuts and installed
   language managers.

   ```bash
   bash __setup__/90-verify.sh
   ```

For development, scientific computing, or access to a cluster, see the
[optional setup steps](__setup__/README.md#optional-steps).

## Find a command

| Where | What you will find |
| --- | --- |
| [`__setup__/`](__setup__/) | Numbered checklists in the suggested order |
| [`system/`](system/) | Ubuntu updates, core packages, and system inspection |
| [`externals/`](externals/) | One installer for simple tools and folders for apps with their own setup |
| [`configurations/`](configurations/) | Bash, GNOME keyboard shortcuts, Git defaults, and an SSH template |
| [`workflows/`](workflows/) | Development, scientific computing, and HPC recipes |

Open a `.sh` file to read its comments and commands. An independent command
block can be pasted into a terminal. If a block uses a variable defined above
it, copy the variable assignment too.

## Your first shortcuts

| Keys | Action |
| --- | --- |
| `Super`, then type | Find an app. On most keyboards, `Super` is the Windows key |
| `Super+T`, `Super+E`, `Super+B` | Open the default terminal, file manager, or browser |
| `Super+Alt+1…5` | Switch to a workspace |
| `Super+Alt+Shift+1…5` | Move the current window to a workspace |
| `Ctrl+R` | Search shell history with Atuin after terminal setup |

The [GNOME guide](configurations/gnome/) lists the other shortcuts and explains
how to restore a backup. Put your own SSH hosts, Git identity, and
machine-specific shell settings in your home directory.

## License

The code, scripts, and configuration examples are licensed under the
[GNU General Public License, version 3 only](LICENSE).
