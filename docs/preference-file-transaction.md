# Preference plist transaction

`PlistStore` writes only `/private/var/mobile/Library/Preferences` and grants
that mobile-owned tree through hotd0g. For an existing preference file,
`PreferenceFileTransaction` opens the directory and file with `O_NOFOLLOW`,
requires a regular, single-link file owned by mobile, and reads at
most 16 MiB. It takes a nonblocking file lock and saves the original per-key
values before creating a replacement.
The production owner policy is explicitly mobile UID **501**, even if Samae
later runs as UID 0. Root-owned files are rejected.

The replacement is an APFS `fclonefileat` of the original in the **same
directory**. The code checks the clone's owner, group, mode, flags and device
against the original before writing. A missing file instead gets a new `0600`
temporary file. After a complete write it syncs and reads back the temporary
file, checks the original pathname's device/inode and current bytes again,
and syncs the directory. An existing pathname uses `renameatx_np(RENAME_SWAP)`:
the new file becomes live while the displaced original moves to the temporary
name in one operation. The displaced inode, contents and metadata are checked
**after** the swap. A missing pathname uses `RENAME_EXCL`, so a new concurrent
file is never replaced. The code syncs the directory and verifies that the
live pathname has the expected inode, bytes and metadata. On a verified
existing-file success it removes the displaced original and syncs again.
There is no plain-rename or in-place-write fallback.

`PlistStore.write` and `restore` flush cfprefsd before a write, and flush plus
post the domain's Darwin reload notifications afterward. The latter also
runs if an error occurs after a possible rename. Restore keeps the saved
original values until the replacement verifies and the reload is requested.
Snapshots are read back and synced before the live pathname is changed.
Samae serializes its own writes and restores with one lock.
If the pathname was **not** exchanged, `PlistStore` restores the previous
snapshot bytes (or removes a newly created snapshot), so a failed attempt
cannot later undo a different writer's preference change. The transaction's
`onCommit` callback distinguishes these pre-exchange errors from uncertain
errors after exchange. A failed snapshot rollback is reported explicitly.

Run `tests/run-preference-file-transaction.sh` on macOS. Its fixtures cover
replacement of an existing plist with owner/mode preservation, creation of a
new `0600` plist, injected errors after temporary creation and before rename,
a concurrent source change, a post-rename readback mismatch, and symlink and
hardlink rejection. It also checks replacement of the original inode and a
mode change before commit, a source change at the last pre-exchange checkpoint,
and a new file appearing at that checkpoint. The iOS arm64e Samae scheme also
builds.

## Limits

- Atomic exchange changes the pathname's inode. The original inode is pinned
  and compared before and after the exchange; the new live inode is checked.
  A process holding the old file descriptor may retain old contents until it
  reopens the file. The cfprefsd flush before and after reduces this problem.
- A writer that ignores `flock` can race with the exchange. If the displaced
  file differs from the original, the operation reports **uncertain commit**:
  the new Samae file may already be live, and the displaced file is retained
  at the named temporary path for manual recovery. It is never silently
  unlinked. An automatic swap back would itself race with another writer and
  could displace or delete newer data; no compare-and-swap rename is available.
  A writer holding the old inode can also alter it after the post-swap check.
- `fclonefileat` is used to carry the original file's metadata and protection
  attributes, but this code checks owner/group/mode/flags rather than every
  extended attribute. An unsupported clone fails closed. It never attempts to
  `chown` a root-owned preference into a mobile-owned temporary file; such a
  source is rejected before cloning.
- A failure after exchange can mean the file was changed despite an error.
  Snapshots remain available, and the caller flushes/reloads the service, but
  the app must report that result as uncertain. No device write was used to
  validate this path on 24B156.
- Darwin reload notifications are defined only for selected domains.
  Other owners may not re-read preferences until process restart or reboot.
