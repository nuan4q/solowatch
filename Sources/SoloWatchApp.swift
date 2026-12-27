import SwiftUI

@main
struct SoloWatchApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

/// Два экрана, свайп вверх/вниз (vertical page), как принято на часах.
struct RootView: View {
    var body: some View {
        TabView {
            DialView()
            InfoView()
        }
        .tabViewStyle(.verticalPage)
    }
}
