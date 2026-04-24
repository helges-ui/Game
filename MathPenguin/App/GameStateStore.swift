import Foundation

@MainActor
final class GameStateStore: ObservableObject {
    @Published var state: GameState

    init() {
        state = SaveManager.load()
    }

    func save() {
        SaveManager.save(state)
    }
}
