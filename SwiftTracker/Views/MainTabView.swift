//
//  MainTabView.swift
//  SwiftTracker
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            EntryView()
                .tabItem {
                    Label("Home", systemImage: "plus.circle.fill")
                }

            TransactionListView()
                .tabItem {
                    Label("Transactions", systemImage: "list.bullet.rectangle")
                }

            ChartView()
                .tabItem {
                    Label("Charts", systemImage: "chart.xyaxis.line")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .onAppear {
            NotificationManager.shared.clearBadge()
            HapticManager.shared.vibrateForSelection()
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(TrackerDataManager(inMemory: true))
}
