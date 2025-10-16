//
//  MenuView.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack {
            VStack{
                List{
                    NavigationLink( destination: IMCView()){
                        Text("IMC Calculator")
                    }
                    NavigationLink( destination: SuperHeroSearcher()){
                        Text("Super Hero Searcher")
                    }
                    NavigationLink( destination: FavPlaces()){
                        Text("Fav Places")
                    }
                    Text("App 4")
                    Text("App 5")
                }
            }
        }
    }
}

#Preview {
    MenuView()
}
