# Persistent Remote Sessions with tmux

tmux is useful for long-running commands, interactive debugging, job monitoring, and any remote work that should survive a laptop sleeping or changing networks.

tmux does **not** keep SSH alive. Instead, it keeps the shell and processes inside the tmux session running on the remote machine after SSH disconnects.

## Start or Reuse a Session

Connect to the remote system and create a named session. The `-A` option attaches to the session if it already exists:

```bash
ssh remote
tmux new -A -s work_session
```

Run remote commands inside this session.

## Detach and Reattach

To leave the session running, press `Ctrl-b`, release both keys, and then press `d`.

After reconnecting with SSH, reattach with:

```bash
tmux attach -t work_session
```

List available sessions with:

```bash
tmux ls
```

When a session is no longer needed, terminate it and its remaining processes:

```bash
tmux kill-session -t work_session
```

Use tmux whenever a remote process must continue through an SSH interruption. For scheduled HPC batch jobs, the scheduler normally provides persistence; tmux is still helpful for submitting jobs and monitoring logs.
