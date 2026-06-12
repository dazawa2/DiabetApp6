import SwiftUI

struct AboutAppView: View {
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        ZStack {
            Theme.appBackground.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    heroSection
                    infoCard
                    featuresCard
                    disclaimerCard
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
        }
        .navigationTitle(lang.t("aboutApp"))
        .navigationBarTitleDisplayMode(.large)
    }

    // MARK: - Hero

    private var heroSection: some View {
        VStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 24)
                .fill(LinearGradient(
                    colors: [Theme.brightBlue, Theme.blue],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))
                .frame(width: 96, height: 96)
                .overlay(
                    Image(systemName: "cross.vial.fill")
                        .font(.system(size: 40))
                        .foregroundStyle(.white)
                )
                .shadow(color: Theme.brightBlue.opacity(0.4), radius: 16, x: 0, y: 8)
            Text("DiabetApp")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
            Text(lang.t("aboutSubtitle"))
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
        }
        .padding(.top, 8)
    }

    // MARK: - Info card

    private var infoCard: some View {
        VStack(spacing: 0) {
            AboutRow(icon: "number", tint: Theme.blue, title: lang.t("aboutVersion"), value: "2.4.1")
            Divider().overlay(Theme.border)
            AboutRow(icon: "hammer.fill", tint: Theme.purple, title: lang.t("aboutBuild"), value: "108")
            Divider().overlay(Theme.border)
            AboutRow(icon: "calendar", tint: Theme.green, title: lang.t("aboutReleased"), value: lang.t("aboutReleaseDate"))
            Divider().overlay(Theme.border)
            AboutRow(icon: "globe", tint: Theme.indigo, title: lang.t("aboutLanguages"), value: "19")
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    // MARK: - Features card

    private var featuresCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(lang.t("aboutFeatures"))
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 8)
            ForEach(featureItems, id: \.0) { icon, tint, key in
                HStack(spacing: 14) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(tint)
                        .frame(width: 32, height: 32)
                        .overlay(Image(systemName: icon).font(.system(size: 14)).foregroundStyle(.white))
                    Text(lang.t(key))
                        .font(.system(size: 16))
                        .foregroundStyle(Theme.textPrimary)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                if icon != featureItems.last?.0 {
                    Divider().padding(.leading, 62).overlay(Theme.border)
                }
            }
            Spacer(minLength: 12)
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    private let featureItems: [(String, Color, String)] = [
        ("magnifyingglass", Theme.blue, "aboutF1"),
        ("heart.fill", Theme.red, "aboutF2"),
        ("chart.bar.fill", Theme.green, "aboutF3"),
        ("globe", Theme.indigo, "aboutF4"),
        ("moon.fill", Theme.purple, "aboutF5")
    ]

    // MARK: - Disclaimer

    private var disclaimerCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(Theme.orange)
                .font(.system(size: 18))
                .padding(.top, 2)
            Text(lang.t("aboutDisclaimer"))
                .font(.system(size: 14))
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .background(Theme.orange.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.orange.opacity(0.2), lineWidth: 1))
    }
}

// MARK: - Row

struct AboutRow: View {
    let icon: String
    let tint: Color
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 8)
                .fill(tint)
                .frame(width: 32, height: 32)
                .overlay(Image(systemName: icon).font(.system(size: 14)).foregroundStyle(.white))
            Text(title)
                .font(.system(size: 16))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            Text(value)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

#Preview {
    NavigationStack { AboutAppView() }
}
