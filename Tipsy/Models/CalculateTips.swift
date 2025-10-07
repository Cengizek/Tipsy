//
//  CalculateTips.swift
//  Tipsy
//
//  Created by Cengiz Ekmekçi on 7.10.2025.
//

import Foundation

struct CalculateTips {
    
    var tips : Tips?
    
    mutating func calculateTips(billAmount: Double, tipPercentage: Double, numberOfPeople: Int){
        let totalTip = billAmount * tipPercentage
        let totalAmount = billAmount + totalTip
        
        // Kişi başına düşen miktar
               let tipsValue = totalAmount / Double(numberOfPeople)
        tips = Tips(value: tipsValue, settings: " Split between \(numberOfPeople) kişi \(tipPercentage * 100)% tip.")
        
    }
    
    
    
    func getTipsValue() -> String{
        let tipValue = String(format: "%.2f", tips?.value ?? 0.00)
        return tipValue
    }
    
    func getSettings() -> String{
        let settingsValue = tips?.settings ?? "Default"
        return settingsValue
    }
}
