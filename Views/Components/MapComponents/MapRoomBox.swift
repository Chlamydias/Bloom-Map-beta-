//
//  MapRoomBox.swift
//  Bloom Map
//
//  Reusable room box component for all map views
//

import SwiftUI

// MARK: - Helper for creating layered room boxes
/// Helper function to create a room box configuration that can be rendered in multiple layers
struct RoomBoxConfig {
    let label: String
    let width: CGFloat
    let height: CGFloat
    let figmaX: CGFloat
    let figmaY: CGFloat
    let strokeColor: Color
    let backgroundColor: Color
    let overlineText: String?
    let overlineColor: Color
    let showDoorIcon: Bool
    let doorIconStyle: DoorIconStyle
    let doorIconColor: Color?
    let doorIconSize: CGFloat
    
    func asMapRoomBox(zoomScale: CGFloat, renderMode: MapRoomBoxRenderMode = .all) -> some View {
        MapRoomBox(
            label: label,
            width: width,
            height: height,
            zoomScale: zoomScale,
            strokeColor: strokeColor,
            backgroundColor: backgroundColor,
            renderMode: renderMode,
            overlineText: overlineText,
            overlineColor: overlineColor,
            showDoorIcon: showDoorIcon,
            doorIconStyle: doorIconStyle,
            doorIconColor: doorIconColor,
            doorIconSize: doorIconSize
        )
        .positioned(figmaX: figmaX, figmaY: figmaY)
    }
}

/// Rendering mode for MapRoomBox to control layering
enum MapRoomBoxRenderMode {
    case all          // Render both stroke and labels (default)
    case strokeOnly   // Render only the stroke (for bottom layer)
    case labelOnly    // Render only the labels (for top layer)
}

/// A reusable room box component that displays a labeled rectangular area on the map
struct MapRoomBox: View {
    let label: String
    let width: CGFloat
    let height: CGFloat
    let zoomScale: CGFloat
    
    // Customization options
    var strokeColor: Color = .main
    var backgroundColor: Color = .dark
    var showLabel: Bool = true
    var renderMode: MapRoomBoxRenderMode = .all
    var isOutOfFocus: Bool = false
    
    // Overline options
    var overlineText: String? = nil
    var showOverline: Bool = true
    var overlineColor: Color = .white
    
    // Door icon options
    var showDoorIcon: Bool = false
    var doorIconStyle: DoorIconStyle = .standard
    var doorIconColor: Color? = nil
    var doorIconSize: CGFloat = 20
    
    var body: some View {
        ZStack {
            // Room box stroke (render for .all or .strokeOnly)
            if renderMode == .all || renderMode == .strokeOnly {
                Rectangle()
                    .stroke(strokeColor, lineWidth: 2 / zoomScale)
                    .frame(width: width, height: height)
            }
            
            // Labels (overline + main label) (render for .all or .labelOnly)
            // Hide labels when out of focus
            if (renderMode == .all || renderMode == .labelOnly) && showLabel && !isOutOfFocus {
                VStack(spacing: -2 / zoomScale) {
                    // Overline
                    overlineView
                    
                    // Main room label
                    mainLabelView
                    
                    // Door icon
                    doorIconView
                }
                .background(backgroundColor)
                .padding(.horizontal, Constants.MapStyling.roomTextPaddingHorizontal / zoomScale)
                .padding(.vertical, Constants.MapStyling.roomTextPaddingVertical / zoomScale)
            }
        }
    }
    
    // MARK: - Helper Views
    
    @ViewBuilder
    private var overlineView: some View {
        if showOverline, let overlineText = overlineText {
            // Calculate responsive text size - always visible, smoothly scales
            let baseOverlineSize: CGFloat = 12 // Overline text is smaller than main room text (16)
            let scaledOverlineSize = baseOverlineSize / zoomScale
            
            Text(overlineText.uppercased())
                .font(.system(
                    size: scaledOverlineSize,
                    weight: .regular,
                    design: .monospaced
                ))
                .foregroundColor(overlineColor.opacity(1))
                .tracking(Constants.MapStyling.roomTextTracking / zoomScale)
                .multilineTextAlignment(.center)
                .kerning(5.52)
                .lineLimit(1) // Overlines should be single line
                .minimumScaleFactor(0.4)
        }
    }
    
    @ViewBuilder
    private var mainLabelView: some View {
        // Calculate responsive text size - always visible, smoothly scales
        let baseTextSize = Constants.MapStyling.roomTextMaxSize
        let scaledTextSize = baseTextSize / zoomScale
        
        // Calculate available space for text (accounting for padding)
        let horizontalPadding = (2 / zoomScale + Constants.MapStyling.roomTextPaddingHorizontal / zoomScale) * 2
        let verticalPadding = (0 / zoomScale + Constants.MapStyling.roomTextPaddingVertical / zoomScale) * 2
        let availableWidth = width - horizontalPadding - 8 / zoomScale  // Extra margin for safety
        let availableHeight = height - verticalPadding - 8 / zoomScale
        
        // Get smart abbreviation based on available space
        let displayLabel = RoomLabelAbbreviator.smartAbbreviate(
            label.uppercased(),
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
            .kerning(2.4)
            .lineLimit(nil) // Allow multiple lines
            .minimumScaleFactor(0.3) // Allow text to shrink to 30% if needed
    }
    
    @ViewBuilder
    private var doorIconView: some View {
        if showDoorIcon {
            MapDoorIcon(
                zoomScale: zoomScale,
                style: doorIconStyle,
                size: doorIconSize,
                outerColor: doorIconColor ?? .primary1,
                innerColor: backgroundColor
            )
        }
    }
}

/// Extension for common room box positions
extension MapRoomBox {
    /// Position the room box using Figma coordinates (top-left corner)
    /// This automatically converts to SwiftUI's center-based positioning
    func positioned(figmaX: CGFloat, figmaY: CGFloat) -> some View {
        self.position(x: figmaX + width / 2, y: figmaY + height / 2)
    }
    
    /// Position the room box at specific center coordinates (legacy method)
    func positioned(x: CGFloat, y: CGFloat) -> some View {
        self.position(x: x, y: y)
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        Color.crtBackground
        
        VStack(spacing: 20) {
            Text("Using Figma Coordinates")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.top, 20)
            
            Text("No manual math needed! 🎉")
                .font(.caption)
                .foregroundColor(.gray)
            
            // Room box using NEW Figma positioning - clean and simple!
            MapRoomBox(
                label: "Example\nRoom",
                width: 200,
                height: 200,
                zoomScale: 1.0
            )
            .positioned(figmaX: 100, figmaY: 50)  // Direct from Figma!
            
            // Room box with overline using Figma coords
            MapRoomBox(
                label: "Dorm 04",
                width: 300,
                height: 150,
                zoomScale: 1.0,
                overlineText: "[Habitation]"
            )
            .positioned(figmaX: 50, figmaY: 280)  // Direct from Figma!
            
            // Room box with door icon using Figma coords
            MapRoomBox(
                label: "Airlock\nAlpha",
                width: 250,
                height: 180,
                zoomScale: 1.0,
                strokeColor: .main,
                overlineText: "Security",
                showDoorIcon: true,
                doorIconStyle: .maintenanceHatch,
                doorIconColor: .cyan,
                doorIconSize: 32
            )
            .positioned(figmaX: 75, figmaY: 460)  // Direct from Figma!
            
            // Room box with custom colors using Figma coords
            MapRoomBox(
                label: "Maint\nBay 03",
                width: 250,
                height: 180,
                zoomScale: 1.0,
                strokeColor: .cyan,
                overlineText: "Maintenance",
                overlineColor: .cyan,
                showDoorIcon: true,
                doorIconStyle: .maintenanceHatch,
                doorIconColor: .cyan,
                doorIconSize: 24
            )
            .positioned(figmaX: 75, figmaY: 670)  // Direct from Figma!
        }
    }
    .frame(width: 400, height: 1000)
    .preferredColorScheme(.dark)
}
