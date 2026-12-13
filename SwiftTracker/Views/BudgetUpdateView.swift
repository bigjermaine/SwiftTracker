//
//  BudgetUpdateView.swift
//  SwiftTracker
//

import SwiftUI

struct BudgetUpdateView: View {
    @AppStorage(AppStorageKey.yearlyBudget) private var yearlyBudget = 0.0
    @State private var draft = ""
    @State private var showSaved = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            Section("Yearly budget") {
                TextField("Amount", text: $draft)
                    .keyboardType(.decimalPad)
                Text("Current: \(yearlyBudget.currencyText)")
                    .foregroundStyle(.secondary)
            }

            Section {
                Button("Save") {
                    guard let value = draft.toDouble(), value >= 0 else { return }
                    yearlyBudget = value
                    draft = ""
                    showSaved = true
                    HapticManager.shared.vibrate(for: .success)
                }
                .disabled(draft.toDouble() == nil)
            }
        }
        .navigationTitle("Budget")
        .alert("Budget saved", isPresented: $showSaved) {
            Button("OK") { dismiss() }
        }
        .onAppear {
            if yearlyBudget > 0 {
                draft = String(yearlyBudget)
            }
        }
    }
}

#Preview {
    NavigationStack {
        BudgetUpdateView()
    }
}
