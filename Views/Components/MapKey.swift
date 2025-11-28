//
//  MapKey.swift
//  Bloom Map
//
//  Legend showing map symbols and their meanings
//

import SwiftUI

// MARK: - Map Key Item Type
private enum MapKeyItemType {
    case door
    case pressurizedDoor
    case maintenanceHatch
    case waterway
    case corridor
}

// MARK: - Map Key Component
struct MapKey: View {
    // MARK: - Configurable Properties
    
    /// The width of the stroke border around the key
    var strokeWidth: CGFloat = 1
    
    /// Horizontal offset from the leading edge (negative values move left, positive moves right)
    var horizontalOffset: CGFloat = 0
    
    /// Vertical offset from the top edge (negative values move up, positive moves down)
    var verticalOffset: CGFloat = 0
    
    // MARK: - Private Properties
    
    private let items: [(type: MapKeyItemType, label: String, labelJapanese: String)] = [
        (.door, "DOOR", "ドア"),
        (.pressurizedDoor, "Airlock", "気密ドア"),
        (.maintenanceHatch, "MAINTENANCE", "保守ハッチ"),
        (.waterway, "Ocean ACCESS", "水路アクセス"),
        (.corridor, "CORRIDOR", "廊下")
    ]
    
    @State private var detectedCornerRadius: CGFloat?
    
    /// Get the actual display corner radius from the device screen
    private var displayCornerRadius: CGFloat {
        // Use detected corner radius if available, otherwise fallback to default
        if let detected = detectedCornerRadius {
            return detected
        }
        
        // Try to get corner radius from the key window
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            // Access the private _cornerRadius property via KVC
            if let radius = window.value(forKey: "_" + "cornerRadius") as? CGFloat, radius > 0 {
                return radius
            }
        }
        
        // Fallback to typical iPad display corner radius
        return 39
    }
    
    /// Calculate the effective corner radius based on offset from the screen edge
    /// As the view moves away from the corner, the radius should decrease to maintain
    /// the appearance of following the viewport's contour
    private var effectiveCornerRadius: CGFloat {
        // Calculate the distance from the corner (using Pythagorean theorem for diagonal offset)
        let offsetDistance = sqrt(pow(horizontalOffset, 2) + pow(verticalOffset, 2))
        
        // Decrease corner radius proportionally to the offset
        // The radius decreases as we move away from the corner to maintain contour
        let adjustedRadius = max(0, displayCornerRadius - offsetDistance)
        
        return adjustedRadius
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: Constants.Layout.componentSpacing) {
            ForEach(Array(items.enumerated()), id: \.element.label) { index, item in
                HStack(spacing: 11) {
                    // Use MapDoorIcon component instead of PDF images
                    iconForType(item.type)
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
                        color: .main,
                        speed: Constants.Typewriter.veryFastSpeed,
                        delay: Double(index) * Constants.Typewriter.lineStaggerDelay
                    )
                    .kerning(Constants.Typography.captionKerning)
                    .textCase(.uppercase)
                }
            }
        }
        .padding(Constants.Layout.componentPadding)
        .background(Color.dark.opacity(1))
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: effectiveCornerRadius,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 0
            )
        )
        .overlay(
            UnevenRoundedRectangle(
                topLeadingRadius: effectiveCornerRadius,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 0
            )
            .stroke(Color.main.opacity(1), lineWidth: strokeWidth)
        )
        .offset(x: horizontalOffset, y: verticalOffset)
    }
    
    // MARK: - Icon Helper
    @ViewBuilder
    private func iconForType(_ type: MapKeyItemType) -> some View {
        switch type {
        case .door:
            MapDoorIcon(
                zoomScale: 1.0,
                style: .standard,
                size: Constants.UI.iconSize,
                outerColor: .dark,
                innerColor: .main
            )
        case .pressurizedDoor:
            MapDoorIcon(
                zoomScale: 1.0,
                style: .airlock,
                size: Constants.UI.iconSize,
                outerColor: .main,
                innerColor: .dark
            )
        case .maintenanceHatch:
            MapDoorIcon(
                zoomScale: 1.0,
                style: .maintenanceHatch,
                size: Constants.UI.iconSize,
                outerColor: .main,
                innerColor: .dark
            )
        case .waterway:
            MapDoorIcon(
                zoomScale: 1.0,
                style: .waterway,
                size: Constants.UI.iconSize,
                outerColor: .main,
                innerColor: .dark
            )
        case .corridor:
            // Pathway line visualization matching the map pathway style
            Path { path in
                path.move(to: CGPoint(x: 0, y: Constants.UI.iconSize / 2))
                path.addLine(to: CGPoint(x: Constants.UI.iconSize, y: Constants.UI.iconSize / 2))
            }
            .stroke(
                Color.main,
                style: StrokeStyle(
                    lineWidth: 2,
                    lineCap: .butt,
                    dash: [8, 6]
                )
            )
        }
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
