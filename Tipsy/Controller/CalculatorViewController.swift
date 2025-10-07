//
//  ViewController.swift
//  Tipsy
//
//  Created by Cengiz Ekmekçi on 6.10.2025.
//

import UIKit

class CalculatorViewController: UIViewController {
    
    @IBOutlet weak var billTextField: UITextField!
    
    
    @IBOutlet weak var zeroPctButton: UIButton!
    
    
    @IBOutlet weak var tenPctButton: UIButton!
    
    @IBOutlet weak var twentyPctButton: UIButton!
    
    
    @IBOutlet weak var splitNumberLabel: UILabel!
    
    var numberOfPeople: Int = 2
    
    var calculateTips = CalculateTips()
    
    @IBAction func tipChanged(_ sender: UIButton) {
        billTextField.endEditing(true)
        
        
        // 2. TÜM butonların seçili durumunu KALDIR
        // Bu, tek bir butonun seçili olmasını garanti eden kilit adımdır.
        zeroPctButton.isSelected = false
        tenPctButton.isSelected = false
        twentyPctButton.isSelected = false
        
        // 3. Basılan butonu SEÇİLİ hale getir
        sender.isSelected = true
        
        
    }
    
    
    @IBAction func stepperValueChanged(_ sender: UIStepper) {
        
        let stepperValue = Int(sender.value)
        splitNumberLabel.text = String(stepperValue)
        numberOfPeople = stepperValue
    }
    
    
    
    @IBAction func calculatePressed(_ sender: UIButton) {
        /*if(zeroPctButton.isSelected){
            print("0.0")
        }else if (tenPctButton.isSelected){
            print("0.1")
        }else{
            print("0.2")
        }
         */
        /*let splitNumberString = splitNumberLabel.text ?? "Hata: Değer Yok"
            
            // Konsola yazdırma
            print(splitNumberString)
        */
       let billString = billTextField.text
        let billWithDot = billString?.replacingOccurrences(of: ",", with: ".") ?? "0.0"
        let billAmount = Double(billWithDot) ?? 0.0
        
        let tipPercentageString: String
        if zeroPctButton.isSelected {
            tipPercentageString = "0.0"
        } else if tenPctButton.isSelected {
            tipPercentageString = "0.1"
        } else {
            tipPercentageString = "0.2"
        }
        let tipPercentage: Double = Double(tipPercentageString) ?? 0.0
        
        calculateTips.calculateTips(billAmount: billAmount, tipPercentage: tipPercentage, numberOfPeople: numberOfPeople)
        
        
        self.performSegue(withIdentifier: "goToResults", sender: self)
    }
    
    
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResults" {
            let destinationVC = segue.destination as! ResultsViewController
            destinationVC.tipValue = calculateTips.getTipsValue()
            destinationVC.settings = calculateTips.getSettings()
            
        }
    }
    
}

