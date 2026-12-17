//
//  Item.swift
//  App01
//
//  Created by SRIKANTH CS on 17/12/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var name: String
    
    init(name: String) {
        self.name = name
    }
}
