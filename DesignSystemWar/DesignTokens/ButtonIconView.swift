//
//  ButtonIconView.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

/// Renders a templated icon sized to the button.
struct ButtonIconView: View {
    let image: Image
    let size: ButtonSize

    var body: some View {
        image
            .renderingMode(.template)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: size.iconSize, height: size.iconSize)
    }
}
