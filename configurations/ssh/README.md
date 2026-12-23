# SSH host aliases

An SSH alias gives a server a short name so you can type
`ssh research-cluster`. This example is for a server you already have access to.

1. Copy the [example](config-example) from the linuxPro folder to your SSH
   configuration. The copy asks before overwriting an existing file.

   ```bash
   mkdir -p "$HOME/.ssh/config.d"
   chmod 700 "$HOME/.ssh" "$HOME/.ssh/config.d"
   cp -i configurations/ssh/config-example "$HOME/.ssh/config.d/research-cluster.conf"
   chmod 600 "$HOME/.ssh/config.d/research-cluster.conf"
   ```

2. Open `~/.ssh/config.d/research-cluster.conf` in your editor. Replace
   `cluster.example.org` and `your-username` with the details from your
   administrator. Add this line near the top of `~/.ssh/config` once.

   ```text
   Include ~/.ssh/config.d/*.conf
   ```

3. Check what SSH will use, then connect once the output looks right.

   ```bash
   ssh -G -T research-cluster | grep -E '^(hostname|user|proxyjump|serveraliveinterval|serveralivecountmax) '
   ssh research-cluster
   ```

Keep the populated config and any SSH keys in `~/.ssh/`. If you already have
an SSH alias, use it in place of `research-cluster` throughout the
[HPC examples](../../workflows/hpc/).
