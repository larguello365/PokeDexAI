//
//  ContentView.swift
//  PokedexAI
//
//  Created by Lester Arguello on 4/27/25.
//

import SwiftUI

func typeColor(for type: String) -> Color {
    switch type.lowercased() {
    case "normal":
        return Color(red: 168/255, green: 168/255, blue: 120/255)
    case "fire":
        return Color(red: 240/255, green: 128/255, blue: 48/255)
    case "water":
        return Color(red: 104/255, green: 144/255, blue: 240/255)
    case "electric":
        return Color(red: 248/255, green: 208/255, blue: 48/255)
    case "grass":
        return Color(red: 120/255, green: 200/255, blue: 80/255)
    case "ice":
        return Color(red: 152/255, green: 216/255, blue: 216/255)
    case "fighting":
        return Color(red: 192/255, green: 48/255, blue: 40/255)
    case "poison":
        return Color(red: 160/255, green: 64/255, blue: 160/255)
    case "ground":
        return Color(red: 224/255, green: 192/255, blue: 104/255)
    case "flying":
        return Color(red: 168/255, green: 144/255, blue: 240/255)
    case "psychic":
        return Color(red: 248/255, green: 88/255, blue: 136/255)
    case "bug":
        return Color(red: 168/255, green: 184/255, blue: 32/255)
    case "rock":
        return Color(red: 184/255, green: 160/255, blue: 56/255)
    case "ghost":
        return Color(red: 112/255, green: 88/255, blue: 152/255)
    case "dragon":
        return Color(red: 112/255, green: 56/255, blue: 248/255)
    case "dark":
        return Color(red: 112/255, green: 88/255, blue: 72/255)
    case "steel":
        return Color(red: 184/255, green: 184/255, blue: 208/255)
    case "fairy":
        return Color(red: 238/255, green: 153/255, blue: 172/255)
    default:
        return Color.gray
    }
}


struct ContentView: View {
    let pokemons = PokemonLoader.loadPokemon()
    
    @State private var showingRecorder = false
    @State private var selectedPokemon: Pokemon?
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.95, green: 0.9, blue: 0.75)
                    .ignoresSafeArea()
                
                VStack {
                    List(pokemons) { pokemon in
                        NavigationLink(destination: PokemonDetailView(pokemon: pokemon)) {
                            HStack(spacing: 10) {
                                Text(String(format: "No.%03d", pokemon.id))
                                    .font(.custom("Pixel Emulator", size: 14))
                                    .foregroundColor(.black)
                                
                                Text(pokemon.name.uppercased())
                                    .font(.custom("Pixel Emulator", size: 14))
                                    .foregroundColor(.black)
                                
                                Spacer()
                                
                                HStack(spacing: 5) {
                                    ForEach(pokemon.types, id: \.self) { type in
                                        Text(type.uppercased())
                                            .font(.custom("Pixel Emulator", size: 10))
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 2)
                                            .background(typeColor(for: type))
                                            .cornerRadius(5)
                                    }
                                }
                            }
                        }
                        .listRowBackground(Color.clear)
                    }
                    .listStyle(PlainListStyle())
                    
                    Button(action: {
                        showingRecorder = true
                    }) {
                        Text("Record Pokémon Cry")
                            .font(.custom("Pixel Emulator", size: 16))
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                            .padding(.top, 10)
                    }
                }
                .padding(.bottom, 20)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingRecorder) {
                SoundRecorderView(pokemons: pokemons) { pokemon in
                    self.selectedPokemon = pokemon
                }
            }
            .navigationDestination(isPresented: Binding(
                get: { selectedPokemon != nil },
                set: { if !$0 { selectedPokemon = nil } }
            )) {
                if let pokemon = selectedPokemon {
                    PokemonDetailView(pokemon: pokemon)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
