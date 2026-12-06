//
//  Metronome.swift
//  ToneGenTest
//
//  Created by Liam Gibson on 2026-11-22.
//
import SwiftUI
import AudioKit
import Foundation
import Observation
//Trying to add a graphic that shows some more info on things like time signature
//I need help with changing the bpm while the metronome is playing and it updating
//majority of oscGenerator was from a youtube video I found on audiokit
//Observable is just telling swift to keep checking the class for the most recent value
@Observable
class oscGenerator {
    let engine = AudioEngine()
    let osc = PlaygroundOscillator()
    var initialised: Bool = false
    var beat: Int = 0

    func initialise() {
        if !initialised {
            initialised = true
            osc.amplitude = 0.05
            osc.frequency = 440.0
            engine.output = osc
            try! engine.start()
        }
    }
    func stopBeep() {
        if osc.isStarted {
            osc.stop()
        }
    }
//I could combine both the start and stop functions into one toggle function
    func startBeep(frequency: Float) {
        initialise()
        osc.frequency = frequency
        if !osc.isStarted {
            osc.start()
        }
    }
}
struct MetronomeView: View {
    @State private var oscillator = oscGenerator()
    @State private var isPlaying = false
    @State private var bpm = 120.0
    @State private var isLight = true
    @State private var numerator: Int = 4
    @State private var denominator: Int = 4
    let numeratorOptions = Array(2...12)
    let denominatorOptions = [2,4,8,16,32]
    
    var body: some View {
        let rMetro = Int(bpm.rounded())
// this is just for displaying the number and that there aren't a lot of random 0's
        VStack (spacing:20) {
            
            HStack {
                
                Picker("Numerator", selection: $numerator) {
                    ForEach(numeratorOptions, id: \.self) { number in
                        Text("\(number)")
                            .font(.custom("Marker Felt", size: 30))
                            .tag(number)
                        
                    }
                   
                }
                .pickerStyle(.wheel)
                    .frame(width: 70, height: 110)
                Text(":")
                Picker("Denominator", selection: $denominator) {
                    ForEach(denominatorOptions, id: \.self) { number in
                        Text("\(number)")
                            .font(.custom("Marker Felt", size: 30))
                            .tag(number)
                    }
                }
                .pickerStyle(.wheel)
                .frame(width: 70, height: 110)
            }
            .font(.custom("Marker Felt", size: 30))
            
            Text(" beat \(oscillator.beat)")

            HStack(spacing: 20) {
                Button("-") {
                    if bpm > 40 {
                        bpm -= 1
                    }
                }
                .frame(width: 50, height: 50)
                .background(isLight ? .black : .white)
                .foregroundColor(isLight ? .white : .black)
                .cornerRadius(16)
                .font(.custom("Marker Felt", size: 30))
                Text("\(rMetro) BPM")
                    .bold()
                    .font(.custom("Marker Felt", size: 40))
                    .background(isLight ? .black : .white)
                    .foregroundColor(isLight ? .white : .black)
                    .cornerRadius(16)
                Button("+") {
                    if bpm < 200 {
                        bpm += 1
                    }
                }
                .frame(width: 50, height: 50)
                .background(isLight ? .black : .white)
                .foregroundColor(isLight ? .white : .black)
                .cornerRadius(16)
                .font(.custom("Marker Felt", size: 30))
            }
            Slider(value: $bpm, in: 40...200)
                .padding(.horizontal, 40)
            Button(isPlaying ? "Stop Metronome" : "Begin Metronome"){
                isPlaying.toggle()
                oscillator.beat = 0
            }
            .frame(width: 250, height: 50)
            .font(.custom("Marker Felt", size: 30))
            .background(isLight ? .black : .white)
            .foregroundStyle(isLight ? .white : .black)
            .cornerRadius(16)
            .padding()
            .task(id: isPlaying) {
                guard isPlaying else {
//guard just makes sure isPlaying is true before trying to do the task
                    oscillator.stopBeep()
                    return
                }

                
                let beepDuration = 0.05
               
               
                while !Task.isCancelled {
                    
                    let QuarterNoteInterval = 60 / bpm
                    let beatInterval = QuarterNoteInterval * (4.0 / Double(denominator))
                    
                    oscillator.beat += 1
                    if oscillator.beat > numerator {
                        oscillator.beat = 1
                    }
                    
                    let beatIndex = oscillator.beat - 1
                    let beepFrequency: Float
                    if beatIndex == 0 {
                        beepFrequency = 1200
                    }
                    else if beatIndex % 16 == 0 {
                        beepFrequency = 800
                    }
                    else if beatIndex % 8 == 0 {
                        beepFrequency = 400
                    }
                    else if beatIndex % 4 == 0 {
                        beepFrequency = 200
                    }
                    else {
                        beepFrequency = 100
                    }
// The else if statements checks to see if the beat is divisble by 16,8,4 so that it can make a slightly different noise to show a difference between sixteenth, eighth, and quarter notes.
                    
// moving these let statements inside the while loop means that it will update in real time.
                    oscillator.startBeep(frequency: beepFrequency)
                    try? await Task.sleep(for: .seconds(beepDuration))
                    
//The first try statement pauses the sound so that the noise isn't just a small short sound
                    
                    
                    oscillator.stopBeep()
                    try? await Task.sleep(for: .seconds(max(0, beatInterval - beepDuration)))
// the second try statement calculates the time between beats, and makes the task pause during those times
                }
            }
        }
    }
}

#Preview {
    MetronomeView()
}
