//
//  Day60HandlingInput.swift
//  Day51-100
//
//  Created by Netaxis on 02/09/25.
//

import SwiftUI

struct Day60HandlingInput: View {
    
    var body: some View {
                Image("Hexagonal")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.accent)
                .frame(width: 400, height: 400)
           
        
            
       
            Path { path in
                var width: CGFloat =  400
                let height = width
                let xScale: CGFloat = 0.832
                let xOffset = (width * (1.0 - xScale)) / 2.0
                width *= xScale
                path.move(
                    to: CGPoint(
                        x: width * 0.95 + xOffset,
                        y: height * (0.20 + Hexagonal.adjustment)
                    )
                )


                Hexagonal.segments.forEach { segment in
                    path.addLine(
                        to: CGPoint(
                            x: width * segment.line.x + xOffset,
                            y: height * segment.line.y
                        )
                    )


                    path.addQuadCurve(
                        to: CGPoint(
                            x: width * segment.curve.x + xOffset,
                            y: height * segment.curve.y
                        ),
                        control: CGPoint(
                            x: width * segment.control.x + xOffset,
                            y: height * segment.control.y
                        )
                    )
                }
            }
            .foregroundStyle(.gray)
            
        
       
    }
    
}

#Preview {
    
    Day60HandlingInput()
    
}

