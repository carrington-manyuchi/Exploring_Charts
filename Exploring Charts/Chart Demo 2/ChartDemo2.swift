//
//  ChartDemo2.swift
//  Exploring Charts
//
//  Created by Manyuchi, Carrington C on 2026/04/01.
//

import SwiftUI
import Charts

struct ChartDemo2: View {
    let min = 0.0
    let max = 1000.0
    
    var body: some View {
        VStack {
            Text("Welcome to charts")
                .font(.largeTitle)
            
            Chart {
                BarMark(
                    x: .value("Day", "Sun"),
                    y: .value("Sales", 100)
                )
                .annotation {
                    Image(systemName: "figure.walk.circle.fill")
                        .foregroundStyle(Color.blueViolet)
                        .fontWeight(.bold)
                        .font(.title)
                }
                .foregroundStyle(by: .value("Day", "Sun"))
                
                BarMark(
                    x: .value("Day", "Mon"),
                    y: .value("Sales", 250)
                )
                .annotation(position: .bottom, alignment: .center, spacing: 20) {
                    Image(systemName: "figure.walk.circle.fill")
                        .foregroundStyle(Color.blueViolet)
                        .fontWeight(.bold)
                        .font(.title)
                }
                .foregroundStyle(by: .value("Day", "Mon"))

                
                BarMark(
                    x: .value("Day", "Tue"),
                    y: .value("Sales", 75)
                )
                .foregroundStyle(by: .value("Day", "Tuesd"))

                
                BarMark(
                    x: .value("Day", "Wed"),
                    y: .value("Sales", 850)
                )
                
                BarMark(
                    x: .value("Day", "Thur"),
                    y: .value("Sales", 450)
                )
                
                BarMark(
                    x: .value("Day", "Fri"),
                    y: .value("Sales", 20.3)
                )
                .foregroundStyle(by: .value("Day", "Fri"))
                
                BarMark(
                    x: .value("Day", "Fri"),
                    y: .value("Sales", 50)
                )
                
                BarMark(
                    x: .value("Day", "Sat"),
                    y: .value("Sales", 320)
                )
            }
            .chartYScale(domain: min...max)
        }
        .padding()
    }
}

#Preview {
    ChartDemo2()
}
