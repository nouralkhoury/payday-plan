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

    var body: some View {
        ZStack {        // layers back to front
            screenColor
                .ignoresSafeArea()
            
            VStack(spacing: 8){
                Image(systemName: "eurosign.circle.fill")
                    .imageScale(.large)
                    .foregroundStyle(coral)
                Text("My money:")
                Text("500 euro")
                    .font(.largeTitle)
                    .bold()
            }
            .padding(48)
            .background(
                RoundedRectangle(cornerRadius: 32)
                    .fill(screenColor)
                    .shadow(color: .white, radius: 10, x: -8, y: -8)
                    .shadow(color: shade.opacity(0.45), radius: 10, x: 9, y: 9)
            )
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
