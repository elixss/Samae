# iPhone 17 Pro Max / 24B156: native ringtone preflight

On 2026-12-27 a read-only probe in a signed Samae Debug build inspected the
existing ringtone library on `iPhone18,2` / iOS 27.2.1 (`24B156`). No audio
file was opened, imported or generated.

- `/private/var/mobile/Media/iTunes_Control/Ringtones` exists, owner/group
  `501:501`, mode `0755`, writable by the Samae process with its consumed
  sandbox token.
- `/private/var/mobile/Media/iTunes_Control/iTunes/Ringtones.plist` exists,
  owner/group `501:501`, mode `0644`, writable. Its binary plist is 197 bytes.
- The top-level dictionary has one key, `Ringtones`, with one existing entry.
  That entry has the keys and types `GUID:String`, `Name:String`,
  `PID:Int64`, `Protected Content:Bool`, and `Total Time:Int64`.
- The existing entry key has eight characters and matches four alphanumeric
  characters followed by `.m4r`. Its GUID has 16 uppercase hexadecimal
  characters. `Total Time` is 38,240 ms. The existing `PID` is an Int64 but
  **not positive**, so a positive-only validation rule would reject the
  device's own valid entry.

This verifies the library schema and POSIX access used to gate the proposed
importer. It does **not** prove that registering a new ringtone changes the
Settings UI or that interrupted writes recover correctly. Direct install
remains untested. The raw local probe log is
`/tmp/samae-ringtone-schema-probe.log` and the sanitized format probe is
`/tmp/samae-ringtone-pattern-probe.log`; neither is checked into Git.
