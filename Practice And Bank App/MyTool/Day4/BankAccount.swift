class BankAccount: AccountOperations {
    let accountNumber: Int
    let accountHolder: String
    private(set) var balance: Float
    let accountType : String
    var transactions : [String : Transaction] = [:]
    
    init(accountNumber: Int, accountHolder: String, balance: Float, accountType: AccountType) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
        self.accountType = accountType.rawValue
    }
    
    func deposit(_ amount: Float) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        balance += amount
    }
    
    func withdraw(_ amount: Float) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }
        
        if self.accountType == AccountType.SAVINGS.rawValue{
            guard amount < self.balance else{
                throw BankingError.insufficientBalance
            }
            
            guard (self.balance - amount) > 5000 else{
                print("You can withdraw / transfer upto the \(self.balance - amount)")
                throw BankingError.minimumBalance
            }
        }
        balance -= amount
    }
    
    func displayDetails() {
        print("--------------------------------")
        print("Account Number : \(accountNumber)")
        print("Account Type : \(accountType)")
        print("Account Holder : \(accountHolder)")
        print("Balance        : \(balance.currency)")
        print("--------------------------------")
    }
    
    deinit {
        print("Account \(accountNumber) released from memory")
    }
}
