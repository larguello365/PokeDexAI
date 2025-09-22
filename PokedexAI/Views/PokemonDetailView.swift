//
//  PokemonDetailView.swift
//  PokedexAI
//
//  Created by Lester Arguello on 4/27/25.
//

import SwiftUI

struct PokemonDetailView: View {
    var pokemon: Pokemon
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer().frame(height: 20)
            
            // Pokémon Sprite
            Image(pokemon.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
            
            // Name and ID
            Text(String(format: "No.%03d %@", pokemon.id, pokemon.name.uppercased()))
                .font(.custom("Pixel Emulator", size: 20))
                .foregroundColor(.black)
            
            Divider()
                .background(Color.black)
            
            // Species, Height, Weight
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(pokemon.species.uppercased())
                        .font(.custom("Pixel Emulator", size: 16))
                        .foregroundColor(Color.black)
                    Spacer()
                }
                HStack {
                    Text("HT \(pokemon.height)")
                        .font(.custom("Pixel Emulator", size: 16))
                        .foregroundColor(Color.black)
                    Spacer()
                    Text("WT \(pokemon.weight)")
                        .font(.custom("Pixel Emulator", size: 16))
                        .foregroundColor(Color.black)
                }
            }
            .padding(.horizontal, 30)
            
            // Pokedex Description
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.black, lineWidth: 2)
                .background(Color.white.cornerRadius(10))
                .frame(height: 140)
                .padding(.horizontal, 20)
                .overlay(
                    Text(pokemon.description)
                        .font(.custom("Pixel Emulator", size: 12))
                        .foregroundColor(.black)
                        .padding(25)
                        .multilineTextAlignment(.leading)
                )
            
            Spacer()
        }
        .background(Color(red: 0.95, green: 0.9, blue: 0.75)) // GBA beige
        .navigationTitle("")
    }
}

#Preview {
    PokemonDetailView(pokemon: Pokemon(id: 4, name: "Charmander", types: ["Fire"], imageName: "charmander", species: "Lizard Pokemon", height: "2'00\"", weight: "18.7 lbs", description: "From the time it is born, a flame burns at the tip of its tail. Its life would end if the flame were to go out."))
}
