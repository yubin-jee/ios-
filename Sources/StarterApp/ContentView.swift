import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var counterStore: CounterStore

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "swift")
                    .font(.system(size: 64))
                    .foregroundStyle(.tint)
                    .accessibilityHidden(true)

                Text("Hello, SwiftUI")
                    .font(.largeTitle.bold())

                Text("Count: \(counterStore.count)")
                    .font(.title2)
                    .monospacedDigit()
                    .accessibilityIdentifier("countLabel")

                HStack(spacing: 16) {
                    Button {
                        counterStore.decrement()
                    } label: {
                        Label("Decrement", systemImage: "minus.circle.fill")
                    }
                    .accessibilityIdentifier("decrementButton")

                    Button {
                        counterStore.increment()
                    } label: {
                        Label("Increment", systemImage: "plus.circle.fill")
                    }
                    .accessibilityIdentifier("incrementButton")
                }
                .font(.title)
                .buttonStyle(.bordered)

                Button("Reset", role: .destructive) {
                    counterStore.reset()
                }
                .accessibilityIdentifier("resetButton")
            }
            .padding()
            .navigationTitle("Starter")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(CounterStore())
}
