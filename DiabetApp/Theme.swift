import SwiftUI
import UIKit

/// Centralized design tokens derived from the Figma design.
/// All colors are adaptive: light and dark variants.
enum Theme {
    private static func dynamic(_ light: UIColor, _ dark: UIColor) -> Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark ? dark : light
        })
    }

    // Backgrounds
    static let appBackground = dynamic(
        UIColor(red: 0.98, green: 0.976, blue: 0.996, alpha: 1),
        UIColor(red: 0.06, green: 0.06, blue: 0.09, alpha: 1)
    )
    static let card = dynamic(
        .white,
        UIColor(red: 0.12, green: 0.12, blue: 0.15, alpha: 1)
    )
    static let pillInactive = dynamic(
        UIColor(red: 0.914, green: 0.906, blue: 0.929, alpha: 1),
        UIColor(red: 0.2, green: 0.2, blue: 0.24, alpha: 1)
    )
    static let searchBackground = dynamic(
        UIColor(red: 0.933, green: 0.929, blue: 0.953, alpha: 1),
        UIColor(red: 0.18, green: 0.18, blue: 0.22, alpha: 1)
    )
    static let iconChip = dynamic(
        UIColor(red: 0.914, green: 0.906, blue: 0.929, alpha: 1),
        UIColor(red: 0.24, green: 0.24, blue: 0.29, alpha: 1)
    )

    // Text
    static let textPrimary = dynamic(
        UIColor(red: 0.102, green: 0.106, blue: 0.122, alpha: 1),
        UIColor(red: 0.95, green: 0.95, blue: 0.97, alpha: 1)
    )
    static let textSecondary = dynamic(
        UIColor(red: 0.443, green: 0.467, blue: 0.525, alpha: 1),
        UIColor(red: 0.62, green: 0.64, blue: 0.7, alpha: 1)
    )
    static let textBody = dynamic(
        UIColor(red: 0.255, green: 0.278, blue: 0.333, alpha: 1),
        UIColor(red: 0.78, green: 0.8, blue: 0.85, alpha: 1)
    )

    // Accents
    static let blue = dynamic(
        UIColor(red: 0, green: 0.345, blue: 0.737, alpha: 1),
        UIColor(red: 0.35, green: 0.6, blue: 1, alpha: 1)
    )
    static let brightBlue = dynamic(
        UIColor(red: 0, green: 0.439, blue: 0.922, alpha: 1),
        UIColor(red: 0.3, green: 0.58, blue: 1, alpha: 1)
    )
    static let green = dynamic(
        UIColor(red: 0, green: 0.42, blue: 0.153, alpha: 1),
        UIColor(red: 0.35, green: 0.8, blue: 0.45, alpha: 1)
    )
    static let greenBadge = dynamic(
        UIColor(red: 0, green: 0.529, blue: 0.2, alpha: 1),
        UIColor(red: 0.1, green: 0.6, blue: 0.3, alpha: 1)
    )
    static let purple = dynamic(
        UIColor(red: 0.298, green: 0.29, blue: 0.792, alpha: 1),
        UIColor(red: 0.6, green: 0.6, blue: 1, alpha: 1)
    )
    static let indigo = dynamic(
        UIColor(red: 0.4, green: 0.392, blue: 0.894, alpha: 1),
        UIColor(red: 0.55, green: 0.55, blue: 0.98, alpha: 1)
    )
    static let red = dynamic(
        UIColor(red: 0.729, green: 0.102, blue: 0.102, alpha: 1),
        UIColor(red: 1, green: 0.45, blue: 0.45, alpha: 1)
    )
    static let orange = dynamic(
        UIColor(red: 0.85, green: 0.45, blue: 0.0, alpha: 1),
        UIColor(red: 1.0, green: 0.65, blue: 0.2, alpha: 1)
    )

    // Strokes
    static let border = dynamic(
        UIColor(red: 0.757, green: 0.776, blue: 0.843, alpha: 1),
        UIColor(red: 0.28, green: 0.29, blue: 0.35, alpha: 1)
    )

    // Radii
    static let cardRadius: CGFloat = 16
    static let smallRadius: CGFloat = 12
}
