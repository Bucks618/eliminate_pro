# Eliminate Pro - Visual Design Reference

## Color Palette

### Primary Colors
- **Background**: Very dark gray/black (#0A0A0A)
- **Panel Background**: Dark gray with slight blue tint (#1A1A1F)
- **Text (Primary)**: White (#FFFFFF)
- **Text (Muted)**: Light gray (#B0B0B0)
- **Accent (Cyan)**: Bright cyan/teal (#00D4FF)
- **Accent (Orange)**: Bright orange (#FF6B35)
- **Success**: Green (#00FF00)
- **Danger**: Red (#FF0000)
- **Warning**: Yellow (#FFD700)

### Gradients
- **Button Gradient**: Linear gradient from cyan to blue
- **Background Gradient**: Subtle radial gradient from center

## Typography

### Font Families
- **Primary Font**: System font (San Francisco on iOS)
- **Weight**: Regular for body text, Bold for headers
- **Style**: Clean, modern, slightly condensed

### Font Sizes
- **Title Font**: 28pt, Bold
- **Header Font**: 20pt, Semibold
- **Body Font**: 16pt, Regular
- **Caption Font**: 14pt, Regular
- **Large Number Font**: 48pt, Bold (for rank/stats)

## UI Components

### Buttons
- **Shape**: Rounded rectangle with 12pt corner radius
- **Size**: Minimum 44pt height for touch targets
- **Colors**: 
  - Primary: Cyan background with white text
  - Secondary: Dark background with cyan border
  - Disabled: Gray background with muted text
- **Effects**: Subtle glow on active state

### Panels
- **Background**: Dark gray with 90% opacity
- **Border**: Thin cyan line (1pt)
- **Corner Radius**: 12pt
- **Shadow**: Subtle drop shadow for depth

### HUD Elements
- **Health Bar**: Horizontal bar, green fill with dark background
- **Shield Indicator**: Circular or horizontal, cyan fill
- **Ammo Counter**: Large numbers, white text
- **Timer**: Large numbers, turns red when < 60 seconds
- **Minimap**: Circular or square, top corner, semi-transparent

## Game Elements

### Weapons Visual Design
Each weapon should have distinct visual characteristics:

**Pistol**
- Compact silhouette
- Simple, clean lines
- Cyan accent lighting

**Shotgun**
- Wider profile
- Pump-action visible
- Orange accent lighting

**Assault Rifle**
- Balanced proportions
- Magazine visible
- Mixed cyan/orange accents

**Sniper Rifle**
- Long barrel
- Scope attachment
- Cyan accent with orange details

**Rocket Launcher**
- Large tube profile
- Visible warhead
- Orange accent lighting

### Armor Visual Design
Armor pieces should be visually distinct:

**Standard Suit**
- Balanced appearance
- Cyan accent lighting
- Standard bulk

**Heavy Suit**
- Bulkier profile
- Thicker plating
- Orange accent lighting
- Visible armor plates

**Lightweight Suit**
- Sleek, streamlined
- Minimal bulk
- Bright cyan accents
- Visible mobility enhancements

**Aquatic Suit**
- Streamlined for water
- Vent/fins visible
- Blue-cyan gradient accents
- Waterproof appearance

### Maps/Arenas

**Midnight**
- Dark urban environment
- Neon lighting accents
- Tight corridors
- Vertical elements

**Reactor**
- Industrial setting
- Exposed pipes and machinery
- Multiple levels
- Orange warning lights

**Facility**
- Clean laboratory aesthetic
- White/sterile surfaces
- Glass elements
- Bright lighting

**Outpost**
- Outdoor desert setting
- Sandy terrain
- Long sight lines
- Natural lighting

## Animations

### Transitions
- **Screen Transitions**: Slide from right (0.3s ease)
- **Modal Presentations**: Slide up from bottom (0.4s ease)
- **Button Presses**: Scale down to 0.95 then back (0.1s)

### Game Animations
- **Weapon Fire**: Muzzle flash + recoil
- **Hit Markers**: Quick scale up + fade out
- **Damage Numbers**: Float upward + fade out
- **Kill Confirmation**: Brief pause + flash

### Loading Animations
- **Loading Screen**: Pulsing logo
- **Progress Bar**: Smooth fill animation
- **Matchmaking**: Spinning indicator

## Iconography

### Icon Style
- **Style**: Minimal, line-based
- **Weight**: 1.5pt stroke
- **Color**: White or cyan based on context
- **Size**: 24pt standard, 32pt large

### Icon Set
- Settings: Gear icon
- Profile: Person icon
- Weapons: Gun silhouettes
- Armor: Suit silhouettes
- Maps: Map pin icons
- Leaderboard: Trophy icon
- Stats: Chart icons

## Visual Effects

### Particle Effects
- **Muzzle Flash**: Bright flash + smoke particles
- **Explosions**: Fire + debris particles
- **Water Splashes**: Blue particles
- **Hit Impacts**: Sparks/debris

### Lighting Effects
- **Ambient Lighting**: Subtle, colored based on map
- **Accent Lighting**: Cyan/orange on weapons/armor
- **Dynamic Lighting**: Explosions create light flash
- **Volumetric Lighting**: God rays in appropriate maps

### Post-Processing
- **Bloom**: Subtle glow on bright elements
- **Color Grading**: Slight blue tint for dark areas
- **Vignette**: Subtle darkening at edges
- **Motion Blur**: Minimal, only on fast movements

## Responsive Design

### iPhone Sizes
- **Compact (SE, 8)**: Simplified HUD, larger touch targets
- **Standard (12, 13, 14)**: Full HUD, standard spacing
- **Large (Pro Max, Plus)**: Enhanced HUD, additional info

### Safe Areas
- Respect notches and home indicators
- HUD elements positioned in safe areas
- Touch controls accessible without reaching

## Accessibility

### Color Blind Support
- Provide alternative color schemes
- Use patterns/textures in addition to color
- High contrast mode option

### Text Scaling
- Support Dynamic Type
- Minimum 16pt body text
- Scalable HUD elements

### Motion Sensitivity
- Option to reduce motion
- Disable animations option
- Static transitions option