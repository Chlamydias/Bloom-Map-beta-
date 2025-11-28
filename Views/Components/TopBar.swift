//
//  TopBar.swift
//  Bloom Map
//
//  Top navigation bar with floor name display
//

import SwiftUI

// MARK: - Top Bar Component
struct TopBar: View {
    let currentFloor: Int
    let motionManager: MotionManager
    
    // MARK: - Callbacks
    
    /// Action to perform when the top bar is tapped
    var onTap: (() -> Void)? = nil
    
    // MARK: - Configurable Properties
    
    /// Vertical offset from the top edge (positive values move down, negative moves up)
    var verticalOffset: CGFloat = 0
    
    /// The corner radius for the bottom corners
    var cornerRadius: CGFloat = 16
    
    // MARK: - Text Customization
    
    /// Font size for the text
    var textSize: CGFloat = Constants.Typography.titleSize
    
    /// Text kerning (letter spacing)
    var textKerning: CGFloat = Constants.Typography.titleKerning
    
    /// Text weight
    var textWeight: Font.Weight = Constants.Typography.heavyWeight
    
    /// Leading (left) padding for text content
    var textLeadingPadding: CGFloat = 24
    
    /// Trailing (right) padding for text content
    var textTrailingPadding: CGFloat = 24
    
    /// Vertical padding for text content
    var textVerticalPadding: CGFloat = 8
    
    /// Overall height of the text container
    var textHeight: CGFloat = 48
    
    // MARK: - Glyph Customization
    
    /// Font size for the glyph (system symbol)
    var glyphSize: CGFloat = 18
    
    /// Glyph weight
    var glyphWeight: Font.Weight = .heavy
    
    /// Leading (left) padding for glyph
    var glyphLeadingPadding: CGFloat = 0
    
    /// Trailing (right) padding for glyph
    var glyphTrailingPadding: CGFloat = 0
    
    /// Vertical padding for glyph
    var glyphVerticalPadding: CGFloat = 8
    
    /// Width of the glyph container
    var glyphWidth: CGFloat = 48
    
    /// Overall height of the glyph container
    var glyphHeight: CGFloat = 48
    
    var body: some View {
        VStack {
            HStack(spacing: 4) {
                Spacer()
                
                // Main content - floor name only
                TypewriterText(
                    floorName(for: currentFloor),
                    textJapanese: floorNameJapanese(for: currentFloor),
                    font: .system(
                        size: textSize,
                        weight: textWeight,
                        design: .monospaced
                    ),
                    color: .black,
                    speed: Constants.Typewriter.fastSpeed
                )
                .textCase(.uppercase)
                .kerning(textKerning)
                .multilineTextAlignment(.center)
                .padding(.leading, textLeadingPadding)
                .padding(.trailing, textTrailingPadding)
                .padding(.vertical, textVerticalPadding)
                .background(Color.coralRed.opacity(1))
                .clipShape(
                    UnevenRoundedRectangle(
                        topLeadingRadius: 0,
                        bottomLeadingRadius: cornerRadius,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: 0
                    )
                )
                
                // Right tab with symbol
                Image(systemName: "increase.quotelevel")
                    .font(.system(size: glyphSize, weight: glyphWeight))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.black)
                    .frame(width: glyphWidth)
                    .rotationEffect(.degrees(90))
                    .padding(.leading, glyphLeadingPadding)
                    .padding(.trailing, glyphTrailingPadding)
                    .padding(.vertical, glyphVerticalPadding)
                    .background(Color.coralRed)
                    .clipShape(
                        UnevenRoundedRectangle(
                            topLeadingRadius: 0,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: cornerRadius,
                            topTrailingRadius: 0
                        )
                    )
                
               Spacer()
            }
            .frame(height: textHeight)
            .offset(y: verticalOffset)
            .onTapGesture {
                onTap?()
            }
            .chromaticAberration(
                strength: Constants.CRTEffects.chromaticAberrationStrength,
                pitch: motionManager.pitch,
                roll: motionManager.roll
            )
            
            Spacer()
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
        Color.gray
            .ignoresSafeArea()
        
        TopBar(
            currentFloor: Constants.Floors.labsNumber,
            motionManager: motionManager
        )
    }
    .preferredColorScheme(.dark)
}
