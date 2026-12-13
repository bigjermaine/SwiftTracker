//
//  Constants.swift
//  SwiftTracker
//

import Foundation

enum AppStorageKey {
    static let userName = "UserName"
    static let twitter = "Twitter"
    static let email = "EMail"
    static let yearlyBudget = "YearlyBudget"
    static let hasCompletedOnboarding = "hasCompletedOnboarding"
    static let notificationsEnabled = "NotificationsEnabled"
}

enum CoreDataEntity {
    static let transaction = "UserDataEntity"
}
