//
//  Day2.swift
//  MyTool
//
//  Created by SRIKANTH CS on 12/12/26.
//

    
import Foundation
func performOperations(arr : [Int]) {
        
        let doubled = arr.map{ number in number * 2}
        let evens = arr.filter{ $0.isMultiple(of : 2)}
        let total = arr.reduce(0) { partial, value in
            partial + value
        }
        
        print("Doubled values \(doubled)")
        print("Evens : \(evens)")
        print("Total sum : \(total)")
}

func task5(){
    let message = "   Swift is IOS development PL    "
    print(message.trimmed)
    print("     ".isBlank)
    
    print(8.isEven)
    print(10.isOdd)
    print(17.squared)
    print(98.cubed)
    
    let numbers = [1,3,4,5,7,8,10]
    print(numbers.total)
}

extension String{
    var trimmed : String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    var isBlank : Bool { trimmed.isEmpty }
}

extension Int{
    var isEven : Bool { self % 2 == 0}
    
    var isOdd : Bool {self % 2 != 0}
    
    var squared : Int { self * self }
    
    var cubed : Int { self * self * self }
    
//    var power : (Int) -> Int {self.power; in
//        int prod = self;
//        while var i = 1, i <= self.power{
//            prod *= self
//        }
//        return prod
//    }
}

extension Array where Element == Int {
    var total : Int { reduce (0, +)}
}

enum BankError : Error {
    case invalidAmount
    case insufficientFunds
}

struct Wallet{
    var balance : Double
    
    mutating func withdraw(_ amount: Double) throws {
        guard amount > 0 else {throw BankError.invalidAmount}
        
        guard amount < balance else {throw BankError.insufficientFunds}
        
        balance -= amount
    }
}

func task6_1(){
    var myWallet = Wallet(balance: 500)
    
    do{
       try myWallet.withdraw(0)
        print("Withdrawed the amount successfully")
    }catch BankError.invalidAmount{
        print("Invalid amount is entered")
    }catch BankError.insufficientFunds{
        print("Funds are not sufficient to withdraw")
    }catch{
        print("Unexpected error")
    }
}

func parseAge(_ text : String) throws -> Int{
    guard let age = Int(text) else {throw NSError(domain: "Age", code: 1)}
    
    return age
}

func task6_2(){
    let optionalAge = try? parseAge("67")
}


func task3_1(){
    print(action(for: .green))
    print(Priority.high.rawValue)
    let payment = Payment.card(lastFour: 1677, amount: 40000)
    
    switch payment{
    case .cash(let amount):
        print("Cash : \(amount)")
    case .card(let lastFour, let amount):
        print("Card Ending \(lastFour) : \(amount)")
    case .upi(let id, let amount):
        print("UPI \(id) : \(amount)")
    }
}

enum TrafficLight{
    case red, green, yellow
}

func action(for light : TrafficLight) -> String {
    switch light{
        case .green: return "Go"
        case .yellow: return "Prepare to stop"
        case .red: return "Stop"
    }
}

enum Priority: Int{
    case low = 1
    case medium = 2
    case high = 3
}

enum Payment {
    case cash(amount: Double)
    case card(lastFour: Int, amount: Double)
    case upi(id: String, amount: Double)
}


protocol Payable{
    var amount: Double {get}
    func pay() -> Bool
}

struct UpiPayment: Payable{
    var amount: Double
    var upiId: String
    
    func pay() -> Bool {
        print("Payinh \(amount) using \(upiId)")
        return true
    }
}

func task3_2(){
    let paymentMethod = UpiPayment(amount: 40000, upiId: "Venkat@91ybl")
    _ = paymentMethod.pay()
    Member(name: "Venkat").greet()
}

protocol Greetable{
    var name: String {get}
    func greet()
}

extension Greetable{
    func greet(){
        print("Hello \(name)")
    }
}

struct Member : Greetable{
    let name: String
}

class FileSession{
    let fileName : String
    
    init(fileName: String) {
        self.fileName = fileName
        print("Opened \(fileName)")
    }
    
    deinit{
        print("Closed \(fileName)")
    }
}

func task7_1(){
    var session: FileSession? = FileSession(fileName: "spiritual.png")
    session = nil // when the reference is assigned nil it's deinit will be executed
}

class Person{
    var apartment: Apartment?
    init(){
        print("Person is created")
    }
    deinit{
        print("Person is destructed")
    }
}

class Apartment{
    weak var tenant: Person?
    init(){
        print("Apartment is created")
    }
    deinit{
        print("Apartment is destructed")
    }
}

func task7_2(){
    var person: Person? = Person()
    
    var apartment: Apartment? = Apartment()
    
    person?.apartment = apartment
    apartment?.tenant = person
    
    person = nil
    apartment = nil
}
