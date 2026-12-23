# Ubuntu system tools

Run the examples from the folder that contains the main README.

| Script | What happens when you run it |
| --- | --- |
| [`show-system-info.sh`](show-system-info.sh) | Reports your Ubuntu version, desktop session, hardware, and disk usage |
| [`update-system.sh`](update-system.sh) | Refreshes the APT package list and shows available upgrades |
| [`install-base-packages.sh`](install-base-packages.sh) | Installs common tools such as Git, curl, a compiler, and archive utilities |
| [`install-monitoring-tools.sh`](install-monitoring-tools.sh) | Installs optional process, disk, and system monitoring tools |
| [`cleanup-reference.sh`](cleanup-reference.sh) | Previews removable packages and reports disk use |

For a fresh machine, [step 00](../__setup__/00-system-base.sh) runs the first
three in order. See [GNOME extension examples](gnome/extensions/extension.txt)
for an optional desktop reference.
