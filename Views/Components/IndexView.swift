//
//  IndexView.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Index View
struct IndexView: View {
    @Binding var isPresented: Bool
    @Binding var currentFloor: Int
    let haptic: UIImpactFeedbackGenerator
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                // Floor selection grid - fills space above bottom bar
                HStack(spacing: 22) {
                    VStack(spacing: 22) {
                        // Top left - Surface
                        LevelCard(
                            levelName: "SURFACE",
                            levelNameJapanese: "地表",
                            floorNumber: 1,
                            rooms: ["DeLange Landing Pad", "Administration", "Storage", "Greenhouse", "Garage", "Choi Labs Access Lift"],
                            roomsJapanese: ["デランジュ着陸パッド", "管理棟", "倉庫", "温室", "車庫", "チョイ研究所アクセスリフト"],
                            isSelected: currentFloor == 1,
                            haptic: haptic,
                            action: {
                                currentFloor = 1
                                isPresented = false
                            }
                        )
                        
                        // Bottom left - Labs
                        LevelCard(
                            levelName: "LABS",
                            levelNameJapanese: "研究所",
                            floorNumber: 3,
                            rooms: ["Surface Access", "Crossroads", "Storage", "Habitation", "Laboratories"],
                            roomsJapanese: ["地上アクセス", "交差点", "倉庫", "居住区", "研究室"],
                            isSelected: currentFloor == 3,
                            haptic: haptic,
                            action: {
                                currentFloor = 3
                                isPresented = false
                            }
                        )
                    }
                    
                    VStack(spacing: 22) {
                        // Top right - Surface Access
                        LevelCard(
                            levelName: "SURFACE ACCESS",
                            levelNameJapanese: "地表アクセス",
                            floorNumber: 2,
                            rooms: ["Surface Lift", "Security Gate", "Main Access Lift", "Transit Monitor", "Monitoring Station 01"],
                            roomsJapanese: ["地上リフト", "セキュリティゲート", "メインアクセスリフト", "輸送監視", "監視ステーション01"],
                            isSelected: currentFloor == 2,
                            haptic: haptic,
                            action: {
                                currentFloor = 2
                                isPresented = false
                            }
                        )
                        
                        // Bottom right - Maintenance
                        LevelCard(
                            levelName: "MAINTENANCE",
                            levelNameJapanese: "整備",
                            floorNumber: 4,
                            rooms: ["Power Generator", "Electrolysis", "Water Pumps", "Data Storage"],
                            roomsJapanese: ["発電機", "電気分解", "ウォーターポンプ", "データストレージ"],
                            isSelected: currentFloor == 4,
                            haptic: haptic,
                            action: {
                                currentFloor = 4
                                isPresented = false
                            }
                        )
                    }
                }
                .padding(20)
                .padding(.top, 0)
                .padding(.bottom, 75)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .ignoresSafeArea()
    }
}
