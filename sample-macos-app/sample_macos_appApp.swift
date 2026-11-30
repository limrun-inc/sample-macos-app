import SwiftUI

@main
struct sample_macos_appApp: App {
    var body: some Scene {
        WindowGroup("Sample macOS App") {
            ContentView()
        }
        .defaultSize(width: 520, height: 560)
    }
}
