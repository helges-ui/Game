import Foundation

struct GameState: Codable, Equatable {
    var currentChapter: Int = 1
    var chapterState: ChapterState = ChapterState()
    var locations: [String: LocationState] = GameState.defaultLocations()
    var jobs: [String: JobState] = [:]

    static func defaultLocations() -> [String: LocationState] {
        [
            "townSquare": LocationState(locationID: "townSquare", isUnlocked: true,  jobIDs: ["sortShelf"]),
            "shop":       LocationState(locationID: "shop",       isUnlocked: true,  jobIDs: ["packBags"]),
            "school":     LocationState(locationID: "school",     isUnlocked: true,  jobIDs: ["returnItems"]),
            "park":       LocationState(locationID: "park",       isUnlocked: false, jobIDs: [])
        ]
    }

    mutating func completeJob(id: String) {
        jobs[id, default: JobState(jobID: id)].isComplete = true
    }

    mutating func advanceBeat(to beat: ChapterBeat) {
        chapterState.activeBeat = beat
    }
}
