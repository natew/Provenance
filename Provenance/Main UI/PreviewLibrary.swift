#if PV_PREVIEW_LIBRARY
import Foundation
import PVLibrary
import PVLogging

/// Drops the bundled homebrew into the Imports folder on first launch, where the importer
/// picks it up as if the user had added it in Files.
enum PreviewLibrary {
    static func seed() {
        guard !UserDefaults.standard.bool(forKey: "PreviewLibrarySeeded"),
              let bundled = Bundle.main.url(forResource: "SampleGames", withExtension: nil) else { return }
        do {
            let files = FileManager.default
            let imports = Paths.romsImportPath
            try files.createDirectory(at: imports, withIntermediateDirectories: true)
            for game in try files.contentsOfDirectory(at: bundled, includingPropertiesForKeys: nil)
            where game.pathExtension != "md" {
                try files.copyItem(at: game, to: imports.appendingPathComponent(game.lastPathComponent))
            }
            UserDefaults.standard.set(true, forKey: "PreviewLibrarySeeded")
        } catch {
            ELOG("PreviewLibrary: \(error)")
        }
    }
}
#endif
