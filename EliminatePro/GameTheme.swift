# Eliminate Pro - GameTheme.swift
// Centralized theme and design system for Eliminate Pro

import SwiftUI

struct GameTheme {
    // MARK: - Colors
    static let background = Color(red: 0.04, green: 0.04, blue: 0.06) // #0A0A0F
    static let panelBackground = Color(red: 0.10, green: 0.10, blue: 0.12) // #1A1A1F
    static let textColor = Color.white
    static let textColorMuted = Color(red: 0.69, green: 0.69, blue: 0.69) // #B0B0B0
    
    // Accent Colors
    static let accentCyan = Color(red: 0.0, green: 0.83, blue: 1.0) // #00D4FF
    static let accentOrange = Color(red: 1.0, green: 0.42, blue: 0.21) // #FF6B35
    static let accentGreen = Color(red: 0.0, green: 1.0, blue: 0.0) // #00FF00
    static let accentRed = Color(red: 1.0, green: 0.0, blue: 0.0) // #FF0000
    static let accentYellow = Color(red: 1.0, green: 0.84, blue: 0.0) // #FFD700
    static let accentPurple = Color(red: 0.6, green: 0.4, blue: 1.0) // #9966FF
    
    // MARK: - Spacing
    static let smallSpacing: CGFloat = 8
    static let mediumSpacing: CGFloat = 16
    static let largeSpacing: CGFloat = 24
    
    // MARK: - Typography
    static let titleFont = Font.system(size: 28, weight: .bold, design: .rounded)
    static let headerFont = Font.system(size: 20, weight: .semibold, design: .rounded)
    static let bodyFont = Font.system(size: 16, weight: .regular, design: .rounded)
    static let captionFont = Font.system(size: 14, weight: .regular, design: .rounded)
    static let largeNumberFont = Font.system(size: 48, weight: .bold, design: .rounded)
    
    // MARK: - Dimensions
    static let buttonHeight: CGFloat = 50
    static let buttonCornerRadius: CGFloat = 12
    static let cornerRadius: CGFloat = 12
    static let borderWidth: CGFloat = 1
    
    // MARK: - Effects
    static let shadowRadius: CGFloat = 5
    static let glowRadius: CGFloat = 10
}

// MARK: - View Modifiers
extension View {
    func panelBackground() -> some View {
        self
            .background(GameTheme.panelBackground)
            .cornerRadius(GameTheme.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: GameTheme.cornerRadius)
                    .stroke(GameTheme.accentCyan.opacity(0.3), lineWidth: GameTheme.borderWidth)
            )
    }
    
    func gameButtonStyle() -> some View {
        self
            .frame(maxWidth: .infinity)
            .frame(height: GameTheme.buttonHeight)
            .background(GameTheme.accentCyan)
            .cornerRadius(GameTheme.buttonCornerRadius)
            .shadow(color: GameTheme.accentCyan.opacity(0.5), radius: GameTheme.shadowRadius, x: 0, y: 2)
    }
}