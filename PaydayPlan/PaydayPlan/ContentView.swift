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
    let left: Decimal = 520
    let total: Decimal = 750
    
    var fraction: Double {
        NSDecimalNumber(decimal: left/total).doubleValue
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
                    ZStack{
                        Circle()
                            .fill(screenColor)
                            .shadow(color: .white, radius: 10, x: -8, y: -8)
                            .shadow(color: shade.opacity(0.45), radius: 10, x: 9, y: 9)
                            .frame(width: 48, height: 48)

                        Image(systemName: "slider.horizontal.3")
                    }
                    
                    
                    
                }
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
                        Text("left to spend")
                            .foregroundStyle(.secondary)
                    }
                    
                }
                .frame(width: 270, height: 270)
                .padding(40)
                Spacer()
            }
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
