import SwiftUI

extension Color {
    static let appBackground = Color(red: 29/255, green: 29/255, blue: 29/255)
    static let appCard = Color(red: 43/255, green: 47/255, blue: 48/255)
    static let appPrimary = Color(red: 155/255, green: 208/255, blue: 183/255)
    static let appMainText = Color.white
    static let appSecondaryText = Color(white: 0.7)
    static func adaptiveTextColor(for backgroundIsDark: Bool) -> Color {
        return backgroundIsDark ? .white : .black
    }
}
