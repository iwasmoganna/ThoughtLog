import Foundation

struct ResolvedIssue: Identifiable, Hashable {
    let id: UUID
    var tagId: UUID
    var totalCount: Int
    var thoughtPeriodStart: Date
    var thoughtPeriodEnd: Date
    var solvedAt: Date

    init(
        id: UUID = UUID(),
        tagId: UUID,
        totalCount: Int,
        thoughtPeriodStart: Date,
        thoughtPeriodEnd: Date,
        solvedAt: Date
    ) {
        self.id = id
        self.tagId = tagId
        self.totalCount = totalCount
        self.thoughtPeriodStart = thoughtPeriodStart
        self.thoughtPeriodEnd = thoughtPeriodEnd
        self.solvedAt = solvedAt
    }
}
