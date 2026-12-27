// GameViewModel.swift - Main game state management

import Foundation
import Combine
import SwiftUI

class GameViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var currentScreen: GameScreen = .mainMenu
    @Published var playerStats = PlayerStats()
    @Published var selectedMap: MapInfo?
    @Published var selectedWeapon: Weapon?
    @Published var selectedArmor: Armor?
    @Published var gameSettings = GameSettings()
    @Published var matchHistory: [MatchResult] = []
    
    // MARK: - Game State
    @Published var isGameRunning = false
    @Published var matchTimeRemaining: TimeInterval = 300 // 5 minutes
    @Published var playerHealth: Int = 100
    @Published var playerShield: Int = 100
    @Published var currentAmmo: Int = 0
    @Published var score: [String: Int] = [:] // playerName: score
    
    // MARK: - Computed Properties
    var totalPlaytime: TimeInterval {
        // Calculate from match history
        return 0
    }
    
    var winRate: Double {
        let total = playerStats.wins + playerStats.losses
        guard total > 0 else { return 0 }
        return Double(playerStats.wins) / Double(total) * 100
    }
    
    var kdRatio: Double {
        guard playerStats.deaths > 0 else { return Double(playerStats.kills) }
        return Double(playerStats.kills) / Double(playerStats.deaths)
    }
    
    // MARK: - Game Logic
    func startMatch(map: MapInfo) {
        selectedMap = map
        isGameRunning = true
        matchTimeRemaining = 300
        playerHealth = selectedArmor?.shieldStrength ?? 100
        playerShield = selectedArmor?.shieldStrength ?? 100
        currentAmmo = selectedWeapon?.magazineSize ?? 0
    }
    
    func endMatch(won: Bool) {
        isGameRunning = false
        let creditsEarned = won ? 100 : 50
        let skillChange = calculateSkillChange(won: won)
        
        let result = MatchResult(
            date: Date(),
            mapName: selectedMap?.name ?? "Unknown",
            kills: playerStats.kills,
            deaths: playerStats.deaths,
            placement: won ? 1 : 2,
            creditsEarned: creditsEarned,
            skillChange: skillChange
        )
        
        matchHistory.append(result)
        playerStats.credits += creditsEarned
        playerStats.skill += skillChange
        
        if won {
            playerStats.wins += 1
        } else {
            playerStats.losses += 1
        }
    }
    
    private func calculateSkillChange(won: Bool) -> Double {
        // Simple Elo-like rating system
        let baseChange = won ? 16.0 : -16.0
        // Could be more complex with opponent skill ratings
        return baseChange
    }
    
    func resetProgress() {
        playerStats = PlayerStats()
        matchHistory = []
        selectedMap = nil
        selectedWeapon = nil
        selectedArmor = nil
    }
    
    // MARK: - Navigation
    func navigate(to screen: GameScreen) {
        currentScreen = screen
    }
}

// MARK: - Game Screen Enum
enum GameScreen: Equatable {
    case mainMenu
    case profile
    case loadout
    case mapSelect
    case inGame
    case matchResult
    case settings
    case leaderboard
}