import SwiftUI

struct RootView: View {
    @State private var selection: Tab = .products

    enum Tab: Hashable {
        case info, products, favorites, settings
    }

    var body: some View {
        TabView(selection: $selection) {
            InfoView()
                .tabItem { Label("Info", systemImage: "info.circle.fill") }
                .tag(Tab.info)

            ProductsView()
                .tabItem { Label("Products", systemImage: "cart.fill") }
                .tag(Tab.products)

            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "heart.fill") }
                .tag(Tab.favorites)

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
                .tag(Tab.settings)
        }
        .tint(Theme.blue)
    }
}

#Preview {
    RootView()
}
