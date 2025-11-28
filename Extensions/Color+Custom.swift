//
//  Color+Custom.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//

import SwiftUI

// MARK: - Custom Colors
extension Color {
    /// Main background color for CRT aesthetic - Deep black with slight red phosphor glow
    static let crtBackground = Color(red: 12/255, green: 0/255, blue: 0/255)
    
    /// Primary accent color - Electric coral red with CRT glow (100% brightness)
    static let coralRed = Color(red: 0xFF/255, green: 0x33/255, blue: 0x33/255)  // Maximum saturation coral
    
    /// Dark border color matching background
    static let darkBorder = Color(red: 0x0C/255, green: 0x00/255, blue: 0x00/255)
    
    /// Selected/active state background - Medium coral (50% brightness)
    static let selectedBackground = Color(red: 0xBB/255, green: 0x22/255, blue: 0x22/255)
    
    /// Dimmed coral red for inactive states - Dark coral (25% brightness)
    static let coralRedDimmed = Color(red: 0x66/255, green: 0x11/255, blue: 0x11/255)
    
    /// CRT green for terminal effects - Classic phosphor green
    static let crtGreen = Color(red: 0x00/255, green: 0xFF/255, blue: 0x00/255)  // Pure CRT green
    
    // MARK: - Map Room Colors
    
    /// White color for map elements - Bright phosphor white
    static let white = Color(red: 0xFF/255, green: 0xFF/255, blue: 0xFF/255)
    
    /// Dark background color for map elements
    static let dark = Color(red: 0x0C/255, green: 0x00/255, blue: 0x00/255)
    
    // Primary/Main colors - Electric Coral gradient (0° on color wheel)
    // Even progression: 100% → 75% → 50% → 25% lightness
    static let main = Color(red: 0xFF/255, green: 0x66/255, blue: 0x66/255)      // 75% - Bright coral
    static let primary1 = Color(red: 0xFF/255, green: 0x33/255, blue: 0x33/255)  // 100% - Electric coral (primary)
    static let primary2 = Color(red: 0xBB/255, green: 0x22/255, blue: 0x22/255)  // 50% - Medium coral
    static let primary3 = Color(red: 0x66/255, green: 0x11/255, blue: 0x11/255)  // 25% - Dark coral
    
    // Storage colors - Electric Purple/Magenta (complementary split, ~270°)
    // Even steps: Bright → Medium-Dark
    static let storage1 = Color(red: 0xFF/255, green: 0x66/255, blue: 0xFF/255)  // Bright magenta
    static let storage2 = Color(red: 0xBB/255, green: 0x22/255, blue: 0xDD/255)  // Medium-dark purple
    
    // Habitation colors - Electric Yellow/Orange (analogous, ~45°)
    // Even steps: Bright → Medium
    static let hab1 = Color(red: 0xFF/255, green: 0xFF/255, blue: 0x33/255)      // Bright yellow (easier on eyes than pure)
    static let hab2 = Color(red: 0xFF/255, green: 0xAA/255, blue: 0x00/255)      // Medium orange
    
    // Labs colors - Electric Cyan/Blue (triadic, ~180°)
    // Even 4-step gradient: 100% → 75% → 50% → 25%
    static let labs1 = Color(red: 0x66/255, green: 0xFF/255, blue: 0xFF/255)     // 75% - Bright cyan
    static let labs2 = Color(red: 0x00/255, green: 0xDD/255, blue: 0xFF/255)     // 100% - Electric cyan
    static let labs3 = Color(red: 0x00/255, green: 0x99/255, blue: 0xDD/255)     // 50% - Medium blue
    static let labs4 = Color(red: 0x00/255, green: 0x55/255, blue: 0x99/255)     // 25% - Dark blue
    
    // Maintenance colors - Electric Lime/Green (complementary split, ~120°)
    // Even steps: Bright → Medium
    static let maintenance1 = Color(red: 0xBB/255, green: 0xFF/255, blue: 0x33/255)  // Bright lime
    static let maintenance2 = Color(red: 0x55/255, green: 0xDD/255, blue: 0x22/255)  // Medium green
}

// MARK: - Color Palette Preview
#Preview("Color Palette") {
    struct ColorPaletteView: View {
        var body: some View {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    Text("Bloom Map Color Palette")
                        .font(.title.bold())
                        .foregroundColor(.coralRed)
                        .padding(.top)
                    
                    Text("Electric CRT phosphor colors with maximum saturation")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                    
                    // Core UI Colors
                    ColorSection(
                        title: "Core UI",
                        colors: [
                            ("Background", .crtBackground),
                            ("Coral Red", .coralRed),
                            ("Dimmed", .coralRedDimmed),
                            ("Selected BG", .selectedBackground),
                            ("Dark Border", .darkBorder),
                            ("CRT Green", .crtGreen)
                        ]
                    )
                    
                    // Primary/Main Colors
                    ColorSection(
                        title: "Primary Colors (Coral - 0°)",
                        subtitle: "Main room type gradient",
                        colors: [
                            ("Main", .main),
                            ("Primary 1", .primary1),
                            ("Primary 2", .primary2),
                            ("Primary 3", .primary3)
                        ]
                    )
                    
                    // Storage Colors
                    ColorSection(
                        title: "Storage (Purple - 270°)",
                        subtitle: "Complementary split",
                        colors: [
                            ("Storage 1", .storage1),
                            ("Storage 2", .storage2)
                        ]
                    )
                    
                    // Habitation Colors
                    ColorSection(
                        title: "Habitation (Amber - 45°)",
                        subtitle: "Analogous harmony",
                        colors: [
                            ("Hab 1", .hab1),
                            ("Hab 2", .hab2)
                        ]
                    )
                    
                    // Labs Colors
                    ColorSection(
                        title: "Labs (Teal - 180°)",
                        subtitle: "Triadic harmony",
                        colors: [
                            ("Labs 1", .labs1),
                            ("Labs 2", .labs2),
                            ("Labs 3", .labs3),
                            ("Labs 4", .labs4)
                        ]
                    )
                    
                    // Maintenance Colors
                    ColorSection(
                        title: "Maintenance (Lime - 120°)",
                        subtitle: "Complementary split",
                        colors: [
                            ("Maintenance 1", .maintenance1),
                            ("Maintenance 2", .maintenance2)
                        ]
                    )
                    
                    // Color Theory Summary
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Color Theory")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        InfoRow(icon: "🎨", title: "Primary", description: "Electric Coral (#FF3333) - CRT red phosphor")
                        InfoRow(icon: "🔺", title: "Triadic", description: "Coral, Cyan, Lime - Pure saturation")
                        InfoRow(icon: "🎯", title: "Analogous", description: "Coral + Yellow/Orange - Hot glow")
                        InfoRow(icon: "⚡️", title: "Saturation", description: "Maximum RGB values for CRT vibes")
                    }
                    .padding()
                    .background(Color.selectedBackground)
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
                .padding(.bottom)
            }
            .background(Color.crtBackground)
        }
    }
    
    struct ColorSection: View {
        let title: String
        var subtitle: String? = nil
        let colors: [(String, Color)]
        
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    if let subtitle = subtitle {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.6))
                    }
                }
                
                VStack(spacing: 8) {
                    ForEach(Array(colors.enumerated()), id: \.offset) { _, colorPair in
                        HStack(spacing: 12) {
                            // Color swatch
                            RoundedRectangle(cornerRadius: 8)
                                .fill(colorPair.1)
                                .frame(width: 60, height: 44)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                )
                            
                            // Color name
                            Text(colorPair.0)
                                .font(.body)
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            // Hex code
                            Text(colorPair.1.hexString)
                                .font(.system(.caption, design: .monospaced))
                                .foregroundColor(.white.opacity(0.7))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.black.opacity(0.3))
                                .cornerRadius(4)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(8)
                    }
                }
            }
            .padding()
            .background(Color.darkBorder.opacity(0.5))
            .cornerRadius(12)
            .padding(.horizontal)
        }
    }
    
    struct InfoRow: View {
        let icon: String
        let title: String
        let description: String
        
        var body: some View {
            HStack(alignment: .top, spacing: 12) {
                Text(icon)
                    .font(.title3)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.bold())
                        .foregroundColor(.white)
                    
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
            }
        }
    }
    
    return ColorPaletteView()
}

// MARK: - Helper Extension for Hex Display
private extension Color {
    var hexString: String {
        guard let components = UIColor(self).cgColor.components,
              components.count >= 3 else {
            return "#------"
        }
        
        let r = Int(components[0] * 255.0)
        let g = Int(components[1] * 255.0)
        let b = Int(components[2] * 255.0)
        
        return String(format: "#%02X%02X%02X", r, g, b)
    }
}
