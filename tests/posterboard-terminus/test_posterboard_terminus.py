#!/usr/bin/env python3
"""PosterBoard must take the active Terminus route, not hotd0g XPC.

PosterBoard has two entry points: PosterStore (native import/remove/reset) and
the Studio SparkBridge/CSStore path. Both deliberately share Samae's access
wrapper so there is one route. This test locks down that ordering and keeps
the C bridge from hardcoding the fallback name in diagnostics.
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "Sources"
ok = True


def check(condition, message):
    global ok
    print(("ok   " if condition else "FAIL "), message)
    ok = ok and condition


def text(rel):
    return (SRC / rel).read_text(errors="ignore")


access = text("Core/AccessBridge.swift")
hotd0g = text("Core/Hotd0g.swift")
poster = text("Core/PosterStore.swift")
shims = text("SamaeStudio/SamaeShims.swift")
c_bridge = text("Core/CSSandbox.m")
bridge = text("SamaeStudio/Bridge/PosterBoardBridge.swift")
resolver = text("SamaeStudio/Bridge/CSStoreEngine.swift")
manager = text("SamaeStudio/Bridge/InstalledPosterManager.swift")
snapshot = text("SamaeStudio/Views/System/WallpaperSnapshot.swift")

# The shared facade used by PosterBoard's C/Studio code must select active
# Terminus before any carrier discovery or fallback work.
check("if SamaeTerminusAccess.isActive {" in access
      and access.index("if SamaeTerminusAccess.isActive {")
          < access.index("Hotd0g.autoDiscoverCarrier()"),
      "SamaeAccess uses an already-active Terminus session before hotd0g carrier discovery")
check("if SamaeTerminusAccess.shouldUseTerminus,\n           SamaeTerminusAccess.ensureAccess()" in access,
      "SamaeAccess may start the supported Terminus route before falling back")
check("return grantThroughSharedWrapper(path)" in access
      and "try Hotd0g.grant(path)" in access,
      "the shared access facade still performs the real grant")
check("@objc static func accessRouteDescription() -> String" in access
      and "Hotd0g.accessRouteDescription" in access,
      "the Objective-C access facade exposes the effective route")

# The route underneath must prefer adopted Terminus tokens before any XPC.
check("private static func ensureTerminus" in hotd0g
      and "SamaeTerminusAccess.shouldUseTerminus" in hotd0g
      and "if hasTokenCoverage(for: path) { return }" in hotd0g,
      "Hotd0g.grant short-circuits on Terminus root-token coverage")
check("SamaeTerminusAccess.ensureAccess()" in hotd0g,
      "Hotd0g.grant can establish Terminus before the fallback helper")
check("static var accessRouteDescription: String" in hotd0g
      and "if SamaeTerminusAccess.isActive { return \"Terminus sandbox\" }" in hotd0g,
      "the shared route label reports Terminus when active")

# PosterStore both imports and removes/reset through the same transport. With
# Terminus active, these calls never cross the hotd0g XPC boundary.
for method in ["findContainer", "remove(", "installLocalDescriptor", "reset(", "writeDescriptor"]:
    check(method in poster, f"PosterStore keeps its {method} entry point")
check("Hotd0g.grant(" in poster and "Hotd0g.readOptional(" in poster
      and "Hotd0g.writeCreating(" in poster and "Hotd0g.remove(" in poster,
      "PosterStore's protected I/O uses Samae's shared access wrapper")
check("Hotd0g.accessRouteDescription" in poster
      and "found PosterBoard container" in poster,
      "PosterStore logs the effective access route")
check("hd_grant_path" not in poster and "hd_write_file" not in poster
      and "hd_read_file" not in poster,
      "PosterStore has no direct hotd0g XPC calls that bypass Terminus")

# The Studio path (PosterBoardBridge, InstalledPosterManager, WallpaperSnapshot)
# reaches SamaeAccess through SparkBridge or the same Hotd0g wrapper.
check("SamaeAccess.grant(path)" in shims,
      "SparkBridge grants through SamaeAccess")
check("SparkBridge.shared" in bridge
      and "SparkBridge.shared" in manager,
      "PosterBoard Studio tools use SparkBridge")
check("PosterStore.findContainer()" in resolver
      and "csstore_mcm_find_app_container" in resolver,
      "CSStoreEngine resolves the PosterBoard container through PosterStore")
check("Hotd0g.grant(" in snapshot and "SamaeAccess" not in snapshot,
      "WallpaperSnapshot uses the same token-first wrapper")

# The C bridge is used by CSStore/PosterBoard and must report the actual route.
check('[SamaeAccess accessRouteDescription]' in c_bridge
      and '@"hotd0g"' not in c_bridge,
      "CSGrantAccess no longer hardcodes hotd0g in the CSStore method label")
check("SamaeAccess grant:path" in c_bridge,
      "CSGrantAccess still routes through SamaeAccess")

raise SystemExit(0 if ok else 1)
