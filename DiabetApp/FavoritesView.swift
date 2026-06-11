import SwiftUI

struct FavoritesView: View {
    private let items = FavoriteItem.sample
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(items) { item in
                            FavoriteRow(item: item)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle(lang.t("tabFavorites"))
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct FavoriteRow: View {
    let item: FavoriteItem

    var body: some View {
        HStack(spacing: 16) {
            Image(item.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Text(item.badge)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(item.badgeForeground)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(item.badgeBackground)
                    .clipShape(Capsule())
                Text(item.detail)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            Image(systemName: "heart.fill")
                .foregroundStyle(Theme.blue)
        }
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

#Preview {
    FavoritesView()
}
