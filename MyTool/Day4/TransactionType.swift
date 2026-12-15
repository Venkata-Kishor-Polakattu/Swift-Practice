//
//  TransactionType.swift
//  MyTool
//
//  Created by SRIKANTH CS on 15/12/26.
//

enum TransactionType : String, Identifiable{
    case DEPOSIT = "DEPOSIT"
    case WITHDRAW = "WITHDRAW"
    case TRANSFER = "TRANSFER"
    
    var id : String {rawValue}
}
