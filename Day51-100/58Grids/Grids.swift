//
//  Grids.swift
//  Day51-100
//
//  Created by Netaxis on 30/08/25.
//

import SwiftUI

struct Grids: View {
    var body: some View {
        VStack {
            Spacer()
            Text("Grids  exercise ").font(.headline)
                .font(.system(size: 20, weight: .bold, design: .default))
            Grid(alignment: .leading, horizontalSpacing: 2, verticalSpacing: 5){
                GridRow(alignment: .bottom) {
                    Color.red
                        .frame(width: 100, height: 50)
                    Color.yellow
                        .frame(width: 100, height: 50)
                    Color.green
                        .frame(width: 100, height: 50)
                }
                
                GridRow {
                    Color.red
                        .frame(width: 100, height: 50)
                    Color.yellow
                        .frame(width: 100, height: 50)
                    Color.green
                        .frame(width: 100, height: 50)
                }
            }
            Spacer()
        }
        
        VStack {
            Grid {
                GridRow {
                    Text("Course Name")
                        .font(.system(size: 15,weight:.semibold))
                        .frame(maxWidth: .infinity)
                    Text ("Videos")
                        .font(.system(size: 15, weight:
                                .semibold))
                    Text ("Topics")
                        .font(.system(size: 15,weight:.semibold))
                    Text ("Completion")
                        .font(.system(size: 15, weight:
                                .semibold))
                }
                Divider()
                GridRow {
                    Text("Ios")
                        .font(.system(size: 15,weight:.semibold))
                        .frame(maxWidth: .infinity)
                    Text ("5")
                        .font(.system(size: 15, weight:
                                .semibold))
                    Text ("3")
                        .font(.system(size: 15,weight:.semibold))
                    Text ("4")
                        .font(.system(size: 15, weight:
                                .semibold))
                }
            }
            Spacer()
            
        }
                    
    }
}

#Preview {
    Grids()
}
