import Foundation

struct SaveManager {
    private static let fileName = "gamestate.json"

    private static var saveURL: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent(fileName)
    }

    static func save(_ state: GameState) {
        do {
            let data = try JSONEncoder().encode(state)
            try data.write(to: saveURL, options: .atomic)
        } catch {
            assertionFailure("SaveManager.save failed: \(error)")
        }
    }

    static func load() -> GameState {
        guard let data = try? Data(contentsOf: saveURL),
              let state = try? JSONDecoder().decode(GameState.self, from: data) else {
            return GameState()
        }
        return state
    }

    static func deleteSave() {
        try? FileManager.default.removeItem(at: saveURL)
    }
}
