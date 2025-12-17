//
//  ItemsView.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//

import SwiftUI

// MARK: - ITEMS VIEW

struct ItemsView: View {
    let bundleId: Int
    let title: String

    @State private var items: [ItemModel] = []
    @State private var didLoadOnce = false

    var body: some View {
        Group {
            if items.isEmpty {
                ProgressView("Loading")
            } else {
                List(items) { item in
                    VStack(alignment: .leading) {
                        Text(item.name)
                        if let sub = item.subtitle, !sub.isEmpty {
                            Text(sub)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
        .navigationTitle(title)
        .onAppear {
            if !didLoadOnce {
                didLoadOnce = true
                Task { await loadItems() }
            }
        }
    }

    private func loadItems() async {
        items = (try? await WatchAPI.shared.getItems(bundleId: bundleId)) ?? []
    }
}
