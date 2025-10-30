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
    
    // Calculate the effective scale that will be applied by parent's .scaleEffect()
    // For Surface Access: parallaxScale = 1.0 + (zoomScale - 1.0) * 0.02
    // But we want to counter the full zoom, so we use the parent's zoomScale directly
    
    var body: some View {
        ZStack {
            // Surface Lift (top hexagon with arrows)
            VStack {
                Image(systemName: "arrow.up.square.fill")
                    .font(.system(size: 20 / zoomScale, weight: .bold))
                    .foregroundColor(Color.coralRed)
                
                // Calculate responsive text size
                let textSize = Constants.MapStyling.roomTextSize(for: zoomScale)
                
                if textSize > 0 {
                    Text("SURFACE LIFT")
                        .font(.system(
                            size: textSize / zoomScale,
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
            )
            .position(x: 496, y: 164)
            
            // Security Gate Room
            RoomBox(
                label: "SECURITY\nGATE",
                width: 198,
                height: 196,
                zoomScale: zoomScale
            )
            .position(x: 496, y: 600)
            
            // Transit Monitor Room
            RoomBox(
                label: "TRANSIT\nMONITOR",
                width: 198,
                height: 196,
                zoomScale: zoomScale
            )
            .position(x: 298, y: 600)
            
            // Monitoring Station 01
            RoomBox(
                label: "MONITORING\nSTATION 01",
                width: 198,
                height: 395,
                zoomScale: zoomScale
            )
            .position(x: 99, y: 895)
            
            // Main Lift (large box at bottom)
            VStack {
                // Calculate responsive text size
                let textSize = Constants.MapStyling.roomTextSize(for: zoomScale)
                
                if textSize > 0 {
                    Text("MAIN LIFT")
                        .font(.system(
                            size: textSize / zoomScale,
                            weight: Constants.MapStyling.roomTextWeight,
                            design: .monospaced
                        ))
                        .foregroundColor(.white)
                        .tracking(Constants.MapStyling.roomTextTracking / zoomScale)
                }
                
                Image(systemName: "arrow.down.app.fill")
                    .font(.system(size: 20 / zoomScale, weight: .bold))
                    .foregroundColor(Color.coralRed)
            }
            .frame(width: 332, height: 332)
            .overlay(
                RoundedRectangle(cornerRadius: 0)
                    .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
            )
            .position(x: 496, y: 1259)
            
            // Main Lift inner room (empty)
            Rectangle()
                .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
                .frame(width: 198, height: 263)
                .position(x: 496, y: 1261)
            
            // Main Lift bottom section (darker)
            Rectangle()
                .fill(Color.selectedBackground)
                .overlay(
                    Rectangle()
                        .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
                )
                .frame(width: 198, height: 66)
                .position(x: 496, y: 1392)
            
            // Horizontal pathway between Transit Monitor and Security Gate
            Path { path in
                path.move(to: CGPoint(x: 397, y: 509))
                path.addLine(to: CGPoint(x: 397, y: 691))
            }
            .stroke(
                Color.coralRed,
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
                Color.coralRed,
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    lineCap: .butt,
                    dash: [8 / zoomScale, 6 / zoomScale]
                )
            )
            
            // Door icon for horizontal pathway
            DoorIconView(zoomScale: zoomScale)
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
    }
}

// MARK: - Room Box Component
struct RoomBox: View {
    let label: String
    let width: CGFloat
    let height: CGFloat
    let zoomScale: CGFloat
    
    var body: some View {
        ZStack {
            Rectangle()
                .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
                .frame(width: width, height: height)
            
            // Calculate responsive text size
            let textSize = Constants.MapStyling.roomTextSize(for: zoomScale)
            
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
                Color.coralRed,
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    lineCap: .butt,
                    dash: [8 / zoomScale, 6 / zoomScale]
                )
            )
            
            // Top door icon
            if doorTop {
                DoorIconView(zoomScale: zoomScale)
                    .position(x: x, y: startY)
            }
            
            // Bottom door icon
            if doorBottom {
                DoorIconView(zoomScale: zoomScale)
                    .position(x: x, y: endY)
            }
        }
    }
}

// MARK: - Door Icon Component
struct DoorIconView: View {
    let zoomScale: CGFloat
    
    var body: some View {
        // Ensure door icons have a minimum size of 20
        let iconSize = max(20, 20 / zoomScale)
        let innerIconSize = max(20, 20 / zoomScale)
        
        ZStack {
            Circle()
                .fill(Color.coralRed)
                .frame(width: iconSize, height: iconSize)
            
            Image(systemName: "smallcircle.circle")
                .font(.system(size: innerIconSize, weight: .bold))
                .foregroundColor(.black)
        }
    }
}

// MARK: - Preview
#Preview {
    SurfaceAccessMapView(zoomScale: 1.0)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
