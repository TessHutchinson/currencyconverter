//
//  InputViewController.swift
//  currencyconverter
//
//  Created by Vanessa.Hutchinson on 2026-06-23.
//

import UIKit

class InputViewController: UIViewController {
    
    @IBOutlet weak var amountTextField: UITextField!
    @IBOutlet weak var switch0: UISwitch!
    @IBOutlet weak var switch1: UISwitch!
    @IBOutlet weak var switch2: UISwitch!
    @IBOutlet weak var switch3: UISwitch!
    @IBOutlet weak var label0: UILabel!
    @IBOutlet weak var label1: UILabel!
    @IBOutlet weak var label2: UILabel!
    @IBOutlet weak var label3: UILabel!
    @IBOutlet weak var errorlabel: UILabel!
    
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        title = "Currency Converter"
        setupUI()
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tap)
    }
    
    private func setupUI()
    {
        let currencies = CurrencyModel.availableCurrencies
        let labels = [label0, label1, label2, label3]
        for (i, lbl) in labels.enumerated() {
            lbl?.text = "\(currencies[i].name) (\(currencies[i].code))"
        }
        errorlabel.text = ""
        amountTextField.keyboardType = .numberPad
        amountTextField.placeholder = "Enter USD amount"
        amountTextField.borderStyle = .roundedRect
    }
    @objc private func dismissKeyboard() {
        view.endEditing(true)
        
    }
    
    private func validateInput() -> Int? {
        
        guard let text = amountTextField.text, !text.isEmpty else {
            showError("Please enter amount")
            return nil
        }
        guard let amount = Int(text), amount > 0 else {
            showError("Enter a valid pos int.")
            return nil
        }
        
        errorlabel.text = ""
        return amount
    }
    
    private func showError(_ msg: String) {
        errorlabel.text = msg
        errorlabel.textColor = .systemRed
    }
    private var selectedIndices: [Int] {
        let switches = [switch0, switch1, switch2, switch3]
        return switches.enumerated().compactMap {i, sw in sw?.isOn == true ? i : nil}
    }
    
    @IBAction func connverTapped(_ sender: UIButton) {
        guard let amount = validateInput() else { return }
        if selectedIndices.isEmpty {
            showError("Select one currency.")
            return
        }
        
        performSegue(withIdentifier: "showResults", sender: (amount, selectedIndices))
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResults",
           let dest = segue.destination as? ResultsViewController,
           let data = sender as? (Int, [Int]) {
            dest.usdAmount = data.0
            dest.selectedIndices = data.1
        }
    }
        
    
}
