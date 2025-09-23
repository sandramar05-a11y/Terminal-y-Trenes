//
//  transportesView.swift
//  terminal
//
//  Created by WIN603 on 22/09/25.
//

import SwiftUI

struct transportesView: View {
    @State var pressed: Bool = false
    
    
    func LabelPresionado() -> CGFloat{
        return pressed ? 0: 180
    }
    
    
    var body: some View {
        VStack{
            Label("Car", systemImage: "car")
                .modifier(CardViewModifier(bgColor: Color.green))
            
                .rotationEffect(
                    .degrees(LabelPresionado()))
                .onTapGesture {
                    withAnimation(){
                        self.pressed.toggle()
                    }

                }
            
        }
    }
}

#Preview {
    transportesView()
}
