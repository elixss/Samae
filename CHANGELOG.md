# Samae changelog

## Unreleased (research build)

- **Camera Control Flashlight**: a Camera Control press toggles the system flashlight until the next restart, for iPhone 17 Pro Max (24B156) and iPhone Duo (24B91034).
- iPhone Duo: Samae fills the whole display. The binary now names SDK 27.1; earlier builds left a black status column.
- iPhone Duo 24B91034: Terminus file access uses the hardware-proven profile.
- SpringBoard live tweaks accept MTE-tagged heap pointers.

## 3.0.2 (2026-12-27)

### Automatic Terminus fallback

- On iOS 27.0–27.2.1, if Terminus fails to open, Samae now switches to hotd0g/blobswap file access and Splork's legacy MobileGestalt cache token automatically in the same process. A fresh launch tries Terminus again.
- The effective route is used consistently by file grants, direct I/O, UIKit/CSStore, MobileGestalt, TwitterGlass, Settings, and Test Access. No relaunch or reinstall is required.
- A failed Terminus run is latched as the fallback for that process, and Session Log records the switch. Test Access retries Terminus before probing the hotd0g carrier, XPC connection, Splork token, and representative paths.
- If automatic carrier discovery also fails, Settings → Access falls back to the On My iPhone folder picker instead of showing Terminus-only guidance.

### Builds

- Added `scripts/build-ipa.sh` for local and CI builds: release compilation, ad-hoc signing of the widget and app with their entitlements, signature verification, and `Samae.ipa` packaging.
- Rebuilds reuse a persistent DerivedData path and default to incremental Swift compilation, with the index store disabled and dSYM generation skipped. A cold build still compiles everything. Override `SWIFT_COMPILATION_MODE`, `DEBUG_INFORMATION_FORMAT`, `DERIVED_DATA_PATH`, `MARKETING_VERSION`, or `IPA_PATH` when needed.
- GitHub Actions now restores and saves the same DerivedData plus Xcode's shared SDK/module caches, skips installing XcodeGen when it is already present, and uses the shared build script for the signed release IPA.

## 3.0.1 (2026-12-27)

- Installed Wallpapers resolves the newest versioned PosterBoard snapshot and can save or share the HEIC originals.
- App Caches shows real app names and icons from the LaunchServices records instead of UUIDs.
- hotd0g no longer requires the Siri entitlement; iOS 27.3 App Group limits documented.
- The Cloud gallery's **Camlo Official** channel loads from the public Camlo wallpaper repo again, alongside CAPlayground, Nugget and the built-in landscapes.
- Localization: the new Wallpapers, Studio, Cloud and Settings screens are now fully translated across all 13 languages.

## 3.0 (2026-12-26)

### Search

- Search uses the native iOS navigation-bar field, with the system keyboard and clear controls.
- Search is available in Tools, MobileGestalt, System Tweaks, UIKit, resolution presets, profile switches, and the custom wallpaper catalogue. Existing app pickers and per-app tools use the same field.
- MobileGestalt search finds built-in options, experimental entries, and saved custom entries. Resolution presets can be searched by device name or pixel dimensions.

### Access

- iOS 27.0–27.2.1 (builds 24A/24B) now uses Terminus automatically: ANE kernel read/write issues sandbox tokens for `/` and `/private/var`, giving full file access and covering the MobileGestalt cache without a carrier folder.
- iOS 27.3–27.4 beta 1 uses hotd0g file access with an automatic carrier: a visible file in the app's own Documents supplies the FileProvider identifier, so no On My iPhone folder has to be selected. The Splork App Group race is used only for the MobileGestalt cache.
- iOS 27.3 tests confirmed that `com.apple.developer.siri` and the VoiceShortcuts mach-lookup exception are not required for the hotd0g connection or the App Group parent grant. `Samae.entitlements` no longer declares either; the App Group remains required for Samae's MobileGestalt tools.
- The App Group-free MobileGestalt write routes tested on iOS 27.3 (legacy class-13 and class-2 container queries, direct LocalStorage `fid`, and the MobileHouseArrest code-signing identity) are patched or denied; see `docs/27.3-app-group-test-notes.md`.
- iOS 26 keeps the hotd0g/blobswap carrier route and Splork's MobileGestalt cache token.
- Test Access shows the active access method, Terminus status, covered roots, and checks `/Applications` in addition to the protected data paths on the Terminus route.
- Terminus sandbox tokens are cached privately per boot; the first run may download the exact kernelcache. Two unfinished runs disable Terminus until `Documents/.terminus_attempts` is deleted.

### Appearance and Settings

- Settings shows the Samae icon and uses consistent row sizes for Support and App Source. Manual update checks live in **Settings → App Source & Updates**.
- Cards follow the selected theme by default and support a custom color override. Banners default to 20% opacity and have their own opacity control, and resolution preset rows follow the current theme.
- **Settings → What’s New** opens the release highlights, full notes, and earlier releases.

### App lists and local data

- App Badges, App Launch Images, App Sound Files, App Caches, and app pickers share a consistent row layout. App Caches is available under Apps. Scans show inline progress and group results by app data, shared app groups, and extensions. Select a category to see its total or clean its results.
- App Caches now resolves containers from the LaunchServices records (and the container identifier attributes) instead of showing UUIDs. Extension rows show the parent app name plus the extension label, App Group rows say “App Group”, and the cleaner skips Samae's own container.
- App icons now fall back through App Group/extension parent bundle IDs, try the system icon API for installed and built-in apps, and use the App Store only when no local icon is available.
- App Sound Files and App Launch Images scan readable folders first, list matching apps, and let you scan again.
- Backups has a clearer overview and confirmation before deleting saved originals. Settings can schedule a local reset with or without keeping backups.
- Test Access shows a plain-language result. Credits identify Facet as huami1314’s project.
- Transfer Settings and Session Log live in Settings. Session Log also contains the system-log scan and cleanup controls.
- Software Updates has clearer option groups and fields.

### Wallpapers and Studio

- Studio has a new layout for Morph & Depth, Video Wallpaper, and landscape presets.
- The wallpaper file picker accepts videos as well as local `.tendies` and ZIP files. Packs can be queued or saved to Vault. Custom feeds are available in Import, and built-in catalogues are available in Cloud.
- The video loop setting is visible on the Import page. Installed Wallpapers uses a gallery grid. Open a wallpaper to preview its Lock Screen and Home Screen snapshots plus the highest installed `versions/<N>` copy of `Original.heic` and `portrait-layer_background.HEIC`; each image can be saved to Photos, and snapshots or HEIC files can be downloaded/shared. The old hard-coded `versions/0` lookup is gone.
- PosterBoard App Data Backup automatically scans the configured PosterBoard container and restores saved data after confirmation. Vault supports deleting selected saved packs together.

### Themes

- Passcode Theme and Dialer Theme share a glass keypad editor with matching artwork controls. Tap a key to pick its image and preview it before applying.
- Browse searchable online and saved themes in a grid or list. The repository editor opens when needed, and theme imports and single-app edits have their own sections.

### Wallet Card Face and UIKit

- Use the Wallet artwork editor to crop a photo, add multiline text, adjust its size, color, and position, and export the result as a PNG.
- UIKit shows readable option names and descriptions. The app chooser has search, a global option, and a field for a custom bundle ID.

### Builds and releases

- GitHub Actions builds with Xcode 27.1 on the `xcode-27` runner, matching Terminus's iOS 27.1 SDK checks.
- Manual **Build IPA** runs accept a version number and an optional **Create or update GitHub Release** toggle. The IPA, app version, artifact name, and release tag use the chosen version.

[Earlier release notes](Sources/Resources/changelog.json)
