//
//  SoundRecorderView.swift
//  PokedexAI
//
//  Created by Lester Arguello on 4/28/25.
//

import SwiftUI
import AVFoundation
import CoreML
import SoundAnalysis

struct SoundRecorderView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var isRecording = false
    @State private var audioRecorder: AVAudioRecorder?
    @State private var predictionLabel: String?
    
    var pokemons: [Pokemon]
    var onResult: (Pokemon) -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.95, green: 0.9, blue: 0.75)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Record a Pokémon Cry")
                    .font(.custom("Pixel Emulator", size: 20))
                    .foregroundColor(Color.black)
                    .padding()
                
                Button(action: {
                    if isRecording {
                        stopRecording()
                    } else {
                        startRecording()
                    }
                }) {
                    Text(isRecording ? "Stop Recording" : "Start Recording")
                        .font(.custom("Pixel Emulator", size: 16))
                        .padding()
                        .background(isRecording ? Color.red : Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .onDisappear {
                if isRecording {
                    stopRecording()
                }
            }
        }
    }
    
    func startRecording() {
        let session = AVAudioSession.sharedInstance()
        
        AVAudioApplication.requestRecordPermission { granted in
            DispatchQueue.main.async {
                guard granted else {
                    print("🎤 Microphone permission was denied.")
                    return
                }
                
                do {
                    // configure & activate
                    try session.setCategory(.playAndRecord, mode: .default)
                    try session.setActive(true)
                    
                    // prepare recorder
                    let tempURL = FileManager.default
                        .temporaryDirectory
                        .appendingPathComponent("recording.m4a")
                    let settings: [String:Any] = [
                        AVFormatIDKey:   Int(kAudioFormatMPEG4AAC),
                        AVSampleRateKey: 44100,
                        AVNumberOfChannelsKey: 1,
                        AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
                    ]
                    self.audioRecorder = try AVAudioRecorder(url: tempURL, settings: settings)
                    
                    // record 3 sec
                    self.audioRecorder?.record(forDuration: 3.0)
                    self.isRecording = true
                    
                    // auto–stop
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3.1) {
                        self.stopRecording()
                    }
                } catch {
                    print("Failed to start recording:", error)
                }
            }
        }
    }
    
    func stopRecording() {
        audioRecorder?.stop()
        isRecording = false
        analyzeSound(url: audioRecorder?.url)
    }
    
    func analyzeSound(url: URL?) {
        guard let url = url else { return }
        
        do {
            let model = try PokedexCryClassifierModel(configuration: MLModelConfiguration())
            let request = try SNClassifySoundRequest(mlModel: model.model)
            
            let analyzer = try SNAudioFileAnalyzer(url: url)
            try analyzer.add(request, withObserver: ResultObserver { result in
                switch result {
                case .success(let classificationResult):
                    if let topResult = classificationResult.classifications.first {
                        print("Predicted label:", topResult.identifier)
                        DispatchQueue.main.async {
                            navigateToPokemon(label: topResult.identifier)
                        }
                    }
                case .failure(let error):
                    print("Sound analysis failed:", error)
                }
            })
            
            analyzer.analyze()
        } catch {
            print("Error analyzing sound:", error)
        }
    }
    
    func navigateToPokemon(label: String) {
        if let pokemon = pokemons.first(where: { $0.name.lowercased() == label.lowercased() }) {
            onResult(pokemon)
            presentationMode.wrappedValue.dismiss()
        } else {
            print("No matching Pokémon found for label:", label)
        }
    }
}

#Preview {
    SoundRecorderView(
        pokemons: [
            Pokemon(id: 1, name: "Bulbasaur", types: ["Grass"], imageName: "bulbasaur", species: "Seed Pokémon", height: "2'04\"", weight: "15.2 lbs", description: "A strange seed was planted on its back at birth.")
        ],
        onResult: { _ in }
    )
}
