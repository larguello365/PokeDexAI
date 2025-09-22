//
//  PokemonLoader.swift
//  PokedexAI
//
//  Created by Lester Arguello on 4/27/25.
//

import Foundation

class PokemonLoader {
    static func loadPokemon() -> [Pokemon] {
        if let url = Bundle.main.url(forResource: "pokemon", withExtension: "json") {
            if let data = try? Data(contentsOf: url) {
                let decoder = JSONDecoder()
                if let pokemons = try? decoder.decode([Pokemon].self, from: data) {
                    return pokemons
                }
            }
        }
        return []
    }
}
