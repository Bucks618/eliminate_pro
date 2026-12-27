// LeaderboardView.swift - Leaderboard and rankings screen

import SwiftUI

struct LeaderboardView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                GameTheme.background.ignoresSafeArea()
                
                VStack(spacing: GameTheme.mediumSpacing) {
                    Text("LEADERBOARD")
                        .font(GameTheme.titleFont)
                        .foregroundColor(.white)
                        .padding()
                    
                    // Your Ranking
                    VStack(spacing: GameTheme.smallSpacing) {
                        Text("YOUR RANK")
                            .font(GameTheme.captionFont)
                            .foregroundColor(GameTheme.textColorMuted)
                        
                        Text("#\(gameViewModel.playerStats.rank)")
                            .font(.system(size: 48, weight: .black, design: .rounded))
                            .foregroundColor(GameTheme.accentCyan)
                            .shadow(color: GameTheme.accentCyan, radius: 10)
                        
                        Text("Skill Rating: \(String(format: "%.0f", gameViewModel.playerStats.skill))")
                            .font(GameTheme.bodyFont)
                            .foregroundColor(GameTheme.textColorMuted)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .panelBackground()
                    .padding(.horizontal)
                    
                    // Placeholder leaderboard
                    VStack(spacing: GameTheme.smallSpacing) {
                        ForEach(0..<10, id: \.self) { index in
                            LeaderboardRow(rank: index + 1, name: "Player \(index + 1)", skill: 1200 - (index * 50), isCurrentUser: index == 0)
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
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

// MARK: - Leaderboard Row Component
struct LeaderboardRow: View {
    let rank: Int
    let name: String
    let skill: Double
    let isCurrentUser: Bool
    
    var body: some View {
        HStack {
            Text("#\(rank)")
                .font(GameTheme.bodyFont)
                .fontWeight(.bold)
                .foregroundColor(isCurrentUser ? GameTheme.accentCyan : GameTheme.textColorMuted)
                .frame(width: 40)
            
            Text(name)
                .font(GameTheme.bodyFont)
                .foregroundColor(isCurrentUser ? .white : GameTheme.textColor)
            
            Spacer()
            
            Text(String(format: "%.0f", skill))
                .font(GameTheme.bodyFont)
                .foregroundColor(isCurrentUser ? GameTheme.accentCyan : GameTheme.textColorMuted)
        }
        .padding()
        .background(isCurrentUser ? GameTheme.accentCyan.opacity(0.2) : GameTheme.panelBackground)
        .cornerRadius(GameTheme.cornerRadius)
    }
}

struct LeaderboardView_Previews: PreviewProvider {
    static var previews: some View {
        LeaderboardView()
            .environmentObject(GameViewModel())
    }
}