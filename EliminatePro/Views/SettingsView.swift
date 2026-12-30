// SettingsView.swift - Game settings screen

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @EnvironmentObject var audioManager: AudioManager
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
                        
                        // Audio Settings Group
                        VStack(spacing: 0) {
                            SettingToggle(title: "Sound Effects", isOn: $audioManager.soundEnabled)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Music", isOn: $audioManager.musicEnabled)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Haptics", isOn: $gameViewModel.gameSettings.hapticsEnabled)
                        }
                        .panelBackground()
                        .padding(.horizontal)
                        
                        // Audio Volume Sliders
                        VStack(spacing: GameTheme.mediumSpacing) {
                            Text("AUDIO VOLUME")
                                .font(GameTheme.bodyFont)
                                .foregroundColor(GameTheme.textColorMuted)
                                .padding(.top)
                            
                            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                                Text("Master Volume")
                                    .font(GameTheme.bodyFont)
                                    .foregroundColor(.white)
                                
                                Slider(value: $audioManager.masterVolume, in: 0...1.0)
                                    .accentColor(GameTheme.accentCyan)
                            }
                            
                            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                                Text("Sound Effects")
                                    .font(GameTheme.bodyFont)
                                    .foregroundColor(.white)
                                
                                Slider(value: $audioManager.soundVolume, in: 0...1.0)
                                    .accentColor(GameTheme.accentCyan)
                            }
                            
                            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                                Text("Music")
                                    .font(GameTheme.bodyFont)
                                    .foregroundColor(.white)
                                
                                Slider(value: $audioManager.musicVolume, in: 0...1.0)
                                    .accentColor(GameTheme.accentCyan)
                            }
                        }
                        .padding()
                        .panelBackground()
                        .padding(.horizontal)
                        
                        // Game Settings Group
                        VStack(spacing: 0) {
                            SettingToggle(title: "Enable Zoom", isOn: $gameViewModel.gameSettings.enableZoom)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
                            
                            SettingToggle(title: "Auto Fire", isOn: $gameViewModel.gameSettings.enableAutoFire)
                            Divider().background(GameTheme.textColorMuted).padding(.leading)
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
            .onDisappear {
                // Update audio volumes when leaving settings
                audioManager.updateVolumes()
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