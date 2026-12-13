//
//  SwiftTrackerApp.swift
//  SwiftTracker
//

import SwiftUI

@main
struct SwiftTrackerApp: App {
    @StateObject private var trackerData = TrackerDataManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(trackerData)
        }
    }
}
