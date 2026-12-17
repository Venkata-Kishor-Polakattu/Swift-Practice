//Day - 4 : Task - 1
enum AccountType : String, Identifiable {
    case SAVINGS = "SAVINGS"
    case CURRENT = "CURRENT"
    var id : String {rawValue}
}

