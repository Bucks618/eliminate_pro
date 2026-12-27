// ContentView.swift - Main navigation root view

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    
    var body: some View {
        Group {
            switch gameViewModel.currentScreen {
            case .mainMenu:
                MainMenuView()
            case .profile:
                ProfileView()
            case .loadout:
                LoadoutView()
            case .mapSelect:
                MapSelectView()
            case .inGame:
                GameView()
            case .matchResult:
                MatchResultView()
            case .settings:
                SettingsView()
            case .leaderboard:
                LeaderboardView()
            }
        }
        .background(GameTheme.background)
        .preferredColorScheme(.dark)
    }
}

// MARK: - Main Menu View
struct MainMenuView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                GameTheme.background.ignoresSafeArea()
                
                VStack(spacing: GameTheme.largeSpacing) {
                    Spacer()
                    
                    // Game Logo/Title
                    VStack(spacing: GameTheme.smallSpacing) {
                        Text("ELIMINATE")
                            .font(.system(size: 48, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("PRO")
                            .font(.system(size: 64, weight: .black, design: .rounded))
                            .foregroundColor(GameTheme.accentCyan)
                            .shadow(color: GameTheme.accentCyan, radius: 10)
                    }
                    
                    Spacer()
                    
                    // Menu Buttons
                    VStack(spacing: GameTheme.mediumSpacing) {
                        MenuButton(title: "QUICK MATCH", icon: "play.fill", color: GameTheme.accentGreen) {
                            gameViewModel.navigate(to: .mapSelect)
                        }
                        
                        MenuButton(title: "LOADOUT", icon: "wrench.and.screwdriver.fill", color: GameTheme.accentOrange) {
                            gameViewModel.navigate(to: .loadout)
                        }
                        
                        MenuButton(title: "PROFILE", icon: "person.fill", color: GameTheme.accentPurple) {
                            gameViewModel.navigate(to: .profile)
                        }
                        
                        MenuButton(title: "LEADERBOARD", icon: "trophy.fill", color: GameTheme.accentCyan) {
                            gameViewModel.navigate(to: .leaderboard)
                        }
                        
                        MenuButton(title: "SETTINGS", icon: "gearshape.fill", color: GameTheme.textColorMuted) {
                            gameViewModel.navigate(to: .settings)
                        }
                    }
                    .padding(.horizontal, GameTheme.largeSpacing)
                    
                    Spacer()
                    
                    // Version Info
                    Text("v1.0.0")
                        .font(GameTheme.captionFont)
                        .foregroundColor(GameTheme.textColorMuted)
                        .padding(.bottom)
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

// MARK: - Menu Button Component
struct MenuButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .frame(width: 30)
                
                Text(title)
                    .font(GameTheme.headerFont)
                    .fontWeight(.bold)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: GameTheme.buttonHeight)
            .background(color)
            .cornerRadius(GameTheme.buttonCornerRadius)
            .shadow(color: color.opacity(0.5), radius: 5, x: 0, y: 2)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(GameViewModel())
    }
}