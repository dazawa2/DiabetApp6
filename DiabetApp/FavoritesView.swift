import SwiftUI
import SwiftData

struct FavoritesView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \FavoriteProduct.addedAt, order: .reverse) private var favorites: [FavoriteProduct]
    @ObservedObject private var lang = Lang.shared
    @State private var showAddSheet = false

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                if favorites.isEmpty {
                    emptyState
                } else {
                    favoritesList
                }
            }
            .navigationTitle(lang.t("tabFavorites"))
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(Theme.brightBlue)
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddFavoriteSheet()
            }
        }
    }

    // MARK: - List

    private var favoritesList: some View {
        List {
            ForEach(favorites) { item in
                FavoriteRowView(item: item)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
            }
            .onDelete(perform: deleteItems)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }

    // MARK: - Empty state

    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "heart.slash")
                .font(.system(size: 56))
                .foregroundStyle(Theme.textSecondary.opacity(0.4))
            Text(lang.t("favEmptyTitle"))
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
            Text(lang.t("favEmptyMsg"))
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            Button {
                showAddSheet = true
            } label: {
                Label(lang.t("favAdd"), systemImage: "plus")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Theme.brightBlue)
                    .clipShape(Capsule())
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Delete

    private func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            context.delete(favorites[index])
        }
    }
}

// MARK: - Row

struct FavoriteRowView: View {
    let item: FavoriteProduct
    @ObservedObject private var lang = Lang.shared

    private var giLabel: String {
        let levelKey: String
        switch item.level {
        case .low:    levelKey = "giLow"
        case .medium: levelKey = "giMed"
        case .high:   levelKey = "giHigh"
        case .none:   levelKey = "giNone"
        }
        return item.gi == 0
            ? lang.t("noGI")
            : "\(lang.t("gi")) \(item.gi) · \(lang.t(levelKey))"
    }

    var body: some View {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.fromDBString(item.symbolColorName).opacity(0.15))
                .frame(width: 52, height: 52)
                .overlay(
                    Image(systemName: item.symbol)
                        .font(.system(size: 22))
                        .foregroundStyle(Color.fromDBString(item.symbolColorName))
                )
            VStack(alignment: .leading, spacing: 4) {
                Text(item.localizedName(lang.code))
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
                Text(giLabel)
                    .font(.system(size: 13))
                    .foregroundStyle(item.level.badgeColor)
            }
            Spacer()
            Image(systemName: "heart.fill")
                .foregroundStyle(Theme.red.opacity(0.8))
        }
        .padding(14)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.smallRadius)
                .stroke(Theme.border, lineWidth: 1)
        )
    }
}

// MARK: - Add Sheet

struct AddFavoriteSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query(sort: \FavoriteProduct.addedAt, order: .reverse) private var favorites: [FavoriteProduct]
    @StateObject private var store = ProductStore()
    @ObservedObject private var lang = Lang.shared
    @State private var query = ""

    private var filtered: [Product] {
        let ids = Set(favorites.map(\.id))
        return store.products.filter { p in
            !ids.contains(p.id) &&
            (query.isEmpty || p.localizedName(lang.code)
                .localizedCaseInsensitiveContains(query))
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                VStack(spacing: 0) {
                    SearchBar(text: $query)
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                    if store.isLoading && store.products.isEmpty {
                        ProgressView()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else if filtered.isEmpty {
                        Text(lang.t("favAllAdded"))
                            .font(.system(size: 15))
                            .foregroundStyle(Theme.textSecondary)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        List {
                            ForEach(filtered) { product in
                                ProductPickRow(product: product) {
                                    addFavorite(product)
                                }
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle(lang.t("favAddTitle"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(lang.t("favDone")) { dismiss() }
                        .foregroundStyle(Theme.brightBlue)
                }
            }
        }
        .task { await store.load() }
    }

    private func addFavorite(_ product: Product) {
        let fav = FavoriteProduct(from: product)
        context.insert(fav)
    }
}

struct ProductPickRow: View {
    let product: Product
    let onAdd: () -> Void
    @ObservedObject private var lang = Lang.shared
    @State private var added = false

    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 10)
                .fill(product.symbolColor.opacity(0.15))
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: product.symbol)
                        .font(.system(size: 18))
                        .foregroundStyle(product.symbolColor)
                )
            VStack(alignment: .leading, spacing: 2) {
                Text(product.localizedName(lang.code))
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
                Text(product.gi == 0 ? lang.t("noGI") : "\(lang.t("gi")) \(product.gi)")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            Button {
                withAnimation(.spring(response: 0.3)) {
                    added = true
                    onAdd()
                }
            } label: {
                Image(systemName: added ? "checkmark.circle.fill" : "plus.circle.fill")
                    .font(.system(size: 26))
                    .foregroundStyle(added ? Theme.green : Theme.brightBlue)
            }
            .disabled(added)
        }
        .padding(12)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.smallRadius)
                .stroke(Theme.border, lineWidth: 1)
        )
    }
}
