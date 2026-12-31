#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "../../Sources/Access/Terminus/Tweaks/SamaeTerminusCarrierAliasRules.h"

int main(void)
{
    assert(carrier_alias_same_name("Carrier One", "carrierone "));
    assert(!carrier_alias_same_name("Net", "Net A"));
    assert(!carrier_alias_same_name("", "A"));

    const CarrierAliasRule rules[] = { { "Carrier One", "Alpha" }, { "Alpha", "Carrier One" } };
    CarrierAliasNativeRule list[2];
    size_t n = 0;
    const CarrierAliasNativeRule renamed = { "CARRIERONE", "Something", "", false };
    const CarrierAliasNativeRule a = { "Net A", "Carrier One", "", false };
    const CarrierAliasNativeRule again = { "NETA", "Carrier One", "", true };
    const CarrierAliasNativeRule conflict = { "Net A", "Brand", "", false };
    const CarrierAliasNativeRule b = { "Net B", "Brand B", "", false };
    const CarrierAliasNativeRule c = { "Net C", "Brand C", "", false };
#define MERGE(r) carrier_alias_merge_native(rules, 2, list, &n, 2, &(r))
    assert(MERGE(renamed) == CARRIER_ALIAS_MERGE_OK && n == 0);
    assert(MERGE(a) == CARRIER_ALIAS_MERGE_OK && n == 1 && !strcmp(list[0].shown, "Alpha"));
    assert(MERGE(again) == CARRIER_ALIAS_MERGE_OK && n == 1 && list[0].prefix);
    assert(MERGE(conflict) == CARRIER_ALIAS_MERGE_CONFLICT && n == 1);
    assert(MERGE(b) == CARRIER_ALIAS_MERGE_OK && n == 2 && !strcmp(list[1].shown, "Brand B"));
    assert(MERGE(c) == CARRIER_ALIAS_MERGE_FULL && n == 2);

    const CarrierAliasRule brokenRules[] = { { "Mobile Vikings", "Sigma" } };
    assert(carrier_alias_find_loose(brokenRules, 1, "Mobile Vikings\n") != NULL);
    assert(carrier_alias_find_loose(brokenRules, 1, "Mobile\tVikings\r\n") != NULL);
    assert(carrier_alias_find_loose(brokenRules, 1, "Mobile Vikings Two\n") == NULL);

    CarrierAliasNativeRule brokenList[1];
    size_t brokenCount = 0;
    const CarrierAliasNativeRule broken = { "Mobile Vikings\n", "Mobile Vikings", "", false };
    assert(carrier_alias_merge_native(brokenRules, 1, brokenList, &brokenCount, 1, &broken)
           == CARRIER_ALIAS_MERGE_OK);
    assert(brokenCount == 1 && !strcmp(brokenList[0].carrier, "Mobile Vikings\n"));
    assert(!strcmp(brokenList[0].shown, "Sigma"));
    puts("carrier alias rules: all tests passed");
    return 0;
}
