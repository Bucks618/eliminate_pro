// ProfileView.swift - Player profile and statistics

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                GameTheme.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: GameTheme.mediumSpacing) {
                        // Player Header
                        VStack(spacing: GameTheme.smallSpacing) {
                            Text("PLAYER PROFILE")
                                .font(GameTheme.titleFont)
                                .foregroundColor(.white)
                            
                            Text("Rank \(gameViewModel.playerStats.rank)")
                                .font(GameTheme.headerFont)
                                .foregroundColor(GameTheme.accentCyan)
                        }
                        .padding()
                        .panelBackground()
                        .padding(.horizontal)
                        
                        // Stats Grid
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: GameTheme.mediumSpacing) {
                            StatCard(title: "KILLS", value: "\(gameViewModel.playerStats.kills)", color: GameTheme.accentRed)
                            StatCard(title: "DEATHS", value: "\(gameViewModel.playerStats.deaths)", color: GameTheme.textColorMuted)
                            StatCard(title: "WINS", value: "\(gameViewModel.playerStats.wins)", color: GameTheme.accentGreen)
                            StatCard(title: "LOSSES", value: "\(gameViewModel.playerStats.losses)", color: GameTheme.textColorMuted)
                            StatCard(title: "KD RATIO", value: String(format: "%.2f", gameViewModel.kdRatio), color: GameTheme.accentOrange)
                            StatCard(title: "WIN RATE", value: String(format: "%.1f%%", gameViewModel.winRate), color: GameTheme.accentCyan)
                        }
                        .padding(.horizontal)
                        
                        // Credits Display
                        VStack(spacing: GameTheme.smallSpacing) {
                            Text("CREDITS")
                                .font(GameTheme.captionFont)
                                .foregroundColor(GameTheme.textColorMuted)
                            
                            Text("\(gameViewModel.playerStats.credits)")
                                .font(.system(size: 36, weight: .bold, design: .rounded))
                                .foregroundColor(GameTheme.accentOrange)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .panelBackground()
                        .padding(.horizontal)
                        
                        // Skill Rating
                        VStack(spacing: GameTheme.smallSpacing) {
                            Text("SKILL RATING")
                                .font(GameTheme.captionFont)
                                .foregroundColor(GameTheme.textColorMuted)
                            
                            Text(String(format: "%.0f", gameViewModel.playerStats.skill))
                                .font(.system(size: 36, weight: .bold, design: .rounded))
                                .foregroundColor(GameTheme.accentPurple)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .panelBackground()
                        .padding(.horizontal)
                        
                        // Match History
                        if !gameViewModel.matchHistory.isEmpty {
                            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                                Text("RECENT MATCHES")
                                    .font(GameTheme.headerFont)
                                    .foregroundColor(.white)
                                    .padding(.horizontal)
                                
                                ForEach(gameViewModel.matchHistory.suffix(10).reversed()) { result in
                                    MatchHistoryRow(result: result)
                                        .padding(.horizontal)
                                }
                            }
                        }
                        
                        // Reset Button
                        Button(action: {
                            gameViewModel.resetProgress()
                        }) {
                            Text("RESET PROGRESS")
                                .font(GameTheme.bodyFont)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: GameTheme.buttonHeight)
                                .background(GameTheme.accentRed)
                                .cornerRadius(GameTheme.buttonCornerRadius)
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                    .padding(.vertical)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

// MARK: - Stat Card Component
struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: GameTheme.smallSpacing) {
            Text(title)
                .font(GameTheme.captionFont)
                .foregroundColor(GameTheme.textColorMuted)
            
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .panelBackground()
    }
}

// MARK: - Match History Row
struct MatchHistoryRow: View {
    let result: MatchResult
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(result.mapName)
                    .font(GameTheme.bodyFont)
                    .foregroundColor(.white)
                
                Text(result.date, style: .date)
                    .font(GameTheme.captionFont)
                    .foregroundColor(GameTheme.textColorMuted)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(result.kills)K / \(result.deaths)D")
                    .font(GameTheme.bodyFont)
                    .foregroundColor(.white)
                
                Text("+\(result.creditsEarned) credits")
                    .font(GameTheme.captionFont)
                    .foregroundColor(GameTheme.accentOrange)
            }
        }
        .padding()
        .panelBackground()
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
            .environmentObject(GameViewModel())
    }
}