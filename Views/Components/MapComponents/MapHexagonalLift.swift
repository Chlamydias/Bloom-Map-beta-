//
//  MapHexagonalLift.swift
//  Bloom Map
//
//  Reusable hexagonal lift component (like the Choi Labs Access Lift)
//

import SwiftUI

/// A specialized component for hexagonal lift displays on maps
struct MapHexagonalLift: View {
    let label: String
    let direction: LiftDirection
    let size: CGFloat
    let zoomScale: CGFloat
    var strokeColor: Color = .main
    var fillColor: Color = .primary3
    var isOutOfFocus: Bool = false
    var textBackgroundColor: Color = .dark  // Background for the label text
    
    var body: some View {
        ZStack {
            // Hexagon fill
            HexagonShape()
                .fill(fillColor)
                .frame(width: size, height: size)
            
            // Hexagon stroke
            HexagonShape()
                .stroke(strokeColor, lineWidth: 2 / zoomScale)
                .frame(width: size, height: size)
            
            // Icon and text inside hexagon
            VStack(spacing: 4 / zoomScale) {
                // Direction icon
                switch direction {
                case .up:
                    Image(systemName: "arrow.up.square.fill")
                        .font(.system(size: 20 / zoomScale, weight: .bold))
                        .foregroundColor(strokeColor)
                    
                case .down:
                    Image(systemName: "arrow.down.app.fill")
                        .font(.system(size: 20 / zoomScale, weight: .bold))
                        .foregroundColor(strokeColor)
                    
                case .both:
                    VStack(spacing: 2 / zoomScale) {
                        Image(systemName: "arrow.up.square.fill")
                            .font(.system(size: 20 / zoomScale, weight: .bold))
                            .foregroundColor(strokeColor)
                        
                        Image(systemName: "arrow.down.app.fill")
                            .font(.system(size: 20 / zoomScale, weight: .bold))
                            .foregroundColor(strokeColor)
                    }
                }
                
                // Label text
                // Calculate responsive text size - always visible unless out of focus
                let baseTextSize = Constants.MapStyling.roomTextMaxSize
                let scaledTextSize = baseTextSize / zoomScale
                
                // Calculate available space (hexagon inscribed circle is ~86.6% of size)
                let availableWidth = size * 0.7  // Conservative width for hexagon
                let availableHeight = size * 0.3  // Height for text area
                
                if !isOutOfFocus {
                    // Get smart abbreviation
                    let displayLabel = RoomLabelAbbreviator.smartAbbreviate(
                        label,
                        availableWidth: availableWidth,
                        availableHeight: availableHeight,
                        fontSize: scaledTextSize
                    )
                    
                    Text(displayLabel)
                        .font(.system(
                            size: scaledTextSize,
                            weight: Constants.MapStyling.roomTextWeight,
                            design: .monospaced
                        ))
                        .foregroundColor(.white)
                        .tracking(Constants.MapStyling.roomTextTracking / zoomScale)
                        .multilineTextAlignment(.center)
                        .lineLimit(nil)
                        .minimumScaleFactor(0.3)
                        .frame(width: availableWidth, height: availableHeight)
                        .padding(.horizontal, Constants.MapStyling.roomTextPaddingHorizontal / zoomScale)
                        .padding(.vertical, Constants.MapStyling.roomTextPaddingVertical / zoomScale)
                        .background(textBackgroundColor)
                }
            }
        }
    }
}

/// Hexagon shape for lifts
private struct HexagonShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        
        for i in 0..<6 {
            let angle = CGFloat(i) * .pi / 3 - .pi / 2
            let x = center.x + radius * cos(angle)
            let y = center.y + radius * sin(angle)
            
            if i == 0 {
                path.move(to: CGPoint(x: x, y: y))
            } else {
                path.addLine(to: CGPoint(x: x, y: y))
            }
        }
        path.closeSubpath()
        
        return path
    }
}

/// Extension for easy positioning
extension MapHexagonalLift {
    /// Position the hexagonal lift using Figma coordinates (top-left corner)
    /// This automatically converts to SwiftUI's center-based positioning
    /// The size property is used to calculate the offset
    func positioned(figmaX: CGFloat, figmaY: CGFloat) -> some View {
        self.position(x: figmaX + size / 2, y: figmaY + size / 2)
    }
    
    /// Position the hexagonal lift at specific center coordinates (legacy method)
    func positioned(x: CGFloat, y: CGFloat) -> some View {
        self.position(x: x, y: y)
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        Color.crtBackground
        
        VStack(spacing: 60) {
            HStack(spacing: 60) {
                VStack(spacing: 8) {
                    MapHexagonalLift(
                        label: "CHOT LABS\nACCESS LIFT",
                        direction: .down,
                        size: 262,
                        zoomScale: 1.0
                    )
                    Text("Down")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapHexagonalLift(
                        label: "RESEARCH\nACCESS",
                        direction: .up,
                        size: 200,
                        zoomScale: 1.0
                    )
                    Text("Up")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            Text("At different zoom levels:")
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack(spacing: 40) {
                MapHexagonalLift(
                    label: "LIFT",
                    direction: .down,
                    size: 150,
                    zoomScale: 2.0
                )
                
                MapHexagonalLift(
                    label: "LIFT",
                    direction: .down,
                    size: 150,
                    zoomScale: 1.0
                )
                
                MapHexagonalLift(
                    label: "LIFT",
                    direction: .down,
                    size: 150,
                    zoomScale: 0.5
                )
            }
        }
    }
    .frame(width: 700, height: 600)
    .preferredColorScheme(.dark)
}
