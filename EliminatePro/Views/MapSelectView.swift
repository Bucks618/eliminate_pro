// MapSelectView.swift - Map selection screen

import SwiftUI

struct MapSelectView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                GameTheme.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: GameTheme.mediumSpacing) {
                        Text("SELECT MAP")
                            .font(GameTheme.titleFont)
                            .foregroundColor(.white)
                            .padding()
                        
                        ForEach(GameData.defaultMaps) { map in
                            MapCard(map: map) {
                                gameViewModel.startMatch(map: map)
                                gameViewModel.navigate(to: .inGame)
                            }
                        }
                    }
                    .padding()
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

// MARK: - Map Card Component
struct MapCard: View {
    let map: MapInfo
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(map.name)
                            .font(GameTheme.headerFont)
                            .foregroundColor(.white)
                        
                        Text(map.mapDescription)
                            .font(GameTheme.bodyFont)
                            .foregroundColor(GameTheme.textColorMuted)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(GameTheme.accentCyan)
                        .font(.title3)
                }
                
                Divider()
                    .background(GameTheme.textColorMuted)
                
                HStack {
                    Label("\(map.minPlayers)-\(map.maxPlayers) players", systemImage: "person.3")
                        .font(GameTheme.captionFont)
                        .foregroundColor(GameTheme.accentCyan)
                    
                    Spacer()
                    
                    Text("5:00")
                        .font(GameTheme.captionFont)
                        .foregroundColor(GameTheme.textColorMuted)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .panelBackground()
        }
    }
}

struct MapSelectView_Previews: PreviewProvider {
    static var previews: some View {
        MapSelectView()
            .environmentObject(GameViewModel())
    }
}