//
//  ResultsViewController.swift
//  currencyconverter
//
//  Created by Vanessa.Hutchinson on 2026-06-23.
//

import UIKit
class ResultsViewController: UIViewController{
    
    var usdAmount: Int = 0
    var selectedIndices: [Int] = []
    
    @IBOutlet weak var usdLable: UILabel!
    @IBOutlet weak var stackView: UIStackView!
    
    override func viewDidLoad() {
        
            title = "Results"
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                title: "Back",
                style: .plain,
                target: self,
                action: #selector(goBack)
                )
            displayResults()
        
        
    }
        private func displayResults() {
            usdLable.text = "Amount in USD: $\(usdAmount)"
            
            stackView.arrangedSubviews.forEach { $0.removeFromSuperview()}
            
            let results = CurrencyModel.convert(usdAmount: usdAmount, indices: selectedIndices)
            
            for result in results {
                
                let row = makeRow(
                    currencyName: "\(result.currency.name) (\(result.currency.code))",
                    amount: result.amount,
                    symbol: result.currency.symbol
                )
                stackView.addArrangedSubview(row)
            }
            
        }
    
        private func makeRow(currencyName: String, amount: Double, symbol: String) -> UIView {
            let container = UIView()
            let nameLabel = UILabel()
            nameLabel.text = currencyName
            nameLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
            nameLabel.textColor = .label
            nameLabel.translatesAutoresizingMaskIntoConstraints = false
            
            let amountLabel = UILabel()
            amountLabel.text = String(format: "%@ %.2f", symbol, amount)
            amountLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
            amountLabel.textColor = .systemGreen
            amountLabel.textAlignment = .right
            amountLabel.translatesAutoresizingMaskIntoConstraints = false
            container.addSubview(nameLabel)
            container.addSubview(amountLabel)
            container.translatesAutoresizingMaskIntoConstraints =  false
            NSLayoutConstraint.activate([
                nameLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor),
                nameLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
                amountLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor),
                amountLabel.centerYAnchor .constraint(equalTo: container.centerYAnchor),
                nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: amountLabel.leadingAnchor, constant: -8),
                
                container.heightAnchor.constraint(equalToConstant: 48)
            ])
 
            let divider = UIView()
            divider.backgroundColor = .separator
                divider.translatesAutoresizingMaskIntoConstraints = false
            container.addSubview(divider)
            NSLayoutConstraint.activate([
                divider.leadingAnchor.constraint(equalTo: container.leadingAnchor),
                divider.trailingAnchor.constraint(equalTo: container.trailingAnchor),
                divider.bottomAnchor.constraint(equalTo: container.bottomAnchor),
                divider.heightAnchor.constraint(equalToConstant: 0.5)
            ])
            
            
                return container
            
            
        }
    
    
        @objc private func goBack() {
            navigationController?.popViewController(animated: true)
        }
    
    
}
