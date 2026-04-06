//
//  XylophoneViewModel.swift
//  Xylophone
//
//  Created by RENUKA on 02/04/26.
//

import Foundation
import AVFoundation

class XylophoneViewModel: ObservableObject {
    
    private var player: AVAudioPlayer?
    
    let notes: [Note] = [
        Note(name: "A"),
        Note(name: "B"),
        Note(name: "C"),
        Note(name: "D"),
        Note(name: "E"),
        Note(name: "F"),
        Note(name: "G")
    ]
    
    func playSound(note: String) {
        guard let url = Bundle.main.url(forResource: note, withExtension: "wav") else {
            print("Sound file not found")
            return
        }
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch {
            print("Error playing sound: \(error.localizedDescription)")
        }
    }
}
