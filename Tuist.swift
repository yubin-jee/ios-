import ProjectDescription

// Tuist 4 configuration file. Keep settings minimal and explicit so the
// generated project is reproducible across machines.
let config = Config(
    project: .tuist(
        compatibleXcodeVersions: .upToNextMajor("15.0"),
        swiftVersion: "5.9"
    )
)
