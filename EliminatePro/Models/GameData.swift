// GameData.swift - Default weapons, armor, and maps

import Foundation

enum GameData {
    // MARK: - Weapons
    static let defaultWeapons: [Weapon] = [
        Weapon(id: "pistol", name: "Pistol", damage: 20, fireRate: 4.0, magazineSize: 12, reloadTime: 1.5, range: 30, zoomLevel: 1.0, category: .pistol),
        Weapon(id: "shotgun", name: "Shotgun", damage: 15, fireRate: 1.5, magazineSize: 6, reloadTime: 2.5, range: 15, zoomLevel: 1.0, category: .shotgun),
        Weapon(id: "rifle", name: "Assault Rifle", damage: 25, fireRate: 6.0, magazineSize: 30, reloadTime: 2.0, range: 40, zoomLevel: 1.5, category: .rifle),
        Weapon(id: "sniper", name: "Sniper Rifle", damage: 80, fireRate: 0.8, magazineSize: 5, reloadTime: 3.0, range: 100, zoomLevel: 3.0, category: .sniper),
        Weapon(id: "rocket", name: "Rocket Launcher", damage: 100, fireRate: 0.5, magazineSize: 4, reloadTime: 4.0, range: 50, zoomLevel: 1.0, category: .rocket)
    ]
    
    // MARK: - Armor
    static let defaultArmor: [Armor] = [
        Armor(id: "standard", name: "Standard Suit", shieldStrength: 100, speed: 5.0, jumpHeight: 2.0, aquatics: 0, specialAbility: nil, armorType: .standard),
        Armor(id: "heavy", name: "Heavy Suit", shieldStrength: 150, speed: 4.0, jumpHeight: 1.5, aquatics: 0, specialAbility: "Damage Reduction", armorType: .heavy),
        Armor(id: "lightweight", name: "Lightweight Suit", shieldStrength: 75, speed: 6.5, jumpHeight: 3.0, aquatics: 0, specialAbility: "Double Jump", armorType: .lightweight),
        Armor(id: "aquatic", name: "Aquatic Suit", shieldStrength: 90, speed: 5.5, jumpHeight: 2.0, aquatics: 100, specialAbility: "Underwater Movement", armorType: .aquatic)
    ]
    
    // MARK: - Maps
    static let defaultMaps: [MapInfo] = [
        MapInfo(id: "midnight", name: "Midnight", description: "Dark urban environment", minPlayers: 2, maxPlayers: 8),
        MapInfo(id: "reactor", name: "Reactor", description: "Industrial facility", minPlayers: 2, maxPlayers: 8),
        MapInfo(id: "facility", name: "Facility", description: "Clean laboratory setting", minPlayers: 2, maxPlayers: 8),
        MapInfo(id: "outpost", name: "Outpost", description: "Desert installation", minPlayers: 2, maxPlayers: 8)
    ]
}

// MARK: - Map Info Structure
struct MapInfo: Identifiable, Codable {
    let id: String
    let name: String
    let mapDescription: String
    let minPlayers: Int
    let maxPlayers: Int
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case mapDescription = "description"
        case minPlayers, maxPlayers
    }
    
    init(id: String, name: String, description: String, minPlayers: Int, maxPlayers: Int) {
        self.id = id
        self.name = name
        self.mapDescription = description
        self.minPlayers = minPlayers
        self.maxPlayers = maxPlayers
    }
}

// Extension to add armorType to Armor
extension Armor {
    var armorType: ArmorType {
        switch id {
        case "standard": return .standard
        case "heavy": return .heavy
        case "lightweight": return .lightweight
        case "aquatic": return .aquatic
        default: return .standard
        }
    }
}