import SwiftUI

struct ProductsView: View {
    @State private var query: String = ""
    @State private var selectedCategory: Category = .all

    private let allProducts = Product.sample

    private var filtered: [Product] {
        allProducts.filter { product in
            let matchesCategory = selectedCategory == .all || product.category == selectedCategory
            let matchesQuery = query.isEmpty || product.name.localizedCaseInsensitiveContains(query)
            return matchesCategory && matchesQuery
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        Text("Продукты")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundStyle(Theme.textPrimary)
                        SearchBar(text: $query)
                        CategoryPills(selected: $selectedCategory)
                        BentoHighlight()
                        productSections
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarHidden(true)
        }
    }

    @ViewBuilder
    private var productSections: some View {
        if filtered.isEmpty {
            EmptyStateView().padding(.top, 24)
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
        selectedCategory == .all
            ? [.vegetables, .fruits, .proteins, .grains]
            : [selectedCategory]
    }
}

#Preview {
    ProductsView()
}
