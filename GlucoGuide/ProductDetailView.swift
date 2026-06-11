import SwiftUI

// MARK: - Main Detail View

struct ProductDetailView: View {
    let product: Product
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        ZStack {
            Theme.appBackground.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 0) {
                    heroSection
                    VStack(spacing: 16) {
                        giCard
                        nutritionGrid
                        descriptionCard
                        tipsCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 20)
                    .padding(.bottom, 32)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
    }

    // MARK: Hero

    private var heroSection: some View {
        ZStack {
            product.symbolColor.opacity(0.12)
            VStack(spacing: 16) {
                RoundedRectangle(cornerRadius: 24)
                    .fill(product.symbolColor.opacity(0.15))
                    .frame(width: 96, height: 96)
                    .overlay(
                        Image(systemName: product.symbol)
                            .font(.system(size: 44))
                            .foregroundStyle(product.symbolColor)
                    )
                VStack(spacing: 6) {
                    Text(product.localizedName(lang.code))
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(Theme.textPrimary)
                    Text(lang.t(product.category.locKey))
                        .font(.system(size: 15))
                        .foregroundStyle(Theme.textSecondary)
                }
                giLevelBadge
            }
            .padding(.top, 28)
            .padding(.bottom, 28)
        }
        .frame(maxWidth: .infinity)
    }

    private var giLevelBadge: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(product.level.dotColor)
                .frame(width: 8, height: 8)
            Text(product.level == .none ? lang.t("noGI") : "\(lang.t("gi")) \(product.gi) — \(lang.t(product.level.locKey))")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(product.level.badgeColor)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 7)
        .background(product.level.badgeBackground)
        .clipShape(Capsule())
    }

    // MARK: GI Gauge Card

    private var giCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel(lang.t("giIndex"))
            GIGaugeView(gi: product.gi, level: product.level)
            HStack(spacing: 0) {
                giScaleItem(label: lang.t("giLow"), range: "< 40", color: Theme.green)
                Spacer()
                giScaleItem(label: lang.t("giMed"), range: "40–69", color: Color(red: 0.85, green: 0.6, blue: 0))
                Spacer()
                giScaleItem(label: lang.t("giHigh"), range: "≥ 70", color: Theme.red)
            }
            .padding(.top, 4)
        }
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.cardRadius).stroke(Theme.border, lineWidth: 1))
    }

    private func giScaleItem(label: String, range: String, color: Color) -> some View {
        VStack(spacing: 2) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(label).font(.system(size: 12, weight: .medium)).foregroundStyle(Theme.textPrimary)
            Text(range).font(.system(size: 11)).foregroundStyle(Theme.textSecondary)
        }
    }

    // MARK: Nutrition Grid

    private var nutritionGrid: some View {
        let n = product.nutrition
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                sectionLabel(lang.t("nutrition"))
                Spacer()
                Text("\(lang.t("per")) \(n.serving)")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
            }
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                NutrientTile(label: lang.t("cal"), value: "\(n.calories)", unit: lang.t("kcal"), color: Theme.brightBlue)
                NutrientTile(label: lang.t("carbs"), value: String(format: "%.1f", n.carbs), unit: lang.t("g"), color: Theme.purple)
                NutrientTile(label: lang.t("prot"), value: String(format: "%.1f", n.protein), unit: lang.t("g"), color: Theme.blue)
                NutrientTile(label: lang.t("fat"), value: String(format: "%.1f", n.fat), unit: lang.t("g"), color: Color(red: 0.85, green: 0.6, blue: 0))
                NutrientTile(label: lang.t("fiber"), value: String(format: "%.1f", n.fiber), unit: lang.t("g"), color: Theme.green)
                NutrientTile(label: lang.t("sugar"), value: String(format: "%.1f", n.sugar), unit: lang.t("g"), color: Theme.red)
            }
        }
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.cardRadius).stroke(Theme.border, lineWidth: 1))
    }

    // MARK: Description Card

    private var descriptionCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionLabel(lang.t("aboutProduct"))
            Text(product.localizedDesc(lang.code))
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.cardRadius).stroke(Theme.border, lineWidth: 1))
    }

    // MARK: Tips Card

    private var tipsCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "lightbulb.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(Color(red: 0.85, green: 0.6, blue: 0))
                sectionLabel(lang.t("tips"))
            }
            VStack(alignment: .leading, spacing: 8) {
                ForEach(product.tips, id: \.self) { tip in
                    TipRow(text: tip)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.cardRadius).stroke(Theme.border, lineWidth: 1))
    }

    // MARK: Helpers

    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(Theme.textSecondary)
            .textCase(.uppercase)
            .kerning(0.4)
    }
}

// MARK: - GI Gauge

struct GIGaugeView: View {
    let gi: Int
    let level: GILevel
    @ObservedObject private var lang = Lang.shared

    private let maxGI: Double = 100

    var body: some View {
        VStack(spacing: 8) {
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Theme.searchBackground)
                    .frame(height: 12)
                GeometryReader { geo in
                    let fraction = min(Double(gi) / maxGI, 1.0)
                    let width = max(geo.size.width * fraction, 12)
                    RoundedRectangle(cornerRadius: 6)
                        .fill(LinearGradient(
                            colors: [Theme.green, Color(red: 0.85, green: 0.6, blue: 0), Theme.red],
                            startPoint: .leading, endPoint: .trailing
                        ))
                        .frame(width: width, height: 12)
                        .animation(.easeOut(duration: 0.6), value: gi)
                }
                .frame(height: 12)
            }
            HStack {
                Text(level == .none ? lang.t("noData") : "\(lang.t("gi")) = \(gi)")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(level.badgeColor)
                Spacer()
                Text(lang.t("of100"))
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
    }
}

// MARK: - Nutrient Tile

struct NutrientTile: View {
    let label: String
    let value: String
    let unit: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(color.opacity(0.12))
                .frame(width: 40, height: 40)
                .overlay(
                    Text(unit)
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(color)
                )
            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
                Text(label)
                    .font(.system(size: 12))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Theme.appBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - Tip Row

struct TipRow: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Circle()
                .fill(Theme.blue)
                .frame(width: 6, height: 6)
                .padding(.top, 6)
            Text(text)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
        }
    }
}

#Preview {
    NavigationStack {
        ProductDetailView(product: Product.sample[0])
    }
}
