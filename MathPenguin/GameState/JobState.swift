import Foundation

struct JobState: Codable, Equatable {
    let jobID: String
    var isComplete: Bool = false
    var attemptCount: Int = 0
}
