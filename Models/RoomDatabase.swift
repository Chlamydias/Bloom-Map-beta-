//
//  RoomDatabase.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Room Data for Each Floor
class RoomDatabase {
    static let surfaceRooms: [Room] = [
        Room(
            name: "DeLange Landing Pad",
            nameJapanese: "デランジュ着陸パッド",
            x: 300, y: 200,
            width: 800, height: 900,
            description: "Primary landing and departure zone for surface operations",
            features: ["Landing Platform", "Cargo Loading", "Decontamination"]
        ),
        Room(
            name: "Administration",
            nameJapanese: "管理棟",
            x: 3600, y: 400,
            width: 1100, height: 700,
            description: "Administrative offices and mission control center",
            features: ["Command Center", "Communications", "Personnel Office"]
        ),
        Room(
            name: "Storage",
            nameJapanese: "倉庫",
            x: 5200, y: 400,
            width: 1400, height: 900,
            description: "Equipment and supply storage facility",
            features: ["Equipment Racks", "Cold Storage", "Tool Repository"]
        ),
        Room(
            name: "Greenhouse",
            nameJapanese: "温室",
            x: 4100, y: 1200,
            width: 1400, height: 1600,
            description: "Botanical research and food production facility",
            features: ["Hydroponics", "Climate Control", "Research Station"]
        ),
        Room(
            name: "Garage",
            nameJapanese: "車庫",
            x: 5600, y: 1200,
            width: 1000, height: 1600,
            description: "Vehicle storage and maintenance bay",
            features: ["Repair Station", "Fuel Depot", "Vehicle Storage"]
        ),
        Room(
            name: "Choi Labs Access Lift",
            nameJapanese: "チョイ研究所アクセスリフト",
            x: 450, y: 2800,
            width: 600, height: 600,
            description: "High-speed elevator to underground research facilities",
            features: ["Secure Access", "Decontamination", "Emergency Override"]
        )
    ]
    
    static func rooms(for floor: Int) -> [Room] {
        switch floor {
        case 1: return surfaceRooms
        case 2, 3, 4: return [] // Add more rooms for other floors later
        default: return []
        }
    }
}
