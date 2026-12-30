// AudioManager.swift - Centralized audio management

import Foundation
import AVFoundation
import SwiftUI

class AudioManager: ObservableObject {
    static let shared = AudioManager()
    
    // MARK: - Published Properties
    @Published var soundEnabled = true
    @Published var musicEnabled = true
    @Published var masterVolume: Float = 1.0
    @Published var musicVolume: Float = 0.7
    @Published var soundVolume: Float = 1.0
    
    // MARK: - Private Properties
    private var soundPlayers: [String: AVAudioPlayer] = [:]
    private var musicPlayer: AVAudioPlayer?
    private var audioSession: AVAudioSession?
    
    // MARK: - Singleton
    private init() {
        setupAudioSession()
    }
    
    // MARK: - Audio Session Setup
    private func setupAudioSession() {
        audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession?.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try audioSession?.setActive(true)
        } catch {
            print("Failed to setup audio session: \(error)")
        }
    }
    
    // MARK: - Sound Effects
    func playSound(_ name: String) {
        guard soundEnabled else { return }
        
        // Check if sound is already loaded
        if let player = soundPlayers[name] {
            player.currentTime = 0
            player.play()
            return
        }
        
        // Load sound file
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else {
            print("Sound file not found: \(name)")
            return
        }
        
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.volume = soundVolume * masterVolume
            player.prepareToPlay()
            player.play()
            soundPlayers[name] = player
        } catch {
            print("Failed to load sound \(name): \(error)")
        }
    }
    
    // MARK: - Weapon Sounds
    func playWeaponFire(_ weaponId: String) {
        playSound("\(weaponId)_fire")
    }
    
    func playWeaponReload(_ weaponId: String) {
        playSound("\(weaponId)_reload")
    }
    
    // MARK: - Hit Feedback
    func playHitMarker() {
        playSound("hit_marker")
    }
    
    func playKillConfirm() {
        playSound("kill_confirm")
    }
    
    func playHeadshot() {
        playSound("headshot")
    }
    
    // MARK: - Environment
    func playFootsteps(surface: String) {
        playSound("footsteps_\(surface)")
    }
    
    func playWaterSplash() {
        playSound("water_splash")
    }
    
    func playExplosion() {
        playSound("explosion")
    }
    
    // MARK: - UI Sounds
    func playButtonTap() {
        playSound("button_tap")
    }
    
    func playMatchStart() {
        playSound("match_start")
    }
    
    func playMatchEnd() {
        playSound("match_end")
    }
    
    func playCreditEarned() {
        playSound("credit_earned")
    }
    
    // MARK: - Music
    func playMusic(_ name: String) {
        guard musicEnabled else { return }
        
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else {
            print("Music file not found: \(name)")
            return
        }
        
        do {
            musicPlayer = try AVAudioPlayer(contentsOf: url)
            musicPlayer?.volume = musicVolume * masterVolume
            musicPlayer?.numberOfLoops = -1 // Loop indefinitely
            musicPlayer?.prepareToPlay()
            musicPlayer?.play()
        } catch {
            print("Failed to load music \(name): \(error)")
        }
    }
    
    func stopMusic() {
        musicPlayer?.stop()
        musicPlayer = nil
    }
    
    // MARK: - Volume Control
    func updateVolumes() {
        // Update all sound players
        for (_, player) in soundPlayers {
            player.volume = soundVolume * masterVolume
        }
        
        // Update music player
        musicPlayer?.volume = musicVolume * masterVolume
    }
    
    // MARK: - Preload Sounds
    func preloadSounds(_ names: [String]) {
        for name in names {
            guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else {
                continue
            }
            
            do {
                let player = try AVAudioPlayer(contentsOf: url)
                player.volume = soundVolume * masterVolume
                player.prepareToPlay()
                soundPlayers[name] = player
            } catch {
                print("Failed to preload sound \(name): \(error)")
            }
        }
    }
}

// MARK: - Sound Asset Names
enum SoundAsset {
    // Weapons
    static let pistolFire = "pistol_fire"
    static let pistolReload = "pistol_reload"
    static let shotgunFire = "shotgun_fire"
    static let shotgunReload = "shotgun_reload"
    static let rifleFire = "rifle_fire"
    static let rifleReload = "rifle_reload"
    static let sniperFire = "sniper_fire"
    static let sniperReload = "sniper_reload"
    static let rocketFire = "rocket_fire"
    
    // Hit feedback
    static let hitMarker = "hit_marker"
    static let killConfirm = "kill_confirm"
    static let headshot = "headshot"
    
    // Environment
    static let footstepsMetal = "footsteps_metal"
    static let footstepsConcrete = "footsteps_concrete"
    static let waterSplash = "water_splash"
    static let explosion = "explosion"
    
    // UI
    static let buttonTap = "button_tap"
    static let matchStart = "match_start"
    static let matchEnd = "match_end"
    static let creditEarned = "credit_earned"
    
    // All sounds for preloading
    static let allSounds = [
        pistolFire, pistolReload,
        shotgunFire, shotgunReload,
        rifleFire, rifleReload,
        sniperFire, sniperReload,
        rocketFire,
        hitMarker, killConfirm, headshot,
        footstepsMetal, footstepsConcrete, waterSplash, explosion,
        buttonTap, matchStart, matchEnd, creditEarned
    ]
}