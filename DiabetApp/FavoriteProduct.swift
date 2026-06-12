import SwiftData
import SwiftUI

/// Persisted favorite product using SwiftData.
@Model
final class FavoriteProduct {
    var id: UUID
    var name: String          // Russian (base) name
    var gi: Int
    var giLevel: String       // "low" | "medium" | "high" | "none"
    var symbol: String
    var symbolColorName: String
    var categoryRaw: String
    var nameI18n: Data        // JSON-encoded [String:String]
    var addedAt: Date

    init(from product: Product) {
        self.id = product.id
        self.name = product.name
        self.gi = product.gi
        self.giLevel = product.level.dbString
        self.symbol = product.symbol
        self.symbolColorName = product.symbolColor.dbName
        self.categoryRaw = product.category.rawValue
        self.nameI18n = (try? JSONEncoder().encode(product.nameI18n)) ?? Data()
        self.addedAt = Date()
    }

    /// Returns the best available name for the given language code.
    func localizedName(_ code: String) -> String {
        guard code != "ru",
              let dict = try? JSONDecoder().decode([String: String].self, from: nameI18n),
              let loc = dict[code] else { return name }
        return loc
    }

    var level: GILevel { GILevel(rawDB: giLevel) }
}

// MARK: - GILevel helpers
extension GILevel {
    var dbString: String {
        switch self {
        case .low:    return "low"
        case .medium: return "medium"
        case .high:   return "high"
        case .none:   return "none"
        }
    }
}

// MARK: - Color helpers for persistence
extension Color {
    var dbName: String {
        // Simple reverse mapping for known theme colours
        if self == Theme.green  { return "green"  }
        if self == Theme.blue   { return "blue"   }
        if self == Theme.purple { return "purple" }
        if self == Theme.red    { return "red"    }
        return "blue"
    }
}
