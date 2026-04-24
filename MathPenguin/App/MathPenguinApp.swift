import SwiftUI

@main
struct MathPenguinApp: App {
    @StateObject private var gameState = GameStateStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(gameState)
                .onAppear {
                    Task { @MainActor in
                        AudioManager.shared.playMusic(named: "background")
                    }
                }
        }
    }
}
