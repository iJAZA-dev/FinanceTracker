//
//  ExchangeRateViewModel.swift
//  FinanceTracker
//
//  Created by Emmanuel Korir on 31/10/2025.
//

import Foundation

@MainActor
final class ExchangeRatesViewModel: ObservableObject {
    @Published var exchangeRates: [ExchangeRateModel] = []
    @Published var errorMessage: String?
    @Published var isLoading = false
    
    func fetchExchangeRates() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            guard let url = Bundle.main.url(forResource: "exchangeRate", withExtension: "json") else {
                throw NetworkError.invalidURL
            }
            
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([ExchangeRateModel].self, from: data)
            exchangeRates = decoded
        } catch {
            errorMessage = "Failed to load exchange rates: \(error.localizedDescription)"
        }
    }
}

