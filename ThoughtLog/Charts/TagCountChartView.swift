import SwiftUI
import Charts

struct TagCountChartView: View {
    let data: [(TagEntity, Int)] // already top3

    struct Row: Identifiable {
        let id = UUID()
        let name: String
        let count: Int
        let scaled: Double
    }

    private let capRatio: Double = 2.0 / 3.0
    private let chartMax: Double = 100
    private let numberXRatio: CGFloat = 0.60

    private var rows: [Row] {
        let maxCount = max(data.map { $0.1 }.max() ?? 0, 1)
        return data.map { (tag, count) in
            let normalized = Double(count) / Double(maxCount)
            let scaled = normalized * (chartMax * capRatio)
            return Row(name: tag.name, count: count, scaled: scaled)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("タグ別の割合（TOP3）")
                .font(TLTheme.Font.sectionTitle)

            if rows.isEmpty {
                Text("この期間のログはまだありません。")
                    .font(TLTheme.Font.caption)
                    .foregroundStyle(.secondary)
            } else {
                Chart(rows) { item in
                    BarMark(
                        x: .value("scaled", item.scaled),
                        y: .value("tag", item.name)
                    )
                    .cornerRadius(6)
                }
                .chartXScale(domain: 0...chartMax)
                .chartXAxis(.hidden)
                .chartYAxis {
                    AxisMarks { _ in AxisValueLabel() }
                }
                .overlay(alignment: .topLeading) {
                    GeometryReader { geo in
                        let x = geo.size.width * numberXRatio
                        VStack(alignment: .leading, spacing: 0) {
                            ForEach(rows) { item in
                                HStack {
                                    Spacer().frame(width: x)
                                    Text("\(item.count)")
                                        .font(.caption.monospacedDigit())
                                        .foregroundStyle(.secondary)
                                }
                                .frame(height: rowHeight(for: rows.count))
                            }
                        }
                        .padding(.top, 6)
                    }
                    .allowsHitTesting(false)
                }
                .frame(height: chartHeight(for: rows.count))
            }
        }
    }

    private func chartHeight(for count: Int) -> CGFloat {
        switch count {
        case 1: return 70
        case 2: return 115
        default: return 160
        }
    }

    private func rowHeight(for count: Int) -> CGFloat {
        chartHeight(for: count) / CGFloat(max(count, 1))
    }
}
