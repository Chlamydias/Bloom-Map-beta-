import SwiftUI

// MARK: - Map Key Component
struct MapKey: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            // Door
            HStack(spacing: 11) {
                Image("door-icon")
                    .resizable()
                    .frame(width: 20, height: 20)
                
                TypewriterText(
                    "DOOR",
                    textJapanese: "ドア",
                    font: .system(size: 14, design: .monospaced),
                    color: .coralRed,
                    speed: 30,
                    delay: 0
                )
                .kerning(1.32)
                .textCase(.uppercase)
            }
            
            // Pressurized Door
            HStack(spacing: 11) {
                Image("pressurized-door-icon")
                    .resizable()
                    .frame(width: 20, height: 20)
                
                TypewriterText(
                    "PRESSURIZED DOOR",
                    textJapanese: "気密ドア",
                    font: .system(size: 14, design: .monospaced),
                    color: .coralRed,
                    speed: 30,
                    delay: 0.15
                )
                .kerning(1.32)
                .textCase(.uppercase)
            }
            
            // Maintenance Hatch
            HStack(spacing: 11) {
                Image("maintenance-hatch-icon")
                    .resizable()
                    .frame(width: 20, height: 20)
                
                TypewriterText(
                    "MAINTENANCE HATCH",
                    textJapanese: "保守ハッチ",
                    font: .system(size: 14, design: .monospaced),
                    color: .coralRed,
                    speed: 30,
                    delay: 0.30
                )
                .kerning(1.32)
                .textCase(.uppercase)
            }
            
            // Corridor
            HStack(spacing: 11) {
                Image("corridor-icon")
                    .resizable()
                    .frame(width: 20, height: 20)
                
                TypewriterText(
                    "CORRIDOR",
                    textJapanese: "廊下",
                    font: .system(size: 14, design: .monospaced),
                    color: .coralRed,
                    speed: 30,
                    delay: 0.45
                )
                .kerning(1.32)
                .textCase(.uppercase)
            }
        }
        .padding(22)
    }
}
