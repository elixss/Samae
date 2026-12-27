#ifndef SAMAE_APP_DATA_MCM_QUERY_H
#define SAMAE_APP_DATA_MCM_QUERY_H

// Read-only independent path -> bundle ID confirmation bound to pinned fd.
int samae_appdata_mcm_query_matches(const char *path,
                                    const char *expectedIdentifier,
                                    int pinnedDirectoryFD);

#endif
