// GameModels.swift - Core game data structures

import Foundation

// MARK: - Weapon Model
struct Weapon: Identifiable, Codable {
    let id: String
    let name: String
    let damage: Int
    let fireRate: Double // shots per second
    let magazineSize: Int
    let reloadTime: Double
    let range: Double
    let zoomLevel: Double
    let category: WeaponCategory
    
    enum WeaponCategory: String, Codable {
        case pistol = "Pistol"
        case shotgun = "Shotgun"
        case rifle = "Rifle"
        case sniper = "Sniper"
        case rocket = "Rocket"
    }
}

// MARK: - Armor Model
struct Armor: Identifiable, Codable {
    let id: String
    let name: String
    let shieldStrength: Int
    let speed: Double
    let jumpHeight: Double
    let aquatics: Int // underwater movement capability
    let specialAbility: String?
    
    enum ArmorType: String, Codable {
        case standard = "Standard"
        case heavy = "Heavy"
        case lightweight = "Lightweight"
        case aquatic = "Aquatic"
    }
}

// MARK: - Player Stats
struct PlayerStats: Codable {
    var kills: Int = 0
    var deaths: Int = 0
    var wins: Int = 0
    var losses: Int = 0
    var credits: Int = 0
    var skill: Double = 1000.0
    var rank: Int = 1
    var level: Int = 1
    var experiencePoints: Int = 0
}

// MARK: - Match Result
struct MatchResult: Codable {
    let date: Date
    let mapName: String
    let kills: Int
    let deaths: Int
    let placement: Int // 1st, 2nd, 3rd, etc.
    let creditsEarned: Int
    let skillChange: Double
}

// MARK: - Game Settings
struct GameSettings: Codable {
    var enableZoom: Bool = true
    var enableAutoFire: Bool = true
    var sensitivity: Double = 1.0
    var soundEnabled: Bool = true
    var musicEnabled: Bool = true
    var hapticsEnabled: Bool = true
}