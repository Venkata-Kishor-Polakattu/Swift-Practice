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




