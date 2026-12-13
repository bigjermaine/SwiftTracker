//
//  TransactionListView.swift
//  SwiftTracker
//

import SwiftUI

struct TransactionListView: View {
    @EnvironmentObject private var tracker: TrackerDataManager
    @AppStorage(AppStorageKey.yearlyBudget) private var yearlyBudget = 0.0
    @State private var sortOption: TransactionSortOption = .newestFirst
    @State private var didAnimateRing = false

    private var progress: Double {
        guard yearlyBudget > 0 else { return 0 }
        return min(1.0, tracker.totalSpent / yearlyBudget)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                budgetRing
                    .padding(.vertical, 12)
                    .offset(y: didAnimateRing ? 0 : 40)
                    .opacity(didAnimateRing ? 1 : 0)

                Picker("Sort", selection: $sortOption) {
                    ForEach(TransactionSortOption.allCases) { option in
                        Text(option.title).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 8)
                .onChange(of: sortOption) { _, newValue in
                    tracker.sort(by: newValue)
                }

                List {
                    ForEach(tracker.transactions, id: \.objectID) { item in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(item.merchant ?? "Untitled")
                                    .font(.headline)
                                Spacer()
                                Text((item.amount ?? "0").currencyFormatting())
                                    .foregroundStyle(.green)
                            }
                            Text((item.theDate ?? Date()).formatted(.dateTime.weekday(.abbreviated).day().month(.abbreviated).year().hour().minute()))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 2)
                    }
                    .onDelete(perform: tracker.deleteTransactions)
                }
                .listStyle(.plain)
            }
            .navigationTitle("Transactions")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink("Budget") {
                        BudgetUpdateView()
                    }
                }
            }
            .onAppear {
                tracker.sort(by: sortOption)
                NotificationManager.shared.clearBadge()
                HapticManager.shared.vibrateForSelection()
                withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                    didAnimateRing = true
                }
            }
        }
    }

    private var budgetRing: some View {
        ZStack {
            Circle()
                .stroke(.blue.opacity(0.2), lineWidth: 18)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(colors: [.red, .yellow, .blue], center: .center),
                    style: StrokeStyle(lineWidth: 18, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.4), value: progress)

            VStack(spacing: 4) {
                Text("Yearly budget")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(yearlyBudget.currencyText)
                    .font(.title3.weight(.semibold))
                Text("Spent")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(tracker.totalSpent.currencyText)
                    .font(.title3.weight(.semibold))
            }
        }
        .frame(width: 180, height: 180)
        .padding(.top, 8)
    }
}

#Preview {
    TransactionListView()
        .environmentObject(TrackerDataManager(inMemory: true))
}
