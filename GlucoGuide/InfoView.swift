import SwiftUI

struct InfoView: View {
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        subtitle
                        InfoCard(symbol: "fork.knife", tint: Theme.green,
                                 title: lang.t("infoNutrition"),
                                 text: lang.t("infoNutritionText"),
                                 cta: lang.t("more"))
                        InfoCard(symbol: "figure.walk", tint: Theme.purple,
                                 title: lang.t("infoActivity"),
                                 text: lang.t("infoActivityText"),
                                 cta: lang.t("schedule"))
                        InfoCard(symbol: "drop.fill", tint: Theme.red,
                                 title: lang.t("infoMonitor"),
                                 text: lang.t("infoMonitorText"),
                                 cta: nil)
                        FeaturedMemoCard()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle(lang.t("tabInfo"))
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var subtitle: some View {
        Text(lang.t("infoSubtitle"))
            .font(.system(size: 15))
            .foregroundStyle(Theme.textSecondary)
    }
}

struct InfoCard: View {
    let symbol: String
    let tint: Color
    let title: String
    let text: String
    let cta: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(tint.opacity(0.1))
                .frame(width: 48, height: 48)
                .overlay(Image(systemName: symbol).font(.system(size: 20)).foregroundStyle(tint))
            Text(title)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
            Text(text)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
            if let cta {
                HStack(spacing: 4) {
                    Text(cta)
                        .font(.system(size: 14, weight: .medium))
                    Image(systemName: "chevron.right").font(.system(size: 11, weight: .semibold))
                }
                .foregroundStyle(Theme.blue)
                .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

struct FeaturedMemoCard: View {
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: "heart.text.square.fill")
                .font(.system(size: 40))
                .foregroundStyle(.white)
            Text(lang.t("goalTitle"))
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(.white)
            Text(lang.t("goalText"))
                .font(.system(size: 15))
                .foregroundStyle(.white.opacity(0.95))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(Theme.brightBlue)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
    }
}

#Preview {
    InfoView()
}
