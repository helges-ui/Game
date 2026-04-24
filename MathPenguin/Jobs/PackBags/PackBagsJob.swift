import SwiftUI

struct PackBagsJob: JobDefinition {
    let id = "packBags"
    let locationID = "shop"
    let title = "Pack Equal Bags"
    let mathSkillTag = "equal-groups"

    func isComplete(state: JobState) -> Bool { state.isComplete }

    func view(state: JobState, onComplete: @escaping () -> Void) -> AnyView {
        AnyView(PackBagsView(onComplete: onComplete))
    }
}

private struct PackBagsView: View {
    let onComplete: () -> Void
    var body: some View {
        VStack(spacing: 24) {
            Text("Pack Equal Bags")
                .font(.title)
            Button("Complete (stub)") { onComplete() }
                .font(.title2)
        }
    }
}
