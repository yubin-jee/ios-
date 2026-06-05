import XCTest
@testable import StarterApp

@MainActor
final class CounterStoreTests: XCTestCase {
    func testIncrement() {
        let store = CounterStore()
        store.increment()
        XCTAssertEqual(store.count, 1)
    }

    func testDecrement() {
        let store = CounterStore(count: 2)
        store.decrement()
        XCTAssertEqual(store.count, 1)
    }

    func testReset() {
        let store = CounterStore(count: 5)
        store.reset()
        XCTAssertEqual(store.count, 0)
    }
}
