//
//  ListExamples.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI

struct ListExamples: View {
    
    var pokemons = [
        Pokemon(name: "Pikachu"),
        Pokemon(name: "Charizard"),
        Pokemon(name: "Bulbasaur"),
        Pokemon(name: "Squirtle"),
        Pokemon(name: "Jigglypuff"),

    ]
    var digimons = [
        Digimon(name: "no tengo")
        ,Digimon(name: "no tengo")
        ,Digimon(name: "no tengo")
        ,Digimon(name: "no tengo")
        
    ]
    var body: some View {
       // List{
       //     ForEach(pokemons, id:\.name){
       //         pokemon in Text(pokemon.name)
       //     }
        
        
        List{
            Section(header: Text("Pokemons")){
                ForEach(pokemons, id:\.name){
                    pokemon in Text(pokemon.name)
                }
            }
        }
        List{
            Section(header: Text("Digimons")){
                ForEach(digimons){
                    digimon in Text(digimon.name)
                }
            }
        }
        
        }
        //       List(digimons){digimon in
        //           Text(digimon.name)}
}

struct Pokemon {
    let name:String
}
struct Digimon: Identifiable{
    var id = UUID()
    let name:String
}

#Preview {
    ListExamples()
}
