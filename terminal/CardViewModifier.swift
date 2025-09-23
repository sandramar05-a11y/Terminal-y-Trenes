//
//  CardViewModifier.swift
//  terminal
//
//  Created by WIN603 on 22/09/25.
//

import SwiftUI

struct CardViewModifier: ViewModifier {
    var bgColor: Color = .white
    func body(content: Content) -> some View {
    // recive como parametro una vista y retorna una vista modificada
        content
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(bgColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(red: 130/255, green: 130/255, blue: 130/255, opacity: 0.2), lineWidth: 2)
            )
            .padding()
    }
}

