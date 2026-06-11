import SwiftUI

struct AppLanguage: Identifiable {
    let id: String        // ISO 639-1 language code
    let countryCode: String // ISO 3166-1 alpha-2 for flag CDN
    let name: String
    let nativeName: String
}

enum AppLanguages {
    static let all: [AppLanguage] = [
        AppLanguage(id: "ru", countryCode: "ru", name: "Русский",       nativeName: "Русский"),
        AppLanguage(id: "en", countryCode: "gb", name: "Английский",    nativeName: "English"),
        AppLanguage(id: "es", countryCode: "es", name: "Испанский",     nativeName: "Español"),
        AppLanguage(id: "de", countryCode: "de", name: "Немецкий",      nativeName: "Deutsch"),
        AppLanguage(id: "fr", countryCode: "fr", name: "Французский",   nativeName: "Français"),
        AppLanguage(id: "it", countryCode: "it", name: "Итальянский",   nativeName: "Italiano"),
        AppLanguage(id: "pt", countryCode: "pt", name: "Португальский", nativeName: "Português"),
        AppLanguage(id: "zh", countryCode: "cn", name: "Китайский",     nativeName: "中文"),
        AppLanguage(id: "ja", countryCode: "jp", name: "Японский",      nativeName: "日本語"),
        AppLanguage(id: "ko", countryCode: "kr", name: "Корейский",     nativeName: "한국어"),
        AppLanguage(id: "ar", countryCode: "sa", name: "Арабский",      nativeName: "العربية"),
        AppLanguage(id: "tr", countryCode: "tr", name: "Турецкий",      nativeName: "Türkçe"),
        AppLanguage(id: "pl", countryCode: "pl", name: "Польский",      nativeName: "Polski"),
        AppLanguage(id: "uk", countryCode: "ua", name: "Украинский",    nativeName: "Українська"),
        AppLanguage(id: "nl", countryCode: "nl", name: "Нидерландский", nativeName: "Nederlands"),
        AppLanguage(id: "sv", countryCode: "se", name: "Шведский",      nativeName: "Svenska"),
        AppLanguage(id: "hi", countryCode: "in", name: "Хинди",         nativeName: "हिन्दी"),
        AppLanguage(id: "el", countryCode: "gr", name: "Греческий",     nativeName: "Ελληνικά"),
        AppLanguage(id: "cs", countryCode: "cz", name: "Чешский",       nativeName: "Čeština")
    ]

    static func name(for id: String) -> String {
        all.first(where: { $0.id == id })?.name ?? "Русский"
    }

    static func nativeName(for id: String) -> String {
        all.first(where: { $0.id == id })?.nativeName ?? "Русский"
    }

    static func countryCode(for id: String) -> String {
        all.first(where: { $0.id == id })?.countryCode ?? "ru"
    }

    /// flagcdn.com PNG URL for 2x resolution flag image
    static func flagURL(countryCode: String) -> URL? {
        URL(string: "https://flagcdn.com/64x48/\(countryCode).png")
    }
}

// MARK: - Flag image view (CDN + emoji fallback)

struct FlagImage: View {
    let countryCode: String
    let size: CGFloat

    private var flagURL: URL? { AppLanguages.flagURL(countryCode: countryCode) }

    var body: some View {
        ZStack {
            if let url = flagURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .clipShape(RoundedRectangle(cornerRadius: size * 0.15))
                    case .failure, .empty:
                        emojiFallback
                    @unknown default:
                        emojiFallback
                    }
                }
            } else {
                emojiFallback
            }
        }
        .frame(width: size * 1.33, height: size)
        .shadow(color: .black.opacity(0.12), radius: 2, x: 0, y: 1)
    }

    private var emojiFallback: some View {
        Text(emojiFlag(countryCode))
            .font(.system(size: size * 0.7))
    }

    private func emojiFlag(_ code: String) -> String {
        code.uppercased().unicodeScalars.reduce("") { result, scalar in
            guard let base = Unicode.Scalar(0x1F1E6 + (scalar.value - 65)) else { return result }
            return result + String(base)
        }
    }
}

// MARK: - Languages View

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
                    Divider().overlay(Theme.border).padding(.leading, 74)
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
                // Real PNG flag from CDN inside a rounded chip
                ZStack {
                    Circle()
                        .fill(isSelected ? Theme.blue.opacity(0.1) : Theme.iconChip)
                        .frame(width: 46, height: 46)
                    FlagImage(countryCode: language.countryCode, size: 26)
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
