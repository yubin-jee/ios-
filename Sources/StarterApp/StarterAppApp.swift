import SwiftUI

@main
struct StarterAppApp: App {
    @StateObject private var counterStore = CounterStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(counterStore)
        }
    }
}
