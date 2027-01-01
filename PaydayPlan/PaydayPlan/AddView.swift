import SwiftUI

struct AddView: View {
    
    let surp_cost = "Surprise cost"
    let card_tot = "Card total"
    let buffer: Decimal = 150
    
    enum Field { case amount, note }
    
    @State private var selected = "Surprise cost"
    @State private var surpriseText = ""
    @State private var cardText = ""
    @State private var note = ""
    @State private var card = "Amex"
    @FocusState private var focus: Field?      // which field has the keyboard
    
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Calculations
    
    var isCard: Bool { selected == card_tot }
    
    var amount: Decimal {
        let typed = isCard ? cardText : surpriseText
        return Decimal(string: typed.replacingOccurrences(of: ",", with: ".")) ?? 0
    }
    
    var cardLimit: Decimal { card == "Amex" ? 500 : 250 }
    
    var left: Decimal { (isCard ? cardLimit : buffer) - amount }
    
    var title: String {
        if isCard {
            return left >= 0 ? "\(left.formatted()) € left on \(card)" : "Over your \(card) limit"
        }
        return left >= 0 ? "Your buffer covers it" : "Over your buffer"
    }
    
    var message: String {
        if isCard {
            return "You have used \(amount.formatted()) of \(cardLimit.formatted()) € this month."
        }
        if left >= 0 {
            return "\(left.formatted()) € buffer left. Your goals stay untouched."
        }
        return "\((-left).formatted()) € more than your buffer can cover."
    }
    
    // MARK: - Screen
    
    var body: some View {
        ZStack {
            Color.screen
                .ignoresSafeArea()
                .onTapGesture { focus = nil }   // tap outside to close the keyboard
            
            VStack(spacing: 24) {
                // Header
                HStack {
                    Text("Add")
                        .font(.system(size: 30, weight: .bold))
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .buttonStyle(SoftPress())
                }
                
                // Switcher
                HStack {
                    tab(surp_cost)
                    tab(card_tot)
                }
                .font(.system(size: 15, weight: .semibold))
                .padding(4)
                .background(sunken)
                
                // Amount
                VStack(spacing: 4) {
                    Text(isCard ? "Current total in your \(card) app" : "How much?")
                        .font(.system(size: 15))
                        .foregroundStyle(.secondary)
                    HStack {
                        TextField("0", text: isCard ? $cardText : $surpriseText)
                            .keyboardType(.decimalPad)
                            .focused($focus, equals: .amount)
                            .fixedSize()
                        Text("€")
                    }
                    .font(.system(size: 68, weight: .bold))
                }
                .padding(.vertical, 16)
                
                // Name or card
                HStack {
                    Text(isCard ? "Card" : "What was it?")
                        .font(.system(size: 15))
                        .foregroundStyle(.secondary)
                    Spacer()
                    if isCard {
                        Picker("Card", selection: $card) {
                            Text("Amex").tag("Amex")
                            Text("Mastercard").tag("Mastercard")
                        }
                        .tint(.primary)
                    } else {
                        TextField("Name it", text: $note)
                            .multilineTextAlignment(.trailing)
                            .focused($focus, equals: .note)
                            .font(.system(size: 17, weight: .semibold))
                    }
                }
                .padding(.horizontal, 22)
                .frame(height: 64)
                .background(sunken)
                
                // Result card
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(Color(red: 169/255, green: 54/255, blue: 35/255))
                    Text(message)
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 22)
                .padding(.vertical, 18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.screen)
                        .shadow(color: .white, radius: 9, x: -8, y: -8)
                        .shadow(color: Color.shade.opacity(0.38), radius: 10, x: 9, y: 9)
                )
                
                Spacer()
                
                // Save
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "checkmark")
                        .font(.system(size: 28, weight: .semibold))
                }
                .buttonStyle(SoftPress(size: 76))
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
        }
        .ignoresSafeArea(.keyboard)     // keyboard slides over, layout stays put
        .preferredColorScheme(.light)
    }
    
    // MARK: - Reusable pieces
    
    // one switcher button, used twice
    func tab(_ name: String) -> some View {
        Button {
            selected = name
        } label: {
            Text(name)
                .frame(maxWidth: .infinity, minHeight: 44)
                .background {
                    if selected == name {
                        Capsule()
                            .fill(Color.screen)
                            .shadow(color: .white, radius: 3, x: -2, y: -2)
                            .shadow(color: Color.shade.opacity(0.45), radius: 4, x: 3, y: 3)
                    }
                }
        }
        .foregroundStyle(selected == name ? .primary : .secondary)
    }
    
    // the pressed-in shape
    var sunken: some View {
        Capsule()
            .fill(
                Color.screen
                    .shadow(.inner(color: Color.shade.opacity(0.45), radius: 4, x: 4, y: 4))
                    .shadow(.inner(color: .white, radius: 4, x: -4, y: -4))
            )
    }
}

#Preview {
    AddView()
}
