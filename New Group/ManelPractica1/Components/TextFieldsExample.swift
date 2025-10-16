//
//  TextFieldsExample.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct TextFieldsExample: View {
    @State var email: String = ""
    @State var password: String = ""
    var body: some View {
        VStack {
            TextField("Escribe tu email ",text: $email)
                .keyboardType(.emailAddress)
                .padding()
                .background(.gray.opacity(0.1))
                .cornerRadius(10)
                .padding(32)
                .onChange(of: email, { oldValue, newValue in
                    print("El anitugo valor era \(oldValue) y el nuevo es \(newValue)")} )
        }
        SecureField("Escribe tu constraseña ",text: $password)
            .keyboardType(.emailAddress)
            .padding()
            .background(.gray.opacity(0.1))
            .cornerRadius(10)
            .padding(32)
            .onChange(of: password, { oldValue, newValue in
                print("El anitugo valor era \(oldValue) y el nuevo es \(newValue)")} )
        
    }
}

#Preview {
    TextFieldsExample()
}
