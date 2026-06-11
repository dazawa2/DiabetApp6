import SwiftUI

struct InfoView: View {
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    let c = InfoStrings.content(for: lang.code)
                    VStack(alignment: .leading, spacing: 16) {
                        InfoDisclaimerCard(c: c)
                        InfoBreadUnitCard(c: c)
                        InfoInsulinCard(c: c)
                        InfoHighCarbCard(c: c)
                        InfoCarbOnlyCard(c: c)
                        InfoSlowDigCard(c: c)
                        InfoSourceCard(c: c)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle(lang.t("tabInfo"))
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Disclaimer
struct InfoDisclaimerCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 22))
                    .foregroundStyle(Theme.blue)
                Text(c.memoTitle)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
            }
            Text(c.memoDisclaimer1)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            Text(c.memoDisclaimer2)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.blue.opacity(0.25), lineWidth: 1))
    }
}

// MARK: - Bread Unit
struct InfoBreadUnitCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            infoIconRow(symbol: "scalemass.fill", tint: Theme.green, title: c.breadUnitTitle)
            Text(c.breadUnitHighlight)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(Theme.green)
                .padding(.vertical, 8).padding(.horizontal, 12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.green.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            Text(c.breadUnitBody)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .infoCard()
    }
}

// MARK: - Insulin
struct InfoInsulinCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            infoIconRow(symbol: "syringe.fill", tint: Theme.red, title: c.insulinTitle)
            Text(c.insulinBody)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "lightbulb.fill")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.orange)
                    .padding(.top, 2)
                Text(c.insulinExample)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.textBody)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(10)
            .background(Color.orange.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 8))
            Text(c.insulinNote)
                .font(.system(size: 14))
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .infoCard()
    }
}

// MARK: - High Carb Foods
struct InfoHighCarbCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            infoIconRow(symbol: "exclamationmark.triangle.fill", tint: Color.orange, title: c.highCarbTitle)
            Text(c.highCarbIntro)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            VStack(alignment: .leading, spacing: 8) {
                ForEach(c.highCarbItems, id: \.self) { item in
                    Text(item)
                        .font(.system(size: 14))
                        .foregroundStyle(Theme.textBody)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .infoCard()
    }
}

// MARK: - Carbs Only
struct InfoCarbOnlyCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            infoIconRow(symbol: "checkmark.seal.fill", tint: Theme.purple, title: c.carbOnlyTitle)
            Text(c.carbOnlyBody)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .infoCard()
    }
}

// MARK: - Slow Digestion
struct InfoSlowDigCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            infoIconRow(symbol: "leaf.fill", tint: Theme.green, title: c.slowDigTitle)
            Text(c.slowDigBody)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .infoCard()
    }
}

// MARK: - Source
struct InfoSourceCard: View {
    let c: InfoStrings.MemoContent
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(c.sourceTitle)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
            Text(c.sourceBody)
                .font(.system(size: 13))
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Theme.appBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

// MARK: - Shared helpers

@ViewBuilder
private func infoIconRow(symbol: String, tint: Color, title: String) -> some View {
    HStack(spacing: 10) {
        RoundedRectangle(cornerRadius: 8)
            .fill(tint.opacity(0.12))
            .frame(width: 36, height: 36)
            .overlay(Image(systemName: symbol).font(.system(size: 16)).foregroundStyle(tint))
        Text(title)
            .font(.system(size: 18, weight: .semibold))
            .foregroundStyle(Theme.textPrimary)
    }
}

private extension View {
    func infoCard() -> some View {
        self
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
            .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

#Preview {
    InfoView()
}
