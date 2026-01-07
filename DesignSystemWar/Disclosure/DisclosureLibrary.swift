//
//  DisclosureLibrary.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

struct DisclosureLibrary: View {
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
            .navigationTitle("Progressive Disclosure")
        }
    }

    private var buttons: [DisclosureButton] {
        var results: [DisclosureButton] = []
        var iconIndex = 0

        for variant in ButtonVariant.allCases {
            for color in ButtonColor.standardColors {
                for size in sizes {
                    let leadingIcon = sampleIcons[iconIndex % sampleIcons.count]
                    iconIndex += 1
                    let trailingIcon = sampleIcons[iconIndex % sampleIcons.count]
                    iconIndex += 1

                    results.append(
                        DisclosureButton(variant: variant,
                                         color: color,
                                         size: size,
                                         icon: .leading(leadingIcon),
                                         title: "\(variant.label) \(color.label) \(size.label) Leading",
                                         action: {})
                    )

                    results.append(
                        DisclosureButton(variant: variant,
                                         color: color,
                                         size: size,
                                         title: "\(variant.label) \(color.label) \(size.label)",
                                         action: {})
                    )

                    results.append(
                        DisclosureButton(variant: variant,
                                         color: color,
                                         size: size,
                                         icon: .trailing(trailingIcon),
                                         title: "\(variant.label) \(color.label) \(size.label) Trailing",
                                         action: {})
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

#Preview("Disclosure Library") {
    DisclosureLibrary()
}
