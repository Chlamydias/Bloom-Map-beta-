//
//  SurfaceAccessMapView.swift
//  Bloom Map
//
//  Native SwiftUI implementation of Surface Access floor plan
//  Replaces PDF with vector graphics for better scaling and interactivity
//

import SwiftUI

// MARK: - Surface Access Map View
struct SurfaceAccessMapView: View {
    let zoomScale: CGFloat
<<<<<<< Updated upstream

    // Cache text size calculation once per body evaluation (optimization)
    private var textSize: CGFloat {
        Constants.MapStyling.roomTextSize(for: zoomScale)
    }

=======
    var isOutOfFocus: Bool = false
    var offset: CGSize = .zero
    
    // Calculate the effective scale that will be applied by parent's .scaleEffect()
    // For Surface Access: parallaxScale = 1.0 + (zoomScale - 1.0) * 0.02
    // But we want to counter the full zoom, so we use the parent's zoomScale directly
    
>>>>>>> Stashed changes
    var body: some View {
        let cachedTextSize = textSize  // Single calculation, reused below

        ZStack {
<<<<<<< Updated upstream
            // Surface Lift (top hexagon with arrows)
            VStack {
                Image(systemName: "arrow.up.square.fill")
                    .font(.system(size: 20 / zoomScale, weight: .bold))
                    .foregroundColor(Color.coralRed)

                if cachedTextSize > 0 {
                    Text("SURFACE LIFT")
                        .font(.system(
                            size: cachedTextSize / zoomScale,
                            weight: Constants.MapStyling.roomTextWeight,
                            design: .monospaced
                        ))
                        .foregroundColor(.white)
                        .tracking(Constants.MapStyling.roomTextTracking / zoomScale)
                }
            }
            .frame(width: 330, height: 326)
            .overlay(
                RoundedRectangle(cornerRadius: 0)
                    .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
=======
            // Surface Lift Box (background for hexagonal lift)
            RoomBox(
                label: "",
                width: 330,
                height: 326,
                zoomScale: zoomScale
            )
            .position(x: 496, y: 164)
            
            // Surface Lift (hexagonal lift matching the style from Surface Map)
            MapHexagonalLift(
                label: "SURFACE\nLIFT",
                direction: .up,
                size: 280,
                zoomScale: zoomScale,
                strokeColor: .primary1,
                fillColor: .selectedBackground,
                isOutOfFocus: isOutOfFocus,
                textBackgroundColor: .crtBackground
>>>>>>> Stashed changes
            )
            .position(x: 496, y: 164)

            // Security Gate Room
            RoomBox(
                label: "SECURITY\nGATE",
                width: 198,
                height: 196,
                zoomScale: zoomScale,
                textSize: cachedTextSize
            )
            .position(x: 496, y: 600)

            // Transit Monitor Room
            RoomBox(
                label: "TRANSIT\nMONITOR",
                width: 198,
                height: 196,
                zoomScale: zoomScale,
                textSize: cachedTextSize
            )
            .position(x: 298, y: 600)

            // Monitoring Station 01
            RoomBox(
                label: "MONITORING\nSTATION 01",
                width: 198,
                height: 395,
                zoomScale: zoomScale,
                textSize: cachedTextSize
            )
            .position(x: 99, y: 895)

            // Main Lift (large box at bottom)
            VStack {
<<<<<<< Updated upstream
                if cachedTextSize > 0 {
                    Text("MAIN LIFT")
                        .font(.system(
                            size: cachedTextSize / zoomScale,
                            weight: Constants.MapStyling.roomTextWeight,
                            design: .monospaced
                        ))
                        .foregroundColor(.white)
                        .tracking(Constants.MapStyling.roomTextTracking / zoomScale)
                }

=======
                // Calculate responsive text size - always visible, smoothly scales
                let baseTextSize = Constants.MapStyling.roomTextMaxSize
                let scaledTextSize = baseTextSize / zoomScale
                
                // Calculate available space for text
                let availableWidth = 332 - 16 / zoomScale  // Box width minus margins
                
                // Get smart abbreviation
                let displayLabel = RoomLabelAbbreviator.smartAbbreviate(
                    "MAIN LIFT",
                    availableWidth: availableWidth,
                    availableHeight: 60,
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
                    .lineLimit(1)
                    .minimumScaleFactor(0.3)
                    .frame(width: availableWidth)
                
>>>>>>> Stashed changes
                Image(systemName: "arrow.down.app.fill")
                    .font(.system(size: 20 / zoomScale, weight: .bold))
                    .foregroundColor(Color.primary1)
            }
            .frame(width: 332, height: 332)
            .overlay(
                RoundedRectangle(cornerRadius: 0)
                    .stroke(Color.primary1, lineWidth: 2 / zoomScale)
            )
            .position(x: 496, y: 1259)
            
            // Main Lift inner room (empty)
            Rectangle()
                .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                .frame(width: 198, height: 263)
                .position(x: 496, y: 1261)
            
            // Main Lift bottom section (darker)
            Rectangle()
                .fill(Color.selectedBackground)
                .overlay(
                    Rectangle()
                        .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                )
                .frame(width: 198, height: 66)
                .position(x: 496, y: 1392)
            
            // Horizontal pathway between Transit Monitor and Security Gate
            Path { path in
                path.move(to: CGPoint(x: 397, y: 509))
                path.addLine(to: CGPoint(x: 397, y: 691))
            }
            .stroke(
                Color.primary2,
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    lineCap: .butt,
                    dash: [8 / zoomScale, 6 / zoomScale]
                )
            )
            
            // Pathway from Security Gate down
            PathwayView(
                startY: 698,
                endY: 1095,
                x: 496,
                doorTop: true,
                doorBottom: true,
                zoomScale: zoomScale
            )
            
            // Pathway from Transit Monitor down
            PathwayView(
                startY: 698,
                endY: 1095,
                x: 357,
                doorTop: true,
                doorBottom: true,
                zoomScale: zoomScale
            )
            
            // Pathway from Transit Monitor left (horizontal)
            Path { path in
                path.move(to: CGPoint(x: 198, y: 789))
                path.addLine(to: CGPoint(x: 357, y: 789))
            }
            .stroke(
                Color.primary2,
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    lineCap: .butt,
                    dash: [8 / zoomScale, 6 / zoomScale]
                )
            )
            
            // Door icon for horizontal pathway
            MapDoorIcon(
                zoomScale: zoomScale,
                style: .standard,
                outerColor: .dark,
                innerColor: .primary2
            )
            .position(x: 198, y: 789)
            
            // Pathway from Surface Lift down to Security Gate
            PathwayView(
                startY: 327,
                endY: 502,
                x: 496,
                doorTop: true,
                doorBottom: true,
                zoomScale: zoomScale
            )
        }
        .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
        .offset(offset)
    }
}

// MARK: - Room Box Component
struct RoomBox: View {
    let label: String
    let width: CGFloat
    let height: CGFloat
    let zoomScale: CGFloat
    let textSize: CGFloat  // Pre-calculated by parent to avoid redundant computation

    var body: some View {
        ZStack {
            Rectangle()
                .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                .frame(width: width, height: height)
<<<<<<< Updated upstream

            if textSize > 0 {
                Text(label)
                    .font(.system(
                        size: textSize / zoomScale,
                        weight: Constants.MapStyling.roomTextWeight,
                        design: .monospaced
                    ))
                    .foregroundColor(.white)
                    .tracking(Constants.MapStyling.roomTextTracking / zoomScale)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Constants.MapStyling.roomTextPaddingHorizontal / zoomScale)
                    .padding(.vertical, Constants.MapStyling.roomTextPaddingVertical / zoomScale)
                    .background(Color.crtBackground)
            }
=======
            
            // Calculate responsive text size - always visible, smoothly scales
            let baseTextSize = Constants.MapStyling.roomTextMaxSize
            let scaledTextSize = baseTextSize / zoomScale
            
            // Calculate available space for text (accounting for padding and background)
            let horizontalPadding = Constants.MapStyling.roomTextPaddingHorizontal / zoomScale * 2
            let verticalPadding = Constants.MapStyling.roomTextPaddingVertical / zoomScale * 2
            let availableWidth = width - horizontalPadding - 8 / zoomScale  // Extra margin for safety
            let availableHeight = height - verticalPadding - 8 / zoomScale
            
            // Get smart abbreviation based on available space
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
                .lineLimit(nil) // Allow multiple lines
                .minimumScaleFactor(0.3) // Allow text to shrink to 30% if needed
                .frame(width: availableWidth, height: availableHeight)
                .padding(.horizontal, Constants.MapStyling.roomTextPaddingHorizontal / zoomScale)
                .padding(.vertical, Constants.MapStyling.roomTextPaddingVertical / zoomScale)
                .background(Color.crtBackground)
>>>>>>> Stashed changes
        }
    }
}

// MARK: - Pathway Component
struct PathwayView: View {
    let startY: CGFloat
    let endY: CGFloat
    let x: CGFloat
    let doorTop: Bool
    let doorBottom: Bool
    let zoomScale: CGFloat
    
    var body: some View {
        ZStack {
            // Dotted pathway line
            Path { path in
                path.move(to: CGPoint(x: x, y: startY))
                path.addLine(to: CGPoint(x: x, y: endY))
            }
            .stroke(
                Color.primary2,
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    lineCap: .butt,
                    dash: [8 / zoomScale, 6 / zoomScale]
                )
            )
            
            // Top door icon
            if doorTop {
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .standard,
                    outerColor: .dark,
                    innerColor: .primary2
                )
                .position(x: x, y: startY)
            }
            
            // Bottom door icon
            if doorBottom {
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .standard,
                    outerColor: .dark,
                    innerColor: .primary2
                )
                .position(x: x, y: endY)
            }
        }
    }
}

// MARK: - Preview
#Preview {
    SurfaceAccessMapView(
        zoomScale: 1.0,
        offset: CGSize(width: 0, height: 0)
    )
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
