//
//  ChartDemo3.swift
//  Exploring Charts
//
//  Created by Manyuchi, Carrington C on 2026/04/01.
//

import SwiftUI
import Charts

struct ChartDemo3: View {
    
    enum ChartType {
        case bar, line, area
    }
    
    let dailySales: [DailySalesType]
    let min: Double
    let max: Double
    @State var chartType: ChartType = .line
    let barColors: [Color]
    let xAxisMarkPosition: AxisMarkPosition = .bottom
    let yAxisMarkPosition: AxisMarkPosition = .leading
    
    
    var body: some View {
        VStack {
            Text("Chart Demo 3")
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            Chart {
                ForEach(dailySales) { item in
                    switch chartType {
                    case .bar:
                        BarMark(
                            x: .value("Day", item.day),
                            y: .value("Sales", item.sales)
                        )
                        .foregroundStyle(by: .value("Day", item.day))
                    case .line:
                        LineMark(
                            x: .value("Day", item.day),
                            y: .value("Sales", item.sales)
                        )
                    case .area:
                        AreaMark(
                            x: .value("Day", item.day),
                            y: .value("Sales", item.sales)
                        )
                    }
                   
                }
            }
            
            HStack {
                Spacer()
                Button {
                    withAnimation {
                        chartType  = .bar
                    }
                } label: {
                    Text("BAR")
                }
                
                Spacer()

                Button {
                    withAnimation {
                        chartType = .line
                    }
                } label: {
                    Text("LINE")
                }
                Spacer()

                Button {
                    withAnimation {
                        chartType = .area
                    }
                } label: {
                    Text("AREA")
                }
                Spacer()

            }

            .padding(.top)
        }
        
        .padding()
    }
}

#Preview {
    ChartDemo3(
        dailySales: defaultDailySales,
        min: 0.0,
        max: 700.00,
        barColors: defaultBarColors
    )
}
