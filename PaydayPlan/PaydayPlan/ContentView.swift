//
//  ContentView.swift
//  PaydayPlan
//
//  Created by Nour AL Khoury on 29.12.26.
//

import SwiftUI

struct ContentView: View {      // a screen called ContentView
    var body: some View {       // what's on it
        VStack {                // Stack things top to bottom
            Image(systemName: "eurosign.circle.fill")    // a built-in apple icon
                .imageScale(.large)     // make it bigger
                .foregroundStyle(.tint) // use the app accent color
            Text("My money:")  // a line of text
            Text("500 euro")
                .font(.largeTitle)
                .bold()
        }
        .padding()      // breathing room around it
    }
}

#Preview {
    ContentView()
}
