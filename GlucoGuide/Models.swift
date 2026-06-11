import SwiftUI

// MARK: - GI Level

enum GILevel: String {
    case low = "Низкий"
    case medium = "Средний"
    case high = "Высокий"
    case none = "Отсутствует"

    var dotColor: Color {
        switch self {
        case .low, .none: return Theme.green
        case .medium: return Color(red: 0.85, green: 0.6, blue: 0)
        case .high: return Theme.red
        }
    }

    var badgeColor: Color {
        switch self {
        case .low: return Theme.green
        case .none: return Theme.green
        case .medium: return Color(red: 0.85, green: 0.6, blue: 0)
        case .high: return Theme.red
        }
    }

    var badgeBackground: Color {
        switch self {
        case .low, .none: return Theme.green.opacity(0.12)
        case .medium: return Color(red: 0.85, green: 0.6, blue: 0).opacity(0.12)
        case .high: return Theme.red.opacity(0.12)
        }
    }
}

// MARK: - Category

enum Category: String, CaseIterable, Identifiable {
    case all = "Все"
    case vegetables = "Овощи"
    case fruits = "Фрукты"
    case proteins = "Белки"
    case grains = "Злаки"
    case dairy = "Молочные"
    case nuts = "Орехи"
    case beverages = "Напитки"

    var id: String { rawValue }

    // Maps from DB string to enum
    static func from(dbValue: String) -> Category {
        switch dbValue {
        case "vegetables": return .vegetables
        case "fruits": return .fruits
        case "proteins": return .proteins
        case "grains": return .grains
        case "dairy": return .dairy
        case "nuts": return .nuts
        case "beverages": return .beverages
        default: return .vegetables
        }
    }
}

// MARK: - Nutrition

struct Nutrition {
    let calories: Int        // kcal per 100g
    let carbs: Double        // g
    let protein: Double      // g
    let fat: Double          // g
    let fiber: Double        // g
    let sugar: Double        // g
    let serving: String      // e.g. "100 г"
}

// MARK: - Product

struct Product: Identifiable {
    let id: UUID
    let name: String
    let gi: Int
    let level: GILevel
    let symbol: String
    let symbolColor: Color
    let category: Category
    let nutrition: Nutrition
    let description: String
    let tips: [String]
    /// Localised name keyed by ISO language code, e.g. ["en":"Broccoli","de":"Brokkoli"]
    let nameI18n: [String: String]
    /// Localised description keyed by ISO language code
    let descI18n: [String: String]

    var giText: String { "ГИ: \(gi) (\(level.rawValue))" }

    /// Returns the product name in the currently selected language, falls back to Russian.
    func localizedName(_ langCode: String) -> String {
        if langCode == "ru" { return name }
        return nameI18n[langCode] ?? name
    }

    /// Returns the product description in the currently selected language, falls back to Russian.
    func localizedDesc(_ langCode: String) -> String {
        if langCode == "ru" { return description }
        return descI18n[langCode] ?? description
    }

    // Convenience init for local sample data
    init(name: String, gi: Int, level: GILevel, symbol: String, symbolColor: Color,
         category: Category, nutrition: Nutrition, description: String, tips: [String],
         nameI18n: [String: String] = [:], descI18n: [String: String] = [:]) {
        self.id = UUID()
        self.name = name; self.gi = gi; self.level = level
        self.symbol = symbol; self.symbolColor = symbolColor
        self.category = category; self.nutrition = nutrition
        self.description = description; self.tips = tips
        self.nameI18n = nameI18n; self.descI18n = descI18n
    }

    // Init from Supabase row
    init(from row: ProductDTO) {
        self.id = row.id
        self.name = row.name
        self.gi = row.gi
        self.level = GILevel(rawDB: row.gi_level)
        self.symbol = row.symbol
        self.symbolColor = Color.fromDBString(row.symbol_color)
        self.category = Category.from(dbValue: row.category)
        self.nutrition = Nutrition(
            calories: row.calories, carbs: row.carbs,
            protein: row.protein, fat: row.fat,
            fiber: row.fiber, sugar: row.sugar,
            serving: row.serving
        )
        self.description = row.description
        var t: [String] = [row.tip1, row.tip2]
        if let t3 = row.tip3 { t.append(t3) }
        self.tips = t
        self.nameI18n = row.name_i18n ?? [:]
        self.descI18n = row.desc_i18n ?? [:]
    }
}

// MARK: - Supabase DTO

struct ProductDTO: Decodable, Identifiable {
    let id: UUID
    let name: String
    let gi: Int
    let gi_level: String
    let symbol: String
    let symbol_color: String
    let category: String
    let calories: Int
    let carbs: Double
    let protein: Double
    let fat: Double
    let fiber: Double
    let sugar: Double
    let serving: String
    let description: String
    let tip1: String
    let tip2: String
    let tip3: String?
    let name_i18n: [String: String]?
    let desc_i18n: [String: String]?
}

// MARK: - Color from DB string

extension Color {
    static func fromDBString(_ value: String) -> Color {
        switch value {
        case "green":  return Theme.green
        case "blue":   return Theme.blue
        case "purple": return Theme.purple
        case "red":    return Theme.red
        case "yellow": return Color(red: 0.9, green: 0.75, blue: 0.1)
        case "orange": return Color(red: 0.9, green: 0.55, blue: 0.1)
        case "brown":  return Color(red: 0.6, green: 0.45, blue: 0.1)
        default:       return Theme.blue
        }
    }
}

// MARK: - GILevel DB init

extension GILevel {
    init(rawDB: String) {
        switch rawDB {
        case "low":    self = .low
        case "medium": self = .medium
        case "high":   self = .high
        default:       self = .none
        }
    }
}

// MARK: - Sample Data

extension Product {
    static let sample: [Product] = [
        Product(
            name: "Брокколи",
            gi: 15, level: .low,
            symbol: "leaf.fill", symbolColor: Theme.green,
            category: .vegetables,
            nutrition: Nutrition(calories: 34, carbs: 6.6, protein: 2.8, fat: 0.4, fiber: 2.6, sugar: 1.7, serving: "100 г"),
            description: "Брокколи — один из самых полезных овощей для людей с диабетом 2 типа. Богат антиоксидантами, витаминами C и K, а также хромом, который помогает регулировать уровень глюкозы.",
            tips: ["Употребляйте в варёном или паровом виде", "Хорошо сочетается с белковыми блюдами", "До 300 г в день без ограничений"]
        ),
        Product(
            name: "Шпинат",
            gi: 15, level: .low,
            symbol: "leaf.fill", symbolColor: Theme.green,
            category: .vegetables,
            nutrition: Nutrition(calories: 23, carbs: 3.6, protein: 2.9, fat: 0.4, fiber: 2.2, sugar: 0.4, serving: "100 г"),
            description: "Шпинат — листовой овощ с минимальным содержанием углеводов. Содержит магний, который улучшает чувствительность к инсулину, и лютеин для здоровья глаз.",
            tips: ["Добавляйте в салаты и смузи", "Лёгкое обжаривание сохраняет питательные вещества", "Отличный источник железа"]
        ),
        Product(
            name: "Огурец",
            gi: 15, level: .low,
            symbol: "leaf.fill", symbolColor: Theme.green,
            category: .vegetables,
            nutrition: Nutrition(calories: 16, carbs: 3.6, protein: 0.7, fat: 0.1, fiber: 0.5, sugar: 1.7, serving: "100 г"),
            description: "Огурец — низкокалорийный овощ с высоким содержанием воды (95%). Практически не влияет на уровень сахара, идеален как перекус.",
            tips: ["Ешьте со шкуркой — в ней больше клетчатки", "Хорошо утоляет жажду и голод", "Подходит для перекусов в любое время"]
        ),
        Product(
            name: "Зеленое яблоко",
            gi: 35, level: .low,
            symbol: "applelogo", symbolColor: Theme.purple,
            category: .fruits,
            nutrition: Nutrition(calories: 52, carbs: 13.8, protein: 0.3, fat: 0.2, fiber: 2.4, sugar: 10.4, serving: "100 г"),
            description: "Зелёные яблоки содержат меньше сахара, чем красные, и больше клетчатки. Пектин в кожуре замедляет всасывание глюкозы и улучшает микрофлору кишечника.",
            tips: ["Ешьте с кожурой", "Не более 1 яблока в день", "Лучше употреблять после основного приёма пищи"]
        ),
        Product(
            name: "Вишня",
            gi: 22, level: .low,
            symbol: "circle.fill", symbolColor: Theme.purple,
            category: .fruits,
            nutrition: Nutrition(calories: 50, carbs: 12.2, protein: 1.0, fat: 0.3, fiber: 1.6, sugar: 8.5, serving: "100 г"),
            description: "Вишня имеет один из самых низких ГИ среди фруктов. Антоцианы в её составе обладают противовоспалительным действием и могут снижать уровень глюкозы в крови.",
            tips: ["Оптимальная порция — 100–120 г", "Свежая вишня предпочтительнее консервированной", "Избегайте вишнёвого варенья и сока"]
        ),
        Product(
            name: "Филе лосося",
            gi: 0, level: .none,
            symbol: "fish.fill", symbolColor: Theme.blue,
            category: .proteins,
            nutrition: Nutrition(calories: 208, carbs: 0.0, protein: 20.4, fat: 13.4, fiber: 0.0, sugar: 0.0, serving: "100 г"),
            description: "Лосось богат омега-3 жирными кислотами, которые снижают воспаление, улучшают чувствительность к инсулину и снижают риск сердечно-сосудистых заболеваний у диабетиков.",
            tips: ["2–3 порции в неделю", "Готовьте на гриле или запекайте без панировки", "Избегайте жарки во фритюре"]
        ),
        Product(
            name: "Куриная грудка",
            gi: 0, level: .none,
            symbol: "bird.fill", symbolColor: Theme.blue,
            category: .proteins,
            nutrition: Nutrition(calories: 165, carbs: 0.0, protein: 31.0, fat: 3.6, fiber: 0.0, sugar: 0.0, serving: "100 г"),
            description: "Куриная грудка — постный источник белка без углеводов. Высокое содержание белка помогает поддерживать мышечную массу и обеспечивает длительное чувство сытости.",
            tips: ["Готовьте без кожи", "Тушите, варите или запекайте", "Хорошо сочетается с овощами на гриле"]
        ),
        Product(
            name: "Овсянка",
            gi: 55, level: .medium,
            symbol: "circle.grid.2x2.fill", symbolColor: Color(red: 0.6, green: 0.45, blue: 0.1),
            category: .grains,
            nutrition: Nutrition(calories: 389, carbs: 66.3, protein: 16.9, fat: 6.9, fiber: 10.6, sugar: 0.0, serving: "100 г (сухая)"),
            description: "Цельнозерновая овсянка содержит бета-глюкан — растворимую клетчатку, которая замедляет усвоение углеводов и помогает контролировать постпрандиальный сахар.",
            tips: ["Выбирайте цельнозерновую, не быстрорастворимую", "Порция — не более 40 г (сухой) в день", "Не добавляйте сахар, используйте ягоды"]
        ),
        Product(
            name: "Гречка",
            gi: 50, level: .medium,
            symbol: "circle.grid.2x2.fill", symbolColor: Color(red: 0.6, green: 0.45, blue: 0.1),
            category: .grains,
            nutrition: Nutrition(calories: 343, carbs: 71.5, protein: 13.3, fat: 3.4, fiber: 10.0, sugar: 0.0, serving: "100 г (сухая)"),
            description: "Гречка — псевдозлак с хироинозитолом, снижающим инсулинорезистентность. Без глютена, с высоким содержанием магния и рутина для укрепления сосудов.",
            tips: ["Готовьте на воде без масла", "Порция — не более 150 г в готовом виде", "Сочетайте с белком и овощами"]
        )
    ]
}

// MARK: - Favorites

struct FavoriteItem: Identifiable {
    let id = UUID()
    let name: String
    let badge: String
    let badgeBackground: Color
    let badgeForeground: Color
    let detail: String
    let imageName: String
}

extension FavoriteItem {
    static let sample: [FavoriteItem] = [
        FavoriteItem(
            name: "Свежая Кейл", badge: "LOW GI",
            badgeBackground: Theme.greenBadge,
            badgeForeground: Color(red: 0.969, green: 1, blue: 0.949),
            detail: "50 kcal • 4g Carb",
            imageName: "FigmaImages/6d205c8ea66d7b4d88cdea1833029f18002458c6"
        ),
        FavoriteItem(
            name: "Авокадо Хасс", badge: "HEALTHY FAT",
            badgeBackground: Theme.greenBadge,
            badgeForeground: Color(red: 0.969, green: 1, blue: 0.949),
            detail: "160 kcal • 9g Carb",
            imageName: "FigmaImages/449dca7c08b2b2f3da788b3f080f6e2cf9be497c"
        ),
        FavoriteItem(
            name: "Греческий йогурт 2%", badge: "HIGH PROTEIN",
            badgeBackground: Color(red: 0.847, green: 0.886, blue: 1),
            badgeForeground: Color(red: 0, green: 0.267, blue: 0.576),
            detail: "120 kcal • 6g Carb",
            imageName: "FigmaImages/4007b0a019e8a1084c44b2b59337acfd89b69273"
        )
    ]
}
