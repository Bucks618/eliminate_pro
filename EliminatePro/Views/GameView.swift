// GameView.swift - Main gameplay view with HUD and controls

import SwiftUI
import Combine

struct GameView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @StateObject private var gameEngine = GameEngine()
    @State private var showExitConfirmation = false
    
    var body: some View {
        ZStack {
            // 3D Game View (Metal/SceneKit)
            Game3DView(gameEngine: gameEngine)
                .ignoresSafeArea()
            
            // HUD Overlay
            VStack {
                // Top Bar - Score and Timer
                HStack {
                    // Map Info
                    VStack(alignment: .leading, spacing: 4) {
                        Text(gameViewModel.selectedMap?.name ?? "Unknown")
                            .font(GameTheme.bodyFont)
                            .foregroundColor(.white)
                        
                        Text("\(gameViewModel.matchTimeRemainingFormatted)")
                            .font(.system(size: 20, weight: .bold, design: .monospaced))
                            .foregroundColor(gameViewModel.matchTimeRemaining <= 60 ? GameTheme.accentRed : .white)
                    }
                    .padding()
                    .hudOverlay()
                    .cornerRadius(GameTheme.cornerRadius)
                    
                    Spacer()
                    
                    // Current Score
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("SCORE")
                            .font(GameTheme.captionFont)
                            .foregroundColor(GameTheme.textColorMuted)
                        
                        Text("\(gameViewModel.score.values.reduce(0, +))")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(GameTheme.accentCyan)
                    }
                    .padding()
                    .hudOverlay()
                    .cornerRadius(GameTheme.cornerRadius)
                }
                .padding()
                
                Spacer()
                
                // Bottom Controls
                HStack(alignment: .bottom) {
                    // Movement Joystick Area
                    JoystickView { translation in
                        gameEngine.movePlayer(translation)
                    }
                    .frame(width: 120, height: 120)
                    
                    Spacer()
                    
                    // Action Buttons
                    VStack(spacing: GameTheme.smallSpacing) {
                        // Weapon Switch
                        Button(action: {
                            gameEngine.cycleWeapon()
                        }) {
                            Image(systemName: "arrow.triangle.2.circlepath")
                                .font(.title2)
                                .foregroundColor(.white)
                                .frame(width: 50, height: 50)
                                .background(GameTheme.panelBackground)
                                .cornerRadius(25)
                        }
                        
                        // Shoot Button
                        Button(action: {
                            gameEngine.shoot()
                        }) {
                            Image(systemName: "scope")
                                .font(.system(size: 28))
                                .foregroundColor(.white)
                                .frame(width: 70, height: 70)
                                .background(GameTheme.accentRed)
                                .cornerRadius(35)
                                .shadow(color: GameTheme.accentRed.opacity(0.5), radius: 5)
                        }
                        
                        // Jump Button
                        Button(action: {
                            gameEngine.jump()
                        }) {
                            Image(systemName: "arrow.up")
                                .font(.title2)
                                .foregroundColor(.white)
                                .frame(width: 50, height: 50)
                                .background(GameTheme.panelBackground)
                                .cornerRadius(25)
                        }
                    }
                }
                .padding()
            }
            
            // Weapon/Ammo HUD (Bottom Center)
            VStack {
                Spacer()
                
                if let weapon = gameViewModel.selectedWeapon {
                    HStack(spacing: GameTheme.mediumSpacing) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(weapon.name)
                                .font(GameTheme.bodyFont)
                                .foregroundColor(.white)
                        }
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("\(gameEngine.currentAmmo)/\(weapon.magazineSize)")
                                .font(.system(size: 18, weight: .bold, design: .monospaced))
                                .foregroundColor(gameEngine.currentAmmo == 0 ? GameTheme.accentRed : .white)
                        }
                    }
                    .padding()
                    .hudOverlay()
                    .cornerRadius(GameTheme.cornerRadius)
                    .padding(.bottom, 140)
                }
                
                // Health/Shield Bar
                if let armor = gameViewModel.selectedArmor {
                    HStack(spacing: GameTheme.smallSpacing) {
                        // Health Bar
                        VStack(alignment: .leading, spacing: 4) {
                            Text("HEALTH")
                                .font(.system(size: 10))
                                .foregroundColor(GameTheme.textColorMuted)
                            
                            GeometryReader { geometry in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(GameTheme.panelBackground)
                                    
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(GameTheme.accentGreen)
                                        .frame(width: geometry.size.width * CGFloat(gameEngine.playerHealth) / CGFloat(armor.shieldStrength))
                                }
                            }
                            .frame(height: 8)
                        }
                        
                        // Shield Bar
                        VStack(alignment: .leading, spacing: 4) {
                            Text("SHIELD")
                                .font(.system(size: 10))
                                .foregroundColor(GameTheme.textColorMuted)
                            
                            GeometryReader { geometry in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(GameTheme.panelBackground)
                                    
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(GameTheme.accentCyan)
                                        .frame(width: geometry.size.width * CGFloat(gameEngine.playerShield) / CGFloat(armor.shieldStrength))
                                }
                            }
                            .frame(height: 8)
                        }
                    }
                    .padding()
                    .hudOverlay()
                    .cornerRadius(GameTheme.cornerRadius)
                    .padding(.bottom)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            gameEngine.setup(for: gameViewModel)
        }
        .onChange(of: gameEngine.matchEnded) { ended in
            if ended {
                gameViewModel.endMatch(won: gameEngine.playerWon)
                gameViewModel.navigate(to: .matchResult)
            }
        }
    }
}

// MARK: - Joystick View
struct JoystickView: View {
    let onMove: (CGSize) -> Void
    @State private var lastTranslation: CGSize = .zero
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Circle()
                    .fill(GameTheme.panelBackground.opacity(0.5))
                    .frame(width: 120, height: 120)
                
                Circle()
                    .fill(GameTheme.accentCyan.opacity(0.7))
                    .frame(width: 50, height: 50)
                    .offset(x: lastTranslation.width, y: lastTranslation.height)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let clampedTranslation = clampTranslation(value.translation, in: geometry.size)
                                lastTranslation = clampedTranslation
                                onMove(clampedTranslation)
                            }
                            .onEnded { _ in
                                lastTranslation = .zero
                                onMove(.zero)
                            }
                    )
            }
        }
    }
    
    private func clampTranslation(_ translation: CGSize, in size: CGSize) -> CGSize {
        let maxDistance = size.width / 2
        let distance = sqrt(translation.width * translation.width + translation.height * translation.height)
        
        if distance > maxDistance {
            let scale = maxDistance / distance
            return CGSize(width: translation.width * scale, height: translation.height * scale)
        }
        
        return translation
    }
}

// Extension for time formatting
extension GameViewModel {
    var matchTimeRemainingFormatted: String {
        let minutes = Int(matchTimeRemaining) / 60
        let seconds = Int(matchTimeRemaining) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        GameView()
            .environmentObject(GameViewModel())
    }
}