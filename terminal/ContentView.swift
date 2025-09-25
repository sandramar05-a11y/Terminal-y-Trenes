//
//  ContentView.swift
//  terminal
//
//  Created by WIN603 on 19/09/25.
//

import SwiftUI

struct ContentView: View {
    @State var cardSeleccionada: Int = -1
    @State var pressedPadre: Bool = false
    @State var destino: String = ""
    var body: some View {
        ScrollView{
            Text("contiene view \(cardSeleccionada)")
            TextField("¿A donde quieres viajar?", text: $destino)
                .disableAutocorrection(true)
                .autocapitalization(.words)
            Text("Viajaras a \(destino)")
            ScrollView(.horizontal){
                Text("\(cardSeleccionada)")
                HStack{
                    transportesView(pressed: $pressedPadre, name: "Avion",image:"airplane", index: 0,selectedIndex: $cardSeleccionada)
                    transportesView(pressed: $pressedPadre, name:"Pajaro", image:"bird", index: 0, selectedIndex:$cardSeleccionada)
                    transportesView(pressed: $pressedPadre, name:"Gato", image:"cat", index: 2, selectedIndex:$cardSeleccionada)
                    transportesView(pressed: $pressedPadre ,name:"Perro", image:"dog", index: 3, selectedIndex:$cardSeleccionada)
                    transportesView(pressed: $pressedPadre ,name:"Autobus", image:"bus",index: 4, selectedIndex:$cardSeleccionada)
                }
            }
            ///
            VStack {
                TrainCardView(name:"Oreo Express", iconColor:.blue)
                TrainCardView(name:"Expreso Polar", iconColor:.pink)
                TrainCardView(name:"Macqueen Express", iconColor:.purple)
            }
        }
        

    }
}

#Preview {
    ContentView()
}
