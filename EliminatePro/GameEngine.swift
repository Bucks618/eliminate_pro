// GameEngine.swift - Game logic and physics

import Foundation
import Combine
import SwiftUI

class GameEngine: ObservableObject {
    // MARK: - Published Properties
    @Published var playerHealth: Int = 100
    @Published var playerShield: Int = 100
    @Published var currentAmmo: Int = 0
    @Published var matchEnded = false
    @Published var playerWon = false
    
    // MARK: - Private Properties
    private weak var gameViewModel: GameViewModel?
    private var matchTimer: AnyCancellable?
    private var moveDirection: CGSize = .zero
    
    // MARK: - Game Logic
    func setup(for viewModel: GameViewModel) {
        gameViewModel = viewModel
        
        // Set initial values from loadout
        playerHealth = viewModel.selectedArmor?.shieldStrength ?? 100
        playerShield = viewModel.selectedArmor?.shieldStrength ?? 100
        currentAmmo = viewModel.selectedWeapon?.magazineSize ?? 0
        
        // Start match timer
        matchTimer = Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.updateMatchTimer()
            }
    }
    
    private func updateMatchTimer() {
        guard let viewModel = gameViewModel else { return }
        
        viewModel.matchTimeRemaining -= 1
        
        if viewModel.matchTimeRemaining <= 0 {
            endMatch()
        }
    }
    
    func movePlayer(_ translation: CGSize) {
        // Normalize movement
        let magnitude = sqrt(translation.width * translation.width + translation.height * translation.height)
        guard magnitude > 0 else {
            moveDirection = .zero
            return
        }
        
        moveDirection = CGSize(width: translation.width / magnitude, height: translation.height / magnitude)
        
        // Apply movement to player position
        // This would interface with the 3D scene
    }
    
    func shoot() {
        guard let viewModel = gameViewModel else { return }
        
        if currentAmmo <= 0 {
            // Trigger reload
            reload()
            return
        }
        
        currentAmmo -= 1
        
        // Check for hit
        // This would use raycasting in the 3D scene
    }
    
    func reload() {
        guard let viewModel = gameViewModel, let weapon = viewModel.selectedWeapon else { return }
        
        currentAmmo = weapon.magazineSize
        // Trigger reload animation
    }
    
    func cycleWeapon() {
        // Switch to next weapon
        // This would update the 3D scene model
    }
    
    func jump() {
        guard let armor = gameViewModel?.selectedArmor else { return }
        
        // Apply jump force
        // This would use physics in the 3D scene
    }
    
    func endMatch() {
        matchEnded = true
        
        // Determine winner
        let myScore = gameViewModel?.score["Player"] ?? 0
        let botScore = gameViewModel?.score["Bot"] ?? 0
        
        playerWon = myScore >= botScore
        
        // Stop timer
        matchTimer?.cancel()
    }
    
    func takeDamage(amount: Int) {
        // Shield absorbs first
        if playerShield > 0 {
            let shieldDamage = min(amount, playerShield)
            playerShield -= shieldDamage
            let remainingDamage = amount - shieldDamage
            playerHealth -= remainingDamage
        } else {
            playerHealth -= amount
        }
        
        if playerHealth <= 0 {
            playerHealth = 0
            // Player died - respawn after delay
        }
    }
}