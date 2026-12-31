//
//  SamaeTerminusHideHomeBar.m
//  Terminus
//

#include "SamaeTerminusHideHomeBar.h"
#include "../Utils/file.h"
#import "../SamaeTerminusLog.h"

static const char *kHideHomeBarMaterialKitAssets =
    "/System/Library/PrivateFrameworks/MaterialKit.framework/Assets.car";

bool SamaeTerminusHideHomeBarApply(void)
{
    log_user("[HOME BAR] Zeroing MaterialKit Assets.car page using stable file-page zeroing.\n");
    int rc = zero_system_file_page(kHideHomeBarMaterialKitAssets, 0);
    if (rc == 0) {
        log_user("[OK] Home bar asset page zeroed. Respring to refresh SpringBoard assets.\n");
        return true;
    }

    log_user("[FAIL] Hide Home Bar did not zero the MaterialKit asset page.\n");
    return false;
}

bool SamaeTerminusHideHomeBarRestore(void)
{
    log_user("[HOME BAR] Restore queued. Respring to reload the stock home bar assets.\n");
    return true;
}
