<p align="center">
  <img src="docs/icon-rounded.png" alt="Samae" width="112" height="112">
</p>

<h1 align="center">Samae</h1>

<p align="center">
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/source-3.0-blue" alt="Source version 3.0"></a>
  <a href="#install"><img src="https://img.shields.io/badge/iOS-26.0%2B-black?logo=apple" alt="Platform"></a>
  <a href="https://github.com/Mikasa-san/Samae"><img src="https://img.shields.io/badge/Swift-SwiftUI-orange?logo=swift" alt="SwiftUI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPLv3-blue" alt="License"></a>
</p>

<p align="center">
  <a href="https://www.paypal.me/hitoris">
    <img src="https://img.shields.io/badge/%F0%9F%92%96%20Donate-Keep%20this%20project%20up-ff5fa2?style=for-the-badge&logo=paypal&logoColor=white&labelColor=ff8fc7" alt="Donate via PayPal" height="46">
  </a>
</p>

<p align="center"><b>💖 Love Samae? A little donation helps keep this project up! 💖</b></p>

An iOS customization toolbox: custom app icons and themes, animated wallpapers, the Lock Screen passcode theme, Home Screen presets, badges, the status bar, hidden system tweaks, and device restriction switches. **No jailbreak** — supported iOS 27.0–27.2.1 targets can use Terminus; other versions use a folder-based access route. Requires **iOS 26.0 or later**.

This checkout also contains a research port for **iPhone 17 Pro Max (`iPhone18,2`), iOS 27.2.1 (`24B156`)**. It combines Samae's existing customization tools with a one-shot SpringBoard animation-speed control, a read-only file browser, App Data Backups and diagnostics. Mobile-owned files use hotd0g first, reserving Terminus for system paths and the one-shot live tweak. The animation value and sandbox-token reuse passed on this device; visible animation timing and most added tools still need their own device checks. See the [feature matrix](docs/17pm-feature-matrix.md) and [device proof](docs/17pm-speed-proof.md).

See [the changelog](CHANGELOG.md) for the latest source changes. In the app, open **Settings → What’s New** for highlights and release history.

## Screenshots

<table align="center">
  <tr>
    <td align="center"><img src="docs/screenshots/01-tools.png" alt="Tools" width="220"><br><b>Tools</b></td>
    <td align="center"><img src="docs/screenshots/02-system-tweaks.png" alt="System Tweaks" width="220"><br><b>System Tweaks</b></td>
    <td align="center"><img src="docs/screenshots/03-right-to-left.png" alt="Force right-to-left layout" width="220"><br><b>Right-to-left layout</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/04-status-bar.png" alt="Status Bar" width="220"><br><b>Status Bar</b></td>
    <td align="center"><img src="docs/screenshots/05-call-recording-tones.png" alt="Call Recording Tones" width="220"><br><b>Call Recording Tones</b></td>
    <td align="center"><img src="docs/screenshots/06-about.png" alt="About" width="220"><br><b>About</b></td>
  </tr>
</table>

## Features

| Tool | What it does |
| --- | --- |
| **Custom App Icons** | Set your own icon for any app, or apply full icon themes from a modern grid/list browser — online theme repos (paste your own JSON), your saved themes, or a theme folder named by bundle ID. Only themes apps you actually have installed, and you can leave Clock and Calendar untouched so their live icons keep animating. |
| **Home Screen Presets** | Save your whole Home Screen — layout **and** the applied theme — under a name, then switch back to any saved look anytime. |
| **Wallpapers** | Create morph, depth, or video wallpapers in Studio, browse built-in catalogues in Cloud, or import `.tendies` files and custom feeds. Save packs to Vault or queue local files to apply. |
| **Passcode Theme** | Replace the Lock Screen passcode key artwork from a ZIP / `.passthm` set or an online passcode-theme repo. Remembers your selected theme, with automatic backup and one-tap restore. |
| **Configuration Profiles** | Edit the device restriction and supervision switches (the `allow*` keys in `UserSettings.plist` and `CloudConfigurationDetails.plist`) with search. Originals are backed up; UserSettings changes apply after a reboot. |
| **App Badges** | Set a custom number or text badge on any app, or clear all red badges at once. |
| **Status Bar** | Override carrier name (dual-SIM), signal bars, clock text, battery %, Wi-Fi, and hide system icons. One-tap restore. |
| **Camera** | Turn on hidden native Camera features (histogram, zoom PIP, shutter speed / white balance, dual video). |
| **System Tweaks** | A big set of hidden preference toggles, grouped: **Liquid Glass** (glass dock, specular highlights, buttons, Lock Screen), **Animations** (icon fly-in), **Display** (external high refresh rate & VRR), **Safari** (unlimited tabs, auto dark mode), **Clipboard**, **Accessibility** (Music Haptics, Back Tap, AssistiveTouch), **Writing Direction** (force RTL / LTR), **AirDrop** (keep on Everyone), Dynamic Island, Lock Screen, Power, Date & Time, plus an **Experimental** group of iOS 27.3 keys you can try on any version. |
| **Animation Speed (17 Pro Max research build)** | Set a SpringBoard animation-duration coefficient once per boot. Coefficient `0.667` was written and read back on `iPhone18,2/24B156`; visible speed remains to be measured. A full reboot is required before another live attempt. |
| **File Browser** | Read-only navigation, bounded text/plist/hex and SQLite previews, disk usage, favorites/recent folders and a bounded ZIP export. Access remains subject to each file's Unix permissions. |
| **App Data Backups** | Snapshot and ZIP-export an app's `Documents` and `Library/Preferences`. Backup passed on two research apps on `24B156`; Restore passed on one synthetic test file after independent container-identity verification. Real app data and interrupted recovery remain untested. |
| **Diagnostics** | Battery and thermal readings, bounded Powerlog and crash/Jetsam previews, and export of locally accessible Voice Memos. Protected paths are accessed only after a user action. |
| **Native Ringtones (research build)** | Convert a user-selected local audio file to `.m4r` for export. Direct registration is experimental and must pass schema, write/restore and device checks before use. |
| **Call Recording Tones** | Silence the call-recording start/stop beeps, with backup and restore. |
| **Wallet Card Face** | Crop photos, add multiline text, and export card artwork as a PNG. Supported Wallet passes also have artwork replacement and backup history. |
| **Shortcuts & Control Center** | Siri Shortcuts and Control Center buttons for clearing badges and refreshing SpringBoard. |
| **Settings** | Choose a theme, customize card and banner opacity, change the app language, manage App Source, and read What’s New. |

## Install

1. Download the IPA from [Releases](https://github.com/Mikasa-san/Samae/releases/latest) and sideload it (SideStore, AltStore, LiveContainer, or your own signing). No pairing file needed.
2. Access is automatic for the version:
   - **iPhone 17 Pro Max / `24B156` research build:** Mobile-owned files first use hotd0g; the app defers Terminus so **Animation Speed** can use the first ANE run if selected. System paths and **Test Full Access (Terminus)** use the exact-build Terminus profile. Apply Animation Speed before other system-path tools after a reboot. The native control allows one attempt per boot.
   - **Other supported iOS 27.0–27.2.1 targets (builds 24A/24B):** Terminus runs at launch using ANE kernel read/write and issues sandbox tokens for `/` and `/private/var`. This gives broad sandbox file access, including the MobileGestalt cache, subject to Unix permissions.
   - **iOS 27.3–27.4 beta 1 (and iOS 26):** Samae keeps the hotd0g/blobswap carrier route and Splork's unified MobileGestalt cache token.
3. If a hotd0g carrier is needed, open **Settings → Access → Mobile File Carrier** on the exact 17 Pro Max build, or **Set Up Access** on the other hotd0g builds, and pick a folder under **On My iPhone** (in Files). Only the folder's access token is used; its contents are never read. The 17 Pro Max route may discover a carrier automatically.

> On the Splork path (iOS 27.3–27.4 beta 1 and iOS 26), the MobileGestalt token needs `com.apple.security.application-groups` in the signed entitlements (`group.com.hitori.samae` in `Samae.entitlements`); the provisioning profile must grant that group. On iOS 27.3+ the Splork App Group race also needs the carrier's App Group parent grant, which requires `com.apple.developer.siri` or the VoiceShortcuts mach-lookup exception in the provisioning profile. Both are declared in `Samae.entitlements`; remove the one your profile does not allow. If no safe app group is available, MobileGestalt access is blocked rather than risking app data. On the exact `iPhone18,2/24B156` route, hotd0g serves mobile files while Terminus remains available for system paths.
>
> **Terminus (iOS 27.0–27.2.1):** The first run may download the exact kernelcache, so network access is required. Sandbox tokens are cached per boot; a device that crashes twice during a run disables Terminus until `Documents/.terminus_attempts` is deleted. Terminus provides sandbox file access, not uid 0/root — Unix permissions still apply. The `iPhone18,2/24B156` build also has a mobile hotd0g route; its live SpringBoard RemoteCall is one attempt per boot and requires a reboot before another attempt.
>
> **LiveContainer:** On iOS 27.0–27.2.1 access comes from Terminus, not Splork. On iOS 27.3+ Splork requires an additional empty, non-active App Group; the active, non-empty, or certificate-holding LiveContainer container is refused. With a single App Group under LiveContainer, MobileGestalt access is blocked on 27.3+ by design. Add a second empty App Group to the entitlements and profile, import a MobileGestalt scope token via **Settings → Sandbox Token** (helper flow), or install Samae standalone. On iOS 26 (Splork legacy), LiveContainer's active App Group is only used for the Caches-only swap.
>
> The old standalone MCM class-7 fallback was removed so Splork's LiveContainer and crash-recovery checks are authoritative. The Splork route covers the MobileGestalt cache; it does not replace the carrier route for raw paths such as `/private/var/mobile/Library`, which still require a signature whose `application-identifier` matches the bundle ID (or a wildcard profile).

> When self-signing, make sure the app's Bundle ID matches your provisioning profile (or use a wildcard profile).

## Troubleshooting

| Problem | Try this |
| --- | --- |
| A System Tweak didn't take effect | Apply it, open **Settings → Accessibility → Motion**, turn **Reduce Motion** on then off, then **reboot** your device. |
| "Set Up Access" / folder keeps getting rejected | Pick a folder under **On My iPhone** in the Files app — not iCloud Drive or a third-party provider. The exact `iPhone18,2/24B156` mobile-file route may need a carrier; other supported 27.0–27.2.1 routes use Terminus for broad access. |
| Helper service refuses the connection (4097) / "Could not obtain access" | The build's signed `application-identifier` belongs to a different app than the bundle ID (`Settings → Access` shows the mismatch). Re-sign with a provisioning profile whose App ID matches `com.hitori.samae`, or a wildcard profile. On iOS 27.3+ also make sure the profile allows `com.apple.developer.siri` or the VoiceShortcuts mach-lookup exception, which the MobileGestalt App Group race needs. |
| MobileGestalt access fails on iOS 27.3+ | Set a carrier folder and check `Settings → Access`: the Splork race first needs the App Group parent grant through VoiceShortcuts. The signing summary must show the Siri entitlement (or the VoiceShortcuts mach-lookup exception) and a matching application-identifier. Under LiveContainer with only one App Group the latest Splork blocks MG on 27.3+; add an empty extra App Group, import a MobileGestalt scope token, or install standalone. |
| Terminus access fails on iOS 27.0–27.2.1 | Open **Settings → Test Access** (called **Test Full Access (Terminus)** on the exact 17 Pro Max research build) to see the Terminus status and roots. The first run needs network to download the exact kernelcache. If two unfinished runs disabled it, delete `Documents/.terminus_attempts` from Files and try again. Terminus grants file access, not root; root-owned paths can still be denied by Unix permissions. |
| A custom icon shows up next to the original (duplicate) | Keep **Auto-hide original** on, then **Refresh SpringBoard** or reboot. Icons are only applied to apps you have installed. |
| I want my original icons back | **Custom App Icons → Restore All & Original Layout**, or **Restore icon layout from backup**. |
| The app is stuck in the wrong language | **Settings → Language**, choose a language, then quit and reopen the app. |
| A change didn't stick after Apply | Reboot the device — some keys are only picked up on a fresh boot. |
| A Configuration Profiles switch didn't change anything | **UserSettings** changes only apply after a full **reboot**. If you want the original state back, use **Restore original** in that editor. |
| A wallpaper preview won't animate / the page feels heavy | Turn off **Animate previews** from the **⋯** menu in the wallpaper browser. |
| Anything else | [Open an issue on GitHub](https://github.com/Mikasa-san/Samae/issues). |

## Support

- **Donate:** [paypal.me/hitoris](https://www.paypal.me/hitoris) — optional and always appreciated.
- **Report a bug / request a feature:** [GitHub Issues](https://github.com/Mikasa-san/Samae/issues)
- **Chat & updates:** [Discord](https://discord.gg/RXvDMtuXsD)

## Credits

- [huami1314 — Facet (base project)](https://github.com/huami1314/Facet)
- [lostfnm / Simon Münch — hotd0g](https://github.com/lostfnm/hotd0g)
- Splork — hotd0g fork; unified MobileGestalt cache token/App Group race
- [huami1314 — GestaltX](https://github.com/huami1314/GestaltX) — unified MobileGestalt token route and capability key mappings
- [forcequitOS/worse_query](https://github.com/forcequitOS/worse_query) — App Group container query / legacy symlink technique
- Terminus — 0xjohnny, ecc521 and the Terminus team; ANE kernel read/write, KASLR/patchfinder, and sandbox tokens
- FilzaJailed27 — Terminus bridge and sandbox-escape reference
- libgrabkernel2 — Alfie CG (MIT); partial — Dhinak G (MIT), bundled with Terminus
- [rooootdev — blobswap](https://github.com/rooootdev/blobswap)
- [rooootdev — NeoSpring](https://github.com/rooootdev/neospring)
- [LinkPass888 — AirBeep](https://github.com/LinkPass888/AirBeep)
- [leminlimez — Nugget](https://github.com/leminlimez/Nugget)

## License

Released under the **GNU GPL v3**. See [LICENSE](LICENSE).
