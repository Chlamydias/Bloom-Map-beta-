#include <metal_stdlib>
#include <SwiftUI/SwiftUI_Metal.h>
using namespace metal;

[[ stitchable ]] half4 chromaticAberration(
    float2 position,
    SwiftUI::Layer layer,
    float strength,
    float2 offset
) {
    // Use gyroscope offset to shift the chromatic aberration direction
    float2 offsetR = offset * strength;
    float2 offsetB = -offset * strength;
    
    // Sample each color channel with different offsets
    // Clamp positions to ensure they stay within valid bounds
    float2 posR = position + offsetR;
    float2 posB = position + offsetB;
    
    half4 redSample = layer.sample(posR);
    half4 greenSample = layer.sample(position);
    half4 blueSample = layer.sample(posB);
    
    // Combine channels
    return half4(
        redSample.r,
        greenSample.g,
        blueSample.b,
        greenSample.a
    );
}

[[ stitchable ]] half4 glow(
    float2 position,
    SwiftUI::Layer layer,
    float intensity
) {
    // Sample the original color
    half4 original = layer.sample(position);
    
    // Sample surrounding pixels for blur effect
    half4 blur = half4(0.0);
    float totalWeight = 0.0;
    
    // Simple 3x3 box blur
    for (float x = -1.0; x <= 1.0; x += 1.0) {
        for (float y = -1.0; y <= 1.0; y += 1.0) {
            float2 offset = float2(x, y) * intensity;
            float weight = 1.0;
            blur += layer.sample(position + offset) * weight;
            totalWeight += weight;
        }
    }
    
    blur /= totalWeight;
    
    // Blend original with blur for glow effect - increased for more phosphor
    // More blur = more glow
    return mix(original, blur, 0.5) * 1.2; // Increased blend and brightness
}

[[ stitchable ]] half4 phosphorGlow(
    float2 position,
    SwiftUI::Layer layer,
    float intensity,
    float brightness
) {
    // Sample the original color
    half4 original = layer.sample(position);
    
    // Multi-pass blur for softer, more phosphor-like glow
    half4 blur = half4(0.0);
    float totalWeight = 0.0;
    
    // Larger kernel for more diffuse glow
    for (float x = -2.0; x <= 2.0; x += 1.0) {
        for (float y = -2.0; y <= 2.0; y += 1.0) {
            float2 offset = float2(x, y) * intensity;
            // Gaussian-like weight falloff
            float dist = length(float2(x, y));
            float weight = exp(-dist * dist * 0.2);
            blur += layer.sample(position + offset) * weight;
            totalWeight += weight;
        }
    }
    
    blur /= totalWeight;
    
    // Create stronger glow by mixing more blur and adding brightness
    // Preserve alpha for proper compositing
    half4 glowColor = mix(original, blur, 0.7) * brightness;
    return half4(glowColor.rgb, original.a);
}

[[ stitchable ]] half4 crtScanlines(
    float2 position,
    SwiftUI::Layer layer,
    float lineHeight,
    float intensity,
    float time
) {
    // Sample the original color
    half4 color = layer.sample(position);
    
    // Create horizontal scanlines
    float scanline = sin(position.y / lineHeight);
    
    // Add subtle movement to scanlines for authenticity
    float flicker = sin(time * 0.5 + position.y * 0.01) * 0.02 + 1.0;
    
    // Modulate the scanline intensity
    float darken = 1.0 - (scanline * 0.5 + 0.5) * intensity;
    
    // Apply scanlines with flicker
    color.rgb *= darken * flicker;
    
    // Add subtle vignette for CRT curvature effect
    // Simplified without layer.size
    float2 center = float2(position.x / 2.0, position.y / 2.0);
    float dist = length(center) * 0.001;
    float vignette = 1.0 - smoothstep(0.5, 1.0, dist);
    color.rgb *= mix(0.7, 1.0, vignette);
    
    return color;
}

[[ stitchable ]] half4 crtCombined(
    float2 position,
    SwiftUI::Layer layer,
    float lineHeight,
    float scanlineIntensity,
    float time,
    float curvature
) {
    // Sample the original color
    half4 color = layer.sample(position);
    
    // Create horizontal scanlines
    float scanline = sin(position.y / lineHeight);
    
    // Add subtle movement to scanlines for authenticity
    float flicker = sin(time * 0.5 + position.y * 0.01) * 0.015 + 1.0;
    
    // Modulate the scanline intensity
    float darken = 1.0 - (scanline * 0.5 + 0.5) * scanlineIntensity;
    
    // Apply scanlines with flicker
    color.rgb *= darken * flicker;
    
    // Add vignette for CRT curvature effect
    // Simplified without layer.size
    float2 center = float2(position.x / 2.0, position.y / 2.0);
    float dist = length(center) * curvature * 0.001;
    float vignette = 1.0 - smoothstep(0.3, 1.2, dist);
    color.rgb *= mix(0.6, 1.0, vignette);
    
    // Add subtle RGB noise/grain
    float noise = fract(sin(dot(position, float2(12.9898, 78.233)) + time) * 43758.5453) * 0.03;
    color.rgb += noise;
    
    return color;
}

[[ stitchable ]] half4 horizontalChromaticAberration(
    float2 position,
    SwiftUI::Layer layer,
    float strength
) {
    // Horizontal chromatic aberration only (for scan line effect)
    float2 offsetR = float2(strength, 0.0);      // Red shifts right
    float2 offsetB = float2(-strength, 0.0);     // Blue shifts left
    
    // Sample each color channel with horizontal offsets
    // Clamp positions to ensure they stay within valid bounds
    float2 posR = position + offsetR;
    float2 posB = position + offsetB;
    
    half4 redSample = layer.sample(posR);
    half4 greenSample = layer.sample(position);
    half4 blueSample = layer.sample(posB);
    
    // Combine channels
    return half4(
        redSample.r,
        greenSample.g,
        blueSample.b,
        greenSample.a
    );
}

[[ stitchable ]] half4 extremeContrast(
    float2 position,
    SwiftUI::Layer layer,
    float intensity
) {
    // Sample the original color
    half4 color = layer.sample(position);
    
    // Convert to grayscale for luminance calculation
    float luminance = dot(color.rgb, half3(0.299, 0.587, 0.114));
    
    // Apply extreme contrast
    // intensity controls how extreme: 1.0 = normal, 2.0+ = extreme
    float contrastedLuminance = pow(luminance, 1.0 / intensity);
    
    // Apply contrast while preserving color ratios
    half3 contrastedColor = color.rgb * (contrastedLuminance / max(luminance, 0.001));
    
    // Clamp to valid range and boost slightly for CRT "bloom" effect
    contrastedColor = clamp(contrastedColor, 0.0, 1.0) * 1.2;
    
    return half4(contrastedColor, color.a);
}

<<<<<<< Updated upstream
// MARK: - Static Noise Effect
/// GPU-accelerated static noise for CRT scan line trail effect
/// Replaces CPU-intensive Canvas drawing with shader-based noise generation
[[ stitchable ]] half4 staticNoise(
    float2 position,
    half4 color,
    float time,
    float intensity,
    float density,
    float trailHeight
) {
    // Normalize Y position within the trail (0 = top/far, 1 = bottom/near scan line)
    float normalizedY = position.y / trailHeight;

    // Fade: densest at bottom (near scan line), fading toward top
    float fade = normalizedY;

    // Generate pseudo-random noise using position and time
    // This matches the original Canvas implementation's noise algorithm
    float seed = position.x * 12.9898 + position.y * 78.233 + time * 43758.5453;
    float noise = fract(sin(seed) * 43758.5453);

    // Threshold based on density (higher density = more visible particles)
    float threshold = 0.5 - (density * 0.2);

    // Only show noise above threshold
    if (noise < threshold) {
        return half4(0.0, 0.0, 0.0, 0.0); // Transparent
    }

    // Calculate final alpha with fade and intensity
    float alpha = fade * 0.15 * intensity * noise;

    // CRT green color (approximately 0.2, 1.0, 0.3)
    half3 crtGreen = half3(0.2, 1.0, 0.3);

    return half4(crtGreen * alpha, alpha);
=======
[[ stitchable ]] half4 colorInversion(
    float2 position,
    SwiftUI::Layer layer,
    float intensity
) {
    // Sample the original color
    half4 color = layer.sample(position);
    
    // Invert RGB channels (1.0 - value)
    half3 inverted = half3(1.0) - color.rgb;
    
    // Mix between original and inverted based on intensity
    // intensity = 0.0: no inversion, intensity = 1.0: full inversion
    half3 result = mix(color.rgb, inverted, intensity);
    
    // Preserve alpha
    return half4(result, color.a);
>>>>>>> Stashed changes
}

