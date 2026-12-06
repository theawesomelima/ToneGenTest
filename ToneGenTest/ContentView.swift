//
//  ContentView.swift
//  oscGenerator
//
//  Created by Liam Gibson on 2026-11-22.
//
import SwiftUI
import AudioKit

struct ContentView: View {
    
    @State private var settings = appSettings()
    @State private var showSettings = false
    @State private var oscillator = oscGenerator()
    @State private var detector = Detector()
    
    var body: some View {
        
        let rFreq = Int(detector.frequency.rounded())
// this is just for displaying the freq without trailing 0's
        
        ZStack {
            LinearGradient(colors: settings.LightToggle ? [.white, .mint, .green]:[.green, .mint, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                Text( settings.showMetro ? ("Metronome") : ("Tuner"))
                    .font(.custom("Marker Felt", size: 70))
                    .underline()
                    .padding(.top, 20)
                Spacer()
                if settings.showMetro == true {
                    MetronomeView()
                }
                if settings.showMetro == false {
                    
                    Text("\(rFreq) Hz")
                        .bold()
                        .font(.custom("Marker Felt", size: 40))
                    Text("\(detector.noteName)")
                        .bold()
                        .font(.custom("Marker Felt", size: 40))
                        .onDisappear {
                            detector.isListening = false
                        }
                        .onAppear {
                            detector.isListening = false
                        }
// This makes sure that it is not left on to listen while on another screen and it will not start by already listening which was an issue before
                    Button(detector.isListening ? "Stop Listening" : "Start Listening") {
                        if detector.isListening == true{
                            detector.stopListening()
                        }
                        else {
                            detector.startListening()
                        }
                        
                    }
                    .frame(width: 250, height: 50)
                    .font(.custom("Marker Felt", size: 30))
                    .background(settings.LightToggle ? .black : .white)
                    .foregroundStyle(settings.LightToggle ? .white : .black)
                    .cornerRadius(16)
                    .padding()
                }
                
                if settings.showMetro == false {
                    Graph(gDetect: detector)
                    
                }
            }
        }
// I might change the appearance of the app and make it a tab view rather than toggling on certain screens in the settings
        .overlay(alignment: .topTrailing) {
            Button {
                showSettings = true
            } label: {
                Image(systemName: "gearshape.fill")
            }
            .padding(.top, 16)
            .padding(.trailing, 32)
        }
        .overlay {
            if showSettings {
                ZStack {
                    LinearGradient(colors: settings.LightToggle ? [.white, .mint, .green]:[.green, .mint, .black], startPoint: .top, endPoint: .bottom)
                        .ignoresSafeArea()
                        .onTapGesture {
                            showSettings = false
                        }
// checks to see if the linearGradient is being touched and if so then it closes
                    Settings(settings: settings, onClose: { showSettings = false})
                }
            }
        }
    }
}
        
#Preview {
    ContentView()
}
