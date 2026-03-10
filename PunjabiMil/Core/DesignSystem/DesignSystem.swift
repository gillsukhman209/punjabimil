//
//  DesignSystem.swift
//  PunjabiMil
//

import SwiftUI

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = ((int >> 24) & 0xFF, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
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

// MARK: - Colors

enum PMColors {
    // Brand
    static let primary = Color(hex: "E8600A")        // Saffron orange
    static let accent = Color(hex: "8B1A3A")          // Burgundy

    // Gradients
    static let primaryGradient = LinearGradient(
        colors: [Color(hex: "E8600A"), Color(hex: "F2870E")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    static let accentGradient = LinearGradient(
        colors: [Color(hex: "8B1A3A"), Color(hex: "B52555")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    static let warmGradient = LinearGradient(
        colors: [Color(hex: "E8600A"), Color(hex: "8B1A3A")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    static let backgroundGradient = LinearGradient(
        colors: [Color(hex: "FAF6F1"), Color(hex: "F5EDE3")],
        startPoint: .top,
        endPoint: .bottom
    )

    // Surfaces
    static let background = Color(hex: "FAF6F1")      // Warm off-white
    static let card = Color.white
    static let cardElevated = Color(hex: "FFFFFF")
    static let surface = Color(hex: "F7F2EC")

    // Chat
    static let sentBubble = Color(hex: "E8600A")
    static let receivedBubble = Color(hex: "F0F0F0")

    // Text
    static let textPrimary = Color(hex: "1A1A1A")
    static let textSecondary = Color(hex: "666666")
    static let textTertiary = Color(hex: "999999")
    static let textOnPrimary = Color.white

    // State
    static let success = Color(hex: "34C759")
    static let warning = Color(hex: "FF9500")
    static let error = Color(hex: "FF3B30")
    static let online = Color(hex: "34C759")

    // Swipe
    static let swipeLike = Color(hex: "34C759")
    static let swipeNope = Color(hex: "FF3B30")
    static let swipeSuperLike = Color(hex: "007AFF")
}

// MARK: - Layout

enum PMLayout {
    // Corner Radius
    static let cornerRadiusSmall: CGFloat = 8
    static let cornerRadius: CGFloat = 16
    static let cornerRadiusLarge: CGFloat = 24
    static let cornerRadiusPill: CGFloat = 100

    // Spacing
    static let spacingXS: CGFloat = 4
    static let spacingSM: CGFloat = 8
    static let spacingMD: CGFloat = 16
    static let spacingLG: CGFloat = 24
    static let spacingXL: CGFloat = 32
    static let spacingXXL: CGFloat = 48

    // Padding
    static let screenPadding: CGFloat = 20
    static let cardPadding: CGFloat = 16

    // Sizes
    static let buttonHeight: CGFloat = 56
    static let inputHeight: CGFloat = 52
    static let tabBarHeight: CGFloat = 84
    static let avatarSmall: CGFloat = 40
    static let avatarMedium: CGFloat = 56
    static let avatarLarge: CGFloat = 80
    static let iconSize: CGFloat = 24
}

// MARK: - Shadows

enum PMShadow {
    static let card = Shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 4)
    static let elevated = Shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 8)
    static let button = Shadow(color: Color(hex: "E8600A").opacity(0.3), radius: 12, x: 0, y: 6)
    static let subtle = Shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
}

struct Shadow {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

// MARK: - Typography

enum PMFont {
    static func largeTitle() -> Font {
        .system(size: 34, weight: .bold, design: .rounded)
    }
    static func title() -> Font {
        .system(size: 28, weight: .bold, design: .rounded)
    }
    static func title2() -> Font {
        .system(size: 22, weight: .semibold, design: .rounded)
    }
    static func title3() -> Font {
        .system(size: 20, weight: .semibold, design: .rounded)
    }
    static func headline() -> Font {
        .system(size: 17, weight: .semibold, design: .rounded)
    }
    static func body() -> Font {
        .system(size: 17, weight: .regular, design: .rounded)
    }
    static func callout() -> Font {
        .system(size: 16, weight: .regular, design: .rounded)
    }
    static func subheadline() -> Font {
        .system(size: 15, weight: .regular, design: .rounded)
    }
    static func footnote() -> Font {
        .system(size: 13, weight: .regular, design: .rounded)
    }
    static func caption() -> Font {
        .system(size: 12, weight: .medium, design: .rounded)
    }
}

// MARK: - Button Styles

struct PMPrimaryButtonStyle: ButtonStyle {
    var isFullWidth: Bool = true

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(PMFont.headline())
            .foregroundStyle(.white)
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .frame(height: PMLayout.buttonHeight)
            .padding(.horizontal, isFullWidth ? 0 : PMLayout.spacingLG)
            .background(
                Capsule()
                    .fill(PMColors.primaryGradient)
                    .shadow(
                        color: PMShadow.button.color,
                        radius: configuration.isPressed ? 4 : PMShadow.button.radius,
                        x: PMShadow.button.x,
                        y: configuration.isPressed ? 2 : PMShadow.button.y
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

struct PMSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(PMFont.headline())
            .foregroundStyle(PMColors.primary)
            .frame(maxWidth: .infinity)
            .frame(height: PMLayout.buttonHeight)
            .background(
                Capsule()
                    .stroke(PMColors.primary, lineWidth: 2)
                    .fill(Color.white)
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

struct PMGhostButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(PMFont.headline())
            .foregroundStyle(PMColors.textSecondary)
            .frame(maxWidth: .infinity)
            .frame(height: PMLayout.buttonHeight)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .opacity(configuration.isPressed ? 0.6 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

// MARK: - Card Modifier

struct PMCardModifier: ViewModifier {
    var padding: CGFloat = PMLayout.cardPadding

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                    .fill(PMColors.card)
                    .shadow(
                        color: PMShadow.card.color,
                        radius: PMShadow.card.radius,
                        x: PMShadow.card.x,
                        y: PMShadow.card.y
                    )
            )
    }
}

extension View {
    func pmCard(padding: CGFloat = PMLayout.cardPadding) -> some View {
        modifier(PMCardModifier(padding: padding))
    }

    func pmShadow(_ shadow: Shadow = PMShadow.card) -> some View {
        self.shadow(color: shadow.color, radius: shadow.radius, x: shadow.x, y: shadow.y)
    }
}

// MARK: - Badge Styles

struct PMBadge: View {
    let text: String
    let style: BadgeStyle

    enum BadgeStyle {
        case religion
        case region
        case info
        case premium

        var backgroundColor: Color {
            switch self {
            case .religion: return PMColors.accent
            case .region: return PMColors.primary
            case .info: return PMColors.surface
            case .premium: return Color(hex: "FFD700")
            }
        }

        var textColor: Color {
            switch self {
            case .religion, .region: return .white
            case .info: return PMColors.textSecondary
            case .premium: return PMColors.textPrimary
            }
        }
    }

    var body: some View {
        Text(text)
            .font(PMFont.caption())
            .foregroundStyle(style.textColor)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(style.backgroundColor)
            )
    }
}

// MARK: - Selection Chip

struct PMChip: View {
    let text: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(PMFont.subheadline())
                .foregroundStyle(isSelected ? .white : PMColors.textPrimary)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(
                    Capsule()
                        .fill(isSelected ? AnyShapeStyle(PMColors.primaryGradient) : AnyShapeStyle(Color.white))
                        .overlay(
                            Capsule()
                                .stroke(isSelected ? Color.clear : PMColors.textTertiary.opacity(0.3), lineWidth: 1.5)
                        )
                )
                .shadow(
                    color: isSelected ? PMShadow.button.color : .clear,
                    radius: isSelected ? 8 : 0,
                    y: isSelected ? 4 : 0
                )
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
    }
}

// MARK: - Input Field

struct PMTextField: View {
    let placeholder: String
    @Binding var text: String
    var icon: String? = nil

    var body: some View {
        HStack(spacing: PMLayout.spacingSM) {
            if let icon {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundStyle(PMColors.textTertiary)
                    .frame(width: 24)
            }

            TextField(placeholder, text: $text)
                .font(PMFont.body())
                .foregroundStyle(PMColors.textPrimary)
        }
        .padding(.horizontal, PMLayout.spacingMD)
        .frame(height: PMLayout.inputHeight)
        .background(
            RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous)
                .fill(PMColors.surface)
        )
    }
}

// MARK: - Animated Gradient Background

struct PMAnimatedBackground: View {
    @State private var animateGradient = false

    var body: some View {
        LinearGradient(
            colors: [
                PMColors.background,
                Color(hex: "F5EDE3"),
                PMColors.background
            ],
            startPoint: animateGradient ? .topLeading : .bottomLeading,
            endPoint: animateGradient ? .bottomTrailing : .topTrailing
        )
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 6).repeatForever(autoreverses: true)) {
                animateGradient.toggle()
            }
        }
    }
}

// MARK: - Glass Morphism Effect

struct PMGlassBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: PMLayout.cornerRadius, style: .continuous))
    }
}

extension View {
    func pmGlass() -> some View {
        modifier(PMGlassBackground())
    }
}
