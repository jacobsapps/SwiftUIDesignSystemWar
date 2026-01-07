//
//  ButtonViewStyling.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

extension View {
    @ViewBuilder
    /// Applies the appropriate font size for a button size.
    func applyButtonFont(for size: ButtonSize) -> some View {
        switch size {
        case .large:
            font(.system(size: 17, weight: .semibold))
        case .small:
            font(.system(size: 14, weight: .semibold))
        case .custom(let height):
            font(.system(size: max(15, height * 0.35), weight: .semibold))
        }
    }

    /// Applies a capsule background that fills the available width.
    func buttonBackground(fillColor: Color) -> some View {
        frame(maxWidth: .infinity)
            .background(
                Capsule()
                    .fill(fillColor)
            )
    }

    /// Applies a capsule border that fills the available width.
    func buttonBorder(borderColor: Color, size: ButtonSize) -> some View {
        frame(maxWidth: .infinity)
            .background(
                Capsule()
                    .stroke(borderColor, lineWidth: size.borderWidth)
            )
    }
}
