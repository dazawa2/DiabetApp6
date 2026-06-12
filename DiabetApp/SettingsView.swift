import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        generalCard
                        contactCard
                        bottomArea
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle(lang.t("tabSettings"))
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: – General card (dark mode + language + about)

    private var generalCard: some View {
        VStack(spacing: 0) {
            darkModeRow
            Divider().overlay(Theme.border)
            languageRow
            Divider().overlay(Theme.border)
            aboutAppRow
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    private var darkModeRow: some View {
        HStack(spacing: 16) {
            iconChip(symbol: isDarkMode ? "moon.fill" : "sun.max.fill", tint: Theme.purple)
            Text(lang.t("darkMode"))
                .font(.system(size: 17))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            Toggle("", isOn: $isDarkMode.animation(.easeInOut(duration: 0.25)))
                .labelsHidden()
                .tint(Theme.brightBlue)
        }
        .padding(16)
    }

    private var languageRow: some View {
        NavigationLink { LanguagesView() } label: {
            HStack(spacing: 16) {
                FlagImage(countryCode: AppLanguages.countryCode(for: lang.code), size: 22)
                    .frame(width: 32, height: 32)
                Text(lang.t("language"))
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Text(AppLanguages.nativeName(for: lang.code))
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(16)
        }
        .buttonStyle(.plain)
    }

    private var aboutAppRow: some View {
        NavigationLink { AboutAppView() } label: {
            HStack(spacing: 16) {
                iconChip(symbol: "info.circle.fill", tint: Theme.brightBlue)
                Text(lang.t("aboutApp"))
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(16)
        }
        .buttonStyle(.plain)
    }

    // MARK: – Contact card

    private var contactCard: some View {
        VStack(spacing: 0) {
            contactEmailRow
            Divider().overlay(Theme.border)
            contactTelegramRow
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    private var contactEmailRow: some View {
        Button {
            if let url = URL(string: "mailto:support@diabetapp.com") {
                UIApplication.shared.open(url)
            }
        } label: {
            HStack(spacing: 16) {
                iconChip(symbol: "envelope.fill", tint: Theme.greenBadge)
                Text(lang.t("contactEmail"))
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Text("support@diabetapp.com")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(16)
        }
        .buttonStyle(.plain)
    }

    private var contactTelegramRow: some View {
        Button {
            if let url = URL(string: "https://t.me/diabetapp") {
                UIApplication.shared.open(url)
            }
        } label: {
            HStack(spacing: 16) {
                iconChip(symbol: "paperplane.fill", tint: Color(red: 0.16, green: 0.55, blue: 0.84))
                Text(lang.t("contactTelegram"))
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Text("@diabetapp")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.textSecondary)
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(16)
        }
        .buttonStyle(.plain)
    }

    // MARK: – Bottom area

    private var bottomArea: some View {
        VStack(spacing: 12) {
            Text("\(lang.t("version")) 2.4.1 (Build 108)")
                .font(.system(size: 14))
                .foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity)
        }
    }

    // MARK: – Helpers

    private func iconChip(symbol: String, tint: Color) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(tint)
            .frame(width: 32, height: 32)
            .overlay(
                Image(systemName: symbol)
                    .font(.system(size: 15))
                    .foregroundStyle(.white)
            )
    }
}

struct SettingsRow: View {
    let symbol: String
    let tint: Color
    var iconColor: Color = .white
    let title: String
    var trailing: String? = nil

    var body: some View {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 8)
                .fill(tint)
                .frame(width: 32, height: 32)
                .overlay(Image(systemName: symbol).font(.system(size: 15)).foregroundStyle(iconColor))
            Text(title)
                .font(.system(size: 17))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            if let trailing {
                Text(trailing)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
        }
        .padding(16)
    }
}

#Preview {
    SettingsView()
}
