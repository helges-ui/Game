import SwiftUI

struct ReturnItemsJob: JobDefinition {
    let id = "returnItems"
    let locationID = "school"
    let title = "Return Lost Items"
    let mathSkillTag = "one-to-one-matching"

    func isComplete(state: JobState) -> Bool { state.isComplete }

    func view(state: JobState, onComplete: @escaping () -> Void) -> AnyView {
        AnyView(ReturnItemsView(onComplete: onComplete))
    }
}

private struct ReturnItemsView: View {
    let onComplete: () -> Void
    var body: some View {
        VStack(spacing: 24) {
            Text("Return Lost Items")
                .font(.title)
            Button("Complete (stub)") { onComplete() }
                .font(.title2)
        }
    }
}
