//
//  SuperheroDetail.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 15/10/25.
//

import SwiftUI

struct SuperheroDetail: View {
    let id:String
    @State var superhero:ApiNetwork.SuperHeroCompleted? = nil
    @State var loading:Bool = true
    
    var body: some View {
        VStack{
            if loading{
                ProgressView().tint(.white)
            }else if let superhero = superhero{
                Text(superhero.name)
                    .bold()
                    .font(.title)
                    .foregroundColor(.white)
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundApp)
            .onAppear{
                Task{
                    do{
                       superhero = try await ApiNetwork().getHeroesById(id: id)
                    }catch{
                        superhero = nil
                    }
                    loading = false
                }
            }
    }
}

#Preview {
    SuperheroDetail(id: "2")
}
