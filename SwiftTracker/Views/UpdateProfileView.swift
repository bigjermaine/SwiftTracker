//
//  UpdateProfileView.swift
//  SwiftTracker
//

import SwiftUI

struct UpdateProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage(AppStorageKey.userName) private var userName = "Username"
    @AppStorage(AppStorageKey.twitter) private var twitterHandle = ""
    @AppStorage(AppStorageKey.email) private var email = ""
    @AppStorage(AppStorageKey.yearlyBudget) private var yearlyBudget = 0.0

    @State private var draftName = ""
    @State private var draftTwitter = ""
    @State private var draftEmail = ""
    @State private var draftBudget = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Profile") {
                    TextField("Name", text: $draftName)
                    TextField("X / Twitter", text: $draftTwitter)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    TextField("Email", text: $draftEmail)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .autocorrectionDisabled()
                }

                Section("Budget") {
                    TextField("Yearly budget", text: $draftBudget)
                        .keyboardType(.decimalPad)
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                        dismiss()
                    }
                }
            }
            .onAppear {
                draftName = userName
                draftTwitter = twitterHandle
                draftEmail = email
                draftBudget = yearlyBudget > 0 ? String(yearlyBudget) : ""
            }
        }
    }

    private func save() {
        let name = draftName.trimmingCharacters(in: .whitespacesAndNewlines)
        if !name.isEmpty {
            userName = name
        }
        twitterHandle = draftTwitter.trimmingCharacters(in: .whitespacesAndNewlines)
        email = draftEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        if let budget = draftBudget.toDouble(), budget >= 0 {
            yearlyBudget = budget
        }
        HapticManager.shared.vibrate(for: .success)
    }
}

#Preview {
    UpdateProfileView()
}
