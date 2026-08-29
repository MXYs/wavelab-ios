import SwiftUI

@main
struct WaveLabApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark) // Physics visuals work best in dark mode
        }
    }
}
