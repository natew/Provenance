import ProjectDescription

// Marks the repo root as the Tuist root, so manifests and helpers resolve
// `.relativeToRoot(...)` paths against it. Helpers live in Tuist/ProjectDescriptionHelpers.
let tuist = Tuist(
    compatibleXcodeVersions: [.upToNextMajor("26.0"), .upToNextMajor("27.0")],
    // Peach resolves the preview's packages itself, so Xcode need not clone them all first.
    generationOptions: .options(disablePackageVersionLocking: Environment.devPreview.getBoolean(default: false))
)
