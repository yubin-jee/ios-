import SwiftUI

struct RootView: View {
    @State private var selectedFeatureID: FeatureItem.ID? = FeatureItem.samples.first?.id

    private var selectedFeature: FeatureItem? {
        FeatureItem.samples.first { $0.id == selectedFeatureID }
    }

    var body: some View {
        NavigationSplitView {
            List(FeatureItem.samples, selection: $selectedFeatureID) { feature in
                NavigationLink(value: feature.id) {
                    Label(feature.title, systemImage: feature.symbol)
                }
            }
            .navigationTitle("Starter")
        } detail: {
            if let selectedFeature {
                FeatureDetailView(feature: selectedFeature)
            } else {
                ContentUnavailableView(
                    "Select a Feature",
                    systemImage: "square.grid.2x2",
                    description: Text("Choose an item from the sidebar.")
                )
            }
        }
    }
}

#Preview {
    RootView()
}
