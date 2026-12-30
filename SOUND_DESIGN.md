# Eliminate Pro - Sound Design Reference

## Audio Categories

### 1. Weapon Sounds
Each weapon needs distinct audio feedback:

**Pistol**
- Fire: Short, crisp pop sound
- Reload: Magazine swap click
- Empty click: Dry click when out of ammo

**Shotgun**
- Fire: Deep boom with spread
- Reload: Pump-action sound
- Empty click: Heavy mechanical click

**Assault Rifle**
- Fire: Rapid-fire mechanical sound
- Reload: Magazine release and insert
- Empty click: Sharp click

**Sniper Rifle**
- Fire: Loud crack with echo
- Reload: Bolt-action cycle
- Empty click: Heavy bolt click

**Rocket Launcher**
- Fire: Deep launch whoosh
- Reload: Heavy magazine load
- Empty click: Solid mechanical click

### 2. Hit Feedback
- **Hit marker (damage)**: Quick high-pitched blip
- **Hit marker (kill)**: Deeper confirmation sound
- **Headshot**: Distinct sharp crack
- **Shield hit**: Electrical/buzz sound
- **Armor hit**: Metallic impact

### 3. Environmental Sounds
- **Footsteps**: Distinct per surface type
  - Metal: Clanking steps
  - Concrete: Solid thuds
  - Water: Splashing sounds
- **Jump**: Whoosh + landing thud
- **Water entry/exit**: Splash sounds
- **Rocket explosion**: Deep boom with debris
- **Ambient**: Low background hum (varies by map)

### 4. UI Sounds
- **Button tap**: Subtle click
- **Menu navigation**: Soft swipe sound
- **Match start**: Air horn/trumpet
- **Match end**: Victory/defeat sting
- **Level up**: Ascending chime
- **Credit earned**: Coin pickup sound

### 5. Voice Lines (Optional)
- **Match start**: "Round starts now"
- **Kill streak**: "Double kill", "Triple kill", etc.
- **Low health**: Warning beep
- **Match end**: "Match over"

## Implementation Notes

### Audio Files Required
```
Sounds/
├── Weapons/
│   ├── pistol_fire.mp3
│   ├── pistol_reload.mp3
│   ├── shotgun_fire.mp3
│   ├── shotgun_reload.mp3
│   ├── rifle_fire.mp3
│   ├── rifle_reload.mp3
│   ├── sniper_fire.mp3
│   ├── sniper_reload.mp3
│   └── rocket_fire.mp3
├── HitFeedback/
│   ├── hit_marker.mp3
│   ├── kill_confirm.mp3
│   ├── headshot.mp3
│   └── shield_hit.mp3
├── Environment/
│   ├── footsteps_metal.mp3
│   ├── footsteps_concrete.mp3
│   ├── water_splash.mp3
│   └── explosion.mp3
└── UI/
    ├── button_tap.mp3
    ├── match_start.mp3
    ├── match_end.mp3
    └── credit_earned.mp3
```

### Audio Manager Architecture
```swift
class AudioManager: ObservableObject {
    static let shared = AudioManager()
    
    @Published var soundEnabled = true
    @Published var musicEnabled = true
    @Published var masterVolume: Float = 1.0
    @Published var musicVolume: Float = 0.7
    @Published var soundVolume: Float = 1.0
    
    private var soundPlayers: [String: AVAudioPlayer] = [:]
    private var musicPlayer: AVAudioPlayer?
    
    func playSound(_ name: String) {
        guard soundEnabled else { return }
        // Play sound effect
    }
    
    func playMusic(_ name: String) {
        guard musicEnabled else { return }
        // Play background music
    }
}
```

### Sound Triggers
- **Weapon fire**: Call on shoot()
- **Hit feedback**: Call on hit registration
- **Footsteps**: Call on player movement
- **UI sounds**: Call on button taps
- **Match events**: Call on match start/end

## Music Tracks
- **Menu**: Ambient electronic, calm
- **Match**: Tense, driving beat
- **Victory**: Triumphant ascending melody
- **Defeat**: Somber descending melody

## Audio Settings
- Master volume slider
- Music volume slider
- Sound effects volume slider
- Enable/disable toggles for each category