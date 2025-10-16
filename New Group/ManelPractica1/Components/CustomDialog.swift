//
//  CustomDialog.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 15/10/25.
//

import SwiftUI

struct CustomDialog<Content:View>: View {
    let closeDialog:() -> Void
    let onDismissOutside:Bool
    let content:Content

    
    
    var body: some View {
        
        GeometryReader { geometry in
            ZStack{
                Rectangle().fill(.gray.opacity(0.7))
                    .ignoresSafeArea()
                    .onTapGesture {
                        if onDismissOutside{
                            withAnimation{
                                closeDialog()
                            }
                        }
                    }
                content.frame(
                    width: geometry.size.width-100,height: 300)
                .padding()
                .background(.white)
                .cornerRadius(16)
                .overlay(alignment: .topTrailing){
                    Button(action: {
                        withAnimation{
                            closeDialog()
                        }
                    }, label: {
                        Image(systemName: "xmark.circle")
                    }).foregroundColor(.gray)
                        .padding(16)
                }
            }.ignoresSafeArea()
                .frame(width: geometry.size.width,
                       height: geometry.size.height,
                       alignment: .center)
        }
       
    }
}
