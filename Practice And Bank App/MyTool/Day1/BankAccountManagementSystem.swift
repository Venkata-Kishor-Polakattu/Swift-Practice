//
//  BankAccountManagementSystem.swift
//  MyTool
//
//  Created by SRIKANTH CS on 11/12/26.
//

import Foundation

class BankAccountManagementSystem {
    // 1. Custom banking errors
    
    // 2. Protocol describing account behavior
    
    // 3. Account class
    
    // 5. Account manager
    
    // 6. Closure-based transaction wrapper
    func performTransaction(
        operation: () throws -> Void,
        completion: (Bool) -> Void
    ) {
        do {
            try operation()
            completion(true)
        } catch {
            printError(error)
            completion(false)
        }
    }
    
    // 7. Convert errors into readable messages
    func printError(_ error: Error) {
        switch error {
        case BankingError.accountNotFound:
            print("Error: Account not found!")
        case BankingError.invalidAmount:
            print("Error: Invalid amount!")
        case BankingError.insufficientBalance:
            print("Error: Insufficient balance!")
        case BankingError.accountAlreadyExists:
            print("Error: Account already exists!")
        case BankingError.sameAccountTransfer:
            print("Error: Cannot transfer to the same account!")
        case BankingError.minimumBalance:
            print("Error : 5000 Minimum balance required for savings account ")
        default:
            print("Unexpected error!")
        }
    }
    
    // 8. Main menu
    func main(){
        let bank = AccountManager()
        var isRunning = true
        
        while isRunning {
            print("""
                                   
                                   ====================================
                                        BANK ACCOUNT MANAGEMENT
                                   ====================================
                                   1. Create Account
                                   2. View Account Details
                                   3. Deposit Money
                                   4. Withdraw Money
                                   5. Transfer Money
                                   6. Display All Accounts
                                   7. Show Transaction History
                                   8. Search By Name
                                   9. Calculate Interest
                                   10. Exit
                                   Enter your choice:
                                   """)
            
            guard let choice = readLine(),
                  let option = Int(choice) else {
                print("Invalid menu choice!")
                continue
            }
            
            switch option {
            case 1:
                print("Enter the account type")
                guard let accountType = readLine(),
                      let realType = AccountType(rawValue: accountType) else {
                    print("Invalid Account type")
                    continue
                }
                guard !accountType.trimmed.isEmpty else {
                    print("Empty Input is not allowed")
                    continue
                }
                
                print("Enter account holder name:")
                let name = readLine() ?? ""
                
                print("Enter account number:")
                guard let number = Int(readLine() ?? "") else {
                    print("Invalid account number!")
                    continue
                }
                
                print("Enter initial deposit:")
                guard let amount = Float(readLine() ?? "") else {
                    print("Invalid amount!")
                    continue
                }
                
                performTransaction(operation: {
                    try bank.createAccount(name: name,
                                           accountNumber: number,
                                           initialDeposit: amount, accountType: realType)
                }, completion: { success in
                    if success { print("Welcome, \(name)!") }
                })
                
            case 2:
                print("Enter account number:")
                if let number = Int(readLine() ?? "") {
                    bank.displayAccount(number)
                } else {
                    print("Invalid account number!")
                }
                
            case 3:
                print("Enter account number:")
                guard let number = Int(readLine() ?? "") else {
                    print("Invalid account number!")
                    continue
                }
                print("Enter deposit amount:")
                guard let amount = Float(readLine() ?? "") else {
                    print("Invalid amount!")
                    continue
                }
                
                performTransaction(operation: {
                    try bank.depositMoney(accountNumber: number, amount: amount)
                }, completion: { success in
                    if success { print("Transaction completed.") }
                })
                
            case 4:
                print("Enter account number:")
                guard let number = Int(readLine() ?? "") else {
                    print("Invalid account number!")
                    continue
                }
                print("Enter withdrawal amount:")
                guard let amount = Float(readLine() ?? "") else {
                    print("Invalid amount!")
                    continue
                }
                
                performTransaction(operation: {
                    try bank.withdrawMoney(accountNumber: number, amount: amount)
                }, completion: { success in
                    if success { print("Transaction completed.") }
                })
                
            case 5:
                print("Enter sender account number:")
                guard let sender = Int(readLine() ?? "") else {
                    print("Invalid account number!")
                    continue
                }
                print("Enter receiver account number:")
                guard let receiver = Int(readLine() ?? "") else {
                    print("Invalid account number!")
                    continue
                }
                print("Enter transfer amount:")
                guard let amount = Float(readLine() ?? "") else {
                    print("Invalid amount!")
                    continue
                }
                
                performTransaction(operation: {
                    try bank.transferMoney(from: sender, to: receiver, amount: amount)
                }, completion: { success in
                    if success { print("Money transferred successfully!") }
                })
                
            case 6:
                bank.displayAllAccounts()
            
            case 7:
                print("Enter account number:")
                if let accountNumber = Int(readLine() ?? "") {
                    performTransaction(operation: {
                        try bank.showTransactionsHistory(accountNumber)
                    }, completion: {success in
                        if success {print("Successfully fetced transactions")}
                    })
                } else {
                    print("Invalid account number!")
                }
            case 8:
                print("Enter Name you wanna search:")
                let name = readLine() ?? ""
                bank.searchByName(name)
                
            case 9:
                print("Enter the Account Number:")
                guard let accountNumber = Int(readLine() ?? "") else {
                    print("Invalid account number!")
                    continue
                }
                var interest : Float?
                performTransaction(operation: {
                    interest = try bank.calculateDailyInterest(accountNumber)
                }, completion: {success in
                    if success {print("\(interest!) Interest amount is added")}
                })
                
            case 10:
                isRunning = false
                print("Thank you for using our banking application!")
                
            default:
                print("Invalid choice!")
            }
        }
    }
}

// 4. Extension for currency formatting
extension Float {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}
