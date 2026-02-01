import SwiftUI

// MARK: - Colors
extension Color {
    // Primary Colors
    static let accentPrimary = Color(hex: "#3D8A5A")
    static let accentLight = Color(hex: "#C8F0D8")
    static let accentWarm = Color(hex: "#D89575")
    static let accentOrange = Color(hex: "#F5A623")
    static let accentPink = Color(hex: "#E8B4B8")

    // Background Colors
    static let bgPrimary = Color(hex: "#F5F4F1")
    static let bgSurface = Color(hex: "#FFFFFF")
    static let bgElevated = Color(hex: "#FAFAF8")
    static let bgMuted = Color(hex: "#EDECEA")

    // Text Colors
    static let textPrimary = Color(hex: "#1A1918")
    static let textSecondary = Color(hex: "#6D6C6A")
    static let textTertiary = Color(hex: "#9C9B99")

    // Border Colors
    static let borderSubtle = Color(hex: "#E5E4E1")
    static let borderStrong = Color(hex: "#D1D0CD")

    // Status Colors
    static let statusPositive = Color(hex: "#4D9B6A")
    static let statusNegative = Color(hex: "#D08068")
    static let statusWarning = Color(hex: "#D4A64A")

    // Tab Colors
    static let tabInactive = Color(hex: "#A8A7A5")

    // Shadow
    static let shadowSubtle = Color(hex: "#1A1918").opacity(0.03)
}

// MARK: - Color Hex Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Corner Radius
struct CornerRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let full: CGFloat = 100
}

// MARK: - Spacing
struct Spacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
    static let xxxl: CGFloat = 32
}

// MARK: - Font
extension Font {
    static func pingFang(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        return .system(size: size, weight: weight)
    }
}

// MARK: - Card Style Modifier
struct CardStyle: ViewModifier {
    var cornerRadius: CGFloat = CornerRadius.lg
    var backgroundColor: Color = .bgSurface

    func body(content: Content) -> some View {
        content
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
    }
}

extension View {
    func cardStyle(cornerRadius: CGFloat = CornerRadius.lg, backgroundColor: Color = .bgSurface) -> some View {
        modifier(CardStyle(cornerRadius: cornerRadius, backgroundColor: backgroundColor))
    }
}
