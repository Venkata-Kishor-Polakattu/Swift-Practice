

struct Employee{

    let id : String
    var name: String
    
    mutating func setName(name: String){
        self.name = name
    }
}

struct Parent{}
