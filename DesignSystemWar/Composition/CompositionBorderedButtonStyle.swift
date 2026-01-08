//
//  CompositionBorderedButtonStyle.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Bordered capsule button style.
struct CompositionBorderedButtonStyle: ButtonStyle {
    let color: ButtonColor
    let size: ButtonSize
    let icon: ButtonIcon?

    @Environment(\.isEnabled) private var isEnabled

    /// Creates a bordered button style.
    /// - Parameters:
    ///   - color: Semantic color for the border and text.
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
            .buttonBorder(borderColor: color.mainColor, size: size)
            .opacity(isEnabled ? 1 : 0.5)
    }
}

extension ButtonStyle where Self == CompositionBorderedButtonStyle {
    static func compositionBordered(
        color: ButtonColor = .default,
        size: ButtonSize = .large,
        icon: ButtonIcon? = nil
    ) -> CompositionBorderedButtonStyle {
        CompositionBorderedButtonStyle(color: color, size: size, icon: icon)
    }
}

#Preview("Composition Bordered") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                Button("\(color.label) \(size.label)", action: {})
                    .buttonStyle(.compositionBordered(color: color,
                                                      size: size,
                                                      icon: .trailing(.AppIcon.bookmark)))
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}
