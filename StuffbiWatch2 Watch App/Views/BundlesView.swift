//
//  BundlesView.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//
import SwiftUI


// MARK: - BUNDLES VIEW

struct BundlesView: View {
    @State private var bundles: [BundleModel] = []
    @State private var isLoading = true
    @State private var didLoadOnce = false
    @StateObject private var auth = AuthStore.shared

    var body: some View {
        Group {
            if isLoading {
                ProgressView("Loading")
            } else {
                List(bundles) { b in
                    NavigationLink {
                        ItemsView(bundleId: b.id, title: b.title)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(b.title)
                            if let sub = b.subtitle, !sub.isEmpty {
                                Text(sub)
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Bundles")
        .toolbar {
            Button("Logout") { auth.logout() }
        }
        .onAppear {
            if !didLoadOnce {
                didLoadOnce = true
                Task { await loadBundles() }
            }
        }
    }

    private func loadBundles() async {
        isLoading = true
        bundles = (try? await WatchAPI.shared.getBundles()) ?? []
        isLoading = false
    }
}
