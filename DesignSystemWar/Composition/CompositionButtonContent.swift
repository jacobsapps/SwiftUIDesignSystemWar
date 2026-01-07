//
//  CompositionButtonContent.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Shared label and icon layout for composition button styles.
struct CompositionButtonContent: View {
    let label: ButtonStyleConfiguration.Label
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

private struct CompositionContentPreviewStyle: ButtonStyle {
    let size: ButtonSize
    let color: ButtonColor
    let icon: ButtonIcon?

    func makeBody(configuration: Configuration) -> some View {
        CompositionButtonContent(label: configuration.label, size: size, icon: icon)
            .foregroundColor(color.mainColor)
            .frame(height: size.height)
            .buttonBorder(borderColor: color.mainColor, size: size)
    }
}

#Preview("Composition Content") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                Button("Preview", action: {})
                    .buttonStyle(
                        CompositionContentPreviewStyle(size: size,
                                                       color: color,
                                                       icon: .leading(.AppIcon.sparkles))
                    )
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}
