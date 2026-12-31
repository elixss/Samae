// SPDX-License-Identifier: AGPL-3.0-only
//
//  SamaeTerminusHostCompat.m
//  Samae
//
//  Host-only glue for Terminus's Terminus sources. The full exploit
//  orchestration (kexploit_opa334.m), kernel helpers and persistence now come
//  directly from Terminus; this file only provides Samae's logging, settings
//  shims, and the disabled launchd-helper installer.

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <stdarg.h>
#import <stdbool.h>
#import <stdio.h>
#import <string.h>
#import <pthread.h>

#import "Kernel/terminus_backend.h"
#import "SamaeTerminusTweaks.h"

// MARK: - Logging

static BOOL gVerboseLog = NO;
static pthread_mutex_t gLogLock = PTHREAD_MUTEX_INITIALIZER;

void log_init(void) {}
void log_set_verbose(BOOL enabled) { gVerboseLog = enabled; }
BOOL log_verbose_enabled(void) { return gVerboseLog; }
void log_session_begin(void) {}
void log_session_end(void) {}
void log_session_run_finished(void) {}
BOOL log_session_critical_begin(void) { return YES; }
void log_session_critical_end(BOOL switched) { (void)switched; }
void log_live_flush(void) { fflush(stdout); fflush(stderr); }
void log_set_rc_filter(BOOL hideRoutineRemoteCall) { (void)hideRoutineRemoteCall; }

void log_write(const char *msg) {
    if (!msg) return;
    pthread_mutex_lock(&gLogLock);
    fputs(msg, stderr);
    fflush(stderr);
    pthread_mutex_unlock(&gLogLock);
}

void log_write_raw_no_timestamp(const char *msg) { log_write(msg); }
void log_session_flush(void) { log_live_flush(); }

void log_user(const char *fmt, ...) {
    char line[2048];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(line, sizeof(line), fmt ?: "", ap);
    va_end(ap);
    log_write(line);
}

// MARK: - Terminus settings/host shims

int procmgr_task_thread_count_offset(void) { return -1; }

NSString * const kSettingsA18ExploitPath = @"A18ExploitPath";
NSString * const kSettingsA18Interleave = @"A18Interleave";
NSString * const kSettingsA18MemoryShaping = @"A18MemoryShaping";
NSString * const kSettingsA18BoundedSearch = @"A18BoundedSearch";
BOOL settings_krw_idle_detach_allowed(void) {
    return SamaeTerminusLiveTweaksActive() ? NO : YES;
}
BOOL settings_krw_reattach_suppressed(void) { return NO; }

// Terminus disables its launchd helper on iOS 27 Terminus and uses the local
// Duo SpringBoard session. Samae does not carry Terminus's launchd installer.
bool terminus_backend_install_helper(void) { return false; }
bool terminus_backend_install_helper_with_handoff(bool handoff) {
    (void)handoff;
    return false;
}
