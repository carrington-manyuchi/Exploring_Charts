//
//  TestColorButtonView.swift
//  Exploring Charts
//
//  Created by Manyuchi, Carrington C on 2026/03/17.
//

import SwiftUI

struct TestColorButtonView: View {
    @State var colors: [Color]
    @State private var rotateBar: Bool = false
    @State private var tilt: CGFloat = 0.0
    let threshhold = 30.0

    
    //MARK: - Computed Properties
    var count: CGFloat {
        CGFloat(colors.count)
    }
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                let barWidth = (geometry.size.width / count) - 5
                VStack {
                    Spacer()
                    HStack(alignment: .bottom , spacing: 3) {
                        ForEach(colors, id: \.self) { color in
                            let height = Double.random(in: 50...200)
                            BorderedRectangle(
                                color: color,
                                barWidth: barWidth,
                                height: height
                            )
                            .rotation3DEffect(.degrees(rotateBar ? 180 : 0), axis: (x: 0, y: 1, z: 0))

                        }
                    }
                    .rotation3DEffect(.degrees(-tilt * 45), axis: (x: 0, y: 1, z: 0))
                    .scaleEffect(tilt != 0 ? 0.8 : 1)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                withAnimation {
                                    if value.translation.width > threshhold {
                                        tilt = -1
                                    } else if  value.translation.width < -threshhold {
                                        tilt = 1
                                    } else {
                                        tilt = 0
                                    }
                                }
                            }
                    )
                    .onTapGesture {
                        withAnimation {
                            tilt = 0
                        }
                    }
                    .navigationTitle("Demo")
                    .toolbar {
                        ToolbarItem(placement: .bottomBar) {
                            ColorfulButtonView(
                                colors: $colors,
                                dim: 50,
                                offset: 10) {
                                    withAnimation {
                                        rotateBar.toggle()
                                    }
                                }
                        }
                    }
                    
                    Spacer()
                }
                .frame(width: geometry.size.width)
            }
        }
    }
}

#Preview {
    TestColorButtonView(colors: Color.defaultColors)
}


struct BorderedRectangle: View {
    let color: Color
    let barWidth: CGFloat
    let height: CGFloat
    
    var body: some View {
        RoundedRectangle(cornerRadius: 5)
            .fill(color)
            .frame(width: barWidth, height: height)
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(lineWidth: 0.7)
            }
    }
}
