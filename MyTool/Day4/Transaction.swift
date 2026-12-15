//
//  Transaction.swift
//  MyTool
//
//  Created by SRIKANTH CS on 15/12/26.
//

//Day - 4 : task - 3
import Foundation

struct Transaction {
    let id : String
    let transactionType : String
    let amount : Float
    let date : Date = .now
    let toAccount : Int?
    
    init( id: String, transactionType: String, amount: Float, toAccount: Int? = nil) {
        self.id = id
        self.transactionType = transactionType
        self.amount = amount
        self.toAccount = toAccount
    }
}
