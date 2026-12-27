// LoadoutView.swift - Weapon and armor selection

import SwiftUI

struct LoadoutView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedTab: LoadoutTab = .weapons
    
    enum LoadoutTab {
        case weapons, armor
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                GameTheme.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Tab Selector
                    HStack(spacing: 0) {
                        TabButton(title: "WEAPONS", isSelected: selectedTab == .weapons) {
                            selectedTab = .weapons
                        }
                        
                        TabButton(title: "ARMOR", isSelected: selectedTab == .armor) {
                            selectedTab = .armor
                        }
                    }
                    .background(GameTheme.panelBackground)
                    
                    // Content
                    ScrollView {
                        VStack(spacing: GameTheme.mediumSpacing) {
                            if selectedTab == .weapons {
                                weaponList
                            } else {
                                armorList
                            }
                        }
                        .padding()
                    }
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
        .onAppear {
            if gameViewModel.selectedWeapon == nil {
                gameViewModel.selectedWeapon = GameData.defaultWeapons[0]
            }
            if gameViewModel.selectedArmor == nil {
                gameViewModel.selectedArmor = GameData.defaultArmor[0]
            }
        }
    }
    
    private var weaponList: some View {
        VStack(spacing: GameTheme.mediumSpacing) {
            ForEach(GameData.defaultWeapons) { weapon in
                WeaponCard(
                    weapon: weapon,
                    isSelected: gameViewModel.selectedWeapon?.id == weapon.id
                ) {
                    gameViewModel.selectedWeapon = weapon
                }
            }
        }
    }
    
    private var armorList: some View {
        VStack(spacing: GameTheme.mediumSpacing) {
            ForEach(GameData.defaultArmor) { armor in
                ArmorCard(
                    armor: armor,
                    isSelected: gameViewModel.selectedArmor?.id == armor.id
                ) {
                    gameViewModel.selectedArmor = armor
                }
            }
        }
    }
}

// MARK: - Tab Button Component
struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(GameTheme.bodyFont)
                .fontWeight(.bold)
                .foregroundColor(isSelected ? .white : GameTheme.textColorMuted)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(isSelected ? GameTheme.accentCyan : Color.clear)
        }
    }
}

// MARK: - Weapon Card Component
struct WeaponCard: View {
    let weapon: Weapon
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                HStack {
                    Text(weapon.name)
                        .font(GameTheme.headerFont)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(GameTheme.accentGreen)
                            .font(.title2)
                    }
                }
                
                Text(weapon.category.rawValue)
                    .font(GameTheme.captionFont)
                    .foregroundColor(GameTheme.accentCyan)
                
                Divider()
                    .background(GameTheme.textColorMuted)
                
                HStack(spacing: GameTheme.largeSpacing) {
                    StatBadge(label: "DMG", value: "\(weapon.damage)")
                    StatBadge(label: "RATE", value: String(format: "%.1f/s", weapon.fireRate))
                    StatBadge(label: "MAG", value: "\(weapon.magazineSize)")
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(isSelected ? GameTheme.accentCyan.opacity(0.2) : GameTheme.panelBackground)
            .cornerRadius(GameTheme.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: GameTheme.cornerRadius)
                    .stroke(isSelected ? GameTheme.accentCyan : Color.clear, lineWidth: 2)
            )
        }
    }
}

// MARK: - Armor Card Component
struct ArmorCard: View {
    let armor: Armor
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: GameTheme.smallSpacing) {
                HStack {
                    Text(armor.name)
                        .font(GameTheme.headerFont)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(GameTheme.accentGreen)
                            .font(.title2)
                    }
                }
                
                Text(armor.armorType.rawValue)
                    .font(GameTheme.captionFont)
                    .foregroundColor(GameTheme.accentPurple)
                
                Divider()
                    .background(GameTheme.textColorMuted)
                
                HStack(spacing: GameTheme.largeSpacing) {
                    StatBadge(label: "SHIELD", value: "\(armor.shieldStrength)")
                    StatBadge(label: "SPEED", value: String(format: "%.1f", armor.speed))
                    StatBadge(label: "JUMP", value: String(format: "%.1f", armor.jumpHeight))
                }
                
                if let ability = armor.specialAbility {
                    Text(ability)
                        .font(GameTheme.captionFont)
                        .foregroundColor(GameTheme.accentOrange)
                        .padding(.top, 4)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(isSelected ? GameTheme.accentPurple.opacity(0.2) : GameTheme.panelBackground)
            .cornerRadius(GameTheme.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: GameTheme.cornerRadius)
                    .stroke(isSelected ? GameTheme.accentPurple : Color.clear, lineWidth: 2)
            )
        }
    }
}

// MARK: - Stat Badge Component
struct StatBadge: View {
    let label: String
    let value: String
    
    var body: some View {
        VStack(spacing: 2) {
            Text(label)
                .font(.system(size: 10, weight: .regular))
                .foregroundColor(GameTheme.textColorMuted)
            
            Text(value)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.white)
        }
    }
}

struct LoadoutView_Previews: PreviewProvider {
    static var previews: some View {
        LoadoutView()
            .environmentObject(GameViewModel())
    }
}