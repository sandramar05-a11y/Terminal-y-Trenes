//
//  ContentView.swift
//  terminal
//
//  Created by WIN603 on 19/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            TrainCardView(name:"Oreo Express", iconColor:.blue)
            TrainCardView(name:"Expreso Polar", iconColor:.pink)
            TrainCardView(name:"Macqueen Express", iconColor:.purple)
        }
    }
}

#Preview {
    ContentView()
}
