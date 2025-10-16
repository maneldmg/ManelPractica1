//
//  ButtonExample.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct ButtonExample: View {
    var body: some View {
        Button("Hola"){
            print("hola")
        }
        Button(action: { print ("hola" )}, label: {
            Text("Hola")
                .frame(width: 100,height: 100)
                .foregroundColor(.white)
                .background(.blue)
                .cornerRadius(25)
        })
    }
}


struct Counter:View {
    @State var subscribersNumber = 0
    var body: some View {
        Button(action: { subscribersNumber += 1 }, label: {
            Text("Suscriptores: \(subscribersNumber) ")
                .bold()
                .font(.title)
                .frame(height: 50)
                .foregroundColor(.white)
                .background(.red)
                .cornerRadius(10)
        })
    }
}
#Preview {
    Counter()
}
