//
//  LoginView.swift
//  StuffbiWatch2
//
//  Created by Sanjula Gathsara on 2025-12-18.
//
import SwiftUI


// MARK: - LOGIN VIEW

struct LoginView: View {
    @State private var email = "admin@gmail.com"
    @State private var password = "admin123"
    @State private var isLoading = false
    @State private var errorText: String?

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                Image("stuffbiImage")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity, maxHeight: 600)
                    .ignoresSafeArea(edges: .top)
                    .clipped()
                    .padding(.bottom, 8)
                
                Text("Login").font(.headline)

                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)

                SecureField("Password", text: $password)

                if let errorText {
                    Text(errorText).font(.caption2)
                }

                Button(isLoading ? "Signing in..." : "Login") {
                    Task { await doLogin() }
                }
                .disabled(isLoading)
            }
            .padding()
        }
    }

    private func doLogin() async {
        isLoading = true
        errorText = nil
        do {
            try await WatchAPI.shared.login(email: email, password: password)
        } catch {
            errorText = "Login failed"
        }
        isLoading = false
    }
}
