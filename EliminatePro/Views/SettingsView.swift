// SettingsView.swift - Game settings screen

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                GameTheme.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: GameTheme.mediumSpacing) {
                        Text("SETTINGS")
                            .font(GameTheme.titleFont)
                            .foregroundColor(.white)
                            .padding()
                        
                        // Settings Group
                        VStack(spacing: 0) {
                            SettingToggle(title: "Enable Zoom", isOn: $gameViewModel.gameSettings.enableZoom)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Auto Fire", isOn: $gameViewModel.gameSettings.enableAutoFire)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Sound", isOn: $gameViewModel.gameSettings.soundEnabled)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Music", isOn: $gameViewModel.gameSettings.musicEnabled)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Haptics", isOn: $gameViewModel.gameSettings.hapticsEnabled)
                        }
                        .panelBackground()
                        .padding(.horizontal)
                        
                        // Sensitivity Slider
                        VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                            Text("Look Sensitivity")
                                .font(GameTheme.bodyFont)
                                .foregroundColor(.white)
                            
                            Slider(value: $gameViewModel.gameSettings.sensitivity, in: 0.5...3.0)
                                .accentColor(GameTheme.accentCyan)
                        }
                        .padding()
                        .panelBackground()
                        .padding(.horizontal)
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

// MARK: - Setting Toggle Component
struct SettingToggle: View {
    let title: String
    @Binding var isOn: Bool
    
    var body: some View {
        Toggle(isOn: $isOn) {
            Text(title)
                .font(GameTheme.bodyFont)
                .foregroundColor(.white)
        }
        .toggleStyle(SwitchToggleStyle(tint: GameTheme.accentCyan))
        .padding()
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(GameViewModel())
    }
}