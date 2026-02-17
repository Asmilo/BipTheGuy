//
//  ContentView.swift
//  BipTheGuy
//
//  Created by Michiel Nooij on 17/02/2026.
//

import SwiftUI
import AVFoundation

struct ContentView: View {
    
    @State private var soundName = "punchSound"
    @State private var nameImage = "clown"
    @State private var audioPlayer: AVAudioPlayer!
    
    @State private var isFullSize = true
    
    var body: some View {
        VStack {
            Spacer()
            Image(nameImage)
                .resizable()
                .scaledToFit()
                .onTapGesture {
                    playSound()
                    isFullSize = false
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.2)) {
                        isFullSize = true
                    }
                }
                .scaleEffect(isFullSize ? 1 : 0.9)
              
              
            Spacer()
            Button {
            } label: {
                Label("Foto's Bibliotheek", systemImage: "photo.fill")
            }

        }
        .padding()
    }
    
    func playSound() {
        guard let soundFile = NSDataAsset(name: soundName) else {
            return print("😡 Could not find sound file.")
        }
        
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        }
        
        catch{
            print("😡 Could not load audio file: \(error)")
        }
    }
}

#Preview {
    ContentView()
}
