//
//  Pokemon.swift
//  PokedexAI
//
//  Created by Lester Arguello on 4/27/25.
//

import Foundation

struct Pokemon: Identifiable, Codable {
    var id: Int
    var name: String
    var types: [String]
    var imageName: String
    var species: String
    var height: String
    var weight: String
    var description: String
}
