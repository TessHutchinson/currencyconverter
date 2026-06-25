//
//  CurrencyModel.swift
//  currencyconverter
//
//  Created by Vanessa.Hutchinson on 2026-06-23.
//

import Foundation

struct Currency {
    let name: String
    let code: String
    let symbol: String
    let rateFromUSD: Double

}


class CurrencyModel {
    
    static let availableCurrencies: [Currency] = [
        Currency(name: "Euro", code: "EUR", symbol: "E", rateFromUSD: 0.92),
        Currency(name: "Pound", code: "GBP", symbol: "F", rateFromUSD: 0.79),
        Currency(name: "Yen", code: "JPY", symbol: "Y", rateFromUSD: 149.50),
        Currency(name: "Canadian Dollar", code: "CAD", symbol: "CA$", rateFromUSD: 1.36)
    ]
    
    static func convert(usdAmount: Int, indices: [Int]) -> [(currency: Currency, amount: Double)]{
        
        return indices.map { i in
        let c = availableCurrencies[i]
            return (c, Double(usdAmount) * c.rateFromUSD)
        }
    }
}
