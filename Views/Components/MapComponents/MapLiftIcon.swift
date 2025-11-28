//
//  MapLiftIcon.swift
//  Bloom Map
//
//  Reusable lift/elevator icon component for map views
//

import SwiftUI

/// Direction for lift icons
enum LiftDirection {
    case up
    case down
    case both
}

/// A reusable component for displaying lift/elevator indicators on maps
struct MapLiftIcon: View {
    let label: String
    let direction: LiftDirection
    let zoomScale: CGFloat
    var iconColor: Color = .primary1
    var showLabel: Bool = true
    var isOutOfFocus: Bool = false
    var textBackgroundColor: Color = .dark  // Background for the label text
    
    var body: some View {
        VStack(spacing: 4 / zoomScale) {
            // Direction icon(s)
            switch direction {
            case .up:
                Image(systemName: "arrow.up.square.fill")
                    .font(.system(size: 20 / zoomScale, weight: .bold))
                    .foregroundColor(iconColor)
                
            case .down:
                Image(systemName: "arrow.down.app.fill")
                    .font(.system(size: 20 / zoomScale, weight: .bold))
                    .foregroundColor(iconColor)
                
            case .both:
                VStack(spacing: 2 / zoomScale) {
                    Image(systemName: "arrow.up.square.fill")
                        .font(.system(size: 20 / zoomScale, weight: .bold))
                        .foregroundColor(iconColor)
                    
                    Image(systemName: "arrow.down.app.fill")
                        .font(.system(size: 20 / zoomScale, weight: .bold))
                        .foregroundColor(iconColor)
                }
            }
            
            // Label text
            // Hide labels when out of focus
            if showLabel && !isOutOfFocus {
                // Calculate responsive text size - always visible, smoothly scales
                let baseTextSize = Constants.MapStyling.roomTextMaxSize
                let scaledTextSize = baseTextSize / zoomScale
                
                // Approximate available space for lift labels
                let availableWidth: CGFloat = 150  // Typical width for lift labels
                let availableHeight: CGFloat = 60   // Typical height for lift labels
                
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

/// Extension for easy positioning
extension MapLiftIcon {
    /// Position the lift icon using Figma coordinates (top-left corner)
    /// This automatically converts to SwiftUI's center-based positioning
    /// Use this when the icon has a frame applied: .frame(width: w, height: h)
    func positioned(figmaX: CGFloat, figmaY: CGFloat, width: CGFloat, height: CGFloat) -> some View {
        self.position(x: figmaX + width / 2, y: figmaY + height / 2)
    }
    
    /// Position the lift icon at specific center coordinates (legacy method)
    func positioned(x: CGFloat, y: CGFloat) -> some View {
        self.position(x: x, y: y)
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        Color.crtBackground
        
        VStack(spacing: 80) {
            HStack(spacing: 60) {
                VStack(spacing: 8) {
                    MapLiftIcon(
                        label: "SURFACE\nLIFT",
                        direction: .up,
                        zoomScale: 1.0
                    )
                    Text("Up")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapLiftIcon(
                        label: "MAIN\nLIFT",
                        direction: .down,
                        zoomScale: 1.0
                    )
                    Text("Down")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapLiftIcon(
                        label: "ACCESS\nLIFT",
                        direction: .both,
                        zoomScale: 1.0
                    )
                    Text("Both")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            Text("At different zoom levels:")
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack(spacing: 40) {
                VStack(spacing: 8) {
                    MapLiftIcon(
                        label: "LIFT",
                        direction: .up,
                        zoomScale: 2.0
                    )
                    Text("2x zoom")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapLiftIcon(
                        label: "LIFT",
                        direction: .up,
                        zoomScale: 1.0
                    )
                    Text("1x zoom")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapLiftIcon(
                        label: "LIFT",
                        direction: .up,
                        zoomScale: 0.5
                    )
                    Text("0.5x zoom")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
        }
    }
    .frame(width: 500, height: 600)
    .preferredColorScheme(.dark)
}
