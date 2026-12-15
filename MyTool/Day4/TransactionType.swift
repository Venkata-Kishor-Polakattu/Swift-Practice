enum TransactionType : String, Identifiable{
    case DEPOSIT = "DEPOSIT"
    case WITHDRAW = "WITHDRAW"
    case TRANSFER = "TRANSFER"
    
    var id : String {rawValue}
}
