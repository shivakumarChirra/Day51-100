//
//  CurrencyModel.swift
//  Currency Converter
//
//  Created by Netaxis on 23/08/25.
//

import Foundation

class  CurrencyModel: ObservableObject {
    @Published var convertedAmount = 1.0
    @Published var baseAmount = 1.0
    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var rates: Rates?
    @Published var baseCurrency : CurrencyChoice = .canada
    @Published var convertedCurrency : CurrencyChoice = .canada
    var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        return formatter
    }
    
    func convert() {
        if let rates = rates ,
           let baseEchangeRate = rates.rates[baseCurrency.rawValue],
           let convertedEchangeRate = rates.rates[convertedCurrency.rawValue]{
            convertedAmount = (convertedEchangeRate / baseEchangeRate) * baseAmount
        }
    }
            
        
    
    func fetchRates() async {
        guard let url = URL(string: "https://openexchangerates.org/api/latest.json?.app_id=394a4e2ac0c94d65a88f1234311e0650e") else  {
            errorMessage = " could not fetch data"
            return
        }
        
        let urlRequest = URLRequest(url: url)
        isLoading = true
        do {
            let (data, _) = try await URLSession.shared.data(for: urlRequest)
            rates = try JSONDecoder().decode(Rates.self, from: data)
            
        }catch {
            errorMessage = " could not fetch data"
            print (error.localizedDescription)
        }
        isLoading = false
    }
    
}


struct mainProject : Identifiable{
    
    var id = UUID()
    var name: String = ""
    
    init(id: UUID = UUID(), name: String) {
        self.id = id
        self.name = name
    }
     
}

 
