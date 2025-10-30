//
//  Text+Styling.swift
//  Bloom Map
//
//  Extension for applying centralized text styles
//

import SwiftUI

extension Text {
    // MARK: - Style Application Methods
    
    /// Apply hero text style
    func heroStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Hero.size,
                weight: Constants.Typography.Hero.weight,
                design: Constants.Typography.Hero.design
            ))
            .kerning(Constants.Typography.Hero.kerning)
    }
    
    /// Apply title text style
    func titleStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Title.size,
                weight: Constants.Typography.Title.weight,
                design: Constants.Typography.Title.design
            ))
            .kerning(Constants.Typography.Title.kerning)
    }
    
    /// Apply subtitle text style
    func subtitleStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Subtitle.size,
                weight: Constants.Typography.Subtitle.weight,
                design: Constants.Typography.Subtitle.design
            ))
            .kerning(Constants.Typography.Subtitle.kerning)
    }
    
    /// Apply body text style
    func bodyStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Body.size,
                weight: Constants.Typography.Body.weight,
                design: Constants.Typography.Body.design
            ))
            .kerning(Constants.Typography.Body.kerning)
    }
    
    /// Apply body large text style
    func bodyLargeStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.BodyLarge.size,
                weight: Constants.Typography.BodyLarge.weight,
                design: Constants.Typography.BodyLarge.design
            ))
            .kerning(Constants.Typography.BodyLarge.kerning)
    }
    
    /// Apply caption text style
    func captionStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Caption.size,
                weight: Constants.Typography.Caption.weight,
                design: Constants.Typography.Caption.design
            ))
            .kerning(Constants.Typography.Caption.kerning)
    }
    
    /// Apply caption regular text style
    func captionRegularStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.CaptionRegular.size,
                weight: Constants.Typography.CaptionRegular.weight,
                design: Constants.Typography.CaptionRegular.design
            ))
            .kerning(Constants.Typography.CaptionRegular.kerning)
    }
    
    /// Apply small text style
    func smallStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Small.size,
                weight: Constants.Typography.Small.weight,
                design: Constants.Typography.Small.design
            ))
            .kerning(Constants.Typography.Small.kerning)
    }
    
    /// Apply tiny text style
    func tinyStyle() -> some View {
        self
            .font(.system(
                size: Constants.Typography.Tiny.size,
                weight: Constants.Typography.Tiny.weight,
                design: Constants.Typography.Tiny.design
            ))
            .kerning(Constants.Typography.Tiny.kerning)
    }
}
