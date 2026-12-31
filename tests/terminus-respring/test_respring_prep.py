#!/usr/bin/env python3
"""Samae must release Terminus kernel access before a respring.

A respring restarts SpringBoard and can end Samae before the background cleanup
timer fires. Leaving the Terminus socket carrier open makes the kernel panic in
sbflush and reboot the device. The pre-respring cleanup is therefore a
required part of the lifecycle fix, not only app termination/backgrounding.
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

app_model = (ROOT / "Sources/App/AppModel.swift").read_text()
start = app_model.index("func respring() {")
end = app_model.index("\n    var cardsRoot", start)
body = app_model[start:end]

ok = True

def check(condition, message):
    global ok
    print(("ok  " if condition else "FAIL"), message)
    ok = ok and condition

check("guard !isRespringing, !isPreparingRespring else { return }" in body,
      "re-entrant respring taps are ignored while cleanup is running")
check("SamaeTerminusKernelSessionActive()" in body,
      "respring checks for a live Terminus kernel session")
check("SamaeTerminusReleaseKernelSession()" in body,
      "respring releases the Terminus kernel session")
check("self.isPreparingRespring = false" in body and
      "self.isRespringing = true" in body,
      "the respring starts only after the cleanup task returns")
check(body.index("SamaeTerminusReleaseKernelSession()") <
      body.index("self.isRespringing = true"),
      "kernel release is ordered before the respring request")

root_view = (ROOT / "Sources/App/RootView.swift").read_text()
check("model.isPreparingRespring" in root_view,
      "the UI shows preparation while Terminus closes")
check("Refreshing SpringBoard…" in root_view,
      "the preparation overlay reuses the localized SpringBoard string")

sys.exit(not ok)
