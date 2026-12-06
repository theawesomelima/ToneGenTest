//
//  Graph.swift
//  ToneGenTest
//
//  Created by Liam Gibson on 2026-11-24.
//

import SwiftUI
import Charts

struct Graph: View {
    var gDetect : Detector
    var body: some View {
    
        VStack {
            Text("Detected: \(Int(gDetect.frequency)) Hz")
            
            Chart {
                PointMark(
// I just researched different types of graphs that I could use and I might still change it
                    x: .value("Index", 1),
// Might change the x-value to show seconds past but that would be in the future
                    y: .value("Frequency", gDetect.frequency.rounded())
                )
                .symbolSize(100)
            }
            .chartXScale(domain: 0...2)
            .chartXAxis(.hidden)
            .chartYScale(domain: 0...2400)
            .chartYAxis {
                AxisMarks(values: Array(stride(from: 0, through: 2500, by: 500)))
            }
            .frame(width: 200, height: 400)
            .background(.white, in: RoundedRectangle(cornerRadius:16))
            .padding()
            .onAppear {
                gDetect.startListening()
            }
            .onDisappear {
                gDetect.stopListening()
            }
            
        }
    }
}

#Preview {
    Graph(gDetect: Detector())
}
