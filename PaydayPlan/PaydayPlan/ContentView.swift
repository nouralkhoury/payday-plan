import SwiftUI

struct ContentView: View {
    
    let amexBill: Decimal = 480
    let tripSaved: Decimal = 300
    let tripGoal: Decimal = 600
    
    @State private var selected = "All"
    @State private var showingAdd = false
    
    // MARK: - Calculations
    
    var left: Decimal {
        if selected == "Amex" { return 340 }
        if selected == "Mastercard" { return 180 }
        return 520
    }
    
    var total: Decimal {
        if selected == "Amex" { return 500 }
        if selected == "Mastercard" { return 250 }
        return 750
    }
    
    var fraction: Double {
        NSDecimalNumber(decimal: left / total).doubleValue
    }
    
    var tripFraction: Double {
        NSDecimalNumber(decimal: tripSaved / tripGoal).doubleValue
    }
    
    // MARK: - Screen
    
    var body: some View {
        ZStack {
            Color.screen
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                header
                switcher
                ring
                nextUp
                    .padding(.top, 4)
                trip
                Spacer(minLength: 0)
                addButton
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
        }
        .preferredColorScheme(.light)
    }
    
    // MARK: - Pieces
    
    var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("25 Dec to 24 Jan")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.muted)
                Text("Your month")
                    .font(.system(size: 30, weight: .bold))
                    .tracking(-0.9)
            }
            Spacer()
            Button {
                // settings, later
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 18))
            }
            .buttonStyle(SoftPress())
        }
    }
    
    var switcher: some View {
        HStack(spacing: 0) {
            tab("All")
            tab("Amex")
            tab("Mastercard")
        }
        .font(.system(size: 14, weight: .semibold))
        .padding(4)
        .background(
            Capsule()
                .fill(
                    Color.screen
                        .shadow(.inner(color: Color.shade.opacity(0.45), radius: 4, x: 4, y: 4))
                        .shadow(.inner(color: .white, radius: 4, x: -4, y: -4))
                )
        )
    }
    
    func tab(_ name: String) -> some View {
        Button {
            selected = name
        } label: {
            Text(name)
                .frame(maxWidth: .infinity, minHeight: 44)
                .contentShape(Capsule())     // the whole area is tappable
                .background {
                    if selected == name {
                        Capsule()
                            .fill(Color.raised)
                            .shadow(color: .white.opacity(0.9), radius: 3, x: -2, y: -2)
                            .shadow(color: Color.shade.opacity(0.45), radius: 4, x: 3, y: 3)
                    }
                }
        }
        .foregroundStyle(selected == name ? Color.primary : Color.muted)
    }
    
    var ring: some View {
        ZStack {
            // outer disk
            Circle()
                .fill(Color.screen)
                .shadow(color: .white.opacity(0.95), radius: 12, x: -10, y: -10)
                .shadow(color: Color.shade.opacity(0.4), radius: 14, x: 14, y: 14)
            // inner disk
            Circle()
                .fill(Color.screen)
                .shadow(color: .white.opacity(0.95), radius: 7, x: -6, y: -6)
                .shadow(color: Color.shade.opacity(0.42), radius: 9, x: 8, y: 8)
                .padding(32)
            // empty track
            Circle()
                .stroke(Color.track, lineWidth: 12)
                .padding(16)
            // progress
            Circle()
                .trim(from: 0, to: CGFloat(fraction))
                .stroke(Color.coral, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .padding(16)
            
            VStack(spacing: 0) {
                Text(left, format: .currency(code: "EUR").precision(.fractionLength(0)))
                    .font(.system(size: 52, weight: .bold))
                    .tracking(-2)
                    .contentTransition(.numericText())
                Text("left of \(total.formatted()) €")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.muted)
            }
        }
        .frame(width: 264, height: 264)
        .animation(.easeInOut(duration: 0.5), value: selected)
    }
    
    var nextUp: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Next up · 10 Jan")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.muted)
                Text("Amex bill")
                    .font(.system(size: 17, weight: .semibold))
            }
            Spacer()
            Text(amexBill, format: .currency(code: "EUR").precision(.fractionLength(0)))
                .font(.system(size: 20, weight: .bold))
        }
        .softCard()
    }
    
    var trip: some View {
        VStack(spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text("Trip home")
                    .font(.system(size: 17, weight: .semibold))
                Spacer()
                Text("\(tripSaved.formatted()) of \(tripGoal.formatted()) €")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.muted)
            }
            GeometryReader { space in      // tells us how wide the bar can be
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(
                            Color.screen
                                .shadow(.inner(color: Color.shade.opacity(0.55), radius: 2, x: 2, y: 2))
                                .shadow(.inner(color: .white, radius: 2, x: -2, y: -2))
                        )
                    Capsule()
                        .fill(Color.coral)
                        .frame(width: space.size.width * CGFloat(tripFraction))
                }
            }
            .frame(height: 10)
        }
        .softCard()
    }
    
    var addButton: some View {
        Button {
            showingAdd = true
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 20, weight: .medium))
        }
        .buttonStyle(SoftPress(size: 72))
        .sheet(isPresented: $showingAdd) {
            AddView()
        }
    }
}


struct SoftPress: ButtonStyle {
    var size: CGFloat = 48

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.primary)
            .frame(width: size, height: size)
            .background {
                if configuration.isPressed {
                    Circle().fill(
                        Color.screen
                            .shadow(.inner(color: Color.shade.opacity(0.45), radius: 4, x: 4, y: 4))
                            .shadow(.inner(color: .white, radius: 4, x: -4, y: -4))
                    )
                } else {
                    Circle()
                        .fill(Color.screen)
                        .shadow(color: .white.opacity(0.9), radius: 7, x: -6, y: -6)
                        .shadow(color: Color.shade.opacity(0.4), radius: 8, x: 7, y: 7)
                }
            }
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
}
