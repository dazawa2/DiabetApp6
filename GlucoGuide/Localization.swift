import SwiftUI

/// Runtime localization manager. Changing `code` instantly re-renders
/// all views that observe `Lang.shared`.
final class Lang: ObservableObject {
    @MainActor static let shared = Lang()

    @Published var code: String {
        didSet { UserDefaults.standard.set(code, forKey: "appLanguage") }
    }

    private init() {
        code = UserDefaults.standard.string(forKey: "appLanguage") ?? "ru"
    }

    func t(_ key: String) -> String {
        if let value = Translations.tables[code]?[key] { return value }
        return Translations.tables["ru"]?[key] ?? key
    }
}

extension Category {
    var locKey: String {
        switch self {
        case .all: return "catAll"
        case .vegetables: return "catVeg"
        case .fruits: return "catFruit"
        case .proteins: return "catProt"
        case .grains: return "catGrain"
        case .dairy: return "catDairy"
        case .nuts: return "catNuts"
        case .beverages: return "catBev"
        }
    }
}

extension GILevel {
    var locKey: String {
        switch self {
        case .low: return "giLow"
        case .medium: return "giMed"
        case .high: return "giHigh"
        case .none: return "giNone"
        }
    }
}
