//
//  TrackerDataManager.swift
//  SwiftTracker
//

import Foundation
import CoreData

@MainActor
final class TrackerDataManager: ObservableObject {
    let container: NSPersistentContainer
    @Published private(set) var transactions: [UserDataEntity] = []

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "CoreData")
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores { _, error in
            if let error {
                assertionFailure("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        fetchTransactions()
    }

    func fetchTransactions() {
        let request = NSFetchRequest<UserDataEntity>(entityName: CoreDataEntity.transaction)
        request.sortDescriptors = [NSSortDescriptor(keyPath: \UserDataEntity.theDate, ascending: false)]
        do {
            transactions = try container.viewContext.fetch(request)
        } catch {
            print("Fetch failed: \(error.localizedDescription)")
        }
    }

    func sort(by option: TransactionSortOption) {
        switch option {
        case .newestFirst:
            transactions.sort { ($0.theDate ?? .distantPast) > ($1.theDate ?? .distantPast) }
        case .oldestFirst:
            transactions.sort { ($0.theDate ?? .distantPast) < ($1.theDate ?? .distantPast) }
        case .highestAmount:
            transactions.sort { ($0.amount?.toDouble() ?? 0) > ($1.amount?.toDouble() ?? 0) }
        case .lowestAmount:
            transactions.sort { ($0.amount?.toDouble() ?? 0) < ($1.amount?.toDouble() ?? 0) }
        }
    }

    func addTransaction(_ input: TransactionInput) {
        let entity = UserDataEntity(context: container.viewContext)
        entity.merchant = input.category
        entity.amount = input.amount
        entity.theDate = input.date
        save()
    }

    func deleteTransactions(at offsets: IndexSet) {
        for index in offsets {
            container.viewContext.delete(transactions[index])
        }
        save()
    }

    var totalSpent: Double {
        transactions.reduce(0) { $0 + ($1.amount?.toDouble() ?? 0) }
    }

    var amountSeries: [Double] {
        transactions
            .sorted { ($0.theDate ?? .distantPast) < ($1.theDate ?? .distantPast) }
            .compactMap { $0.amount?.toDouble() }
    }

    private func save() {
        do {
            try container.viewContext.save()
            fetchTransactions()
        } catch {
            print("Save failed: \(error.localizedDescription)")
        }
    }
}
