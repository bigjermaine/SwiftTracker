//
//  OnboardingView.swift
//  SwiftTracker
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage(AppStorageKey.hasCompletedOnboarding) private var hasCompletedOnboarding = false
    @State private var page = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                TabView(selection: $page) {
                    onboardingPage(
                        image: "firstOnboard",
                        title: "Take charge of your spending",
                        subtitle: "Log categories, amounts, and dates in seconds."
                    )
                    .tag(0)

                    onboardingPage(
                        image: "secondOnboard",
                        title: "See patterns early",
                        subtitle: "Charts and budget progress help you stay in control."
                    )
                    .tag(1)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))

                Button {
                    withAnimation(.spring) {
                        if page == 0 {
                            page = 1
                        } else {
                            hasCompletedOnboarding = true
                        }
                    }
                } label: {
                    Text(page == 0 ? "Continue" : "Get Started")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
            .padding()
        }
    }

    private func onboardingPage(image: String, title: String, subtitle: String) -> some View {
        VStack(spacing: 24) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 220)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

            Text(title)
                .font(.title2.weight(.semibold))
                .multilineTextAlignment(.center)

            Text(subtitle)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
    }
}

#Preview {
    OnboardingView()
}
