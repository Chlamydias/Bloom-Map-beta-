//
//  BottomBar.swift
//  Bloom Map
//
//  Bottom navigation bar with floor name and action buttons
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
                        Gradient.Stop(color: Color.selectedBackground.opacity(0), location: 0.00),
                        Gradient.Stop(color: Color.selectedBackground.opacity(0), location: 1.00)
                    ]),
                    startPoint: UnitPoint(x: 0.5, y: 0),
                    endPoint: UnitPoint(x: 0.5, y: 1)
                )
                .frame(height: Constants.Layout.bottomBarHeight)
                
                // Content
                HStack(spacing: 10) {
                    // Left side - Map name with typewriter
                    HStack(spacing: 0) {
                        TypewriterText(
                            "CHOI LABS / ",
                            textJapanese: "チョイ研究所 / ",
                            font: .system(
                                size: Constants.Typography.titleSize,
                                weight: Constants.Typography.heavyWeight,
                                design: .monospaced
                            ),
                            color: .white,
                            speed: Constants.Typewriter.fastSpeed
                        )
                        
                        TypewriterText(
                            floorName(for: currentFloor),
                            textJapanese: floorNameJapanese(for: currentFloor),
                            font: .system(
                                size: Constants.Typography.titleSize,
                                weight: Constants.Typography.heavyWeight,
                                design: .monospaced
                            ),
                            color: .white,
                            speed: Constants.Typewriter.fastSpeed
                        )
                    }
                    .textCase(.uppercase)
                    .kerning(Constants.Typography.titleKerning)
                    
                    Spacer()
                    
                    // Right side - Buttons
                    HStack(spacing: 10) {
                        // View Notes button
                        Button(action: {
                            haptic.impactOccurred()
                            onNotesPressed()
                        }) {
                            Text("VIEW NOTES")
                                .font(.system(
                                    size: Constants.Typography.bodySize,
                                    weight: Constants.Typography.boldWeight,
                                    design: .monospaced
                                ))
                                .foregroundColor(.darkBorder)
                                .textCase(.uppercase)
                                .frame(
                                    width: Constants.UI.buttonWidth,
                                    height: Constants.UI.buttonHeight
                                )
                                .background(Color.coralRed)
                                .overlay(
                                    Rectangle()
                                        .stroke(Color.darkBorder, lineWidth: Constants.UI.borderWidth)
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
                                        .font(.system(
                                            size: Constants.Typography.bodySize,
                                            weight: Constants.Typography.boldWeight,
                                            design: .monospaced
                                        ))
                                        .foregroundColor(.coralRed)
                                    
                                    Image(systemName: Constants.Assets.System.xmark)
                                        .font(.system(
                                            size: Constants.UI.closeIconSize,
                                            weight: Constants.Typography.boldWeight
                                        ))
                                        .foregroundColor(.coralRed)
                                }
                                .textCase(.uppercase)
                                .frame(
                                    width: Constants.UI.buttonWidth,
                                    height: Constants.UI.buttonHeight
                                )
                                .background(Color.selectedBackground)
                                .overlay(
                                    Rectangle()
                                        .stroke(Color.coralRed, lineWidth: Constants.UI.borderWidth)
                                )
                            } else {
                                Text("SELECT LEVEL")
                                    .font(.system(
                                        size: Constants.Typography.bodySize,
                                        weight: Constants.Typography.boldWeight,
                                        design: .monospaced
                                    ))
                                    .foregroundColor(.darkBorder)
                                    .textCase(.uppercase)
                                    .frame(
                                        width: Constants.UI.buttonWidth,
                                        height: Constants.UI.buttonHeight
                                    )
                                    .background(Color.coralRed)
                                    .overlay(
                                        Rectangle()
                                            .stroke(Color.darkBorder, lineWidth: Constants.UI.borderWidth)
                                    )
                            }
                        }
                    }
                }
                .padding(.horizontal, Constants.Layout.standardPadding)
                .padding(.bottom, 0)
            }
            .chromaticAberration(
                strength: Constants.CRTEffects.chromaticAberrationStrength,
                pitch: motionManager.pitch,
                roll: motionManager.roll
            )
        }
    }
    
    /// Returns the display name for a given floor number
    private func floorName(for floor: Int) -> String {
        switch floor {
        case Constants.Floors.surfaceNumber: return Constants.Floors.Names.surface
        case Constants.Floors.surfaceAccessNumber: return Constants.Floors.Names.surfaceAccess
        case Constants.Floors.labsNumber: return Constants.Floors.Names.labs
        case Constants.Floors.maintenanceNumber: return Constants.Floors.Names.maintenance
        default: return ""
        }
    }
    
    /// Returns the Japanese display name for a given floor number
    private func floorNameJapanese(for floor: Int) -> String {
        switch floor {
        case Constants.Floors.surfaceNumber: return Constants.Floors.NamesJapanese.surface
        case Constants.Floors.surfaceAccessNumber: return Constants.Floors.NamesJapanese.surfaceAccess
        case Constants.Floors.labsNumber: return Constants.Floors.NamesJapanese.labs
        case Constants.Floors.maintenanceNumber: return Constants.Floors.NamesJapanese.maintenance
        default: return ""
        }
    }
}

// MARK: - Preview
#Preview {
    @Previewable @StateObject var motionManager = MotionManager()
    
    ZStack {
        Color.crtBackground
            .ignoresSafeArea()
        
        BottomBar(
            currentFloor: Constants.Floors.labsNumber,
            showIndex: false,
            motionManager: motionManager,
            onNotesPressed: {},
            onSelectLevelPressed: {}
        )
    }
    .preferredColorScheme(.dark)
}
