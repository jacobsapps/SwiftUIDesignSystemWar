//
//  DisclosureButton.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Button component that exposes variants and options via initializer defaults.
struct DisclosureButton: View {

    // MARK: - Properties -

    private let variant: ButtonVariant
    private let color: ButtonColor
    private let size: ButtonSize
    private let icon: ButtonIcon?
    private let title: String
    private let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    // MARK: - Init -

    /// Creates a design-system button with progressive disclosure defaults.
    /// - Parameters:
    ///   - variant: Visual style for fill, border, or text-only.
    ///   - color: Semantic color for the button surface.
    ///   - size: Height and icon scale for the button.
    ///   - icon: Optional leading or trailing icon.
    ///   - title: Button title text.
    ///   - action: Action performed on tap.
    init(variant: ButtonVariant = .filled,
         color: ButtonColor = .default,
         size: ButtonSize = .large,
         icon: ButtonIcon? = nil,
         title: String,
         action: @escaping () -> Void) {
        self.variant = variant
        self.color = color
        self.size = size
        self.icon = icon
        self.title = title
        self.action = action
    }

    // MARK: - Body -

    var body: some View {
        Button(action: action, label: {
            buttonForVariant
        })
        .opacity(isEnabled ? 1 : 0.5)
    }

    @ViewBuilder
    private var buttonForVariant: some View {
        switch variant {
        case .filled:
            filledButton
        case .bordered:
            borderedButton
        case .text:
            textButton
        }
    }

    private var textButton: some View {
        buttonContent
            .foregroundColor(color.mainColor)
            .frame(height: size.height)
            .contentShape(Rectangle())
    }

    private var borderedButton: some View {
        buttonContent
            .foregroundColor(color.mainColor)
            .frame(height: size.height)
            .buttonBorder(borderColor: color.mainColor, size: size)
    }

    private var filledButton: some View {
        buttonContent
            .foregroundColor(color.textColor)
            .frame(height: size.height)
            .buttonBackground(fillColor: color.mainColor)
    }

    private var buttonContent: some View {
        HStack(spacing: 16) {
            if case .leading(let image) = icon {
                ButtonIconView(image: image, size: size)
            }

            Text(title)
                .applyButtonFont(for: size)

            if case .trailing(let image) = icon {
                ButtonIconView(image: image, size: size)
            }
        }
    }
}

#Preview("Disclosure Filled") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                DisclosureButton(variant: .filled,
                                 color: color,
                                 size: size,
                                 icon: .leading(.AppIcon.star),
                                 title: "\(color.label) \(size.label)",
                                 action: {})
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}

#Preview("Disclosure Bordered") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                DisclosureButton(variant: .bordered,
                                 color: color,
                                 size: size,
                                 icon: .trailing(.AppIcon.bookmark),
                                 title: "\(color.label) \(size.label)",
                                 action: {})
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}

#Preview("Disclosure Text") {
    let sizes: [ButtonSize] = [.large, .small]
    let colors = ButtonColor.standardColors

    VStack(spacing: 12) {
        ForEach(Array(colors.enumerated()), id: \.offset) { _, color in
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, size in
                DisclosureButton(variant: .text,
                                 color: color,
                                 size: size,
                                 icon: .leading(.AppIcon.flame),
                                 title: "\(color.label) \(size.label)",
                                 action: {})
            }
        }
    }
    .padding()
    .background(Color(.secondarySystemBackground))
}
