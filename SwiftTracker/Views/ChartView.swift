//
//  ChartView.swift
//  SwiftTracker
//

import SwiftUI
import Charts

struct ChartView: View {
    @EnvironmentObject private var tracker: TrackerDataManager

    private var points: [(index: Int, amount: Double)] {
        tracker.amountSeries.enumerated().map { (index: $0.offset, amount: $0.element) }
    }

    var body: some View {
        NavigationStack {
            Group {
                if points.isEmpty {
                    ContentUnavailableView(
                        "No chart data yet",
                        systemImage: "chart.line.uptrend.xyaxis",
                        description: Text("Add transactions on the Home tab to see trends here.")
                    )
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            Text("Spending trend")
                                .font(.headline)

                            Chart(points, id: \.index) { point in
                                LineMark(
                                    x: .value("Entry", point.index + 1),
                                    y: .value("Amount", point.amount)
                                )
                                .interpolationMethod(.catmullRom)

                                AreaMark(
                                    x: .value("Entry", point.index + 1),
                                    y: .value("Amount", point.amount)
                                )
                                .foregroundStyle(.tint.opacity(0.15))
                                .interpolationMethod(.catmullRom)

                                PointMark(
                                    x: .value("Entry", point.index + 1),
                                    y: .value("Amount", point.amount)
                                )
                            }
                            .frame(height: 260)
                            .chartXAxisLabel("Entries (oldest → newest)")
                            .chartYAxisLabel("Amount")

                            LabeledContent("Total spent", value: tracker.totalSpent.currencyText)
                            LabeledContent("Entries", value: "\(points.count)")
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Charts")
        }
    }
}

#Preview {
    ChartView()
        .environmentObject(TrackerDataManager(inMemory: true))
}
