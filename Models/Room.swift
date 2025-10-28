//
//  Room.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Room Data Model
struct Room: Identifiable {
    let id = UUID()
    let name: String
    let nameJapanese: String
    let x: CGFloat
    let y: CGFloat
    let width: CGFloat
    let height: CGFloat
    let description: String
    let features: [String]
}
