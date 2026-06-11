import SwiftUI

struct RootView: View {
    @State private var selection: Tab = .products
    @ObservedObject private var lang = Lang.shared

    enum Tab: Hashable {
        case info, products, favorites, settings
    }

    var body: some View {
        TabView(selection: $selection) {
            InfoView()
                .tabItem { Label(lang.t("tabInfo"), systemImage: "info.circle.fill") }
                .tag(Tab.info)

            ProductsView()
                .tabItem { Label(lang.t("tabProducts"), systemImage: "cart.fill") }
                .tag(Tab.products)

            FavoritesView()
                .tabItem { Label(lang.t("tabFavorites"), systemImage: "heart.fill") }
                .tag(Tab.favorites)

            SettingsView()
                .tabItem { Label(lang.t("tabSettings"), systemImage: "gearshape.fill") }
                .tag(Tab.settings)
        }
        .tint(Theme.blue)
    }
}

#Preview {
    RootView()
}
