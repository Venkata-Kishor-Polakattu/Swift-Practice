import Foundation
import SwiftData

@Model
final class Item {
    var name: String
    var designation : String
    
    init(name: String, designation: String) {
        self.name = name
        self.designation = designation
    }
}
