import SwiftUI

/// Glycemic index severity used to color-code products.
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
}

/// A product category for filtering.
enum Category: String, CaseIterable, Identifiable {
    case all = "Все"
    case vegetables = "Овощи"
    case proteins = "Белки"
    case grains = "Злаки"
    case fruits = "Фрукты"

    var id: String { rawValue }
}

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let gi: Int
    let level: GILevel
    let symbol: String
    let symbolColor: Color
    let category: Category

    var giText: String { "ГИ: \(gi) (\(level.rawValue))" }
}

extension Product {
    static let sample: [Product] = [
        Product(name: "Брокколи", gi: 15, level: .low, symbol: "leaf.fill", symbolColor: Theme.green, category: .vegetables),
        Product(name: "Шпинат", gi: 15, level: .low, symbol: "leaf.fill", symbolColor: Theme.green, category: .vegetables),
        Product(name: "Огурец", gi: 15, level: .low, symbol: "leaf.fill", symbolColor: Theme.green, category: .vegetables),
        Product(name: "Зеленое яблоко", gi: 35, level: .low, symbol: "applelogo", symbolColor: Theme.purple, category: .fruits),
        Product(name: "Вишня", gi: 22, level: .low, symbol: "circle.fill", symbolColor: Theme.purple, category: .fruits),
        Product(name: "Филе лосося", gi: 0, level: .none, symbol: "fish.fill", symbolColor: Theme.blue, category: .proteins),
        Product(name: "Куриная грудка", gi: 0, level: .none, symbol: "bird.fill", symbolColor: Theme.blue, category: .proteins),
        Product(name: "Овсянка", gi: 55, level: .medium, symbol: "circle.grid.2x2.fill", symbolColor: Color(red: 0.6, green: 0.45, blue: 0.1), category: .grains),
        Product(name: "Гречка", gi: 50, level: .medium, symbol: "circle.grid.2x2.fill", symbolColor: Color(red: 0.6, green: 0.45, blue: 0.1), category: .grains)
    ]
}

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
        FavoriteItem(name: "Свежая Кейл", badge: "LOW GI",
                     badgeBackground: Theme.greenBadge, badgeForeground: Color(red: 0.969, green: 1, blue: 0.949),
                     detail: "50 kcal • 4g Carb", imageName: "FigmaImages/6d205c8ea66d7b4d88cdea1833029f18002458c6"),
        FavoriteItem(name: "Авокадо Хасс", badge: "HEALTHY FAT",
                     badgeBackground: Theme.greenBadge, badgeForeground: Color(red: 0.969, green: 1, blue: 0.949),
                     detail: "160 kcal • 9g Carb", imageName: "FigmaImages/449dca7c08b2b2f3da788b3f080f6e2cf9be497c"),
        FavoriteItem(name: "Греческий йогурт 2%", badge: "HIGH PROTEIN",
                     badgeBackground: Color(red: 0.847, green: 0.886, blue: 1), badgeForeground: Color(red: 0, green: 0.267, blue: 0.576),
                     detail: "120 kcal • 6g Carb", imageName: "FigmaImages/4007b0a019e8a1084c44b2b59337acfd89b69273")
    ]
}
