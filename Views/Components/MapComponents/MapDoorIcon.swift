//
//  MapDoorIcon.swift
//  Bloom Map
//
//  Reusable door icon component for all map views
//

import SwiftUI

/// Style options for door icons
enum DoorIconStyle {
    case standard           // Circle with center
    case inverted           // Inverted colors
    case airlock            // Larger double-circle airlock style
    case maintenanceHatch   // Maintenance hatch with grid icon
    case waterway           // Water pathway with waves icon
}

/// A reusable door icon component that displays various door types on the map
struct MapDoorIcon: View {
    let zoomScale: CGFloat
    var style: DoorIconStyle = .standard
    var size: CGFloat = 20
    var isOutOfFocus: Bool = false
    
    // Color customization
    var outerColor: Color = .primary1
    var innerColor: Color = .dark
    
    var body: some View {
        // When out of focus, don't apply zoom scale adjustments
        let effectiveZoomScale = isOutOfFocus ? 1.0 : zoomScale
        
        switch style {
        case .standard:
            StandardDoorIcon(
                zoomScale: effectiveZoomScale,
                baseSize: size,
                outerColor: outerColor,
                innerColor: innerColor
            )
        case .inverted:
            InvertedDoorIcon(
                zoomScale: effectiveZoomScale,
                baseSize: size,
                outerColor: innerColor,
                innerColor: outerColor
            )
        case .airlock:
            AirLockDoorIcon(
                zoomScale: effectiveZoomScale,
                baseSize: size,
                outerColor: innerColor,
                innerColor: outerColor
            )
        case .maintenanceHatch:
            MainHatchIcon(
                zoomScale: effectiveZoomScale,
                baseSize: size,
                outerColor: innerColor,
                innerColor: outerColor
            )
        case .waterway:
            WaterwayDoorIcon(
                zoomScale: effectiveZoomScale,
                baseSize: size,
                outerColor: innerColor,
                innerColor: outerColor
            )
        }
    }
}

// MARK: - Inverted Door Icon
private struct InvertedDoorIcon: View {
    let zoomScale: CGFloat
    let baseSize: CGFloat
    let outerColor: Color
    let innerColor: Color
    
    var body: some View {
        let iconSize = max(baseSize, baseSize / zoomScale)
        let innerIconSize = max(baseSize, baseSize / zoomScale)
        
        ZStack {
            Circle()
                .fill(innerColor)
                .frame(width: iconSize, height: iconSize)
            
            Image(systemName: "circle.dotted.circle.fill")
                .font(.system(size: innerIconSize, weight: .bold))
                .foregroundColor(outerColor)
        }
    }
}

// MARK: - Maint Hatch Icon
private struct MainHatchIcon: View {
    let zoomScale: CGFloat
    let baseSize: CGFloat
    let outerColor: Color
    let innerColor: Color
    
    var body: some View {
        let iconSize = max(baseSize, baseSize / zoomScale)
        let innerIconSize = max(baseSize, baseSize / zoomScale)
        
        ZStack {
            Circle()
                .fill(outerColor)
                .frame(width: iconSize, height: iconSize)
            
            Image(systemName: "squareshape.split.3x3")
                .font(.system(size: innerIconSize, weight: .bold))
                .foregroundColor(innerColor)
        }
    }
}

// MARK: - Airlock Door Icon
private struct AirLockDoorIcon: View {
    let zoomScale: CGFloat
    let baseSize: CGFloat
    let outerColor: Color
    let innerColor: Color
    
    var body: some View {
        let iconSize = max(baseSize, baseSize / zoomScale)
        let innerIconSize = max(baseSize, baseSize / zoomScale)
        
        ZStack {
            Circle()
                .fill(outerColor)
                .frame(width: iconSize, height: iconSize)
            
            Image(systemName: "circle.dotted.circle.fill")
                .font(.system(size: innerIconSize, weight: .bold))
                .foregroundColor(innerColor)
        }
    }
}

// MARK: - Waterway Door Icon
private struct WaterwayDoorIcon: View {
    let zoomScale: CGFloat
    let baseSize: CGFloat
    let outerColor: Color
    let innerColor: Color
    
    var body: some View {
        let iconSize = max(baseSize, baseSize / zoomScale)
        let innerIconSize = max(baseSize, baseSize / zoomScale)
        
        ZStack {
            Circle()
                .fill(outerColor)
                .frame(width: iconSize, height: iconSize)
            
            Image(systemName: "water.waves")
                .font(.system(size: innerIconSize * 0.5, weight: .black))
                .foregroundColor(innerColor)
        }
    }
}

// MARK: - Standard Door Icon
private struct StandardDoorIcon: View {
    let zoomScale: CGFloat
    let baseSize: CGFloat
    let outerColor: Color
    let innerColor: Color
    
    var body: some View {
        let iconSize = max(baseSize, baseSize / zoomScale)
        let innerIconSize = max(baseSize, baseSize / zoomScale)
        
        ZStack {
            Circle()
                .fill(innerColor)
                .frame(width: iconSize, height: iconSize)
            
            Image(systemName: "circle.dotted.circle.fill")
                .font(.system(size: innerIconSize, weight: .bold))
                .foregroundColor(outerColor)
        }
    }
}

/// Extension for easy positioning
extension MapDoorIcon {
    /// Position the door icon using Figma coordinates (top-left corner)
    /// This automatically converts to SwiftUI's center-based positioning
    /// Note: For door icons, use the size to calculate the offset
    func positioned(figmaX: CGFloat, figmaY: CGFloat, iconSize: CGFloat) -> some View {
        self.position(x: figmaX + iconSize / 2, y: figmaY + iconSize / 2)
    }
    
    /// Position the door icon at specific center coordinates (legacy method)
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
                    MapDoorIcon(zoomScale: 1.0, style: .inverted)
                    Text("Standard")
                        .font(.caption)
                        .foregroundColor(.white)
                }
                
                VStack(spacing: 8) {
                    MapDoorIcon(zoomScale: 1.0, style: .inverted)
                    Text("Inverted")
                        .font(.caption)
                        .foregroundColor(.white)
                }
                
                VStack(spacing: 8) {
                    MapDoorIcon(zoomScale: 1.0, style: .maintenanceHatch)
                    Text("Maint Hatch")
                        .font(.caption)
                        .foregroundColor(.white)
                }
            }
            
            HStack(spacing: 60) {
                VStack(spacing: 8) {
                    MapDoorIcon(zoomScale: 1.0, style: .airlock)
                    Text("Airlock")
                        .font(.caption)
                        .foregroundColor(.white)
                }
                
                VStack(spacing: 8) {
                    MapDoorIcon(zoomScale: 1.0, style: .airlock, size: 46)
                    Text("Airlock (Large)")
                        .font(.caption)
                        .foregroundColor(.white)
                }
                
                VStack(spacing: 8) {
                    MapDoorIcon(zoomScale: 1.0, style: .waterway)
                    Text("Waterway")
                        .font(.caption)
                        .foregroundColor(.white)
                }
            }
            
            Text("Custom colors:")
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack(spacing: 40) {
                VStack(spacing: 8) {
                    MapDoorIcon(
                        zoomScale: 1.0,
                        style: .standard,
                        outerColor: .cyan,
                        innerColor: .purple
                    )
                    Text("Cyan/Purple")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapDoorIcon(
                        zoomScale: 1.0,
                        style: .standard,
                        outerColor: .yellow,
                        innerColor: .orange
                    )
                    Text("Yellow/Orange")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    MapDoorIcon(
                        zoomScale: 1.0,
                        style: .inverted,
                        outerColor: .green,
                        innerColor: .white
                    )
                    Text("Green/White")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
        }
    }
    .frame(width: 400, height: 450)
    .preferredColorScheme(.dark)
}
