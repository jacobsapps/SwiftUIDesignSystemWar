//
//  ButtonTokens.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Visual style of the button surface.
enum ButtonVariant: String, CaseIterable {
    /// Solid fill with contrasting text.
    case filled
    /// Outline with transparent background.
    case bordered
    /// Text-only button with no capsule.
    case text

    /// Human-readable label for display in the library.
    var label: String {
        rawValue.capitalized
    }
}

/// Sizing for button height and icon scale.
enum ButtonSize {
    /// Default size used for primary call-to-action buttons.
    case large
    /// Compact size for dense layouts.
    case small
    /// Custom height for special cases.
    case custom(height: CGFloat)

    /// Button height in points.
    var height: CGFloat {
        switch self {
        case .large:
            return 48
        case .small:
            return 36
        case .custom(let height):
            return height
        }
    }

    /// Icon size in points.
    var iconSize: CGFloat {
        switch self {
        case .large:
            return 20
        case .small:
            return 15
        case .custom(let height):
            return max(16, height * 0.4)
        }
    }

    /// Border width in points.
    var borderWidth: CGFloat {
        switch self {
        case .large:
            return 2
        case .small:
            return 1
        case .custom(let height):
            return max(1, height * 0.04)
        }
    }

    /// Human-readable label for display in the library.
    var label: String {
        switch self {
        case .large:
            return "Large"
        case .small:
            return "Small"
        case .custom(let height):
            return "Custom \(Int(height))"
        }
    }
}

/// Semantic color choices for buttons.
enum ButtonColor {
    /// Primary brand color.
    case `default`
    /// Secondary accent color.
    case accent
    /// Error or destructive actions.
    case destructive
    /// Custom colors for one-off use cases.
    case custom(main: Color, text: Color)

    /// Convenience factory for custom colors.
    /// Creates a custom color with optional text color.
    static func custom(_ main: Color, text: Color = .white) -> ButtonColor {
        .custom(main: main, text: text)
    }

    /// Standard palette for the demo library.
    static let standardColors: [ButtonColor] = [.`default`, .accent, .destructive]

    /// Background or border color for the button.
    var mainColor: Color {
        switch self {
        case .`default`:
            return DesignColor.defaultFill
        case .accent:
            return DesignColor.accent
        case .destructive:
            return DesignColor.destructive
        case .custom(let main, _):
            return main
        }
    }

    /// Text color for filled buttons.
    var textColor: Color {
        switch self {
        case .`default`:
            return .white
        case .accent:
            return .white
        case .destructive:
            return .white
        case .custom(_, let text):
            return text
        }
    }

    /// Human-readable label for display in the library.
    var label: String {
        switch self {
        case .`default`:
            return "Default"
        case .accent:
            return "Accent"
        case .destructive:
            return "Destructive"
        case .custom:
            return "Custom"
        }
    }
}

/// Optional icon placement around the label.
enum ButtonIcon {
    /// Icon placed before the label.
    case leading(Image)
    /// Icon placed after the label.
    case trailing(Image)
}

/// Shared brand colors for the demo design system.
enum DesignColor {
    /// Default brand fill color.
    static let defaultFill = Color.blue
    /// Accent color for secondary emphasis.
    static let accent = Color.green.opacity(0.85)
    /// Destructive color for warnings and deletes.
    static let destructive = Color.red.opacity(0.6)
}
