import Foundation

struct LogEntity: Identifiable, Hashable {
    let id: UUID
    var tagId: UUID
    var createdAt: Date

    init(id: UUID = UUID(), tagId: UUID, createdAt: Date = Date()) {
        self.id = id
        self.tagId = tagId
        self.createdAt = createdAt
    }
}
