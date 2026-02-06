import SwiftUI
import Charts

struct ResolvedIssuesChartView: View {
    let issues: [ResolvedIssue] // already top3
    let getTagName: (UUID) -> String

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
        let maxCount = max(issues.map { $0.totalCount }.max() ?? 0, 1)
        return issues.map { issue in
            let normalized = Double(issue.totalCount) / Double(maxCount)
            let scaled = normalized * (chartMax * capRatio)
            return Row(name: getTagName(issue.tagId), count: issue.totalCount, scaled: scaled)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("解決された悩み（TOP3）")
                .font(TLTheme.Font.sectionTitle)

            if rows.isEmpty {
                Text("この期間に解決済みの悩みはありません。")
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
