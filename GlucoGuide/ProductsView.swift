import SwiftUI

struct ProductsView: View {
    @State private var query: String = ""
    @State private var selectedCategory: Category = .all
    @State private var filter = NutritionFilter()
    @State private var showingFilter = false

    private let allProducts = Product.sample

    private var filtered: [Product] {
        allProducts.filter { product in
            let matchesCategory = selectedCategory == .all || product.category == selectedCategory
            let matchesQuery = query.isEmpty || product.name.localizedCaseInsensitiveContains(query)
            let matchesFilter = filter.matches(product)
            return matchesCategory && matchesQuery && matchesFilter
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        headerRow
                        searchAndFilterRow
                        if filter.isActive { activeFilterBanner }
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
        .sheet(isPresented: $showingFilter) {
            NutritionFilterView(filter: $filter)
        }
    }

    // MARK: - Subviews

    private var headerRow: some View {
        HStack {
            Text("Продукты")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
        }
    }

    private var searchAndFilterRow: some View {
        HStack(spacing: 10) {
            SearchBar(text: $query)
            filterButton
        }
    }

    private var filterButton: some View {
        Button {
            showingFilter = true
        } label: {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: Theme.smallRadius)
                    .fill(filter.isActive ? Theme.blue : Theme.searchBackground)
                    .frame(width: 48, height: 48)
                    .overlay(
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(filter.isActive ? .white : Theme.textSecondary)
                    )
                if filter.isActive {
                    Circle()
                        .fill(Theme.red)
                        .frame(width: 10, height: 10)
                        .offset(x: 4, y: -4)
                }
            }
        }
    }

    private var activeFilterBanner: some View {
        HStack(spacing: 8) {
            Image(systemName: "line.3.horizontal.decrease.circle.fill")
                .foregroundStyle(Theme.blue)
            Text(filterSummary)
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(Theme.textBody)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer()
            Button("Сбросить") {
                withAnimation { filter = NutritionFilter() }
            }
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(Theme.blue)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Theme.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
    }

    private var filterSummary: String {
        var parts: [String] = []
        if filter.maxCarbs < 100 { parts.append("Углев. ≤\(Int(filter.maxCarbs))г") }
        if filter.maxCalories < 500 { parts.append("Кал. ≤\(Int(filter.maxCalories))") }
        if filter.minProtein > 0 { parts.append("Белок ≥\(Int(filter.minProtein))г") }
        if filter.maxGI < 100 { parts.append("ГИ ≤\(Int(filter.maxGI))") }
        return parts.joined(separator: " • ")
    }

    // MARK: - Product Sections

    @ViewBuilder
    private var productSections: some View {
        if filtered.isEmpty {
            EmptyStateView(isFiltered: filter.isActive) {
                withAnimation { filter = NutritionFilter() }
            }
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
        selectedCategory == .all
            ? [.vegetables, .fruits, .proteins, .grains]
            : [selectedCategory]
    }
}

#Preview {
    ProductsView()
}
