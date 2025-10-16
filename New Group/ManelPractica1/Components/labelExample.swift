//
//  labelExample.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct labelExample: View {
    var body: some View {
        Label("Hola", image:"lampara")
        Label("Hola", systemImage: "airplane")
        Label(
            title: {Text("label")},
            icon: {Image("lampara")
                    .resizable()
                    .frame(height: 30)
                    .scaledToFit() 
            }
        )
    }
}

#Preview {
    labelExample()
}
