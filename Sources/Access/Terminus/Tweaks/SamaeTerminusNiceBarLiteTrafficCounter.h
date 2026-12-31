// Adapted from the upstream status-bar overlay implementation (AGPL-3.0).

#ifndef SamaeTerminusNiceBarLiteTrafficCounterH
#define SamaeTerminusNiceBarLiteTrafficCounterH

#include <stdbool.h>
#include <stdint.h>

typedef enum {
    NBLTrafficCounterEventInvalid = -1,
    NBLTrafficCounterEventStarted = 0,
    NBLTrafficCounterEventDelta = 1,
    NBLTrafficCounterEventNoChange = 2,
    NBLTrafficCounterEventSourceReset = 3,
} NBLTrafficCounterEvent;

typedef struct {
    bool hasSample;
    uint64_t lastIn;
    uint64_t lastOut;
    uint64_t accumulated;
} NBLTrafficCounterState;

void SamaeTerminusTrafficCounterReset(NBLTrafficCounterState *state);
void SamaeTerminusTrafficCounterSeedAccumulated(NBLTrafficCounterState *state,
                                          uint64_t accumulated);
NBLTrafficCounterEvent SamaeTerminusTrafficCounterSample(NBLTrafficCounterState *state,
                                                  uint64_t totalIn,
                                                  uint64_t totalOut,
                                                  uint64_t *accumulatedOut);
bool SamaeTerminusTrafficCounterValue(const NBLTrafficCounterState *state,
                               uint64_t *accumulatedOut);

#endif
