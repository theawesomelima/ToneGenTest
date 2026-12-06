//
//  Settings.swift
//  ToneGenTest
//
//  Created by Liam Gibson on 2026-11-24.
//

import SwiftUI
import Observation

@Observable
class appSettings {
    var showMetro = false
    var LightToggle = false
    
    
}

struct Settings: View {
    @Bindable var settings: appSettings
    var onClose: () -> Void

    var body: some View {
        

            
            VStack(spacing: 16) {
                HStack(spacing: 2) {
                    Text("Settings")
                    Button("Done"){
                        onClose()
                    }
                    .padding(.horizontal, 24)
                    }

                Toggle("Metronome", isOn: $settings.showMetro)
                    .font(.custom("Marker Felt", size: 20))
                    .padding()
                
                Toggle("Tuning Graph", isOn: Binding(
                    get: { !settings.showMetro },
                    set: { settings.showMetro = !$0 }
// The get in this statement is taking the opposite state of showMetro with the !, and the "set" statement is flipping the state again to make it normal again, and this is all so that Metronome and Tuning Graph won't be on at the same time because there isn't enough screen space
                    
                ))
                .font(.custom("Marker Felt", size: 20))
                .padding()
                Toggle("Light Mode", isOn: $settings.LightToggle)
                    .font(.custom("Marker Felt", size: 20))
                    .padding()
            }
            .padding(20)
            .background(RoundedRectangle(cornerRadius:16).fill(Color.gray.opacity(0.25)))
            .padding(.horizontal, 60)
            }
        }
#Preview {
    Settings(settings: appSettings(), onClose: {})
}
