import Foundation

enum ChapterBeat: String, Codable {
    case explore
    case jobs
    case gate
    case celebration
}

struct ChapterState: Codable, Equatable {
    var activeBeat: ChapterBeat = .explore
    var rangerCheckPassed: Bool = false
    var rangerCheckAttempts: Int = 0
}
