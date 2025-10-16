//
//  ApiNetwork.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 14/10/25.
//

import Foundation


class ApiNetwork{
    
    struct Wrapper:Codable{
        let response:String
        let results:[Superhero]
    }
    
    struct Superhero:Codable, Identifiable{
        let id:String
        let name:String
        let image:Images
    }
    
    struct Images:Codable{
        let url:String
    }
    
    func getHeroesByQuery(query:String) async throws-> Wrapper{
        let url = URL(string:"https://superheroapi.com/api/3606d6ad734829ccdd602e35dc5eac61/search/\(query)")!
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let wrapper = try JSONDecoder().decode(Wrapper.self, from: data)
        
        return wrapper
    }
    
    func getHeroesById(id:String) async throws -> SuperHeroCompleted{
        let url = URL(string:"https://superheroapi.com/api/3606d6ad734829ccdd602e35dc5eac61/\(id)")!
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let superhero = try JSONDecoder().decode(SuperHeroCompleted.self, from: data)
        
        return superhero
        
    }
    
    struct SuperHeroCompleted: Codable{
        let id:String
        let name:String
        let image:Images
        let powerstat: Powerstats
        let biography: Biography
    }
    
    struct Powerstats: Codable{
        let intelligence:String
        let strenght:String
        let speed:String
        let durability:String
        let power:String
        let combat:String
    }
    
    struct Biography: Codable{
        
        let fullName:String
        let alignment:String
        let publisher:String
        let aliases:[String]
        
        enum CodingKeys: String, CodingKey{
            case fullName = "full-name"
            case alignment
            case publisher
            case aliases
            
        }
    }
}
