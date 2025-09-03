//
//  Classes.swift
//  MainAssessment-Task-2
//
//  Created by Netaxis on 16/07/25.
//

import Foundation

//import SwiftUI
//
//struct hStackView : View{
//    var onSelect: (Int) -> Void
//    @State var baseRandomNumber = 0
//    @State var isClicked :String = "yse"
//    @State var randomText = "Show"
//    @State var randomText1 = "Show"
//    @State var randomText2 = "Show"
//    @State var randomText3 = "Show"
//    @State var randomText4 = "Show"
//    @State var randomText5 = "Show"
//    @State var randomText6 = "Show"
//    @State var randomText7 = "Show"
//    @State var randomText8 = "Show"
//    @State var randomText9 = "Show"
//    @State var randomText10 = "Show"
//    @State var randomText11 = "Show"
//    @State var randomText12 = "Show"
//    @State var resetButtons : Bool
//    var body: some View{
//        
//        VStack{
//            HStack{
//                Button {
//                    let randomnumber = Int.random(in: 1...6)
//                    randomText = ("\(randomnumber)")
//                    onSelect(randomnumber)
//                    
//                } label: {
//                    Text(randomText).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                    
//                }
//                
//                Button {
//                    let randomumber1 = Int.random(in: 1...6)
//                    randomText1 = ("\(randomumber1)")
//                    onSelect(randomumber1)
//                    
//                } label: {
//                    Text(randomText1).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                
//                
//                Button {
//                    let randomnumber2 = Int.random(in: 1...6)
//                    randomText2 = ("\(randomnumber2)")
//                    onSelect(randomnumber2)
//                } label: {
//                    Text(randomText2).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//            }
//            HStack{
//                Button {
//                    let randomnumber3 = Int.random(in: 1...6)
//                    randomText3 = ("\(randomnumber3)")
//                    onSelect(randomnumber3)
//                } label: {
//                    Text(randomText3).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                
//                Button {
//                    let randomnumber4 = Int.random(in: 1...6)
//                    randomText4 = ("\(randomnumber4)")
//                    onSelect(randomnumber4)
//                } label: {
//                    Text(randomText4).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                Button {
//                    let randomnumber5 = Int.random(in: 1...6)
//                    randomText5 = ("\(randomnumber5)")
//                    onSelect(randomnumber5)
//                } label: {
//                    Text(randomText5).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//            }
//            HStack{
//                Button {
//                    let randomnumber6 = Int.random(in: 1...6)
//                    randomText6 = ("\(randomnumber6)")
//                    onSelect(randomnumber6)
//                } label: {
//                    Text(randomText6).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                Button {
//                    let randomnumber7 = Int.random(in: 1...6)
//                    randomText7 = ("\(randomnumber7)")
//                    onSelect(randomnumber7)
//                } label: {
//                    Text(randomText7).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                
//                Button {
//                    let randomnumber8 = Int.random(in: 1...6)
//                    randomText8 = ("\(randomnumber8)")
//                    onSelect(randomnumber8)
//                } label: {
//                    Text(randomText8).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//            }
//            HStack{
//                Button {
//                    let randomnumber9 = Int.random(in: 1...6)
//                    randomText9 = ("\(randomnumber9)")
//                    onSelect(randomnumber9)
//                    
//                } label: {
//                    Text(randomText9).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                
//                Button {
//                    let randomnumber10 = Int.random(in: 1...6)
//                    randomText10 = ("\(randomnumber10)")
//                    onSelect(randomnumber10)
//                } label: {
//                    Text(randomText10).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                    
//                }
//                
//                Button {
//                    let randomnumber11 = Int.random(in: 1...6)
//                    randomText11 = ("\(randomnumber11)")
//                    onSelect(randomnumber11)
//                } label: {
//                    Text(randomText11).foregroundStyle(Color.black)
//                        .frame(width: 120, height: 50)
//                        .border(Color.black)
//                        
//                    
//                }
//                
//            }
//            
//        }.onChange(of: resetButtons) { _ in
//            resetAllButtons()
//        }
//    }
//    
//    
//    func resetAllButtons(){
//        randomText = "Show"
//        randomText1 = "Show"
//        randomText2 = "Show"
//        randomText3 = "Show"
//        randomText4 = "Show"
//        randomText6 = "Show"
//        randomText7 = "Show"
//        randomText8 = "Show"
//        randomText9 = "Show"
//        randomText10 = "Show"
//        randomText11 = "Show"
//        randomText12 = "Show"
//    }
//}
