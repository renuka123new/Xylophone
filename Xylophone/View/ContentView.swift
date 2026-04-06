//
//  ContentView.swift
//  Xylophone
//
//  Created by RENUKA on 26/03/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = XylophoneViewModel()
    
    var body: some View {
        VStack() { 
            ForEach(viewModel.notes) { note in
                Button(action: {
                    viewModel.playSound(note: note.name)
                }) {
                    Text(note.name)
                        .font(.title)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)      
                        .background(color(for: note.name))
                        .cornerRadius(12)
                }
            }
        }
        .padding(.horizontal)
    }
    
    func color(for note: String) -> Color {
        switch note {
        case "A": return .red
        case "B": return .orange
        case "C": return .yellow
        case "D": return .green
        case "E": return .blue
        case "F": return .indigo
        case "G": return .purple
        default: return .gray
        }
    }
}
