//
//  ContentView.swift
//  PaydayPlan
//
//  Created by Nour AL Khoury on 29.12.26.
//

import SwiftUI

struct ContentView: View {
    // 1. Our colours
    let screenColor = Color(red: 233/255, green: 231/255, blue: 227/255)
    let coral = Color(red: 212/255, green: 83/255, blue: 63/255)
    let shade = Color(red: 160/255, green: 151/255, blue: 138/255)

    // financial number
    let total: Decimal = 750
    let amexBill: Decimal = 480
    
    var left: Decimal {
        if selected == "Amex" {
            return 340
        }
        if selected == "Mastercard" {
            return 180
        }
        return 520
    }
    
    @State private var selected = "All"
    @State private var showingAdd = false
    
    var fraction: Double {
        NSDecimalNumber(decimal: left/total).doubleValue
    }
    
    var nextBill: Double {
        NSDecimalNumber(decimal: amexBill).doubleValue
    }
    
    
    var body: some View {
        ZStack {        // layers back to front
            screenColor
                .ignoresSafeArea()
            VStack(){
                // Header
                HStack(alignment: .top){
                    // Date
                    VStack(alignment: .leading){
                        Text("25 Dec to 24 Jan")
                            .font(.system(size: 14))
                            .foregroundStyle(.secondary)
                        Text("Your month")
                            .font(.system(size: 35))
                            .bold()
                    }
                    Spacer()
                    // Settings button
                    Button {
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 18))
                    }
                    .buttonStyle(SoftPress())
                    
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)
               
                // Choose All, Amex, Mastercard
                HStack{
                    Button{
                        selected = "All"
                    } label: {
                        Text("All")
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background {
                                if selected == "All" {
                                    Capsule()
                                        .fill(screenColor)
                                        .shadow(color: .white, radius: 3, x: -2, y: -2)
                                        .shadow(color: shade.opacity(0.7), radius: 3, x: 3, y: 3)
                                }
                            }
                    }
                    .foregroundStyle(selected == "All" ? .primary : .secondary)
                    Button{
                        selected = "Amex"
                    } label: {
                        Text("Amex")
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background {
                                if selected == "Amex" {
                                    Capsule()
                                        .fill(screenColor)
                                        .shadow(color: .white, radius: 3, x: -2, y: -2)
                                        .shadow(color: shade.opacity(0.7), radius: 3, x: 3, y: 3)
                                }
                            }
                    }
                    .foregroundStyle(selected == "Amex" ? .primary : .secondary)
                    
                    Button{
                        selected = "Mastercard"
                    } label:{
                        Text("Mastercard")
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background {
                                if selected == "Mastercard" {
                                    Capsule()
                                        .fill(screenColor)
                                        .shadow(color: .white, radius: 3, x: -2, y: -2)
                                        .shadow(color: shade.opacity(0.7), radius: 3, x: 3, y: 3)
                                }
                            }
                    }
                    .foregroundStyle(selected == "Mastercard" ? .primary : .secondary)
                }
                .padding(4)
                .background(
                    Capsule()
                        .fill(
                            screenColor
                                .shadow(.inner(color: shade.opacity(0.7), radius: 3, x: 4, y: 4 ))
                                .shadow(.inner(color: .white, radius: 3, x: -4, y: -4))
                            )
                )
                .padding(.horizontal, 24)
                .padding(.top, 8)
                
                ZStack {
                    // raised disk
                    Circle()
                        .fill(screenColor)
                        .shadow(color: .white, radius: 10, x: -8, y: -8)
                        .shadow(color: shade.opacity(0.45), radius: 10, x: 9, y: 9)
                    
                    // empty track
                    Circle()
                        .stroke(shade.opacity(0.2), lineWidth: 12)
                        .padding(16)
                    
                    // progress bar
                    Circle()
                        .trim(from: 0, to: CGFloat(fraction))
                        .stroke(coral, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .padding(16)
                    
                    VStack{
                        Text(left, format: .currency(code: "EUR").precision(.fractionLength(0)))
                            .font(.system(size: 52, weight: .bold))
                            .contentTransition(.numericText())
                        
                    }
                    
                }
                .frame(width: 270, height: 270)
                .animation(.easeInOut(duration: 0.5), value: selected)
                .padding(.vertical, 16)
                
                VStack(spacing: 16) {
                    // Next up
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Next up · 10 Jan")
                                .foregroundStyle(.secondary)
                            Text("Amex bill")
                                .bold()
                        }
                        Spacer()
                        Text(amexBill, format: .currency(code: "EUR").precision(.fractionLength(0)))
                            .bold()
                    }
                    .padding(.horizontal, 22)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(screenColor)
                            .shadow(color: .white, radius: 8, x: -6, y: -6)
                            .shadow(color: shade.opacity(0.4), radius: 8, x: 7, y: 7)
                        
                    )
                    // Trips
                    VStack(alignment: .leading, spacing: 2) {
                        HStack {
                            Text("Trips")
                            
                            Spacer()
                            Text("300 of 600")
                                .foregroundStyle(.secondary)
                        }
                        ProgressView(value: 0.5)
                            .tint(coral)
                            .padding(8)
                    }
                    .padding(.horizontal, 22)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(screenColor)
                            .shadow(color: .white, radius: 8, x: -6, y: -6)
                            .shadow(color: shade.opacity(0.4), radius: 8, x: 7, y: 7)
                    )
                }
                .padding(.horizontal, 24)
                Spacer()
                
                // Add button
                
                    Button {
                        showingAdd = true
                        
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 20))
                        
                }
                    .buttonStyle(SoftPress(size: 72))
                    .sheet(isPresented: $showingAdd) {
                        AddView()   // While showingAdd is true, show AddView as a sheet.
                    }
            }
        }
        .preferredColorScheme(.light)
    }
}


struct SoftPress: ButtonStyle {
    let screenColor = Color(red: 233/255, green: 231/255, blue: 227/255)
    let shade = Color(red: 160/255, green: 151/255, blue: 138/255)
    var size: CGFloat = 48

    func makeBody(configuration: Configuration) -> some View {
        configuration.label                  // just the icon
            .foregroundStyle(.primary)
            .frame(width: size, height: size)
            .background {
                if configuration.isPressed {
                    // pushed in: shadows INSIDE
                    Circle().fill(
                        screenColor
                            .shadow(.inner(color: shade.opacity(0.5), radius: 4, x: 4, y: 4))
                            .shadow(.inner(color: .white, radius: 4, x: -4, y: -4))
                    )
                } else {
                    // raised: shadows OUTSIDE
                    Circle()
                        .fill(screenColor)
                        .shadow(color: .white, radius: 6, x: -5, y: -5)
                        .shadow(color: shade.opacity(0.45), radius: 6, x: 6, y: 6)
                }
            }
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
}
