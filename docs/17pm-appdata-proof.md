# iPhone 17 Pro Max / 24B156: App-data backup bring-up

On 2026-12-27 a signed `arm64e` Debug build was run on `iPhone18,2` with
iOS 27.2.1 (`24B156`). The tests used the existing test apps
`com.ejaeger.probenoentityvictim` and `com.ejaeger.filegate`. No personal app
container was targeted.

## Observed

- Cached Terminus `/` and `/private/var` sandbox tokens were consumed on each
  launch without another `krw_init`.
- The old `com.apple.containermanager.identifier` xattr was unreadable
  (`errno=93`). The new `com.apple.containermanager.identity` xattr was
  readable from a pinned container descriptor. Its single `identifier:` line
  matched each test app. The record's `uuid:` was an internal identity UUID,
  distinct from the container directory UUID; a folder-UUID equality guard
  therefore rejected valid records and was corrected.
- `makeBackup` saved one 42-byte test file from ProbeNoEntityVictim and 17
  files totaling 17,854 bytes from FileGate. The backup path used the pinned
  xattr identity. No backup read failure or device panic was observed.
- The public ContainerManager query returned only own/no-text entries.
  `LSApplicationProxy` returned the requested bundle ID but no
  `dataContainerURL`; `allInstalledApplications` was empty in the sandbox.
  Both sources correctly failed closed as independent path checks.
- A strict reader of the existing iOS 27.2 LaunchServices CSStore then found
  exactly one record mapping each test app's bundle ID to its current data
  container. It checked the path against the pinned container device/inode and
  the MCM xattr. `verifyRestoreIdentity` returned **PASS** for both test apps
  (`id_units=1 path_units=1 records=1 matching=1 disagreements=0 pinned=1`).
  This provided the independent identity proof needed before a synthetic
  restore test.
- A saved ProbeNoEntityVictim snapshot contained one 42-byte test file with
  SHA-256 `4a625f03b40feff2e40ce990370da44cb7fae877a48cb345cd04e4c268df80ae`.
  The file was changed to a 41-byte value with SHA-256
  `b8070782f3fec82623c6164487beb3d2c97d9fa7191781157ab943cf2fea9e07`.
  `AppDataBackupStore.restore` returned `PASS` for that explicit snapshot;
  copying the file back from the device yielded the original 42 bytes and
  the original SHA-256. The active restore journal was absent afterward.
  The test used the pre-commit CSStore reader; the final source differs only
  by a diagnostic log line and hoisting immutable path options.

## Still open

- Restore of a real app's data or files with concurrent app writes was not
  tested. The UI instructs closing the target app before backup/restore.
- Recovery after an interrupted write and manual archive of an ambiguous
  journal were reviewed statically but were not deliberately induced on-device.

Console logs are retained locally under `/tmp/samae-appdata-cm-and-ringtone.log`,
`/tmp/samae-appdata-filegate-cm.log`, `/tmp/samae-appdata-csstore-probe.log`,
`/tmp/samae-appdata-csstore-probe-victim.log`, and
`/tmp/samae-appdata-restore-test.log`, outside Git. The tests used only a
synthetic file in the empty test app plus existing FileGate research files.
