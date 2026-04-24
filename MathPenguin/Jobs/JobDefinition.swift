import SwiftUI

protocol JobDefinition {
    var id: String { get }
    var locationID: String { get }
    var title: String { get }
    var mathSkillTag: String { get }

    func isComplete(state: JobState) -> Bool
    func view(state: JobState, onComplete: @escaping () -> Void) -> AnyView
}
