//
//  AccountType.swift
//  MyTool
//
//  Created by SRIKANTH CS on 15/12/26.
//

enum AccountType2 : String, Identifiable {
    case SAVINGS = "SAVINGS"
    case CURRENT = "CURRENT"
    var id : String {rawValue}
}

