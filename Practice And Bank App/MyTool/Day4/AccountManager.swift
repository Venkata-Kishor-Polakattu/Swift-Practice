import Foundation

class AccountManager : InterestCalculating{
    let ANNUAL_RATE : Float = 2.7
    func calculateDailyInterest(_ accountNumber: Int)throws -> Float {
        //interest is not applicable for current accounts
        guard let account = findAccount(accountNumber) else {
           throw BankingError.accountNotFound
        }
        
        guard account.accountType == AccountType.SAVINGS.rawValue else{
            print("Interest is not applicable for current account")
            return 0;
        }
        
        //as per EOD interest calculation logic
        let interest  = (account.balance * (ANNUAL_RATE / 100) ) / 365
        try account.deposit(interest)
        return interest
    }
    
    private var accounts: [Int: BankAccount] = [:]
    
    func createAccount(name: String, accountNumber: Int,
                       initialDeposit: Float, accountType: AccountType) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }
        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }
        
        if accountType == AccountType.SAVINGS{
            guard initialDeposit >= 5000 else {
                throw BankingError.minimumBalance
            }
        }
        
        let account = BankAccount(
            accountNumber: accountNumber,
            accountHolder: name,
            balance: initialDeposit,
            accountType: accountType
        )
        accounts[accountNumber] = account
        print("Account created successfully!")
    }
    
    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }
    
    func depositMoney(accountNumber: Int, amount: Float) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.deposit(amount)
        addTransaction(account: account, transactionType: .DEPOSIT, amount: amount)
        print("Deposit successful! New balance: \(account.balance.currency)")
    }
    
    func showTransactionsHistory(_ accountNumber: Int)throws{
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        
        print("\nTransaction Id                         Transaction Type     Amount    ToAccountNumber")
        for (tid, transaction) in account.transactions {
            let toAccountDisplay = transaction.toAccount.map{String($0)} ?? "Not Applicable"
            
            print("\(tid)   \(transaction.transactionType)              \(transaction.amount)    \(toAccountDisplay)")
        }
    }
    
    func searchByName(_ name : String){
        let matchedAccounts = accounts.filter{ $0.value.accountHolder.contains(name)}
        guard !matchedAccounts.isEmpty else {
            print("No matching Account Holders found")
            return
        }
        
        displayAccounts(givenAccounts: matchedAccounts)
    }
    
    func withdrawMoney(accountNumber: Int, amount: Float) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.withdraw(amount)
        addTransaction(account: account, transactionType: .WITHDRAW, amount: amount)
        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }
    
    func transferMoney(from senderNumber: Int, to receiverNumber: Int,
                       amount: Float) throws {
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }
        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard sender.balance >= amount else {
            throw BankingError.insufficientBalance
        }
        
        // Validate before changing either account.
        try sender.withdraw(amount)
        try receiver.deposit(amount)
        
        addTransaction(account: sender, transactionType: .TRANSFER, amount: amount, toAccount: receiverNumber)
        print("Transfer successful!")
    }
    
    func addTransaction(account: BankAccount, transactionType: TransactionType, amount: Float, toAccount: Int? = nil){
        let transactionId = UUID().uuidString
        let transaction = Transaction(id: transactionId,
                                      transactionType: transactionType.rawValue,
                                      amount: amount,
                                      toAccount: toAccount)
        account.transactions[transactionId] = transaction
    }
    
    func displayAccount(_ accountNumber: Int) {
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        account.displayDetails()
    }
    
    func displayAllAccounts(){
        displayAccounts(givenAccounts: accounts)
    }
    
    func displayAccounts(givenAccounts: [Int: BankAccount]) {
        guard !givenAccounts.isEmpty else {
            print("No accounts available.")
            return
        }
        
        print("\nACCOUNT NUMBER    ACCOUNT TYPE   NAME          BALANCE ")
        for account in givenAccounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {
            print("\(account.accountNumber)            \(account.accountType)        \(account.accountHolder)       \(account.balance.currency)")
        }
    }
}
