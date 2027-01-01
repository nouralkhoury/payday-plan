//
//  AddView.swift
//  PaydayPlan
//
//  Created by Nour AL Khoury on 01.01.27.
//

import SwiftUI


struct AddView: View {
    
    let surp_cost : String = "Surprise cost"
    let card_tot : String = "Card total"
    let buffer: Decimal = 150
    
    var bufferLeft: Decimal {
        buffer - amount
    }
    
    
    @State private var selected = "Surprise cost"
    @State private var amount: Decimal = 80
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.screen
                .ignoresSafeArea()
            
            VStack(spacing: 24) {        // one gap for everything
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
                    Button {
                        selected = surp_cost
                    } label: {
                        Text(surp_cost)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background {
                                if selected == surp_cost {
                                    Capsule()
                                        .fill(Color.screen)
                                        .shadow(color: .white, radius: 3, x: -2, y: -2)
                                        .shadow(color: Color.shade.opacity(0.45), radius: 4, x: 3, y: 3)
                                }
                            }
                    }
                    .foregroundStyle(selected == surp_cost ? .primary : .secondary)
                    
                    Button {
                        selected = card_tot
                    } label: {
                        Text(card_tot)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background {
                                if selected == card_tot {
                                    Capsule()
                                        .fill(Color.screen)
                                        .shadow(color: .white, radius: 3, x: -2, y: -2)
                                        .shadow(color: Color.shade.opacity(0.45), radius: 4, x: 3, y: 3)
                                }
                            }
                    }
                    .foregroundStyle(selected == card_tot ? .primary : .secondary)
                }
                .font(.system(size: 15, weight: .semibold))
                .padding(4)
                .background(
                    Capsule()
                        .fill(
                            Color.screen
                                .shadow(.inner(color: Color.shade.opacity(0.45), radius: 4, x: 4, y: 4))
                                .shadow(.inner(color: .white, radius: 4, x: -4, y: -4))
                        )
                )
                
                // Amount
                VStack(spacing: 4) {
                    Text("How much?")
                        .font(.system(size: 15))
                        .foregroundStyle(.secondary)
                    Text(amount, format: .currency(code: "EUR").precision(.fractionLength(0)))
                        .font(.system(size: 68, weight: .bold))
                }
                .padding(.vertical, 16)
                
                // What was it
                HStack {
                    Text("What was it?")
                        .font(.system(size: 15))
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("Parking fine")
                        .font(.system(size: 17, weight: .semibold))
                }
                .padding(.horizontal, 22)
                .frame(height: 64)
                .background(
                    Capsule()
                        .fill(
                            Color.screen
                                .shadow(.inner(color: Color.shade.opacity(0.45), radius: 4, x: 4, y: 4))
                                .shadow(.inner(color: .white, radius: 4, x: -4, y: -4))
                        )
                )
                
                // Buffer card
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your buffer covers it")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(Color(red: 169/255, green: 54/255, blue: 35/255))
                    Text("\(bufferLeft.formatted())€ buffer left. Your goals stay untouched.")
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
        .preferredColorScheme(.light)
    }
}

#Preview {
    AddView()
}
