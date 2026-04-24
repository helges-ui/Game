import Foundation

enum LocationVisualState: String, Codable {
    case messy
    case clean
    case restored
}

struct LocationState: Codable, Equatable {
    let locationID: String
    var isUnlocked: Bool
    var jobIDs: [String]
    var visualState: LocationVisualState = .messy
}
