import Playgrounds

#Playground {
//    print("Hello, Playground!")
//    let label = "The Width is"
//
//    let width = 95
//    let widthLabel = label + String(width)
//    var a = 90
//
//    let apples = 5
//    let oranges = 8
//
//    let appleSummary = "I have \(apples) apples."
//    let fruitSummary = "I have \(apples + oranges) piece of fruit."
//
//    let quotation = """
//            Even though there's whitespace to the left,
//            the actual lines aren't indented.
//                Except for this line.
//            Double quotes (") can appear without being escaped.
//
//            I still have \(apples + oranges) pieces of fruit.
//            """
//
//    var fruits = ["strawberries", "limes", "tangerines"]
//    fruits[1] = "grapes"
//
//    print(fruits)
//    //Arrays automatically grow as you add elements
//
//    fruits.append("bananas")
//    print(fruits)
//
//    var occupations = [
//        "Malcolm": "Captain",
//        "Kaylee": "Mechanic",
//     ]
//    occupations["Jayne"] = "Public Relations"
//
//    print(occupations)
//
//    var x = 10.4
//    var y = 11.6
//
//    print("calculate in bracket \(x + y)")
//
//    //we can use brackets [] to write an empty array / dictionary to a new variable. for an array [] and for a dictionary [:]
//
//    //If we defining an empty array/dictionay we have to mention the type.
//
//    let emptyArray : [String] = []
//
//    let emptyDictionary : [Int : String] = [:]
//
//    let testEmptyArray = []
//
//    var isActive = true
    
    for number in 1...5{
        print (number)
    }
    
    for n in 1..<5{
        print(n)
    }
    
    let name : String? = nil
    let res = name ?? "Guest" // Nil coalescing operator to provide default value if nil is present
    print(res)
    
    
    let name2 : String? = "Krishna"
    let count  = name2?.count
    print(count)
    
    class Student{
        var name : String
        var marks : Int
        
        init(name: String, marks: Int) {
            self.name = name
            self.marks = marks
        }
    }
    
    let s1 = Student(name: "Venkat", marks: 100)
    let s2 = s1
    let s3 = Student(name : "Sharath", marks: 99)
    print(s1 === s2) // Identity operator, checks whether two references point to the same instance or not.
    print(s2 === s3)
    
    let s : Int16 = 445 //
    print(s)
    
    print("UInt8 max : \(UInt8.max) UInt8 min : \(UInt8.min)")
    print("UInt16 max : \(UInt16.max) UInt16 min : \(UInt16.min)")
    print("UInt32 max : \(UInt32.max) UInt32 min : \(UInt32.min)")
    print("UInt64 max : \(UInt64.max) UInt64 min : \(UInt64.min)")
    print("UInt128 max : \(UInt128.max) UInt128 min : \(UInt128.min)")
    //print("UInt256 max : \(UInt256.max) UInt8 min : \(UInt256.min)") this is not Integer size type last allowed size for Integers in 128
    
    let anotherPi = 3 + 0.14159
    print(anotherPi) // when we try to do operations with Integer and Flaot values the result type is inferred as Double
    
    let http404Error = (404, "Not Found") // tuple groups multiple values
    let (statusCode, statusMessage) = http404Error
    print("Status code : \(statusCode)")
    print("Status message : \(statusMessage)")
    
    let (statusCode2, _) = http404Error // use _ to avoid storing the values
    print("status code : \(statusCode2)")
    
    //_ = fruits.count // to avoid storing the return value
    
    print("status code : \(http404Error.0)")
    print("status code : \(http404Error.1)")
    
    let httpCodes = ((200, "Ok"), (201, "Created"), (400, "Bad Requeset"), (401, "Unauthorized"))
    
    print("status code : \(httpCodes.0.0)")
    
    var op : Int? = 10
    op = nil
    
//    var op2 = 25
//    op2 = nil // this is not possible cuz typ is already so nil can be assigned to int type
    
    var survey : String? // this automatically sets to nil
    
    let possibleNumber = "143"
//    if Int(possibleNumber){
//        print("Possible Number has integer value")
//    } // this is not possible cuz it returns an Optional and we still need to check whether that contains nil or actual value
    
    if let actualNumber = Int(possibleNumber){
        print(actualNumber)
    }else{
        print("can't convert value to Int type")
    }
    /*
     explanation for above code :
        if the optional Int returned by Int(possibleNumber) contains a value, assign that value to the constant actualNumber so the result value is unwrapped at same time from the Optonal and assigned to the constant -> this is called Optional Binding
        if the conversion is successfull then the constant actualNumber is available to the first branch of if
     */
    
    let myNumber = Int(possibleNumber)
    // here myNumber is an Optional Integer
    print(myNumber!)
    if let myNumber = myNumber {
        //Here, myNumber is a non-optional integer
        print("My number is : \(myNumber)")
    }
    
    if let myNumber { // this is alternative for the above example
        print("My number is : \(myNumber)")
    }
    
    if let firstNum = Int("45"), let secondNum = Int("50"), firstNum < secondNum, secondNum < 100{
        print("\(firstNum) < \(secondNum) < 100")
    }
    
    var someNum : Int = Int(possibleNumber)! // explicitly unwrapping the value
    
    var anyNum : Int! = myNumber // force to unwrap
    print(anyNum)
    
    let students = [
        Student(name : "Venkat", marks : 100),
        Student(name : "Sharath", marks: 56),
        Student(name : "Murali", marks : 98)
    ]
    
//    let sortedStudents = students.sorted(by: {$0.marks < $1.marks})
//    print(sortedStudents)
    
    
    let n = 6
    
    for num in 1...n{
        let spaces = String(repeating: " ", count: n - num)
        let stars = String(repeating: "* ", count: n)
        print(spaces+stars)
    }
    
    //print(students[1])
    
    let nums = [2,4,3,1,5,6]
    print(nums.sorted{$0 > $1})
    let asecnding = nums.sorted(by: {(a: Int, b: Int) -> Bool in return a < b})
    print(asecnding)
    
    enum Subjects{
        case Java
        case Switft
    }
    
    class Student2 {
        var subjectAndMarks : [String:Int] = [:]
        init(){}
        
        func totalMarks() -> Int {
            var sum = 0;
            for key in self.subjectAndMarks.keys{
                sum += self.subjectAndMarks[key] ?? 0
            }
            return sum
        }
        
    }
    
    let shyam = Student2()
    
    shyam.subjectAndMarks["English"] = 56
    shyam.subjectAndMarks["Physics"] = 60
    shyam.subjectAndMarks["Chemistry"] = 89
    print(shyam.totalMarks())
    
    let sharath = Student2()
    sharath.subjectAndMarks["English"] = 67
    sharath.subjectAndMarks["Physics"] = 98
    sharath.subjectAndMarks["Chemistry"] = 67
    print(sharath.totalMarks())
    
    
    class Animal {
        func eat() {
            print("Eating")
        }
    }

    class Dog: Animal {
        func bark() {
            print("Barking")
        }
        
        override func eat() {
            print("Dog is eating")
        }
    }
    
    class Horse: Animal{
        func run() {print("Running")}
    }

    let dog = Dog()
    let animal = dog as Animal

    animal.eat()
    //animal.bark() // Not accessible
    
    let animal2 : Animal = Dog()
    
    if let dog2 = animal as? Dog{
        dog2.bark()
    }
    
    let dog3 = animal2 as! Dog
    dog3.bark()

//    let horse = animal2 as! Horse // we can't cast the value to the sibling types
//    horse.run()
    
    
    let day = 2
    
    switch day {
    case 1:
        print("Monday")
    case 2:
        print("Tuesday")
    case 3:
        print("Wednesday")
    case 4:
        print("Thursday")
    case 5:
        print("Friday")
    default: // switch must have the default case otherwise swift give errot
        print("Invalid day")
    }
}
