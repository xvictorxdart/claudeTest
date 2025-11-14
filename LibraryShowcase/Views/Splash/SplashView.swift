//
//  SplashView.swift
//  LibraryShowcase
//
//  Created on 2025-11-14
//

import SwiftUI

struct SplashView: View {
    @StateObject private var viewModel = SplashViewModel()
    @Binding var isActive: Bool
    @Binding var appConfig: AppConfig?

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.brandPrimaryFallback,
                    Color.brandSecondaryFallback
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()

                // Logo/Icon
                Image(systemName: "books.vertical.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                    .scaleEffect(viewModel.isLoading ? 1.0 : 1.2)
                    .animation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true), value: viewModel.isLoading)

                // App Name
                Text("LibraryHub")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text("Showcase Your Projects")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))

                Spacer()

                // Loading Indicator or Error
                if let errorMessage = viewModel.errorMessage {
                    VStack(spacing: 16) {
                        Text(errorMessage)
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)

                        Button(action: {
                            viewModel.retry()
                        }) {
                            Text("Retry")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.brandPrimaryFallback)
                                .frame(width: 120, height: 44)
                                .background(Color.white)
                                .cornerRadius(22)
                        }
                    }
                } else if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                        .tint(.white)

                    Text("Loading libraries...")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.top, 8)
                }

                Spacer()
                    .frame(height: 50)
            }
        }
        .task {
            await viewModel.loadInitialData()

            // Transition to main app when loading is complete
            if viewModel.errorMessage == nil {
                appConfig = viewModel.appConfig
                withAnimation {
                    isActive = false
                }
            }
        }
    }
}

// MARK: - Preview
#Preview {
    SplashView(isActive: .constant(true), appConfig: .constant(nil))
}
