//
//  EntryView.swift
//  SwiftTracker
//

import SwiftUI
import Combine

struct EntryView: View {
    @EnvironmentObject private var tracker: TrackerDataManager
    @State private var category = ""
    @State private var amount = ""
    @State private var date = Date()
    @State private var showSavedAlert = false
    @State private var showValidationAlert = false
    @State private var isKeyboardVisible = false
    @FocusState private var focusedField: Field?

    private enum Field {
        case category, amount
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if isKeyboardVisible {
                    Text("Tap outside a field to dismiss the keyboard")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .transition(.opacity)
                }

                Spacer(minLength: 0)

                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "tag.fill")
                            .foregroundStyle(.tint)
                            .frame(width: 28)
                        TextField("Category or merchant", text: $category)
                            .focused($focusedField, equals: .category)
                            .textInputAutocapitalization(.words)
                    }
                    .padding()
                    .textFieldChrome()

                    HStack {
                        Image(systemName: "dollarsign.circle.fill")
                            .foregroundStyle(.tint)
                            .frame(width: 28)
                        TextField("Amount", text: $amount)
                            .focused($focusedField, equals: .amount)
                            .keyboardType(.decimalPad)
                    }
                    .padding()
                    .textFieldChrome()
                    .onReceive(Publishers.keyboardHeight) { height in
                        withAnimation {
                            isKeyboardVisible = height > 0
                        }
                    }

                    DatePicker("Date", selection: $date, displayedComponents: [.date, .hourAndMinute])
                        .datePickerStyle(.compact)
                        .padding(.horizontal, 4)

                    Button {
                        submit()
                    } label: {
                        Text("Save Entry")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(category.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                              || amount.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding(.horizontal)

                Spacer(minLength: 0)
            }
            .padding()
            .navigationTitle("SwiftTracker")
            .contentShape(Rectangle())
            .onTapGesture {
                focusedField = nil
                hideKeyboard()
            }
            .alert("Transaction saved", isPresented: $showSavedAlert) {}
            .alert("Fill in category and amount", isPresented: $showValidationAlert) {}
            .onAppear {
                HapticManager.shared.vibrateForSelection()
            }
        }
    }

    private func submit() {
        let trimmedCategory = category.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedAmount = amount.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedCategory.isEmpty, !trimmedAmount.isEmpty, trimmedAmount.toDouble() != nil else {
            showValidationAlert = true
            HapticManager.shared.vibrate(for: .error)
            return
        }

        tracker.addTransaction(
            TransactionInput(category: trimmedCategory, amount: trimmedAmount, date: date)
        )
        category = ""
        amount = ""
        date = Date()
        focusedField = nil
        showSavedAlert = true
        HapticManager.shared.vibrate(for: .success)
    }
}

#Preview {
    EntryView()
        .environmentObject(TrackerDataManager(inMemory: true))
}
