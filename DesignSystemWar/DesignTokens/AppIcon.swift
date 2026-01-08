//
//  AppIcon.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

public extension Image {
    /// Shared SF Symbol icons for the demo.
    enum AppIcon {
        /// User profile icon.
        static let profile = Image(systemName: "person.fill")
        /// Sparkles icon for highlights.
        static let sparkles = Image(systemName: "sparkles")
        /// Bolt icon for action or energy.
        static let bolt = Image(systemName: "bolt.fill")
        /// Star icon for favorites.
        static let star = Image(systemName: "star.fill")
        /// Heart icon for likes.
        static let heart = Image(systemName: "heart.fill")
        /// Bookmark icon for saved items.
        static let bookmark = Image(systemName: "bookmark.fill")
        /// Gear icon for settings.
        static let gear = Image(systemName: "gearshape.fill")
        /// Paper plane icon for send.
        static let paperplane = Image(systemName: "paperplane.fill")
        /// Bell icon for notifications.
        static let bell = Image(systemName: "bell.fill")
        /// Camera icon for capture actions.
        static let camera = Image(systemName: "camera.fill")
        /// Flame icon for hot or destructive actions.
        static let flame = Image(systemName: "flame.fill")

        /// Sample set used in the design library.
        static let samples: [Image] = [
            profile,
            sparkles,
            bolt,
            star,
            heart,
            bookmark,
            gear,
            paperplane,
            bell,
            flame
        ]
    }
}
