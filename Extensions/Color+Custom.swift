//
//  Color+Custom.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//

import SwiftUI

// MARK: - Custom Colors
extension Color {
    /// Main background color for CRT aesthetic
    static let crtBackground = Color(red: 26/255, green: 6/255, blue: 6/255)
    
    /// Primary accent color - coral red
    static let coralRed = Color(red: 0xFB/255, green: 0x4C/255, blue: 0x4F/255)
    
    /// Dark border color matching background
    static let darkBorder = Color(red: 0x1A/255, green: 0x06/255, blue: 0x06/255)
    
    /// Selected/active state background
    static let selectedBackground = Color(red: 0x54/255, green: 0x13/255, blue: 0x14/255)
    
    /// Dimmed coral red for inactive states
    static let coralRedDimmed = Color(red: 0xA7/255, green: 0x30/255, blue: 0x32/255)
    
    /// CRT green for terminal effects
    static let crtGreen = Color.green
}
