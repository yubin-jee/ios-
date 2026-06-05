import Foundation

struct FeatureItem: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let symbol: String
    let tint: String
    let bullets: [String]

    static let samples: [FeatureItem] = [
        FeatureItem(
            id: "overview",
            title: "Overview",
            subtitle: "A calm starting point for the core flow.",
            symbol: "rectangle.grid.1x2",
            tint: "teal",
            bullets: [
                "NavigationSplitView adapts between iPhone stacks and iPad sidebars.",
                "The app target is limited to iPhone and iPad.",
                "Build settings generate the Info.plist for a lean scaffold."
            ]
        ),
        FeatureItem(
            id: "library",
            title: "Library",
            subtitle: "A placeholder for real domain content.",
            symbol: "books.vertical",
            tint: "indigo",
            bullets: [
                "Replace this sample model with your app's first durable entity.",
                "Keep list rows lightweight and move details into dedicated views.",
                "Add persistence only after the first workflow is shaped."
            ]
        ),
        FeatureItem(
            id: "settings",
            title: "Settings",
            subtitle: "A spot for preferences and local configuration.",
            symbol: "slider.horizontal.3",
            tint: "orange",
            bullets: [
                "Use grouped forms for preference-heavy screens.",
                "Prefer AppStorage for simple local values.",
                "Introduce account state only when the product needs it."
            ]
        )
    ]
}
