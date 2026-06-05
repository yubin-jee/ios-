import ProjectDescription

// Tuist manifest — source of truth for the Xcode project.
// Run `tuist generate` to produce StarterApp.xcworkspace / StarterApp.xcodeproj.
let project = Project(
    name: "StarterApp",
    options: .options(
        defaultKnownRegions: ["en"],
        developmentRegion: "en"
    ),
    targets: [
        .target(
            name: "StarterApp",
            // iPhone + iPad only (no Mac / watchOS / tvOS / visionOS).
            destinations: [.iPhone, .iPad],
            product: .app,
            bundleId: "com.example.StarterApp",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(with: [
                "UILaunchScreen": [:],
                "UIApplicationSceneManifest": [
                    "UIApplicationSupportsMultipleScenes": true,
                ],
                "UISupportedInterfaceOrientations": [
                    "UIInterfaceOrientationPortrait",
                    "UIInterfaceOrientationLandscapeLeft",
                    "UIInterfaceOrientationLandscapeRight",
                ],
                "UISupportedInterfaceOrientations~ipad": [
                    "UIInterfaceOrientationPortrait",
                    "UIInterfaceOrientationPortraitUpsideDown",
                    "UIInterfaceOrientationLandscapeLeft",
                    "UIInterfaceOrientationLandscapeRight",
                ],
            ]),
            sources: ["Sources/StarterApp/**"],
            resources: ["Sources/StarterApp/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "StarterAppTests",
            destinations: [.iPhone, .iPad],
            product: .unitTests,
            bundleId: "com.example.StarterAppTests",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .default,
            sources: ["Tests/StarterAppTests/**"],
            resources: [],
            dependencies: [.target(name: "StarterApp")]
        ),
    ]
)
