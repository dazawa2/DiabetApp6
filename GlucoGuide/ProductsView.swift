import SwiftUI

struct ProductsView: View {
    @StateObject private var store = ProductStore()
    @State private var query: String = ""

    private var filtered: [Product] {
        store.products.filter { product in
            query.isEmpty || product.name.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                mainContent
            }
            .navigationTitle("Продукты")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Text("\(store.products.count) продуктов")
                        .font(.system(size: 13))
                        .foregroundStyle(Theme.textSecondary)
                }
            }
        }
        .task { await store.load() }
    }

    // MARK: - Main Content

    @ViewBuilder
    private var mainContent: some View {
        if store.isLoading && store.products.isEmpty {
            loadingView
        } else {
            scrollContent
        }
    }

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.4)
                .tint(Theme.blue)
            Text("Загрузка продуктов...")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var scrollContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SearchBar(text: $query)
                if store.errorMessage != nil { errorBanner }
                BentoHighlight()
                productSections
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .refreshable { await store.reload() }
    }

    // MARK: - Banners

    private var errorBanner: some View {
        HStack(spacing: 8) {
            Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(Theme.red)
            Text(store.errorMessage ?? "")
                .font(.system(size: 13)).foregroundStyle(Theme.textBody).lineLimit(2)
            Spacer()
            Button("Повтор") { Task { await store.reload() } }
                .font(.system(size: 13, weight: .semibold)).foregroundStyle(Theme.blue)
        }
        .padding(.horizontal, 14).padding(.vertical, 10)
        .background(Theme.red.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
    }

    // MARK: - Sections

    @ViewBuilder
    private var productSections: some View {
        if filtered.isEmpty {
            EmptyStateView(isFiltered: false) { query = "" }
                .padding(.top, 24)
        } else {
            ForEach(sectionsToShow, id: \.self) { category in
                let items = filtered.filter { $0.category == category }
                if !items.isEmpty {
                    ProductSection(title: category.rawValue, products: items)
                }
            }
        }
    }

    private var sectionsToShow: [Category] {
        [.vegetables, .fruits, .proteins, .grains, .dairy, .nuts, .beverages]
    }
}

#Preview {
    ProductsView()
}
