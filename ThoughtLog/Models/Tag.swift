import Foundation

struct TagEntity: Identifiable, Hashable {
    let id: UUID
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
