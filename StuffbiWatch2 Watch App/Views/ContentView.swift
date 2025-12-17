import SwiftUI
import Foundation
import Combine

// MARK: - ROOT SWITCH

struct RootView: View {
    @StateObject private var auth = AuthStore.shared

    var body: some View {
        if auth.isLoggedIn {
            BundlesView()
        } else {
            LoginView()
        }
    }
}

// MARK: - ENTRY VIEW

struct ContentView: View {
    var body: some View {
        NavigationStack {
            RootView()
        }
    }
}

// MARK: - PREVIEW

#Preview {
    ContentView()
}
