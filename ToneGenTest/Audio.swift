//
//  Graph+Audio.swift
//  ToneGenTest
//
//  Created by Liam Gibson on 2026-11-22.
//
import Tuna
import Foundation
import SwiftUI
import AVFoundation
import Observation
// observable means it checks the class quickly so that you can show a non-constant number
@Observable
class Detector {
    var frequency: Double = 0
    var noteName: String = "--"
    var isListening: Bool = false
    private var pitchEngine: PitchEngine?
    
    func stopListening() {
        pitchEngine?.stop()
        pitchEngine = nil
        isListening = false
        frequency = 0
        noteName = "--"
    }
    
    func startListening() {
        guard !isListening else { return }
// the code bellow is to stop the audio being stuck on output because of the metronome, this makes sure it will go to input//
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
        try? session.setActive(true)
        // I used the github link for tuna to show me the way to format PitchEngine
        let engine = PitchEngine { result in
            switch result {
            case .success(let pitch):
                self.frequency = pitch.frequency
// this uses tuna's built in system of matching frequencies to note names. example being A4 = 440hz
                self.noteName = "\(pitch.offsets.closest.note)"
            case .failure:
                self.frequency = 0
                self.noteName = "--"
                    }
                }
        engine.start()
        pitchEngine = engine
        isListening = true
            }
}
