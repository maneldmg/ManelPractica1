//
//  ContentView.swift
//  ManelPractica
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct Excercice1: View {
    var body: some View {
        
        VStack {
            HStack{
                Rectangle()
                    .foregroundStyle(.blue)
                Rectangle()
                    .foregroundStyle(.orange)
                Rectangle()
                    .foregroundStyle(.yellow)
            }
            .frame(height: 100)
            HStack{
                Rectangle()
                    .foregroundStyle(.orange)
            }
            .frame(height: 100)
            HStack{
                Circle()
                    .foregroundStyle(.green)
                Rectangle()
                Circle()
                    .foregroundStyle(.blue)
            }
            .frame(height: 300)
            HStack{
                Rectangle()
                    .foregroundStyle(.orange)
            }
            .frame(height: 100)
            HStack{
                Rectangle()
                    .foregroundStyle(.blue)
                Rectangle()
                    .foregroundStyle(.orange)
                Rectangle()
                    .foregroundStyle(.yellow)
            }
            .frame(height: 100)
            
        }
        .background(.red)
    }
}



#Preview {
    Excercice1()
}






