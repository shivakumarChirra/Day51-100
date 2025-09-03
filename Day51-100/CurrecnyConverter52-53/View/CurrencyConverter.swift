//
//  ContentView.swift
//  Currency Converter
//
//  Created by Netaxis on 22/08/25.
//

import SwiftUI
//
//  ContentView.swift
//  CurrencyConvertor
//
//  Created by Netaxis_IOS on 22/08/25.
//

import SwiftUI

struct CurrencyConverter: View {
  @StateObject private var viewModel = CurrencyModel()
    @FocusState private var baseAmountIsFocused: Bool
    
    @FocusState private var convertedAmoutIsFocused : Bool
    var body: some View {
        
        ZStack {
            VStack(alignment: .leading) {
                HStack{
                    Spacer()
                    Text(viewModel.errorMessage)
                        .foregroundStyle(.red)
                        .font(.system(size: 20, weight: .semibold))
                    Spacer()
                }
                Text("Amount")
                    .font(.system(size: 20))
                
                TextField("", value: $viewModel.baseAmount, formatter: viewModel.numberFormatter)
                    .font(.system(size: 18, weight: .semibold))
                    .padding()
                    .focused($baseAmountIsFocused)
                    .onSubmit{
                        viewModel.convert()
                        baseAmountIsFocused = false
                        convertedAmoutIsFocused = false
                        
                        
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.clear)
                            .stroke(Color.black, lineWidth: 1)
                    }
                    .overlay(alignment: .trailing) {
                        HStack{
                            viewModel.baseCurrency.image()
                                .resizable()
                                .scaledToFill()
                                .frame(width: 25, height: 25, alignment: .leading)
                            Menu {
                                ForEach(CurrencyChoice.allCases) { currencyChoice in
                                    Button(action: {
                                        viewModel.baseCurrency = currencyChoice
                                    },label:{
                                        Text(currencyChoice.FetchMenuName())
                                    })
                                }
                            } label: {
                                Text(viewModel.baseCurrency.rawValue)
                                    .foregroundStyle(.black)
                                Image(systemName : "chevron.down")
                            }
                            
                        }
                    }
                
                HStack{
                    Spacer()
                    Image(systemName: "arrow.up.arrow.down")
                        .font(.system(size: 20, weight: .bold))
                    Spacer()
                }
                .padding(.vertical)
                
                Text("Converted To")
                    .font(.system(size: 20))
                
                TextField("", value: $viewModel.baseAmount, formatter: viewModel.numberFormatter)
                    .focused($convertedAmoutIsFocused)
                    .font(.system(size: 18, weight: .semibold))
                    .padding()
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.clear)
                            .stroke(Color.black, lineWidth: 1)
                    }
                    .overlay(alignment: .trailing) {
                        HStack{
                            viewModel.convertedCurrency.image()
                                .resizable()
                                .scaledToFill()
                                .frame(width: 25, height: 25, alignment: .leading)
                            Menu {
                                ForEach(CurrencyChoice.allCases) { currencyChoice in
                                    Button(action: {
                                        viewModel.convertedCurrency = currencyChoice
                                    },label:{
                                        Text(currencyChoice.FetchMenuName())
                                    })
                                }
                            } label: {
                                Text(viewModel.convertedCurrency.rawValue)
                                    .foregroundStyle(.black)
                                Image(systemName : "chevron.down")
                            }
                            
                        }
                    }
                
                HStack{
                    Spacer()
                    Text("1.000 USD = 80.000 INR")
                        .font(.system(size: 18, weight: .semibold))
                    Spacer()
                }
                .padding(.vertical, 10)
                
                
                
            }
            .padding()
            .task{
                await  viewModel.fetchRates()
            }
            if viewModel.isLoading{
                ZStack{
                    Color.black.opacity(0.3).ignoresSafeArea()
                    ProgressView()
                        .foregroundStyle(.white)
                }
            }
        }
        .onTapGesture {
            viewModel.convert()
            baseAmountIsFocused = false
            convertedAmoutIsFocused = false
        }
        
        
    }
}

#Preview {
    CurrencyConverter()
}
