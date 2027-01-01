import SwiftUI

extension Color {
    static let screen = Color(red: 233/255, green: 231/255, blue: 227/255)
    static let coral = Color(red: 212/255, green: 83/255, blue: 63/255)
    static let shade = Color(red: 160/255, green: 151/255, blue: 138/255)
    static let muted = Color(red: 94/255, green: 90/255, blue: 85/255)      // grey text
    static let track = Color(red: 220/255, green: 216/255, blue: 210/255)   // empty ring
    static let raised = Color(red: 237/255, green: 235/255, blue: 231/255)  // selected pill
}

// the raised card, written once: use it with .softCard()
extension View {
    func softCard() -> some View {
        self
            .padding(.horizontal, 22)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.screen)
                    .shadow(color: .white.opacity(0.9), radius: 9, x: -8, y: -8)
                    .shadow(color: Color.shade.opacity(0.38), radius: 10, x: 9, y: 9)
            )
    }
}
