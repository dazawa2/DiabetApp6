import SwiftUI

/// Centralized design tokens derived from the Figma design.
enum Theme {
    // Backgrounds
    static let appBackground = Color(red: 0.98, green: 0.976, blue: 0.996)
    static let card = Color.white
    static let pillInactive = Color(red: 0.914, green: 0.906, blue: 0.929)
    static let searchBackground = Color(red: 0.933, green: 0.929, blue: 0.953)
    static let iconChip = Color(red: 0.914, green: 0.906, blue: 0.929)

    // Text
    static let textPrimary = Color(red: 0.102, green: 0.106, blue: 0.122)
    static let textSecondary = Color(red: 0.443, green: 0.467, blue: 0.525)
    static let textBody = Color(red: 0.255, green: 0.278, blue: 0.333)

    // Accents
    static let blue = Color(red: 0, green: 0.345, blue: 0.737)
    static let brightBlue = Color(red: 0, green: 0.439, blue: 0.922)
    static let green = Color(red: 0, green: 0.42, blue: 0.153)
    static let greenBadge = Color(red: 0, green: 0.529, blue: 0.2)
    static let purple = Color(red: 0.298, green: 0.29, blue: 0.792)
    static let indigo = Color(red: 0.4, green: 0.392, blue: 0.894)
    static let red = Color(red: 0.729, green: 0.102, blue: 0.102)

    // Strokes
    static let border = Color(red: 0.757, green: 0.776, blue: 0.843)

    // Radii
    static let cardRadius: CGFloat = 16
    static let smallRadius: CGFloat = 12
}
