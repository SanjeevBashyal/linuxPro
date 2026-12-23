# HPC and remote work

HPC stands for high-performance computing. Use this guide if you already have
an account on a cluster. The examples use `research-cluster` as an SSH alias.

1. Install the local clients from the linuxPro folder.

   ```bash
   bash __setup__/60-hpc.sh
   ```

2. Set up an alias with the [SSH template](../../configurations/ssh/) and
   use the [connection commands](ssh/commands.sh) before logging in.
3. Use your cluster's guides to choose where to run work. On a host that uses
   modules and Slurm, the examples below can help inspect the environment and
   scheduler. Follow the cluster's policies on login-node use and job submission.
4. Preview file transfers before copying data.

| I want to… | Start here |
| --- | --- |
| Check an SSH alias or connect | [SSH commands](ssh/commands.sh) |
| Preview an upload or download | [rsync dry run](file-transfer/rsync-dry-run.sh) |
| Find or load installed software | [Environment modules](modules/commands.sh) |
| Inspect job queues | [Slurm commands](slurm/commands.sh) |
| Inspect my processes or allocation | [Monitoring commands](monitoring/commands.sh) |

If the cluster permits persistent terminal sessions and has tmux installed,
`tmux new-session -A -s main` opens or resumes a named session on that host.
