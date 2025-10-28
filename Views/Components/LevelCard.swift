import SwiftUI

// MARK: - Level Card
struct LevelCard: View {
    let levelName: String
    let levelNameJapanese: String? // Optional Japanese level name
    let floorNumber: Int
    let rooms: [String]
    let roomsJapanese: [String]? // Optional Japanese translations
    let isSelected: Bool
    let haptic: UIImpactFeedbackGenerator
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            haptic.impactOccurred()
            action()
        }) {
            VStack(alignment: .leading, spacing: 22) {
                // Level name with typewriter effect
                TypewriterText(
                    levelName,
                    textJapanese: levelNameJapanese,
                    font: .system(size: 20, weight: .heavy, design: .monospaced),
                    color: isSelected ? Color.darkBorder : Color.coralRed,
                    speed: 25
                )
                .kerning(4)
                .textCase(.uppercase)
                
                // Divider
                Rectangle()
                    .fill(isSelected ? Color.darkBorder : Color.coralRed)
                    .frame(height: 1)
                
                // Room list with typewriter effect
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(Array(rooms.enumerated()), id: \.element) { index, room in
                        HStack(spacing: 10) {
                            Image(systemName: "arrowtriangle.forward.fill")
                                .font(.system(size: 6))
                                .foregroundColor(isSelected ? Color(red: 0x54/255, green: 0x13/255, blue: 0x14/255) : Color(red: 0xA7/255, green: 0x30/255, blue: 0x32/255))
                            
                            TypewriterText(
                                room,
                                textJapanese: roomsJapanese?[safe: index], // Pass Japanese if available
                                font: .system(size: 14, weight: .heavy, design: .monospaced),
                                color: isSelected ? Color.darkBorder : Color.white,
                                speed: 30,
                                delay: Double(index) * 0.15 // Stagger each line by 0.15 seconds
                            )
                            .kerning(2.2)
                            .textCase(.uppercase)
                        }
                    }
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            .padding(22)
            .background(isSelected ? Color.coralRed : Color.crtBackground)
            .overlay(
                Rectangle()
                    .stroke(Color.coralRed, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Array Extension for Safe Subscript
extension Array {
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}
