import Foundation

class AccountManager {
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
        let transactionId = UUID().uuidString
        let transaction = Transaction(id: transactionId,
                                      transactionType: TransactionType.DEPOSIT.rawValue,
                                      amount: amount)
        account.transactions[transactionId] = transaction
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
    
    func withdrawMoney(accountNumber: Int, amount: Float) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.withdraw(amount)
        let transactionId = UUID().uuidString
        let transaction = Transaction (id: transactionId,
                                       transactionType: TransactionType.WITHDRAW.rawValue,
                                       amount: amount)
        account.transactions[transactionId] = transaction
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
        print("Transfer successful!")
    }
    
    func displayAccount(_ accountNumber: Int) {
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        account.displayDetails()
    }
    
    func displayAllAccounts() {
        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }
        
        print("\nACCOUNT NUMBER    ACCOUNT TYPE   NAME          BALANCE ")
        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {
            print("\(account.accountNumber)   \(account.accountType)  \(account.accountHolder)  \(account.balance.currency)")
        }
    }
}
