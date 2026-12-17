enum Status: String, CaseIterable, Identifiable{
    case done = "DONE"
    case todo = "TODO"
    var id : String {rawValue}
}
