//
//  meView.swift
//  MainAssessment-Task-2
//
//  Created by Netaxis on 16/07/25.
//

import SwiftUI
struct GameView: View {
    @State var user: String = ""
    @State var targetNumber: Int = Int.random(in: 3...10 )
    @State var score: Int = 0
    @State var chances: Int = 3
    @State var gameOver: Bool = false
    @State var selectedNumbers: [Int] = []
    @State var selectedIndices: [Int] = []
    @State var revealedIndices: Set<Int> = []
    @State var matchedIndices: Set<Int> = []
    @State var buttonNumbers: [Int] = []
    
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.gray, .white], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
// this is main v Stack that can be stored entire three v Stacks
            VStack{
                Spacer()
// FirstV Stack that can store HStack data that are button name and profile
                VStack {
                    HStack(spacing: 20){
                        NavigationLink(destination: MainView()){
                            HStack {
                                Image(systemName: "arrowshape.backward.circle.fill")
                                Text("Back")}
                            .foregroundStyle(.yellow)
                            .border(Color.white, width: 2)
                            .padding(5)
                            .background(Color.white)
                            .cornerRadius(5)
                            .padding(.horizontal)
                        }
                        Text("Name : \(user)")
                            .font(.title)
                        var userFirstLetter :String {
                            if !user.isEmpty {
                                return String(user.prefix(1).uppercased())
                            }
                            return ""
                        }
                        Text("\(userFirstLetter)")
                            .font(.system(size: 30))
                            .foregroundStyle(Color.white)
                            .frame(width: 40, height: 40)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.black, lineWidth: 2))
                        Spacer()
                    }
                    .padding(.top, 50)
                }
                
// This is the main grid view for the buttons that will be randomly generates
                VStack {
                    Spacer()
                    Text("Target Number : \(targetNumber)")
                        .font(.title)
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 15) {
                        ForEach(buttonNumbers.indices, id: \.self) { index in
                            Button(action: {
                                findingSelectedButtons(number: buttonNumbers[index], index: index)
                            }) {
                                Text(matchedIndices.contains(index) || revealedIndices.contains(index) ? "\(buttonNumbers[index])" : "Show")
                                    .font(.title)
                                    .foregroundStyle(.white)
                                    .frame(width: 100, height: 50)
                                    .background(Color.gray.opacity(0.7))
                                    //.background(matchedIndices.contains(index) ? Color.green.opacity(0.7) : Color.gray)
                                    .cornerRadius(10)
                                    .shadow(radius: 2)
                            }
                            .disabled(matchedIndices.contains(index) || revealedIndices.contains(index) || gameOver)
                        }
                    }
                    Spacer()
                }
                
// herre the h Stack will Store the score and also the chances
                HStack(spacing: 50) {
                    Text("Score = \(score)")
                        .font(.title)
                    Text("Chances= \(chances)")
                        .font(.title)
                }
                .padding(.bottom, 100)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            generateNumbersForButtons(for: targetNumber)
        }
// Navigation Link that when gameover is true means i twill go to the gameoverView with the value of score
        NavigationLink(destination: GameOverView(score: score), isActive: $gameOver) {
            EmptyView()
    }
    }
// This is the function that genearte button numbers that based on the target number
    
    func generateNumbersForButtons(for targetNumber: Int) {
        buttonNumbers = []
        var numberOfPairs  = 0
        
        while numberOfPairs < 3 {
            let number1 = Int.random(in: 1..<targetNumber)
            let number2 = targetNumber - number1
            if number1 != number2 && number1 > 0 && number2 > 0 {
                buttonNumbers.append(number1)
                buttonNumbers.append(number2)
                numberOfPairs += 1
            }
        }
        
        while buttonNumbers.count < 12 {
            buttonNumbers.append(Int.random(in: 1...6))
        }
        
        buttonNumbers.shuffle()
    }
    
    
//This is the Another fucntion that can be check the numbers are of indexes are matched or not and also if the numbers are matched then shwo in with green color
    
    func findingSelectedButtons(number: Int, index: Int) {
        revealedIndices.insert(index)
        selectedNumbers.append(number)
        selectedIndices.append(index)
        
        if selectedNumbers.count == 2 {
            let sum = selectedNumbers[0] + selectedNumbers[1]
            if sum == targetNumber {
                matchedIndices.insert(selectedIndices[0])
                matchedIndices.insert(selectedIndices[1])
                score += 1
                selectedNumbers.removeAll()
                selectedIndices.removeAll()
                revealedIndices.removeAll()
                targetNumber = Int.random(in: 2...12)
            } else {
                chances -= 1
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    revealedIndices.remove(selectedIndices[0])
                    revealedIndices.remove(selectedIndices[1])
                    selectedNumbers.removeAll()
                    selectedIndices.removeAll()
                }
                
                if chances == 0 {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        gameOver = true
                    }
                }
            }
        }
    }
}


#Preview {
    NavigationStack{
        GameView()
    }
}
