//
//  Alternative Non-Shader Glow Effect
//  Use this if you want to avoid shaders entirely
//

import SwiftUI

// Non-shader glow effect using blur and brightness
extension View {
    func nonShaderPhosphorGlow(radius: CGFloat = 8, brightness: Double = 0.3) -> some View {
        self
            .shadow(color: .white.opacity(0.6), radius: radius / 2)
            .shadow(color: .white.opacity(0.4), radius: radius)
            .shadow(color: .white.opacity(0.2), radius: radius * 1.5)
            .brightness(brightness * 0.1)
    }
}

// Usage in ContentView:
// Replace .phosphorGlow(intensity: 4.0, brightness: 1.3)
// With    .nonShaderPhosphorGlow(radius: 8, brightness: 0.3)
