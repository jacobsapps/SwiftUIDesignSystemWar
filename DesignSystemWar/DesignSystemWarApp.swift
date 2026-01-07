//
//  DesignSystemWarApp.swift
//  DesignSystemWar
//
//  Created by Jacob Bartlett on 07/05/2023.
//

import SwiftUI

@main
struct DesignSystemWarApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                CompositionLibrary()
                    .tabItem {
                        Label("Composition", systemImage: "square.stack")
                    }
                
                DisclosureLibrary()
                    .tabItem {
                        Label("Disclosure", systemImage: "slider.horizontal.3")
                    }
            }
        }
    }
}
