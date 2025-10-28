//
//  BottomBar.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Bottom Bar Component
struct BottomBar: View {
    let currentFloor: Int
    let showIndex: Bool
    let motionManager: MotionManager
    let onNotesPressed: () -> Void
    let onSelectLevelPressed: () -> Void
    
    private let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    var body: some View {
        VStack {
            Spacer()
            
            ZStack {
                // Gradient background
                LinearGradient(
                    gradient: Gradient(stops: [
                        Gradient.Stop(color: Color(red: 0.1, green: 0.02, blue: 0.02).opacity(0), location: 0.00),
                        Gradient.Stop(color: Color(red: 0.1, green: 0.02, blue: 0.02).opacity(0), location: 1.00)
                    ]),
                    startPoint: UnitPoint(x: 0.5, y: 0),
                    endPoint: UnitPoint(x: 0.5, y: 1)
                )
                .frame(height: 120)
                
                // Content
                HStack(spacing: 10) {
                    // Left side - Map name with typewriter
                    HStack(spacing: 0) {
                        TypewriterText(
                            "CHOI LABS / ",
                            textJapanese: "チョイ研究所 / ",
                            font: .system(size: 22, weight: .heavy, design: .monospaced),
                            color: .white,
                            speed: 15
                        )
                        
                        TypewriterText(
                            floorName(for: currentFloor),
                            textJapanese: floorNameJapanese(for: currentFloor),
                            font: .system(size: 22, weight: .heavy, design: .monospaced),
                            color: .white,
                            speed: 15
                        )
                    }
                    .textCase(.uppercase)
                    .kerning(1.6)
                    
                    Spacer()
                    
                    // Right side - Buttons
                    HStack(spacing: 10) {
                        // View Notes button
                        Button(action: {
                            haptic.impactOccurred()
                            onNotesPressed()
                        }) {
                            Text("VIEW NOTES")
                                .font(.system(size: 16, weight: .bold, design: .monospaced))
                                .foregroundColor(.darkBorder)
                                .textCase(.uppercase)
                                .frame(width: 148, height: 48)
                                .background(Color.coralRed)
                                .overlay(
                                    Rectangle()
                                        .stroke(Color.darkBorder, lineWidth: 2)
                                )
                        }
                        
                        // Select Level button
                        Button(action: {
                            haptic.impactOccurred()
                            onSelectLevelPressed()
                        }) {
                            if showIndex {
                                HStack(spacing: 10) {
                                    Text("CLOSE")
                                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                                        .foregroundColor(.coralRed)
                                    
                                    Image(systemName: "xmark")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.coralRed)
                                }
                                .textCase(.uppercase)
                                .frame(width: 148, height: 48)
                                .background(Color(red: 0x54/255, green: 0x13/255, blue: 0x14/255))
                                .overlay(
                                    Rectangle()
                                        .stroke(Color.coralRed, lineWidth: 2)
                                )
                            } else {
                                Text("SELECT LEVEL")
                                    .font(.system(size: 16, weight: .bold, design: .monospaced))
                                    .foregroundColor(.darkBorder)
                                    .textCase(.uppercase)
                                    .frame(width: 148, height: 48)
                                    .background(Color.coralRed)
                                    .overlay(
                                        Rectangle()
                                            .stroke(Color.darkBorder, lineWidth: 2)
                                    )
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 0)
            }
            .chromaticAberration(strength: 0.5, pitch: motionManager.pitch, roll: motionManager.roll)
        }
    }
    
    private func floorName(for floor: Int) -> String {
        switch floor {
        case 1: return "SURFACE"
        case 2: return "SURFACE ACCESS"
        case 3: return "LABS"
        case 4: return "MAINTENANCE"
        default: return ""
        }
    }
    
    private func floorNameJapanese(for floor: Int) -> String {
        switch floor {
        case 1: return "地表"
        case 2: return "地表アクセス"
        case 3: return "研究所"
        case 4: return "整備"
        default: return ""
        }
    }
}
