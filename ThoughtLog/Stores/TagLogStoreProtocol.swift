import Foundation

protocol TagLogStoreProtocol {
    // Tag
    func fetchActiveTags() -> [TagEntity]
    func fetchAllTags() -> [TagEntity]
    func addTag(name: String)
    func deactivateTag(_ tag: TagEntity)

    // Log
    func addLog(for tag: TagEntity, date: Date)
    func deleteLatestLog(for tag: TagEntity)
    func logs(on day: Date) -> [LogEntity]
    func logs(in range: ClosedRange<Date>) -> [LogEntity]
    func logs(for tag: TagEntity) -> [LogEntity]

    // Resolved
    func fetchResolvedIssues() -> [ResolvedIssue]
    func resolve(tag: TagEntity, solvedAt: Date)
}
