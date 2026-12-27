// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI

/// A read-only view of a bounded copy in Samae's temporary container. Live
/// WAL/journal databases are refused instead of being displayed as stale.
struct FileSQLiteViewer: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let path: String
    @State private var snapshot: FileSQLiteSnapshot?
    @State private var tables: [FileSQLiteTable] = []
    @State private var loading = true
    @State private var errorText: String?

    var body: some View {
        List {
            Section {
                Text(path).font(.caption.monospaced()).textSelection(.enabled)
                Text(L("Read-only private copy. Databases with a live WAL or journal are refused; the original is untouched."))
                    .font(.caption).foregroundStyle(.secondary)
            }
            .themedCard()

            if loading {
                Section { ProgressView(L("Loading…")) }.themedCard()
            } else if let errorText {
                ContentUnavailableView(L("Could not open database"),
                    systemImage: "externaldrive.badge.questionmark",
                    description: Text(errorText))
                    .listRowBackground(Color.clear)
            } else if tables.isEmpty {
                ContentUnavailableView(L("No user tables found"),
                    systemImage: "tablecells",
                    description: Text(L("System tables are hidden from this preview.")))
                    .listRowBackground(Color.clear)
            } else if let snapshot {
                Section(L("Tables")) {
                    ForEach(tables) { table in
                        NavigationLink {
                            FileSQLiteTableView(snapshot: snapshot, table: table.name)
                        } label: {
                            Label(table.name, systemImage: "tablecells")
                        }
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("SQLite Viewer"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .task(id: path) { await reload() }
    }

    @MainActor private func reload() async {
        loading = true
        errorText = nil
        let target = path
        let result: Result<(FileSQLiteSnapshot, [FileSQLiteTable]), Error> = await Task.detached(
            priority: .userInitiated) {
            do {
                let copy = try FileSQLiteReadOnly.snapshot(at: target)
                return .success((copy, try FileSQLiteReadOnly.tables(in: copy)))
            }
            catch { return .failure(error) }
        }.value
        switch result {
        case .success(let value):
            snapshot = value.0
            tables = value.1
        case .failure(let error):
            snapshot = nil
            tables = []
            errorText = error.localizedDescription
        }
        loading = false
    }
}

private struct FileSQLiteTableView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let snapshot: FileSQLiteSnapshot
    let table: String
    @State private var result: FileSQLiteRows?
    @State private var errorText: String?

    var body: some View {
        List {
            if let errorText {
                ContentUnavailableView(L("Could not read table"),
                    systemImage: "exclamationmark.triangle",
                    description: Text(errorText))
                    .listRowBackground(Color.clear)
            } else if let result {
                if result.truncated {
                    Section {
                        Text(L("Showing the first 100 rows."))
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                    .themedCard()
                }
                if result.rows.isEmpty {
                    ContentUnavailableView(L("Table is empty"), systemImage: "tablecells")
                        .listRowBackground(Color.clear)
                }
                Section {
                    ForEach(Array(result.rows.enumerated()), id: \.offset) { index, row in
                        DisclosureGroup(String(format: L("Row %d"), index + 1)) {
                            ForEach(result.columns.indices, id: \.self) { column in
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(result.columns[column])
                                        .font(.caption.weight(.medium))
                                        .foregroundStyle(.secondary)
                                    Text(row[column]).font(.caption.monospaced())
                                        .textSelection(.enabled)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                }
                .themedCard()
            } else {
                Section { ProgressView(L("Loading…")) }.themedCard()
            }
        }
        .navigationTitle(table)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .task(id: table) { await reload() }
    }

    @MainActor private func reload() async {
        let source = snapshot
        let name = table
        let fetched: Result<FileSQLiteRows, Error> = await Task.detached(
            priority: .userInitiated) {
            do { return .success(try FileSQLiteReadOnly.rows(in: source, table: name)) }
            catch { return .failure(error) }
        }.value
        switch fetched {
        case .success(let rows): result = rows
        case .failure(let error): errorText = error.localizedDescription
        }
    }
}
