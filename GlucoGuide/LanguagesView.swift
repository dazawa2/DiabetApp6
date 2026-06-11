import SwiftUI

struct AppLanguage: Identifiable {
    let id: String
    let name: String
    let nativeName: String
    let flag: String
}

enum AppLanguages {
    static let all: [AppLanguage] = [
        AppLanguage(id: "ru", name: "Русский", nativeName: "Русский", flag: "🇷🇺"),
        AppLanguage(id: "en", name: "Английский", nativeName: "English", flag: "🇬🇧"),
        AppLanguage(id: "es", name: "Испанский", nativeName: "Español", flag: "🇪🇸"),
        AppLanguage(id: "de", name: "Немецкий", nativeName: "Deutsch", flag: "🇩🇪"),
        AppLanguage(id: "fr", name: "Французский", nativeName: "Français", flag: "🇫🇷"),
        AppLanguage(id: "it", name: "Итальянский", nativeName: "Italiano", flag: "🇮🇹"),
        AppLanguage(id: "pt", name: "Португальский", nativeName: "Português", flag: "🇵🇹"),
        AppLanguage(id: "zh", name: "Китайский", nativeName: "中文", flag: "🇨🇳"),
        AppLanguage(id: "ja", name: "Японский", nativeName: "日本語", flag: "🇯🇵"),
        AppLanguage(id: "ko", name: "Корейский", nativeName: "한국어", flag: "🇰🇷"),
        AppLanguage(id: "ar", name: "Арабский", nativeName: "العربية", flag: "🇸🇦"),
        AppLanguage(id: "tr", name: "Турецкий", nativeName: "Türkçe", flag: "🇹🇷"),
        AppLanguage(id: "pl", name: "Польский", nativeName: "Polski", flag: "🇵🇱"),
        AppLanguage(id: "uk", name: "Украинский", nativeName: "Українська", flag: "🇺🇦"),
        AppLanguage(id: "nl", name: "Нидерландский", nativeName: "Nederlands", flag: "🇳🇱"),
        AppLanguage(id: "sv", name: "Шведский", nativeName: "Svenska", flag: "🇸🇪"),
        AppLanguage(id: "hi", name: "Хинди", nativeName: "हिन्दी", flag: "🇮🇳"),
        AppLanguage(id: "el", name: "Греческий", nativeName: "Ελληνικά", flag: "🇬🇷"),
        AppLanguage(id: "cs", name: "Чешский", nativeName: "Čeština", flag: "🇨🇿")
    ]

    static func name(for id: String) -> String {
        all.first(where: { $0.id == id })?.name ?? "Русский"
    }

    static func nativeName(for id: String) -> String {
        all.first(where: { $0.id == id })?.nativeName ?? "Русский"
    }

    static func flag(for id: String) -> String {
        all.first(where: { $0.id == id })?.flag ?? "🏳️"
    }
}

struct LanguagesView: View {
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        ZStack {
            Theme.appBackground.ignoresSafeArea()
            ScrollView {
                languageList
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
            }
        }
        .navigationTitle(lang.t("language"))
        .navigationBarTitleDisplayMode(.large)
    }

    private var languageList: some View {
        VStack(spacing: 0) {
            ForEach(Array(AppLanguages.all.enumerated()), id: \.element.id) { index, language in
                languageRow(language)
                if index < AppLanguages.all.count - 1 {
                    Divider().overlay(Theme.border)
                }
            }
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    private func languageRow(_ language: AppLanguage) -> some View {
        let isSelected = lang.code == language.id
        return Button {
            withAnimation(.easeInOut(duration: 0.15)) { lang.code = language.id }
        } label: {
            HStack(spacing: 14) {
                // Flag chip — replaces any question-mark placeholder
                ZStack {
                    Circle()
                        .fill(isSelected ? Theme.blue.opacity(0.12) : Theme.iconChip)
                        .frame(width: 44, height: 44)
                    Text(language.flag)
                        .font(.system(size: 26))
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(language.name)
                        .font(.system(size: 17))
                        .foregroundStyle(Theme.textPrimary)
                    Text(language.nativeName)
                        .font(.system(size: 14))
                        .foregroundStyle(Theme.textSecondary)
                }
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(Theme.blue)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack { LanguagesView() }
}
