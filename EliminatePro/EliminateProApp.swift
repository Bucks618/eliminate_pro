// EliminateProApp.swift - Main app entry point

import SwiftUI

@main
struct EliminateProApp: App {
    @StateObject private var gameViewModel = GameViewModel()
    @StateObject private var audioManager = AudioManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(gameViewModel)
                .environmentObject(audioManager)
                .preferredColorScheme(.dark)
        }
    }
}