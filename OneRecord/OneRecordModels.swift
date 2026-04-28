import Foundation

struct OneRecordEntry: Identifiable, Equatable {
    let id: UUID
    var trackTitle: String
    var artistName: String
    var comment: String
    var createdAt: Date

    init(
        id: UUID = UUID(),
        trackTitle: String,
        artistName: String,
        comment: String,
        createdAt: Date = .now
    ) {
        self.id = id
        self.trackTitle = trackTitle
        self.artistName = artistName
        self.comment = comment
        self.createdAt = createdAt
    }
}

