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

    private var buttons: [AnyView] {
        var results: [AnyView] = []
        var iconIndex = 0

        for variant in ButtonVariant.allCases {
            for color in ButtonColor.standardColors {
                for size in sizes {
                    let leadingIcon = sampleIcons[iconIndex % sampleIcons.count]
                    iconIndex += 1
                    let trailingIcon = sampleIcons[iconIndex % sampleIcons.count]
                    iconIndex += 1

                    results.append(
                        AnyView(
                            CompositionButtonRow(variant: variant,
                                                 color: color,
                                                 size: size,
                                                 icon: .leading(leadingIcon),
                                                 title: "\(variant.label) \(color.label) \(size.label) Leading")
                        )
                    )

                    results.append(
                        AnyView(
                            CompositionButtonRow(variant: variant,
                                                 color: color,
                                                 size: size,
                                                 title: "\(variant.label) \(color.label) \(size.label)")
                        )
                    )

                    results.append(
                        AnyView(
                            CompositionButtonRow(variant: variant,
                                                 color: color,
                                                 size: size,
                                                 icon: .trailing(trailingIcon),
                                                 title: "\(variant.label) \(color.label) \(size.label) Trailing")
                        )
                    )
                }
            }
        }

        results.append(contentsOf: circularGradientButtons)
        return results
    }

    private var sizes: [ButtonSize] {
        [.large, .small]
    }

    private var sampleIcons: [Image] {
        Image.AppIcon.samples
    }

    private var circularGradientButtons: [AnyView] {
        CircularGradientStyle.standardStyles.map { style in
            AnyView(
                Button(action: {}) {
                    Image.AppIcon.camera
                }
                .buttonStyle(.compositionCircularGradient(style: style))
            )
        }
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
                .buttonStyle(.compositionFilled(color: color,
                                                size: size,
                                                icon: icon))
        case .bordered:
            Button(title, action: {})
                .buttonStyle(.compositionBordered(color: color,
                                                  size: size,
                                                  icon: icon))
        case .text:
            Button(title, action: {})
                .buttonStyle(.compositionText(color: color,
                                              size: size,
                                              icon: icon))
        }
    }
}

#Preview("Composition Library") {
    CompositionLibrary()
}
