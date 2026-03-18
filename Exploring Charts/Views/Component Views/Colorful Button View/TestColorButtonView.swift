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
                    HStack(spacing: 5) {
                        let height = Double.random(in: 50...200)
                        BorderedRectangle(color: .red, barWidth: barWidth, height: height)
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
            .fill(.red)
            .frame(width: barWidth, height: height)
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(lineWidth: 0.7)
            }
    }
}
