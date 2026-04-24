import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: GameStateStore

    var body: some View {
        Group {
            switch currentScene {
            case .launch:
                LaunchScene()
            case .neighborhood:
                NeighborhoodScene()
            case .job:
                JobScene()
            case .rangerCheck:
                RangerCheckScene()
            }
        }
        .environmentObject(store)
    }

    private var currentScene: SceneRoute {
        let s = store.state
        if s.currentChapter == 1 && s.chapterState.activeBeat == .gate {
            return .rangerCheck
        }
        if s.chapterState.activeBeat == .explore && s.jobs.isEmpty {
            return .launch
        }
        if s.chapterState.activeBeat == .jobs {
            return .job
        }
        return .neighborhood
    }
}

private enum SceneRoute {
    case launch, neighborhood, job, rangerCheck
}
