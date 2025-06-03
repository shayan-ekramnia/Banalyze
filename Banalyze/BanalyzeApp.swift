//
//  BanalyzeApp.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 03/06/25.
//

import SwiftUI

@main
struct BanalyzeApp: App {
    // State variable to control the display of the splash screen.
    @State private var showingSplash = true

    var body: some Scene {
        WindowGroup {
            // Conditional view: shows SplashScreenView initially, then MainTabView.
            if showingSplash {
                SplashScreenView()
                    .onAppear {
                        // Simulate a delay for the splash screen (e.g., loading assets).
                        // In a real app, this might be tied to actual loading processes.
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                            withAnimation {
                                showingSplash = false
                            }
                        }
                    }
            } else {
                MainTabView()
            }
        }
    }
}
