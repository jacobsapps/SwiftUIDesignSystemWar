//
//  CompositionLibrary.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

struct CompositionLibrary: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(Array(buttons.enumerated()), id: \.offset) { _, button in
                    button
                        .frame(maxWidth: .infinity, alignment: .center)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }
            }
            .listStyle(.plain)
            .navigationTitle("Composition")
        }
    }

    private var buttons: [CompositionButtonRow] {
        var results: [CompositionButtonRow] = []
        var iconIndex = 0

        for variant in ButtonVariant.allCases {
            for color in ButtonColor.standardColors {
                for size in sizes {
                    let leadingIcon = sampleIcons[iconIndex % sampleIcons.count]
                    iconIndex += 1
                    let trailingIcon = sampleIcons[iconIndex % sampleIcons.count]
                    iconIndex += 1

                    results.append(
                        CompositionButtonRow(variant: variant,
                                             color: color,
                                             size: size,
                                             icon: .leading(leadingIcon),
                                             title: "\(variant.label) \(color.label) \(size.label) Leading")
                    )

                    results.append(
                        CompositionButtonRow(variant: variant,
                                             color: color,
                                             size: size,
                                             title: "\(variant.label) \(color.label) \(size.label)")
                    )

                    results.append(
                        CompositionButtonRow(variant: variant,
                                             color: color,
                                             size: size,
                                             icon: .trailing(trailingIcon),
                                             title: "\(variant.label) \(color.label) \(size.label) Trailing")
                    )
                }
            }
        }

        return results
    }

    private var sizes: [ButtonSize] {
        [.large, .small]
    }

    private var sampleIcons: [Image] {
        Image.AppIcon.samples
    }
}

private struct CompositionButtonRow: View {
    let variant: ButtonVariant
    let color: ButtonColor
    let size: ButtonSize
    let icon: ButtonIcon?
    let title: String

    init(variant: ButtonVariant,
         color: ButtonColor,
         size: ButtonSize,
         icon: ButtonIcon? = nil,
         title: String) {
        self.variant = variant
        self.color = color
        self.size = size
        self.icon = icon
        self.title = title
    }

    var body: some View {
        buttonForVariant
    }

    @ViewBuilder
    private var buttonForVariant: some View {
        switch variant {
        case .filled:
            Button(title, action: {})
                .buttonStyle(
                    CompositionFilledButtonStyle(color: color,
                                                 size: size,
                                                 icon: icon)
                )
        case .bordered:
            Button(title, action: {})
                .buttonStyle(
                    CompositionBorderedButtonStyle(color: color,
                                                   size: size,
                                                   icon: icon)
                )
        case .text:
            Button(title, action: {})
                .buttonStyle(
                    CompositionTextButtonStyle(color: color,
                                               size: size,
                                               icon: icon)
                )
        }
    }
}

#Preview("Composition Library") {
    CompositionLibrary()
}
