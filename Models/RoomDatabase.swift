//
//  RoomDatabase.swift
//  Bloom Map
//
//  Database of all rooms across all floors
//

import SwiftUI

// MARK: - Room Data for Each Floor
class RoomDatabase {
    
    // MARK: - Surface Floor (Level 1)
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
    
    // MARK: - Surface Access Floor (Level 2)
    static let surfaceAccessRooms: [Room] = [
        Room(
            name: "Surface Lift",
            nameJapanese: "地上リフト",
            x: 600, y: 400,
            width: 500, height: 700,
            description: "Primary vertical transport to surface level",
            features: ["Cargo Capacity", "Emergency Power", "Pressurization System"]
        ),
        Room(
            name: "Security Gate",
            nameJapanese: "セキュリティゲート",
            x: 1300, y: 600,
            width: 800, height: 500,
            description: "Checkpoint for all personnel entering underground facilities",
            features: ["Biometric Scanner", "Airlock", "Security Console"]
        ),
        Room(
            name: "Main Access Lift",
            nameJapanese: "メインアクセスリフト",
            x: 2400, y: 400,
            width: 600, height: 800,
            description: "Main elevator shaft connecting all underground levels",
            features: ["Multi-Level Access", "Emergency Braking", "Communication System"]
        ),
        Room(
            name: "Transit Monitor",
            nameJapanese: "輸送監視",
            x: 3200, y: 700,
            width: 900, height: 600,
            description: "Central hub for monitoring all facility traffic",
            features: ["Live Feeds", "Access Control", "Emergency Alerts"]
        ),
        Room(
            name: "Monitoring Station 01",
            nameJapanese: "監視ステーション01",
            x: 4400, y: 500,
            width: 700, height: 800,
            description: "Security monitoring and surveillance station",
            features: ["Camera Network", "Alarm System", "Emergency Response"]
        )
    ]
    
    // MARK: - Labs Floor (Level 3)
    static let labsRooms: [Room] = [
        Room(
            name: "Surface Access",
            nameJapanese: "地上アクセス",
            x: 800, y: 300,
            width: 700, height: 600,
            description: "Connection point to surface access level",
            features: ["Elevator Access", "Decontamination Shower", "Emergency Exit"]
        ),
        Room(
            name: "Crossroads",
            nameJapanese: "交差点",
            x: 1700, y: 400,
            width: 1200, height: 800,
            description: "Central junction connecting all lab sections",
            features: ["Navigation Hub", "Rest Area", "Emergency Assembly Point"]
        ),
        Room(
            name: "Storage",
            nameJapanese: "倉庫",
            x: 3100, y: 500,
            width: 1000, height: 900,
            description: "Secure storage for research materials and equipment",
            features: ["Climate Control", "Hazmat Storage", "Inventory System"]
        ),
        Room(
            name: "Habitation",
            nameJapanese: "居住区",
            x: 4300, y: 300,
            width: 1300, height: 1100,
            description: "Living quarters for research staff",
            features: ["Sleeping Quarters", "Recreation Room", "Medical Bay"]
        ),
        Room(
            name: "Laboratories",
            nameJapanese: "研究室",
            x: 1200, y: 1400,
            width: 1800, height: 1400,
            description: "Primary research and experimentation facilities",
            features: ["Clean Rooms", "Analysis Equipment", "Specimen Storage"]
        )
    ]
    
    // MARK: - Maintenance Floor (Level 4)
    static let maintenanceRooms: [Room] = [
        Room(
            name: "Power Generator",
            nameJapanese: "発電機",
            x: 1000, y: 500,
            width: 1200, height: 1000,
            description: "Main power generation and distribution center",
            features: ["Backup Generators", "Power Grid", "Monitoring Systems"]
        ),
        Room(
            name: "Electrolysis",
            nameJapanese: "電気分解",
            x: 2400, y: 600,
            width: 900, height: 800,
            description: "Water processing and oxygen generation facility",
            features: ["Water Purification", "Oxygen Production", "Storage Tanks"]
        ),
        Room(
            name: "Water Pumps",
            nameJapanese: "ウォーターポンプ",
            x: 3500, y: 700,
            width: 1100, height: 900,
            description: "Water circulation and distribution system",
            features: ["Main Pumps", "Filtration", "Pressure Regulation"]
        ),
        Room(
            name: "Data Storage",
            nameJapanese: "データストレージ",
            x: 4800, y: 500,
            width: 1000, height: 1100,
            description: "Secure server room and data center",
            features: ["Server Racks", "Cooling System", "Backup Storage"]
        )
    ]
    
    // MARK: - Room Retrieval
    /// Returns the rooms for a specific floor
    /// - Parameter floor: The floor number (1-4)
    /// - Returns: Array of rooms for that floor
    static func rooms(for floor: Int) -> [Room] {
        switch floor {
        case Constants.Floors.surfaceNumber:
            return surfaceRooms
        case Constants.Floors.surfaceAccessNumber:
            return surfaceAccessRooms
        case Constants.Floors.labsNumber:
            return labsRooms
        case Constants.Floors.maintenanceNumber:
            return maintenanceRooms
        default:
            return []
        }
    }
    
    /// Returns all rooms across all floors
    static var allRooms: [Room] {
        return surfaceRooms + surfaceAccessRooms + labsRooms + maintenanceRooms
    }
}
