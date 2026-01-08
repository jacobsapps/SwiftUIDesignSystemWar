//
//  CompositionTextButtonStyle.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Text-only button style.
struct CompositionTextButtonStyle: ButtonStyle {
    let color: ButtonColor
    let size: ButtonSize
    let icon: ButtonIcon?

    @Environment(\.isEnabled) private var isEnabled

    /// Creates a text button style.
    /// - Parameters:
    ///   - color: Semantic color for the text.
    ///   - size: Height and icon scale for the button.
    ///   - icon: Optional leading or trailing icon.
    init(color: ButtonColor = .default,
         size: ButtonSize = .large,
         icon: ButtonIcon? = nil) {
        self.color = color
        self.size = size
        self.icon = icon
    }

    func makeBody(configuration: Configuration) -> some View {
        ButtonLabelContent(label: configuration.label, size: size, icon: icon)
            .foregroundColor(color.mainColor)
            .frame(height: size.height)
            .contentShape(Rectangle())
            .opacity(isEnabled ? 1 : 0.5)
    }
}

extension ButtonStyle where Self == CompositionTextButtonStyle {
    static func compositionText(
        color: ButtonColor = .default,
        size: ButtonSize = .large,
        icon: ButtonIcon? = nil
    ) -> CompositionTextButtonStyle {
        CompositionTextButtonStyle(color: color, size: size, icon: icon)
    }
}

#Preview("Composition Text") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                Button("\(color.label) \(size.label)", action: {})
                    .buttonStyle(.compositionText(color: color,
                                                  size: size,
                                                  icon: .leading(.AppIcon.gear)))
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}
