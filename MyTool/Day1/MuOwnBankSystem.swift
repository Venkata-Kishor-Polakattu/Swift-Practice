//
//  MuOwnBankSystem.swift
//  MyTool
//
//  Created by SRIKANTH CS on 11/12/26.
//

// create customized Banking errors
import Foundation
enum BankingError2 : Error{
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
}

protocol AccountOperations2{
    func deposit(_ amount : Double) throws
    func withdraw(_ amount : Double) throws
    func displayDetails()
}

class BankAccount2 : AccountOperations2{
    let acountNumber : Int
    let accountHolder : String
    private(set) var balance : Double
    
    init(accountNumber : Int, accountHolder : String, balance : Double){
        self.acountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
    }
    
    func deposit(_ amount: Double) throws {
        guard amount > 0 else {throw BankingError2.invalidAmount}
        balance += amount
    }
    
    func withdraw(_ amount: Double) throws {
        guard amount > 0 else {throw BankingError2.invalidAmount}
        
        guard amount <= balance else {throw BankingError2.insufficientBalance}
        
        balance -= amount
    }
    
    func displayDetails() {
        print("----------------------------------------------------")
        print("Account Number : \(acountNumber)")
        print("Account holder : \(accountHolder)")
        print("Balance : \(balance.myCurrency)")
    }
    
    deinit {
        print("Account number \(acountNumber) released from memory")
    }
}

extension Double{
    var myCurrency: String {
        String(format: "₹%.2f", self)
    }
}

class AccountManager2{
    private var accounts : [Int : BankAccount2] = [:]
    
    func createAccount(accountNumber : Int, accountHolder : String, initialDeposit : Double) throws {
        //check if the account already exists
        guard accounts[accountNumber] == nil else {
            throw BankingError2.accountAlreadyExists
        }
        
        //check the initial amount is valid or not
        guard initialDeposit > 0 else {
            throw BankingError2.invalidAmount
        }
        
        //create account and add to accounts dictionary
        let account = BankAccount2(accountNumber: accountNumber, accountHolder: accountHolder, balance: initialDeposit)
        accounts[accountNumber] = account
        print("Account created successfully ")
        account.displayDetails()
    }
    
    func findAccount(_ accountNumber : Int) -> BankAccount2?{
        accounts[accountNumber]
    }
    
    func depositMoney(accountNumber : Int, amount : Double) throws {
        //check account present are not
        guard let account = findAccount(accountNumber) else {
            throw BankingError2.accountNotFound
        }
        
        try account.deposit(amount)
        print("Deposited Successfully, total amount : \(account.balance.myCurrency)")
    }
    
    func withDrawMoney(accountNumber : Int, amount : Double) throws {
        //check account number presence
        guard let account = findAccount(accountNumber) else {
            throw BankingError2.accountNotFound
        }
        
        try account.withdraw(amount)
        print("Withdrawed successfully current balance : \(account.balance.myCurrency)")
     }
    
    func transferMoney(senderAccountNumber : Int, receiverAcountNumber : Int, amount : Double)throws{
        //check self transferring
        guard senderAccountNumber != receiverAcountNumber else {
            throw BankingError2.sameAccountTransfer
        }
        
        //check both send and receiver account numbers
        guard let senderAccount = findAccount(senderAccountNumber) else{
            throw BankingError2.accountNotFound
        }
        
        guard let receiverAccount = findAccount(receiverAcountNumber) else {
            throw BankingError2.accountNotFound
        }
        
        // do transaction
        try senderAccount.withdraw(amount)
        try receiverAccount.deposit(amount)
        print("Transferred money successfully")
    }
    
    func displayAccount(accountNumber : Int){
        guard let account = findAccount(accountNumber) else {
            print("Account is not found !")
            return
        }
        account.displayDetails()
    }
    
    func displayAllAccounts(){
        guard !accounts.isEmpty else {
            print("No account is created")
            return
        }
        
        print("\nACCOUNT NUMBER      NAME     BALANCE")
        for account in accounts.values.sorted(by: {
            $0.acountNumber < $1.acountNumber
        }){
            print("\(account.acountNumber)   \(account.accountHolder)     \(account.balance.myCurrency)")
        }
        
    }
    
}

