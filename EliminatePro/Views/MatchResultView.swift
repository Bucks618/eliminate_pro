// MatchResultView.swift - Post-match results screen

import SwiftUI

struct MatchResultView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            GameTheme.background.ignoresSafeArea()
            
            VStack(spacing: GameTheme.largeSpacing) {
                Spacer()
                
                // Result Header
                VStack(spacing: GameTheme.smallSpacing) {
                    Text("MATCH OVER")
                        .font(GameTheme.titleFont)
                        .foregroundColor(.white)
                    
                    Text(gameViewModel.playerStats.kills > gameViewModel.playerStats.deaths ? "VICTORY" : "DEFEAT")
                        .font(.system(size: 48, weight: .black, design: .rounded))
                        .foregroundColor(gameViewModel.playerStats.kills > gameViewModel.playerStats.deaths ? GameTheme.accentGreen : GameTheme.accentRed)
                        .shadow(color: gameViewModel.playerStats.kills > gameViewModel.playerStats.deaths ? GameTheme.accentGreen : GameTheme.accentRed, radius: 10)
                }
                
                // Stats Summary
                VStack(spacing: GameTheme.mediumSpacing) {
                    ResultRow(label: "KILLS", value: "\(gameViewModel.playerStats.kills)", color: GameTheme.accentRed)
                    ResultRow(label: "DEATHS", value: "\(gameViewModel.playerStats.deaths)", color: GameTheme.textColorMuted)
                    ResultRow(label: "CREDITS EARNED", value: "+\(gameViewModel.playerStats.credits)", color: GameTheme.accentOrange)
                    ResultRow(label: "SKILL CHANGE", value: String(format: "%+.1f", gameViewModel.playerStats.skill - 1000), color: GameTheme.accentPurple)
                }
                .padding()
                .panelBackground()
                .padding(.horizontal, GameTheme.largeSpacing)
                
                // Action Buttons
                VStack(spacing: GameTheme.smallSpacing) {
                    Button(action: {
                        gameViewModel.navigate(to: .inGame)
                    }) {
                        Text("PLAY AGAIN")
                            .font(GameTheme.headerFont)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: GameTheme.buttonHeight)
                            .background(GameTheme.accentGreen)
                            .cornerRadius(GameTheme.buttonCornerRadius)
                    }
                    
                    Button(action: {
                        gameViewModel.navigate(to: .mainMenu)
                    }) {
                        Text("MAIN MENU")
                            .font(GameTheme.headerFont)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: GameTheme.buttonHeight)
                            .background(GameTheme.panelBackground)
                            .cornerRadius(GameTheme.buttonCornerRadius)
                    }
                }
                .padding(.horizontal, GameTheme.largeSpacing)
                
                Spacer()
            }
        }
    }
}

// MARK: - Result Row Component
struct ResultRow: View {
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack {
            Text(label)
                .font(GameTheme.bodyFont)
                .foregroundColor(GameTheme.textColorMuted)
            
            Spacer()
            
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(color)
        }
    }
}

struct MatchResultView_Previews: PreviewProvider {
    static var previews: some View {
        MatchResultView()
            .environmentObject(GameViewModel())
    }
}