import Foundation

/// Simple observable model backing the starter screen.
/// Replace or extend this with real app state as the project grows.
@MainActor
final class CounterStore: ObservableObject {
    @Published private(set) var count: Int

    init(count: Int = 0) {
        self.count = count
    }

    func increment() {
        count += 1
    }

    func decrement() {
        count -= 1
    }

    func reset() {
        count = 0
    }
}
