//
//  AccountType.swift
//  MyTool
//
//  Created by SRIKANTH CS on 15/12/26.
//

//Day - 4 : Task - 1
enum AccountType : String, Identifiable {
    case SAVINGS = "SAVINGS"
    case CURRENT = "CURRENT"
    var id : String {rawValue}
}

