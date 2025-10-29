//
//  MapKey.swift
//  Bloom Map
//
//  Legend showing map symbols and their meanings
//

import SwiftUI

// MARK: - Map Key Component
struct MapKey: View {
    private let items: [(icon: String, label: String, labelJapanese: String)] = [
        (Constants.Assets.Icons.door, "DOOR", "ドア"),
        (Constants.Assets.Icons.pressurizedDoor, "PRESSURIZED DOOR", "気密ドア"),
        (Constants.Assets.Icons.maintenanceHatch, "MAINTENANCE HATCH", "保守ハッチ"),
        (Constants.Assets.Icons.corridor, "CORRIDOR", "廊下")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Layout.componentSpacing) {
            ForEach(Array(items.enumerated()), id: \.element.label) { index, item in
                HStack(spacing: 11) {
                    Image(item.icon)
                        .resizable()
                        .frame(
                            width: Constants.UI.iconSize,
                            height: Constants.UI.iconSize
                        )
                    
                    TypewriterText(
                        item.label,
                        textJapanese: item.labelJapanese,
                        font: .system(
                            size: Constants.Typography.captionSize,
                            design: .monospaced
                        ),
                        color: .coralRed,
                        speed: Constants.Typewriter.veryFastSpeed,
                        delay: Double(index) * Constants.Typewriter.lineStaggerDelay
                    )
                    .kerning(Constants.Typography.captionKerning)
                    .textCase(.uppercase)
                }
            }
        }
        .padding(Constants.Layout.componentPadding)
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        Color.crtBackground
            .ignoresSafeArea()
        
        VStack {
            HStack {
                MapKey()
                Spacer()
            }
            Spacer()
        }
        .padding()
    }
    .preferredColorScheme(.dark)
}
