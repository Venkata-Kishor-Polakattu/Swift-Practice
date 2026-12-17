protocol AccountOperations {
    func deposit(_ amount: Float) throws
    func withdraw(_ amount: Float) throws
    func displayDetails()
}
