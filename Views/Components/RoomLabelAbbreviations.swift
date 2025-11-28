//
//  RoomLabelAbbreviations.swift
//  Bloom Map
//
//  Smart abbreviation system for room labels
//  Provides progressive text shortening to prevent awkward word breaks
//

import Foundation

// MARK: - Abbreviation Level
enum AbbreviationLevel: Int, CaseIterable {
    case full = 0           // Full text: "SECURITY GATE"
    case standard = 1       // Standard abbreviation: "SECURITY GT"
    case short = 2          // Short abbreviation: "SEC GATE"
    case minimal = 3        // Minimal abbreviation: "SEC GT"
    case veryShort = 4      // Very short: "SEC"
    case ultraShort = 5     // Ultra short (initials): "SG"
}

// MARK: - Room Label Abbreviator
struct RoomLabelAbbreviator {
    
    /// Dictionary mapping full labels to their progressive abbreviations
    private static let abbreviations: [String: [AbbreviationLevel: String]] = [
        // Surface Access Floor
        "SURFACE\nLIFT": [
            .full: "SURFACE\nLIFT",
            .standard: "SURFACE\nLFT",
            .short: "SURF\nLIFT",
            .minimal: "SURF\nLFT",
            .veryShort: "S\nLFT",
            .ultraShort: "SL"
        ],
        "SECURITY\nGATE": [
            .full: "SECURITY\nGATE",
            .standard: "SECURITY\nGT",
            .short: "SEC\nGATE",
            .minimal: "SEC\nGT",
            .veryShort: "SEC",
            .ultraShort: "SG"
        ],
        "TRANSIT\nMONITOR": [
            .full: "TRANSIT\nMONITOR",
            .standard: "TRANSIT\nMON",
            .short: "TRAN\nMONITOR",
            .minimal: "TRAN\nMON",
            .veryShort: "TRAN",
            .ultraShort: "TM"
        ],
        "MONITORING\nSTATION 01": [
            .full: "MONITORING\nSTATION 01",
            .standard: "MONITORING\nSTA 01",
            .short: "MON\nSTATION 01",
            .minimal: "MON\nSTA 01",
            .veryShort: "MON\n01",
            .ultraShort: "M01"
        ],
        "MAIN LIFT": [
            .full: "MAIN LIFT",
            .standard: "MAIN LFT",
            .short: "MN LIFT",
            .minimal: "MN LFT",
            .veryShort: "MAIN",
            .ultraShort: "ML"
        ],
        
        // Labs Floor - Habitation
        "VIEW POD 01": [
            .full: "VIEW POD 01",
            .standard: "VIEW PD 01",
            .short: "VW POD 01",
            .minimal: "VW PD 01",
            .veryShort: "VP 01",
            .ultraShort: "V1"
        ],
        "VIEW POD 02": [
            .full: "VIEW POD 02",
            .standard: "VIEW PD 02",
            .short: "VW POD 02",
            .minimal: "VW PD 02",
            .veryShort: "VP 02",
            .ultraShort: "V2"
        ],
        "GYM": [
            .full: "GYM",
            .standard: "GYM",
            .short: "GYM",
            .minimal: "GYM",
            .veryShort: "GYM",
            .ultraShort: "G"
        ],
        "MAINTENANCE\nACCESS": [
            .full: "MAINTENANCE\nACCESS",
            .standard: "MAINTENANCE\nACCS",
            .short: "MAINT\nACCESS",
            .minimal: "MAINT\nACCS",
            .veryShort: "MNT\nACC",
            .ultraShort: "MA"
        ],
        "DORM 01": [
            .full: "DORM 01",
            .standard: "DORM 01",
            .short: "DRM 01",
            .minimal: "D 01",
            .veryShort: "D01",
            .ultraShort: "D1"
        ],
        "DORM 02": [
            .full: "DORM 02",
            .standard: "DORM 02",
            .short: "DRM 02",
            .minimal: "D 02",
            .veryShort: "D02",
            .ultraShort: "D2"
        ],
        "DORM 03": [
            .full: "DORM 03",
            .standard: "DORM 03",
            .short: "DRM 03",
            .minimal: "D 03",
            .veryShort: "D03",
            .ultraShort: "D3"
        ],
        "DORM 04": [
            .full: "DORM 04",
            .standard: "DORM 04",
            .short: "DRM 04",
            .minimal: "D 04",
            .veryShort: "D04",
            .ultraShort: "D4"
        ],
        "DORM 05": [
            .full: "DORM 05",
            .standard: "DORM 05",
            .short: "DRM 05",
            .minimal: "D 05",
            .veryShort: "D05",
            .ultraShort: "D5"
        ],
        "DORM 06": [
            .full: "DORM 06",
            .standard: "DORM 06",
            .short: "DRM 06",
            .minimal: "D 06",
            .veryShort: "D06",
            .ultraShort: "D6"
        ],
        "RESIDENCE COMS": [
            .full: "RESIDENCE COMS",
            .standard: "RESIDENCE COM",
            .short: "RES COMS",
            .minimal: "RES COM",
            .veryShort: "RES",
            .ultraShort: "RC"
        ],
        "GALLEY": [
            .full: "GALLEY",
            .standard: "GALLEY",
            .short: "GALLY",
            .minimal: "GAL",
            .veryShort: "GAL",
            .ultraShort: "G"
        ],
        "CLICKER": [
            .full: "CLICKER",
            .standard: "CLICKER",
            .short: "CLICK",
            .minimal: "CLK",
            .veryShort: "CLK",
            .ultraShort: "C"
        ],
        
        // Labs Floor - Main Rooms
        "CROSSROADS": [
            .full: "CROSSROADS",
            .standard: "CROSSROADS",
            .short: "CROSS RDS",
            .minimal: "CROSS",
            .veryShort: "XRDS",
            .ultraShort: "X"
        ],
        "MONITORING\nSTATION 02": [
            .full: "MONITORING\nSTATION 02",
            .standard: "MONITORING\nSTA 02",
            .short: "MON\nSTATION 02",
            .minimal: "MON\nSTA 02",
            .veryShort: "MON\n02",
            .ultraShort: "M02"
        ],
        
        // Labs Floor - Storage
        "SECURE STORAGE": [
            .full: "SECURE STORAGE",
            .standard: "SECURE STOR",
            .short: "SEC STORAGE",
            .minimal: "SEC STOR",
            .veryShort: "SEC ST",
            .ultraShort: "SS"
        ],
        "SECURITY\nCHECK": [
            .full: "SECURITY\nCHECK",
            .standard: "SECURITY\nCHK",
            .short: "SEC\nCHECK",
            .minimal: "SEC\nCHK",
            .veryShort: "SEC",
            .ultraShort: "SC"
        ],
        "GENERAL STORAGE": [
            .full: "GENERAL STORAGE",
            .standard: "GENERAL STOR",
            .short: "GEN STORAGE",
            .minimal: "GEN STOR",
            .veryShort: "GEN ST",
            .ultraShort: "GS"
        ],
        "COLD STORAGE": [
            .full: "COLD STORAGE",
            .standard: "COLD STOR",
            .short: "CLD STORAGE",
            .minimal: "CLD STOR",
            .veryShort: "CLD ST",
            .ultraShort: "CS"
        ],
        
        // Labs Floor - Testing Rooms
        "GENERAL TESTING": [
            .full: "GENERAL TESTING",
            .standard: "GENERAL TEST",
            .short: "GEN TESTING",
            .minimal: "GEN TEST",
            .veryShort: "GEN T",
            .ultraShort: "GT"
        ],
        "CLOSED ENVIRON TESTING": [
            .full: "CLOSED ENVIRON TESTING",
            .standard: "CLOSED ENVIRON TEST",
            .short: "CLS ENVIRON TEST",
            .minimal: "CLS ENV TEST",
            .veryShort: "CLS ENV",
            .ultraShort: "CE"
        ],
        "SAMPLE TESTING": [
            .full: "SAMPLE TESTING",
            .standard: "SAMPLE TEST",
            .short: "SMPL TESTING",
            .minimal: "SMPL TEST",
            .veryShort: "SMPL",
            .ultraShort: "ST"
        ],
        "SEA ENVIRON TESTING": [
            .full: "SEA ENVIRON TESTING",
            .standard: "SEA ENVIRON TEST",
            .short: "SEA ENV TESTING",
            .minimal: "SEA ENV TEST",
            .veryShort: "SEA ENV",
            .ultraShort: "SE"
        ],
        
        // Labs Floor - Other
        "REPORTS": [
            .full: "REPORTS",
            .standard: "REPORTS",
            .short: "RPRTS",
            .minimal: "RPT",
            .veryShort: "RPT",
            .ultraShort: "R"
        ],
        "DATA COMMS": [
            .full: "DATA COMMS",
            .standard: "DATA COMM",
            .short: "DATA COM",
            .minimal: "DTA COM",
            .veryShort: "D COM",
            .ultraShort: "DC"
        ],
        "AIRLOCK\nREUBEN": [
            .full: "AIRLOCK\nREUBEN",
            .standard: "AIRLOCK\nRBN",
            .short: "ALCK\nREUBEN",
            .minimal: "ALCK\nRBN",
            .veryShort: "AL\nRBN",
            .ultraShort: "AR"
        ],
        "AIRLOCK\nSAMUEL": [
            .full: "AIRLOCK\nSAMUEL",
            .standard: "AIRLOCK\nSML",
            .short: "ALCK\nSAMUEL",
            .minimal: "ALCK\nSML",
            .veryShort: "AL\nSML",
            .ultraShort: "AS"
        ]
    ]
    
    /// Get abbreviated label for a given level
    /// - Parameters:
    ///   - label: The full label text
    ///   - level: The abbreviation level to use
    /// - Returns: The abbreviated label, or original if no abbreviation exists
    static func abbreviate(_ label: String, level: AbbreviationLevel) -> String {
        let normalizedLabel = label.uppercased()
        
        guard let levelMap = abbreviations[normalizedLabel] else {
            // No abbreviation defined, return original
            return label
        }
        
        // Return the abbreviation for the requested level, or the closest available
        if let abbreviated = levelMap[level] {
            return abbreviated
        }
        
        // Fall back to less abbreviated versions if the requested level isn't available
        for fallbackLevel in AbbreviationLevel.allCases.reversed() where fallbackLevel.rawValue <= level.rawValue {
            if let abbreviated = levelMap[fallbackLevel] {
                return abbreviated
            }
        }
        
        return label
    }
    
    /// Automatically determine the best abbreviation level based on available space
    /// - Parameters:
    ///   - label: The full label text
    ///   - availableWidth: Width available for the text
    ///   - availableHeight: Height available for the text
    ///   - fontSize: Current font size
    /// - Returns: The appropriately abbreviated label
    static func smartAbbreviate(
        _ label: String,
        availableWidth: CGFloat,
        availableHeight: CGFloat,
        fontSize: CGFloat
    ) -> String {
        // Calculate approximate character capacity
        // Monospaced font: rough estimate is ~0.6 * fontSize per character
        let charWidth = fontSize * 0.6
        let maxCharsPerLine = Int(availableWidth / charWidth)
        
        // Calculate how many lines we can fit
        let lineHeight = fontSize * 1.2 // Including line spacing
        let maxLines = Int(availableHeight / lineHeight)
        
        // Total character budget
        let totalCharBudget = maxCharsPerLine * maxLines
        
        // Try each abbreviation level until we find one that fits
        for level in AbbreviationLevel.allCases {
            let abbreviated = abbreviate(label, level: level)
            let charCount = abbreviated.replacingOccurrences(of: "\n", with: "").count
            let lineCount = abbreviated.components(separatedBy: "\n").count
            
            // Check if it fits
            if charCount <= totalCharBudget && lineCount <= maxLines {
                return abbreviated
            }
        }
        
        // If even the shortest abbreviation doesn't fit, return it anyway
        return abbreviate(label, level: .ultraShort)
    }
    
    /// Get abbreviation based on zoom scale (convenience method)
    /// - Parameters:
    ///   - label: The full label text
    ///   - zoomScale: Current zoom scale
    /// - Returns: Appropriately abbreviated label for the zoom level
    static func abbreviateForZoom(_ label: String, zoomScale: CGFloat) -> String {
        // Map zoom scale to abbreviation level
        let level: AbbreviationLevel
        
        switch zoomScale {
        case 3.0...:
            level = .ultraShort      // Very zoomed in: use shortest
        case 2.0..<3.0:
            level = .veryShort       // Zoomed in: use very short
        case 1.5..<2.0:
            level = .minimal         // Slightly zoomed in: minimal
        case 1.0..<1.5:
            level = .short           // Normal: short abbreviations
        case 0.7..<1.0:
            level = .standard        // Zoomed out a bit: standard
        default:
            level = .full            // Zoomed out: full text
        }
        
        return abbreviate(label, level: level)
    }
}
