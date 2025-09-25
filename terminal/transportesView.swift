import SwiftUI

struct transportesView: View {
    @Binding var pressed: Bool
    let name: String
    let image: String
    var index: Int
    @Binding var selectedIndex: Int
    
    func labelPresionado() -> CGFloat {
        return pressed ? 360: 0
    }
    
    var body: some View {
        VStack {
            Label(name, systemImage: image)
                .modifier(CardViewModifier(bgColor: Color.white))
                .rotationEffect(.degrees(labelPresionado()))
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        selectedIndex = index
                        self.pressed.toggle()
                    }
                    
                }
            Text("index: \(selectedIndex)")
        }
    }
}

#Preview {
    transportesView(pressed:.constant(false) ,name: "Barco", image: "sailboat", index: 0, selectedIndex: .constant(-1))
}
