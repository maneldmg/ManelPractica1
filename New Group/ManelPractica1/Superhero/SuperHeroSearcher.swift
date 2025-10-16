//
//  SuperHeroSearcher.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import SwiftUI
import SDWebImage

struct SuperHeroSearcher: View {
    @State var superHeroName:String = ""
    @State var wrapper:ApiNetwork.Wrapper? = nil
    @State var loading:Bool = false
    
    let acessToken = "3606d6ad734829ccdd602e35dc5eac61"
    let url = "https://superheroapi.com/api/3606d6ad734829ccdd602e35dc5eac61/search/name"
    var body: some View {
        VStack{
            TextField("",text: $superHeroName, prompt: Text("Superman")
                .foregroundColor(.gray)
                .bold()
                .font(.title2)
                
            ).foregroundColor(.white)
                .font(.title2)
                .bold()
                .padding()
                .border(.purple,width: 2)
                .padding(8)
                .autocorrectionDisabled()
                .onSubmit {
                    loading = true
                    print(superHeroName)
                    Task{
                        do{
                            wrapper =  try await ApiNetwork().getHeroesByQuery(query: superHeroName)
                            
                        }catch{
                            print("Error")
                        }
                        loading = false
                    }
                   
                }
            if loading{
                ProgressView().tint(.white)
            }
            NavigationStack{
                List(wrapper?.results ?? []){ superhero in
                    ZStack{
                        SuperheroItem(superhero: superhero)
                        NavigationLink(destination: SuperheroDetail(id: superhero.id)){EmptyView().opacity(0)}
                    }.listRowBackground(Color.backgroundApp)
                }.listStyle(.plain)
            }
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.backgroundApp)
    }
}

struct SuperheroItem:View {
    let superhero:ApiNetwork.Superhero
    var body: some View {
        ZStack{
            AsyncImage(url: URL(string: superhero.image.url)){
                image in image
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
            }placeholder: {
                ProgressView()
            }
                
            
            VStack{
                Spacer()
                Text(superhero.name)
                    .foregroundColor(.white)
                    .bold()
                    .padding()
                    .frame(maxWidth:.infinity)
                    .background(.white.opacity(0.3))
            }
        }.frame(height: 200).cornerRadius(32)
    }
}
#Preview {
    SuperHeroSearcher()
}
