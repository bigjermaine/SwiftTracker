//
//  MotivationalManager.swift
//  SwiftTracker
//

import Foundation

enum MotivationalMessages {
    static let all: [String] = [
        "Track your spending today so tomorrow’s budget is clearer.",
        "Small consistent logs beat perfect spreadsheets you never open.",
        "A quick entry now saves an hour of guessing later.",
        "Patterns only show up when you record them.",
        "Stay curious about where your money goes — not critical.",
        "Budgets work best when they match real habits.",
        "Progress is logging even the tiny purchases.",
        "Your future self will thank you for today’s note.",
        "Awareness is the first step to better money habits.",
        "One transaction at a time keeps spending intentional."
    ]

    static func message(forDayOffset offset: Int) -> String {
        guard !all.isEmpty else { return "Keep tracking." }
        let index = abs(offset) % all.count
        return all[index]
    }
}
