import Foundation

final class InMemoryTagLogStore: TagLogStoreProtocol {
    private(set) var tags: [TagEntity] = []
    private(set) var logs: [LogEntity] = []
    private(set) var resolvedIssues: [ResolvedIssue] = []

    // MARK: Tag
    func fetchActiveTags() -> [TagEntity] {
        tags.filter { $0.isActive }.sorted { $0.createdAt < $1.createdAt }
    }

    func fetchAllTags() -> [TagEntity] {
        tags.sorted { $0.createdAt < $1.createdAt }
    }

    func addTag(name: String) {
        let tag = TagEntity(name: name)
        tags.append(tag)
    }

    func deactivateTag(_ tag: TagEntity) {
        guard let idx = tags.firstIndex(where: { $0.id == tag.id }) else { return }
        tags[idx].isActive = false
    }

    // MARK: Log
    func addLog(for tag: TagEntity, date: Date = Date()) {
        logs.append(LogEntity(tagId: tag.id, createdAt: date))
    }

    func deleteLatestLog(for tag: TagEntity) {
        let indices = logs.indices.filter { logs[$0].tagId == tag.id }
        guard let latestIndex = indices.max(by: { logs[$0].createdAt < logs[$1].createdAt }) else { return }
        logs.remove(at: latestIndex)
    }

    func logs(on day: Date) -> [LogEntity] {
        let cal = Calendar.current
        let start = cal.startOfDay(for: day)
        let end = cal.date(byAdding: .day, value: 1, to: start) ?? start
        return logs.filter { $0.createdAt >= start && $0.createdAt < end }
    }

    func logs(in range: ClosedRange<Date>) -> [LogEntity] {
        logs.filter { range.contains($0.createdAt) }
    }

    func logs(for tag: TagEntity) -> [LogEntity] {
        logs.filter { $0.tagId == tag.id }.sorted { $0.createdAt < $1.createdAt }
    }

    // MARK: Resolved
    func fetchResolvedIssues() -> [ResolvedIssue] {
        resolvedIssues.sorted { $0.totalCount > $1.totalCount }
    }

    func resolve(tag: TagEntity, solvedAt: Date = Date()) {
        let tagLogs = logs(for: tag)
        let totalCount = tagLogs.count
        let start = tagLogs.first?.createdAt ?? tag.createdAt
        let end = solvedAt

        let issue = ResolvedIssue(
            tagId: tag.id,
            totalCount: totalCount,
            thoughtPeriodStart: start,
            thoughtPeriodEnd: end,
            solvedAt: solvedAt
        )

        mergeResolved(issue)
        deactivateTag(tag)
    }

    private func mergeResolved(_ newIssue: ResolvedIssue) {
        if let idx = resolvedIssues.firstIndex(where: { $0.tagId == newIssue.tagId }) {
            var existing = resolvedIssues[idx]
            existing.totalCount += newIssue.totalCount
            existing.thoughtPeriodStart = min(existing.thoughtPeriodStart, newIssue.thoughtPeriodStart)
            existing.thoughtPeriodEnd = max(existing.thoughtPeriodEnd, newIssue.thoughtPeriodEnd)
            existing.solvedAt = newIssue.solvedAt
            resolvedIssues[idx] = existing
        } else {
            resolvedIssues.append(newIssue)
        }
    }
}
