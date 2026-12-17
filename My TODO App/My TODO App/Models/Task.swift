import Foundation
import SwiftData

@Model
final class Task{
    var title : String
    var date : Date
    var timeStamps : Date
    var priority : Priority
    var status : Status
    
    init(title: String, date: Date, timeStamps: Date = .init(), priority: Priority, status: Status = .todo) {
        self.title = title
        self.date = date
        self.timeStamps = timeStamps
        self.priority = priority
        self.status = status
    }
}
