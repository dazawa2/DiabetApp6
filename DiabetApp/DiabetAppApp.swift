import SwiftUI
import SwiftData

@main
struct GlucoGuideApp: App {
    @AppStorage("isDarkMode") private var isDarkMode = false

    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
        .modelContainer(for: FavoriteProduct.self)
    }
}
