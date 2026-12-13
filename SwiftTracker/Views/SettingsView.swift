//
//  SettingsView.swift
//  SwiftTracker
//

import SwiftUI

struct SettingsView: View {
    @AppStorage(AppStorageKey.userName) private var userName = "Username"
    @AppStorage(AppStorageKey.twitter) private var twitterHandle = ""
    @AppStorage(AppStorageKey.email) private var email = ""
    @AppStorage(AppStorageKey.yearlyBudget) private var yearlyBudget = 0.0
    @AppStorage(AppStorageKey.notificationsEnabled) private var notificationsEnabled = false
    @State private var showProfileEditor = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        showProfileEditor = true
                        HapticManager.shared.vibrate(for: .success)
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 44))
                                .foregroundStyle(.tint)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(userName)
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                                Text("Tap to update profile")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                Section("Profile") {
                    LabeledContent("Name", value: userName)
                    if !twitterHandle.isEmpty {
                        LabeledContent("X / Twitter", value: "@\(twitterHandle)")
                    }
                    if !email.isEmpty {
                        LabeledContent("Email", value: email)
                    }
                    LabeledContent("Yearly budget", value: yearlyBudget.currencyText)
                }

                Section("Notifications") {
                    Toggle("Daily reminders", isOn: $notificationsEnabled)
                        .onChange(of: notificationsEnabled) { _, enabled in
                            if enabled {
                                NotificationManager.shared.requestAuthorization { granted in
                                    if !granted {
                                        notificationsEnabled = false
                                    }
                                }
                            } else {
                                NotificationManager.shared.cancelAll()
                            }
                        }
                }

                Section("About") {
                    LabeledContent("App", value: "SwiftTracker")
                    LabeledContent("Privacy", value: "On-device by default")
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showProfileEditor) {
                UpdateProfileView()
            }
            .onAppear {
                NotificationManager.shared.clearBadge()
                HapticManager.shared.vibrateForSelection()
            }
        }
    }
}

#Preview {
    SettingsView()
}
