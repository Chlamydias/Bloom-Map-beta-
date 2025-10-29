//
//  IndexView.swift
//  Bloom Map
//
//  Floor selection overlay with grid of level cards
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
                HStack(spacing: Constants.Layout.componentSpacing) {
                    VStack(spacing: Constants.Layout.componentSpacing) {
                        // Top left - Surface
                        LevelCard(
                            levelName: Constants.Floors.Names.surface,
                            levelNameJapanese: Constants.Floors.NamesJapanese.surface,
                            floorNumber: Constants.Floors.surfaceNumber,
                            rooms: [
                                "DeLange Landing Pad",
                                "Administration",
                                "Storage",
                                "Greenhouse",
                                "Garage",
                                "Choi Labs Access Lift"
                            ],
                            roomsJapanese: [
                                "デランジュ着陸パッド",
                                "管理棟",
                                "倉庫",
                                "温室",
                                "車庫",
                                "チョイ研究所アクセスリフト"
                            ],
                            isSelected: currentFloor == Constants.Floors.surfaceNumber,
                            haptic: haptic,
                            action: {
                                currentFloor = Constants.Floors.surfaceNumber
                                isPresented = false
                            }
                        )
                        
                        // Bottom left - Labs
                        LevelCard(
                            levelName: Constants.Floors.Names.labs,
                            levelNameJapanese: Constants.Floors.NamesJapanese.labs,
                            floorNumber: Constants.Floors.labsNumber,
                            rooms: [
                                "Surface Access",
                                "Crossroads",
                                "Storage",
                                "Habitation",
                                "Laboratories"
                            ],
                            roomsJapanese: [
                                "地上アクセス",
                                "交差点",
                                "倉庫",
                                "居住区",
                                "研究室"
                            ],
                            isSelected: currentFloor == Constants.Floors.labsNumber,
                            haptic: haptic,
                            action: {
                                currentFloor = Constants.Floors.labsNumber
                                isPresented = false
                            }
                        )
                    }
                    
                    VStack(spacing: Constants.Layout.componentSpacing) {
                        // Top right - Surface Access
                        LevelCard(
                            levelName: Constants.Floors.Names.surfaceAccess,
                            levelNameJapanese: Constants.Floors.NamesJapanese.surfaceAccess,
                            floorNumber: Constants.Floors.surfaceAccessNumber,
                            rooms: [
                                "Surface Lift",
                                "Security Gate",
                                "Main Access Lift",
                                "Transit Monitor",
                                "Monitoring Station 01"
                            ],
                            roomsJapanese: [
                                "地上リフト",
                                "セキュリティゲート",
                                "メインアクセスリフト",
                                "輸送監視",
                                "監視ステーション01"
                            ],
                            isSelected: currentFloor == Constants.Floors.surfaceAccessNumber,
                            haptic: haptic,
                            action: {
                                currentFloor = Constants.Floors.surfaceAccessNumber
                                isPresented = false
                            }
                        )
                        
                        // Bottom right - Maintenance
                        LevelCard(
                            levelName: Constants.Floors.Names.maintenance,
                            levelNameJapanese: Constants.Floors.NamesJapanese.maintenance,
                            floorNumber: Constants.Floors.maintenanceNumber,
                            rooms: [
                                "Power Generator",
                                "Electrolysis",
                                "Water Pumps",
                                "Data Storage"
                            ],
                            roomsJapanese: [
                                "発電機",
                                "電気分解",
                                "ウォーターポンプ",
                                "データストレージ"
                            ],
                            isSelected: currentFloor == Constants.Floors.maintenanceNumber,
                            haptic: haptic,
                            action: {
                                currentFloor = Constants.Floors.maintenanceNumber
                                isPresented = false
                            }
                        )
                    }
                }
                .padding(Constants.Layout.standardPadding)
                .padding(.top, 0)
                .padding(.bottom, 75)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .ignoresSafeArea()
    }
}

// MARK: - Preview
#Preview {
    @Previewable @State var isPresented = true
    @Previewable @State var currentFloor = Constants.Floors.labsNumber
    let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    ZStack {
        Color.crtBackground
            .ignoresSafeArea()
        
        IndexView(
            isPresented: $isPresented,
            currentFloor: $currentFloor,
            haptic: haptic
        )
    }
    .preferredColorScheme(.dark)
}
