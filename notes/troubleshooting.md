# Troubleshooting

## 1. SSH Still Asks for a Password

**Cause:** The public key may not be installed, the wrong identity may be selected, file permissions may be too open, or the remote system may require a password or MFA.

**Fix:** Confirm the public key is registered using the remote system's approved method, verify `IdentityFile`, run `chmod 700 ~/.ssh` and `chmod 600 ~/.ssh/config ~/.ssh/id_ed25519`, then inspect `ssh -v remote`. Check the remote access policy before changing authentication settings.

## 2. SSH Config Says “Integer Value Invalid”

**Cause:** Numeric SSH options contain non-numeric values. `ServerAliveInterval` and `ServerAliveCountMax` must be numbers, not `yes`, `no`, or values with units such as `60s`.

**Fix:** Use plain integers, for example:

```sshconfig
ServerAliveInterval 60
ServerAliveCountMax 5
```

## 3. rsync Deletes Files Unexpectedly

**Cause:** `--delete` removes destination files that are absent from the source, except files protected by applicable exclusion rules.

**Fix:** Confirm that the destination is the dedicated remote code folder. Add `--dry-run` first, inspect the proposed changes, and remove `--delete` if exact mirroring is not required. Do not store remote-only work in a mirrored destination.

## 4. Permission Denied on Remote

**Cause:** The account cannot write to the selected directory, the path does not exist, or authentication failed.

**Fix:** Test `ssh remote`, verify the remote path, and use `ls -ld /REMOTE/CODE/FOLDER/` to inspect ownership and permissions. Choose a directory allocated to the account or ask the remote administrator for access; do not bypass access controls.

## 5. VS Code Task Cannot Find Local Folder

**Cause:** VS Code tasks normally run relative to the opened workspace, and `./LOCAL_CODE_FOLDER/` is still a placeholder or points outside that workspace.

**Fix:** Open the intended project root in VS Code and replace `./LOCAL_CODE_FOLDER/` with the correct workspace-relative path. Run the equivalent `rsync` command manually to verify it.

## 6. tmux Session Not Found

**Cause:** The session was never created, has ended, has a different name, or was created on another remote host.

**Fix:** Run `tmux ls` on the correct host. Reattach using the listed name, or create the expected session with `tmux new -A -s work_session`.

## 7. Remote Dataset Path Is Wrong

**Cause:** The dataset location varies by system, project, or storage tier, and a placeholder or outdated path is being used.

**Fix:** Confirm the approved dataset location with the project owner or remote documentation. Check it with `ls -ld /REMOTE/DATA/FOLDER/`, then update local configuration without committing private paths.
