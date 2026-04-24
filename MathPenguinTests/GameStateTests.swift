import XCTest
@testable import MathPenguin

final class GameStateTests: XCTestCase {

    func testDefaultGameState() {
        let state = GameState()
        XCTAssertEqual(state.currentChapter, 1)
        XCTAssertEqual(state.chapterState.activeBeat, .explore)
        XCTAssertFalse(state.chapterState.rangerCheckPassed)
        XCTAssertTrue(state.locations["townSquare"]?.isUnlocked == true)
        XCTAssertFalse(state.locations["park"]?.isUnlocked == true)
    }

    func testCompleteJob() {
        var state = GameState()
        state.completeJob(id: "sortShelf")
        XCTAssertTrue(state.jobs["sortShelf"]?.isComplete == true)
    }

    func testAdvanceBeat() {
        var state = GameState()
        state.advanceBeat(to: .jobs)
        XCTAssertEqual(state.chapterState.activeBeat, .jobs)
    }

    func testSaveAndLoad() throws {
        SaveManager.deleteSave()

        var original = GameState()
        original.completeJob(id: "sortShelf")
        original.advanceBeat(to: .jobs)
        SaveManager.save(original)

        let loaded = SaveManager.load()
        XCTAssertEqual(original, loaded)

        SaveManager.deleteSave()
    }

    func testLoadWithNoFilereturnsDefault() {
        SaveManager.deleteSave()
        let state = SaveManager.load()
        XCTAssertEqual(state, GameState())
    }
}
