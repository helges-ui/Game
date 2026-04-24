import SwiftUI

struct SortShelfJob: JobDefinition {
    let id = "sortShelf"
    let locationID = "townSquare"
    let title = "Sort the Shelf"
    let mathSkillTag = "number-sense"

    func isComplete(state: JobState) -> Bool { state.isComplete }

    func view(state: JobState, onComplete: @escaping () -> Void) -> AnyView {
        AnyView(SortShelfView(onComplete: onComplete))
    }
}

private struct SortShelfView: View {
    let onComplete: () -> Void
    var body: some View {
        VStack(spacing: 24) {
            Text("Sort the Shelf")
                .font(.title)
            Button("Complete (stub)") { onComplete() }
                .font(.title2)
        }
    }
}
