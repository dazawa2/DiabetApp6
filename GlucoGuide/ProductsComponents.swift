import SwiftUI

struct SearchBar: View {
    @Binding var text: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Theme.textSecondary)
            TextField("Поиск продуктов...", text: $text)
                .font(.system(size: 17))
                .foregroundStyle(Theme.textPrimary)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 13)
        .background(Theme.searchBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
    }
}

struct CategoryPills: View {
    @Binding var selected: Category

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(Category.allCases) { category in
                    pill(category)
                }
            }
            .padding(.vertical, 2)
        }
    }

    private func pill(_ category: Category) -> some View {
        let isActive = category == selected
        return Text(category.rawValue)
            .font(.system(size: 13, weight: .medium))
            .foregroundStyle(isActive ? .white : Theme.textBody)
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .background(isActive ? Theme.blue : Theme.pillInactive)
            .clipShape(Capsule())
            .onTapGesture { selected = category }
    }
}

struct BentoHighlight: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image("FigmaImages/d26798d0cb1d802ce19606771ef4aecec91c7645")
                .resizable()
                .scaledToFill()
            LinearGradient(
                colors: [.black.opacity(0.0), .black.opacity(0.55)],
                startPoint: .top, endPoint: .bottom
            )
            VStack(alignment: .leading, spacing: 4) {
                Text("РЕКОМЕНДАЦИЯ ДНЯ")
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.8))
                Text("Зеленые овощи")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .padding(16)
        }
        .frame(height: 160)
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
    }
}

struct ProductSection: View {
    let title: String
    let products: [Product]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            header
            card
        }
    }

    private var header: some View {
        HStack {
            Text(title)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            Text("См. все")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(Theme.blue)
        }
    }

    private var card: some View {
        VStack(spacing: 0) {
            ForEach(Array(products.enumerated()), id: \.element.id) { index, product in
                NavigationLink(destination: ProductDetailView(product: product)) {
                    ProductRow(product: product)
                }
                .buttonStyle(.plain)
                if index < products.count - 1 {
                    Divider().overlay(Theme.border).padding(.leading, 80)
                }
            }
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.cardRadius)
                .stroke(Theme.border, lineWidth: 1)
        )
    }
}

struct ProductRow: View {
    let product: Product

    var body: some View {
        HStack(spacing: 16) {
            iconChip
            VStack(alignment: .leading, spacing: 0) {
                Text(product.name)
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Text(product.giText)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            Circle()
                .fill(product.level.dotColor)
                .frame(width: 8, height: 8)
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.border)
        }
        .padding(16)
    }

    private var iconChip: some View {
        RoundedRectangle(cornerRadius: Theme.smallRadius)
            .fill(Theme.iconChip)
            .frame(width: 48, height: 48)
            .overlay(
                Image(systemName: product.symbol)
                    .font(.system(size: 18))
                    .foregroundStyle(product.symbolColor)
            )
    }
}

struct EmptyStateView: View {
    var isFiltered: Bool = false
    var onReset: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: isFiltered ? "slider.horizontal.3" : "magnifyingglass")
                .font(.system(size: 44))
                .foregroundStyle(Theme.textSecondary.opacity(0.6))
            Text("Ничего не найдено")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
            Text(isFiltered
                 ? "Нет продуктов, соответствующих вашему фильтру. Попробуйте изменить параметры."
                 : "Попробуйте изменить запрос или категорию.")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
            if isFiltered, let reset = onReset {
                Button("Сбросить фильтры", action: reset)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(Theme.blue)
                    .clipShape(Capsule())
                    .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}
