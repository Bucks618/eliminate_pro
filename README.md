# Eliminate Pro iOS - Preliminary Build

A SwiftUI recreation of the classic iOS first-person shooter **Eliminate Pro** by ngmoco.

## Features (Preliminary)
- ✅ SwiftUI-based UI matching original game's dark aesthetic
- ✅ Main menu, profile, loadout, map selection, gameplay, match results, settings, leaderboard screens
- ✅ Weapon system (pistol, shotgun, rifle, sniper, rocket launcher)
- ✅ Armor system (standard, heavy, lightweight, aquatic)
- ✅ Game engine skeleton with touch controls
- ✅ SceneKit 3D view foundation
- ✅ Player stats tracking (kills, deaths, wins, losses, credits, skill rating)
- ✅ Match history

## Requirements
- iOS 14.0+
- Xcode 13+
- Swift 5.5+

## Building

1. Open `EliminatePro.xcodeproj` in Xcode
2. Select your target device or simulator
3. Press ⌘R to build and run

## Project Structure
```
EliminatePro/
├── EliminateProApp.swift        # App entry point
├── GameTheme.swift              # Colors, fonts, spacing constants
├── GameEngine.swift             # Game logic and physics
├── Models/
│   ├── GameModels.swift         # Core data structures
│   └── GameData.swift           # Default weapons, armor, maps
├── ViewModels/
│   └── GameViewModel.swift      # Main game state management
├── Views/
│   ├── ContentView.swift         # Main navigation root
│   ├── MainMenuView.swift       # Main menu (in ContentView.swift)
│   ├── ProfileView.swift        # Player stats and history
│   ├── LoadoutView.swift        # Weapon/armor selection
│   ├── MapSelectView.swift      # Map picker
│   ├── GameView.swift           # In-game HUD and controls
│   ├── Game3DView.swift         # SceneKit rendering
│   ├── MatchResultView.swift    # Post-match screen
│   ├── SettingsView.swift       # Game settings
│   └── LeaderboardView.swift   # Rankings
└── Resources/
    └── Assets.xcassets          # App icon, colors, etc.
```

## Architecture
- **MVVM**: Models for data structures, ViewModels for state, Views for UI
- **SwiftUI**: Modern declarative UI framework
- **SceneKit**: 3D rendering for gameplay
- **Combine**: Reactive game state updates

## Next Steps
- [ ] Implement actual 3D maps (currently just a floor plane)
- [ ] Add bot AI for offline matches
- [ ] Implement weapon ballistics and hit detection
- [ ] Add armor abilities (double jump, underwater movement, etc.)
- [ ] Create additional maps (Midnight, Reactor, Facility, Outpost)
- [ ] Add sound and haptic feedback
- [ ] Implement proper skill rating algorithm (Elo system)
- [ ] Add credits economy and shop
- [ ] Polish animations and transitions

## Original Game Reference
- **Developer**: ngmoco
- **Released**: December 6, 2009
- **Genre**: First-person shooter
- **Platform**: iOS
- **App Store ID**: 318760264
- **Scored by**: Yannis Brown

---

This is a preliminary build focused on establishing the core architecture and UI. The 3D gameplay is minimal (just a floor plane) and needs to be built out with proper maps, AI, and game logic.