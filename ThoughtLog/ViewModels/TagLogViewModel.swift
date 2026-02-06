import SwiftUI
import Foundation

@MainActor
final class TagLogViewModel: ObservableObject {
    @Published var tags: [TagEntity] = []
    @Published var selectedPeriod: PeriodOption = .today

    private let store: TagLogStoreProtocol

    // 背景色ロジック
    private let baselineDailyCount: Double = 10.0
    private let lowerThreshold: Double = 0.7
    private let upperThreshold: Double = 1.2

    init(store: TagLogStoreProtocol = InMemoryTagLogStore()) {
        self.store = store
        loadTags()
    }

    func loadTags() {
        tags = store.fetchActiveTags()
    }

    func addTag(name: String) {
        store.addTag(name: name)
        loadTags()
    }

    func increment(tag: TagEntity) {
        store.addLog(for: tag, date: Date())
        loadTags()
    }

    func decrement(tag: TagEntity) {
        store.deleteLatestLog(for: tag)
        loadTags()
    }

    func resolve(tag: TagEntity) {
        store.resolve(tag: tag, solvedAt: Date())
        loadTags()
    }

    func todayTotal() -> Int {
        store.logs(on: Date()).count
    }

    func todayCount(for tag: TagEntity) -> Int {
        store.logs(on: Date()).filter { $0.tagId == tag.id }.count
    }

    func backgroundColor() -> Color {
        let total = Double(todayTotal())
        let baseline = baselineValueForToday()
        let ratio = baseline > 0 ? total / baseline : 0

        if ratio < lowerThreshold {
            return Color.blue.opacity(0.30)
        } else if ratio <= upperThreshold {
            return Color.purple.opacity(0.30)
        } else {
            return Color.red.opacity(0.30)
        }
    }

    private func baselineValueForToday() -> Double {
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        var counts: [Int] = []

        for i in 1...7 {
            if let day = cal.date(byAdding: .day, value: -i, to: today) {
                counts.append(store.logs(on: day).count)
            }
        }

        let avg = counts.isEmpty ? 0.0 : Double(counts.reduce(0, +)) / Double(counts.count)
        return max(avg, baselineDailyCount)
    }

    func tagCountsForSelectedPeriodTop3() -> [(TagEntity, Int)] {
        let now = Date()
        let start = selectedPeriod.startDate(from: now)
        let logs = store.logs(in: start...now)

        var dict: [UUID: Int] = [:]
        for log in logs { dict[log.tagId, default: 0] += 1 }

        let allTags = store.fetchAllTags()

        return allTags
            .map { tag in (tag, dict[tag.id] ?? 0) }
            .filter { $0.1 > 0 }
            .sorted { $0.1 > $1.1 }
            .prefix(3)
            .map { $0 }
    }

    func resolvedIssuesForSelectedPeriodTop3() -> [ResolvedIssue] {
        let now = Date()
        let start = selectedPeriod.startDate(from: now)
        let range = start...now

        return store.fetchResolvedIssues()
            .filter { issue in
                issue.thoughtPeriodStart <= range.upperBound &&
                issue.thoughtPeriodEnd >= range.lowerBound
            }
            .sorted { $0.totalCount > $1.totalCount }
            .prefix(3)
            .map { $0 }
    }

    func tagName(for tagId: UUID) -> String {
        store.fetchAllTags().first(where: { $0.id == tagId })?.name ?? "Unknown"
    }
}
