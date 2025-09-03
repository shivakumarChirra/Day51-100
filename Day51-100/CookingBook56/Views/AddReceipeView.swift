//
//  AddReceipeView.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import SwiftUI

struct AddReceipeView: View {
    
    @StateObject var viewModel: AddReceipeViewModel  = AddReceipeViewModel()
    
    
    var body: some View {
        VStack(alignment: .leading) {
            Text ("What's New")
                .font(.system(size: 26, weight: .bold))
                .padding(.top, 20)
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.imageBackground)
                    .frame (height: 200)
                Image (systemName: "photo.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.white)
            }
                Text ("Receipe Name")
                    .font(.system(size: 15, weight: .semibold))
                    .padding (.top)
                    
            TextField("Receipe Name", text: $viewModel.receipeName)
              
                    .textFieldStyle(CapsuleTextFieldStyle())
                    
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                Text ("Preparation Time")
                .font(.system(size: 15, weight: .semibold))
                    .padding (.top)
            Picker(selection: $viewModel.preparationTime){
                    ForEach(0...20, id: \.self) { time in
                        if time % 5 == 0 {
                            Text("\(time) mins")
                                .font(.system(size: 15))
                                .tag (time)
                        }
                    }
                } label: {
                    Text("Prep Time")
                }
                Text("Cooking Instructions")
                    .font(.system(size: 15, weight: .semibold))
                    .padding (.top)
            TextEditor(text: $viewModel.instructions)
                    .frame (height: 150)
                    .background (Color.imageBackground)
                    .scrollContentBackground(.hidden)
                    .clipShape (RoundedRectangle(cornerRadius: 10))
                Button(action: {
                    
                }, label: {
                    Text ("Submit")
                })
                .buttonStyle(PrimaryButtonStyle())
                
                Spacer ()
            }
            .padding(.horizontal)
            
        }
    }

    


#Preview {
    AddReceipeView()
}

