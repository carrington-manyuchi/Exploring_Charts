//
//  RandomArcFromColorListView.swift
//  Exploring Charts
//
//  Created by Manyuchi, Carrington C on 2026/03/17.
//

import SwiftUI

struct RandomArcFromColorListView: View {
    //MARK: - Parameters
    let colors: [Color]
    let  index: Int
    let minRadius: CGFloat
    let maxRadius: CGFloat
    let opacity: CGFloat
    
    //MARK: - Random Constant
    let startTrim = Double.random(in: 0...0.5)
    let endTrim = 1.0
    
    //MARK: - Computed Properties
    var isValidIndex: Bool {
        index < colors.count && index >= 0
    }
    var theIndex: Int {
        isValidIndex ? index : 0
    }
    var count: CGFloat {
        CGFloat(colors.count)
    }
    var color: Color {
        colors[theIndex]
    }
    var endRadius: CGFloat {
        minRadius + maxRadius / count
    }
    var rotate: CGFloat {
        Double.random(in: 0...360)
    }
    
    var body: some View {
        VStack {
            ArcView(
                color: color.opacity(opacity),
                startRadius: minRadius,
                endRadius: maxRadius,
                startTrim: startTrim,   
                endTrim: endTrim,
                rotate: rotate
            )
        }
    }
}

#Preview {
    RandomArcFromColorListView(
        colors: Color.defaultColors,
        index: 4,
        minRadius: 170,
        maxRadius: 180,
        opacity: 0.9
    )
}
