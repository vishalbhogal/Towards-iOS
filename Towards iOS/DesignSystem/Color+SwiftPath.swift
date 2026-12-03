//
//  Color+SwiftPath.swift
//  SwiftPath design system: colors
//
//  The six colors live in Assets.xcassets (ink, paper, signal, fill, line, muted).
//
//  Xcode 15+ already generates `Color.ink`, `.ink` etc. from the asset catalog
//  ("Generate Swift Asset Symbol Extensions" = Yes, the default). So you do NOT
//  write `static let ink = Color("ink")` yourself: that would clash with the
//  generated symbol. This file only adds the semantic names the screens use.
//
//  Gotcha: SwiftUI already has a `.fill` shape style (FillShapeStyle), so the
//  short form `.fill` can mean the system one. Write `Color.fill` to be safe.
//

import SwiftUI

extension Color {
    /// Small red text on white (5:1 contrast). Use signal only for fills,
    /// type 24pt and up, or anything on ink.
    /// Light: #C62A12 on paper. Dark: #FF5A3C, so it stays readable on ink.
    static let signalText = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0xFF / 255, green: 0x5A / 255, blue: 0x3C / 255, alpha: 1)
            : UIColor(red: 0xC6 / 255, green: 0x2A / 255, blue: 0x12 / 255, alpha: 1)
    })

    // The "Try it" card is a dark card in both modes.
    /// Card surface. Light: #111111. Dark: #1C1C1C, so it lifts off the #111111 page.
    static let card = dynamic(light: 0x111111, dark: 0x1C1C1C)
    /// Demo panel inside the card. Light: #1C1C1C. Dark: #262626.
    static let cardInset = dynamic(light: 0x1C1C1C, dark: 0x262626)
    /// Segmented track and chip on the card. Light: #262626. Dark: #333333.
    static let cardTrack = dynamic(light: 0x262626, dark: 0x333333)
    /// Secondary text on the card. #A8A8A8 in both modes.
    static let cardMuted = dynamic(light: 0xA8A8A8, dark: 0xA8A8A8)
    /// Primary text on the card. #FFFFFF in both modes.
    static let cardText = dynamic(light: 0xFFFFFF, dark: 0xFFFFFF)
    /// Text on a white pill inside the card. #111111 in both modes.
    static let cardInk = dynamic(light: 0x111111, dark: 0x111111)

    private static func dynamic(light: UInt32, dark: UInt32) -> Color {
        Color(uiColor: UIColor { traits in
            let hex = traits.userInterfaceStyle == .dark ? dark : light
            return UIColor(
                red: CGFloat((hex >> 16) & 0xFF) / 255,
                green: CGFloat((hex >> 8) & 0xFF) / 255,
                blue: CGFloat(hex & 0xFF) / 255,
                alpha: 1
            )
        })
    }
}

extension ShapeStyle where Self == Color {
    static var signalText: Color { Color.signalText }
    static var card: Color { Color.card }
    static var cardInset: Color { Color.cardInset }
    static var cardTrack: Color { Color.cardTrack }
    static var cardMuted: Color { Color.cardMuted }
    static var cardText: Color { Color.cardText }
    static var cardInk: Color { Color.cardInk }
}

#Preview("Palette") {
    let swatches: [(String, Color)] = [
        ("ink", Color.ink), ("paper", Color.paper), ("signal", Color.signal),
        ("fill", Color.fill), ("line", Color.line), ("muted", Color.muted),
        ("card", Color.card), ("cardInset", Color.cardInset), ("cardTrack", Color.cardTrack),
        ("cardMuted", Color.cardMuted), ("cardText", Color.cardText), ("cardInk", Color.cardInk),
    ]
    return List(swatches, id: \.0) { name, color in
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 12)
                .fill(color)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.line))
                .frame(width: 56, height: 40)
            Text(name).font(.headline)
        }
    }
}
