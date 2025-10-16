//
//  ImageExample.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct ImageExample: View {
    var body: some View {
       Image("lampara")
            .resizable()
            .scaledToFill()
            .frame(width: 400,height: 150)
        
        Image(systemName: "figure.walk")
            .resizable()
            .scaledToFit()
            .frame(width: 400,height: 150)
    }
}

#Preview {
    ImageExample()
}
