// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeStatusBarLive.h
//  Publish the status-bar override archive to iOS's live SystemStatus domain.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Publishes `archivePath` to STStatusBarOverridesStatusDomain from this
/// process. A nil/empty path publishes empty data, clearing both live
/// overrides and any previous custom override entries.
///
/// The app's signing profile must grant com.apple.systemstatus.domains and
/// com.apple.systemstatus.publisher.domains for "status-bar-overrides", plus
/// com.apple.UIKit.status-bar-override-allow. The function checks all three
/// before touching the live domain and returns NO without publishing when any
/// is missing.
/// Returns NO when SystemStatus is unavailable, the archive cannot be decoded,
/// or the publisher does not acknowledge the update in time. Call this from a
/// background thread: it waits for the publisher's completion callback.
FOUNDATION_EXPORT BOOL SamaeStatusBarPublishLiveArchive(
    NSString * _Nullable archivePath,
    NSError * _Nullable * _Nullable error);

NS_ASSUME_NONNULL_END
