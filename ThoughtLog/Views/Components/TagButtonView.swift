import Foundation
import SwiftData

// MARK: - SwiftData Models
// 目的: InMemoryTagLogStore の配列(tags/logs/resolvedIssues)を永続化するためのDBモデル

@Model
final class TagModel {
    var id: UUID
    var name: String
    var createdAt: Date
    var isActive: Bool

    init(id: UUID = UUID(), name: String, createdAt: Date = Date(), isActive: Bool = true) {
        self.id = id
        self.name = name
        self.createdAt = createdAt
        self.isActive = isActive
    }
}

@Model
final class LogModel {
    var id: UUID
    var tagId: UUID
    var createdAt: Date

    init(id: UUID = UUID(), tagId: UUID, createdAt: Date = Date()) {
        self.id = id
        self.tagId = tagId
        self.createdAt = createdAt
    }
}

@Model
final class ResolvedIssueModel {
    var id: UUID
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
