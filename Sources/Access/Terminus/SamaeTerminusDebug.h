#pragma once

#include <stdbool.h>

#ifndef SAMAETERMINUS_VPHONE_DEBUG
#define SAMAETERMINUS_VPHONE_DEBUG 0
#endif

static inline bool SamaeTerminusVPhoneDebugBuild(void)
{
#if SAMAETERMINUS_VPHONE_DEBUG
    return true;
#else
    return false;
#endif
}
