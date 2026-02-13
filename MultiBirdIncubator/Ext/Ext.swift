import Foundation
import SwiftUI

extension Color {
    static let bg          = Color(hex: "FFF6D5")
    static let cardSand    = Color(hex: "FFE8A8")
    static let cardCream   = Color(hex: "FFF1C2")
    static let yellowBtn   = Color(hex: "FFB800")
    static let orangeBtn   = Color(hex: "FF7A00")
    static let gloss       = Color(hex: "FFE58F")
    static let brownText   = Color(hex: "3A2400")
    static let brownLight  = Color(hex: "6B4A12")
    static let success     = Color(hex: "FFCF57")
    static let warning     = Color(hex: "FF2E00")
    static let textBrown  = Color(hex: "3A2400")
    static let textLight  = Color(hex: "6B4A12")
    
    init(hex: String) {
        let scanner = Scanner(string: hex.hasPrefix("#") ? String(hex.dropFirst()) : hex)
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8  & 0xFF)) / 255
        let b = Double((rgb      & 0xFF)) / 255
        self.init(red: r, green: g, blue: b)
    }
}

extension Double {
    func format(digits: Int) -> String {
        return String(format: "%.\(digits)f", self)
    }
}
