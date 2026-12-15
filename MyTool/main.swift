// Lab-1
//let reader = "Mira"
//var pagesRead = 12
//pagesRead += 8
//let dailyGoal = 25
//let goalMet = pagesRead >= dailyGoal
//
//print("Reader: \(reader)")
//print("Pages today: \(pagesRead)")
//print("Goal met: \(goalMet)")


//Lab -2

//var rawRating: String? = "anything"
//
//
//if let text = rawRating, let rating = Int(text){
//    print("Rating: \(rating) stars")
//}else{
//    print("Rating is missing or invalid")
//}
//
//let fallback = rawRating ?? "No Rating"
//print(fallback)

//Lav-3

//struct Progress {
//    var pages = 0
//    var quantity : Int = 2
//}
//var first = Progress()
//var second = first
//second.pages = 10
//print(first.pages, second.pages)
//
//first.quantity += 5
//print(first.quantity, second.quantity)
//
//class Session { var pages = 0 }
//let a = Session()
//let b = a
//b.pages = 10
//print(a.pages, b.pages)


//struct Student{
//    var name : String
//    var marks : Int
//
//    init(name: String, marks: Int) {
//        self.name = name
//        self.marks = marks
//    }
//
//    init(name: String) {
//        self.name = name
//        self.marks = 60
//    }
//
//    func result() -> String {
//        marks >= 40 ? "Pass" : "Fail"
//    }
//}
//
//var sharath = Student(name:"sharath", marks:65)
//print(sharath.result())
//var ajith = Student(name : "Ajith")
//
//
//class BankAccount{
//    let holder : String
//    var balance : Double
//
//    init(holder : String, balance : Double){
//        self.holder = holder
//        self.balance = balance
//    }
//
////    func deposit(amount : Double){
////        guard amount > 0 else {return}
////        balance += amount
////    }
//
//    init(holder : String){
//        self.holder = holder
//        self.balance = 1000
//    }
//    func deposit(amount : Double){
//        if(amount > 0 ){
//            balance += amount
//        }else {
//            return
//        }
//    }
//}
//
//var myAccount = BankAccount(holder: "Ajay", balance: 5000.00)
//print(myAccount.balance)
//myAccount.deposit(amount: 4000)
//print(myAccount.balance)
//
//var varunAcc = BankAccount(holder: "Varun")
//print(varunAcc.balance)

//struct Female { var height = 160}
//class Male {var height = 160}
//
//var f = Female()
//var m = Male()
//print(f.height === m.height) // here == checks only on value equality, === checks the reference type too

//enum Download{
//    case waiting
//    case finished(fileName : String)
//    case failed(message : String)
//}
//
//var result = Download.finished(fileName: "myImage.png")
//result = Download.failed(message: "myImage.png download is failed")
//result = Download.waiting
//switch result{
//    case .waiting: print("Queued")
//    case .finished(let file) : print(file)
//    case .failed(let message) : print(message)
//}

//protocol Summarizable{
//    var summarry: String {get}
//    var value : Int{get}
//}
//
//struct Book : Summarizable{
//    let title : String
//    var summarry: String {"Book \(title)"}
//    var value = 12
//}
//
//
//var b = Book(title: "Me and My madness")
//print(b.summarry," : ", b.value)
//
//import Foundation
//
//let names = ["Mina", "Bo", "Kai"]
//let sorted = names.sorted{left, right in
//    left.count < right.count
//}
//
//let charSorted = names.sorted{
//    $0.localizedStandardCompare($1) == .orderedAscending
//}
//print(sorted)
//print(charSorted)

//enum InputError : Error {case negative}
//func squareRootInput( value : Int)throws ( InputError )-> Int{
//    guard value >= 0 else {throw InputError.negative}
//    return value
//}
//
//do {
//    let result = try squareRootInput(value: -3)
//    print(result)
//}catch InputError.negative{
//    print("Enter zero or a positive number")
//}catch{
//    print("Unexpected errr : \(error)")
//}
//
//func anonymousCaller(number : Int){
//    do {
//        let result = try squareRootInput(value: number)
//        print(result)
//    }catch InputError.negative{
//        print("Enter number greater than or equals to zero")
//    }catch{
//        print("Unexpected Error : \(error)")
//    }
//}
//
//let positive = try! squareRootInput(value: -6)
//print(anonymousCaller(number: -5))

//extension String {
//    var wordCount : Int {
//        split {$0.isWhitespace}.count
//    }
//}
//
//let note = "I used extension"
//print(note.wordCount)

//var myAccount = BankAccount(accountNumber: 987654, accountHolder: "Kishor", balance: 50000.00)
//myAccount.displayDetails()
//do{
//    try myAccount.deposit(4000.00)
//}catch BankingError.invalidAmount{
//    print("Please enter valid amount")
//}catch{
//    print("Unexpected error : \(error)")
//}
//myAccount.displayDetails()
//
//do{
//    try myAccount.withdraw(50000.00)
//}catch BankingError.invalidAmount{
//    print("Please enter valid amount")
//}catch BankingError.insufficientBalance{
//    printError("Required balance is not present in your account" as! Error)
//}catch{
//    print("Unexpected error : \(error)")
//}
//
//myAccount.displayDetails()

//class Employee{
//    var id : Int
//    
//    init(id: Int) {
//        self.id = id
//    }
//}
//
//let e1 = Employee(id: 7)
//let e2 = Employee(id: 8)
//
//print(e1 === e2)
//
//let add : (Int, Int) -> Int = { a, b in
//    return a + b;
//}
//
//let add2 : ([Int]) -> Int = { arr in
//    var sum : Int = 0;
//    
//    for num in arr{
//        sum += num
//    }
//    return sum
//}
//let arr = [1, 2,5,6,7,9]
////rint(add2(arr))
////print(add(45, 57))
//
//let isEven : (Int) -> Bool = { num in
//    return num % 2 == 0
//}
//
//print(isEven(65))

//let numbers = [1,3,4,5,7,8,10]
//performOperations(arr: numbers)

//import Foundation
//func calculate(_ a : Int,_  b : Int,
//               operation : (Int, Int) -> Int) -> Int{
//    operation(a, b)
//}
//
//let product = calculate(19, 10, operation: { $0 * $1 })
//print(product)
//
//var savedCompletion : (() -> Void)?
//func register(completion: @escaping () -> Void){
//    savedCompletion = completion
//}
//
//register {
//    print("This runs later")
//}
//
//savedCompletion?()
//
//class ScreenController {
//    var onFinish: (() -> Void)?
//
//    func configure() {
//        onFinish = { [weak self] in
//            self?.finish()
//        }
//    }
//
//    func finish() {
//        print("Finished")
//    }
//}
//
//let sc = ScreenController()
//sc.configure()
//sc.finish()

//task5()
//task6_1()
//task6_2()
//task3_1()
//task3_2()
//task7_1()
//task7_2()

let bankSystem = BankAccountManagementSystem()
bankSystem.main()
