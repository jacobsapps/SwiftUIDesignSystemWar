//
//  ButtonLabelContent.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Shared label and icon layout for buttons.
struct ButtonLabelContent<Label: View>: View {
    let label: Label
    let size: ButtonSize
    let icon: ButtonIcon?

    var body: some View {
        HStack(spacing: 16) {
            if case .leading(let image) = icon {
                ButtonIconView(image: image, size: size)
            }

            label
                .applyButtonFont(for: size)

            if case .trailing(let image) = icon {
                ButtonIconView(image: image, size: size)
            }
        }
    }
}

#Preview("Button Label Content") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                ButtonLabelContent(label: Text("\(color.label) \(size.label)"),
                                   size: size,
                                   icon: .leading(.AppIcon.sparkles))
                    .foregroundColor(color.mainColor)
                    .frame(height: size.height)
                    .buttonBorder(borderColor: color.mainColor, size: size)
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}
