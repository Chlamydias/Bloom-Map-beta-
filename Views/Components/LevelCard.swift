//
//  LevelCard.swift
//  Bloom Map
//
//  Card component for floor selection in the index view
//

import SwiftUI

// MARK: - Level Card
struct LevelCard: View {
    let levelName: String
    let levelNameJapanese: String?
    let floorNumber: Int
    let rooms: [String]
    let roomsJapanese: [String]?
    let isSelected: Bool
    let haptic: UIImpactFeedbackGenerator
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            haptic.impactOccurred()
            action()
        }) {
            VStack(alignment: .leading, spacing: Constants.Layout.componentSpacing) {
                // Level name with typewriter effect
                TypewriterText(
                    levelName,
                    textJapanese: levelNameJapanese,
                    font: .system(
                        size: Constants.Typography.subtitleSize,
                        weight: Constants.Typography.heavyWeight,
                        design: .monospaced
                    ),
                    color: isSelected ? Color.darkBorder : Color.coralRed,
                    speed: Constants.Typewriter.fastSpeed
                )
                .kerning(Constants.Typography.subtitleKerning)
                .textCase(.uppercase)
                
                // Divider
                Rectangle()
                    .fill(isSelected ? Color.darkBorder : Color.coralRed)
                    .frame(height: Constants.Layout.dividerHeight)
                
                // Room list with typewriter effect
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(Array(rooms.enumerated()), id: \.element) { index, room in
                        HStack(spacing: 10) {
                            Image(systemName: Constants.Assets.System.arrowForward)
                                .font(.system(size: Constants.Typography.Tiny.size))
                                .foregroundColor(
                                    isSelected ? Color.selectedBackground : Color.coralRedDimmed
                                )
                            
                            TypewriterText(
                                room,
                                textJapanese: roomsJapanese?[safe: index],
                                font: .system(
                                    size: Constants.Typography.captionSize,
                                    weight: Constants.Typography.heavyWeight,
                                    design: .monospaced
                                ),
                                color: isSelected ? Color.darkBorder : Color.white,
                                speed: Constants.Typewriter.veryFastSpeed,
                                delay: Double(index) * Constants.Typewriter.lineStaggerDelay
                            )
                            .kerning(Constants.Typography.bodyKerning)
                            .textCase(.uppercase)
                        }
                    }
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            .padding(Constants.Layout.componentPadding)
            .background(isSelected ? Color.coralRed : Color.crtBackground)
            .overlay(
                Rectangle()
                    .stroke(Color.coralRed, lineWidth: Constants.UI.borderWidth)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Array Extension for Safe Subscript
extension Array {
    /// Safely access array elements by index
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

// MARK: - Preview
#Preview {
    let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    return ZStack {
        Color.crtBackground
            .ignoresSafeArea()
        
        LevelCard(
            levelName: "LABS",
            levelNameJapanese: "研究所",
            floorNumber: 3,
            rooms: ["Surface Access", "Crossroads", "Storage", "Habitation", "Laboratories"],
            roomsJapanese: ["地上アクセス", "交差点", "倉庫", "居住区", "研究室"],
            isSelected: false,
            haptic: haptic,
            action: {}
        )
        .frame(width: 400, height: 400)
        .padding()
    }
    .preferredColorScheme(.dark)
}
