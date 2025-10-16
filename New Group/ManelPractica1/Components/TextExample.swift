//
//  TextExample.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct TextExample: View {
    var body: some View {
        VStack{
            Text("Hello World!")
                .font(.headline)
            Text("Custom")
                .font(.system(
                    size: 40,
                    weight: .bold,
                    design: .monospaced,
                ))
                .italic()
                .bold()
                .foregroundColor(.blue)
                .background(.red)
            Text("ASMDAMSDAMSDADSMSDAMADM")
                .frame(width: 40)
                .lineLimit(3)
                .lineSpacing(10)
        }
       
    }
            
}

#Preview {
    TextExample()
}
