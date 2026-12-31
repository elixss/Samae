// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusToolSupport.swift
//  Samae
//
//  Shared feedback presentation for the Terminus file-backed tools.

import SwiftUI

struct ToolOperationFeedback: Equatable {
    enum Kind: Equatable {
        case info
        case success
        case warning
        case error
    }

    let kind: Kind
    let title: String
    var detail: String? = nil
    var technicalDetails: String? = nil

    var icon: String {
        switch kind {
        case .info: return "info.circle.fill"
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error: return "xmark.octagon.fill"
        }
    }

    var tint: Color {
        switch kind {
        case .info: return .accentColor
        case .success: return .green
        case .warning: return .orange
        case .error: return .red
        }
    }
}

struct ToolFeedbackRow: View {
    let feedback: ToolOperationFeedback
    @State private var showDetails = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 10) {
                Image(systemName: feedback.icon)
                    .foregroundStyle(feedback.tint)
                    .font(.body)
                    .padding(.top, 1)
                VStack(alignment: .leading, spacing: 2) {
                    Text(feedback.title)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    if let detail = feedback.detail, !detail.isEmpty {
                        Text(detail)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            if let technical = feedback.technicalDetails, !technical.isEmpty {
                DisclosureGroup(L("Details"), isExpanded: $showDetails) {
                    Text(technical)
                        .font(.caption2.monospaced())
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                        .padding(.top, 2)
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

/// Unified sticky bottom bar for tools that follow the Choose → Apply →
/// Refresh flow. It never triggers a respring automatically.
struct SamaeTerminusActionBottomBar: View {
    enum Mode {
        case hidden
        case busy(title: String, subtitle: String?)
        case pending(title: String, subtitle: String, actionTitle: String,
                     discardTitle: String?, onDiscard: (() -> Void)?, onApply: () -> Void)
        case refreshReady(title: String, subtitle: String, actionTitle: String,
                          onRefresh: () -> Void)
    }

    let mode: Mode
    @Environment(\.samaeInterfaceSize) private var interfaceSize
    @Environment(\.dynamicTypeSize) private var textSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var actionLayout: AnyLayout {
        if interfaceSize == .large || textSize >= .xLarge {
            return AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
        }
        return AnyLayout(HStackLayout(spacing: 10))
    }

    var body: some View {
        Group {
            switch mode {
            case .hidden:
                EmptyView()
            case .busy(let title, let subtitle):
                barContainer {
                    HStack(spacing: 12) {
                        ProgressView()
                        VStack(alignment: .leading, spacing: 2) {
                            Text(title)
                                .font(.subheadline.weight(.semibold))
                                .fixedSize(horizontal: false, vertical: true)
                            if let subtitle, !subtitle.isEmpty {
                                Text(subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                        Spacer(minLength: 4)
                    }
                }
            case .pending(let title, let subtitle, let actionTitle,
                          let discardTitle, let onDiscard, let onApply):
                barContainer {
                    actionLayout {
                        Image(systemName: "circle.badge.exclamationmark")
                            .font(.title3)
                            .foregroundStyle(.tint)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(title)
                                .font(.subheadline.weight(.semibold))
                                .fixedSize(horizontal: false, vertical: true)
                            Text(subtitle)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        if let discardTitle, let onDiscard {
                            Button(discardTitle, action: onDiscard)
                                .font(.subheadline)
                                .buttonStyle(SamaeActionStyle())
                                .controlSize(.small)
                        }
                        Button(action: onApply) {
                            Text(actionTitle)
                                .font(.subheadline.weight(.semibold))
                        }
                        .buttonStyle(SamaeActionStyle(prominent: true))
                        .controlSize(.small)
                    }
                }
            case .refreshReady(let title, let subtitle, let actionTitle, let onRefresh):
                barContainer {
                    actionLayout {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.green)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(title)
                                .font(.subheadline.weight(.semibold))
                                .fixedSize(horizontal: false, vertical: true)
                            Text(subtitle)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        Button(action: onRefresh) {
                            Text(actionTitle)
                                .font(.subheadline.weight(.semibold))
                        }
                        .buttonStyle(SamaeActionStyle(prominent: true))
                        .controlSize(.small)
                    }
                }
            }
        }
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.2), value: stateKey)
    }

    private var stateKey: Int {
        switch mode {
        case .hidden: return 0
        case .busy: return 1
        case .pending: return 2
        case .refreshReady: return 3
        }
    }

    @ViewBuilder
    private func barContainer<C: View>(@ViewBuilder content: () -> C) -> some View {
        content()
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .samaePanel(18)
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
            .transition(.move(edge: .bottom).combined(with: .opacity))
    }
}
