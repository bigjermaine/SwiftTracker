//
//  TrackerModels.swift
//  SwiftTracker
//

import Foundation

enum TransactionSortOption: String, CaseIterable, Identifiable {
    case newestFirst
    case oldestFirst
    case highestAmount
    case lowestAmount

    var id: String { rawValue }

    var title: String {
        switch self {
        case .newestFirst: return "Newest"
        case .oldestFirst: return "Oldest"
        case .highestAmount: return "Highest"
        case .lowestAmount: return "Lowest"
        }
    }
}

struct TransactionInput: Equatable {
    var category: String
    var amount: String
    var date: Date
}
