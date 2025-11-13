import Foundation

func variable() {
    var name = "Nitesh"

    print(">> Name here is, ", name)

    name = "Tudu"

    print(">> Name now is, ", name)

    let anotherName: String = "Nitesh"

    print(">> another name,", anotherName)

    // anotherName = "Tudu"

    print(">>> anohter name now,", anotherName)
}

// string interpolcation
func string_interpolcation() {
    let number = 10

    print(">> This is a greate number \(number)")
}

/// This explains what operations do
/// - doesn't take any params
func operations() {
    let hello = "Hello"
    let world = "World!"

    let greetings = hello + " " + world

    print(">> length: \(greetings.count)")

    let empty = ""

    print(">> is empty: \(empty.isEmpty)")

    print(">> upper case: \(greetings.uppercased())")
    print(">> lower case: \(greetings.lowercased())")
}

func type_asliases() {
    typealias AudioSample = UInt16

    let maxAmplitude: AudioSample = 5_454_5

    print(">> type \(type(of: maxAmplitude))")
    dump(maxAmplitude)
}

// variable()
// string_interpolcation()
// operations()
// type_asliases()

/*
--------------------------------------------------------
    */

// practice problems
// problem 1
func prob1() {

    func getAge(currentYeat: Int16) -> Int16 {
        let birthDayYear: Int16 = 2001
        return currentYeat - birthDayYear
    }

    print(">>> curr age ", getAge(currentYeat: 2025))
}

// prob1()

// problem 2
func prob2() {
    let temp = 25.0

    func convertTemp(cel: Double) -> Double {
        return cel * (9 / 5) + 32
    }

    print(">> celcious temp \(temp) in fahrenheit \(convertTemp(cel: temp))")
}

// prob2()

// problem 3: circle Calculator
func prob3() {
    func getCircleDetails(radius: Double) {
        let circumference = 2 * Double.pi * radius
        let area = Double.pi * radius * radius

        print(">> Radius: \(radius)")
        print(">> Circumference: \(circumference)")
        print(">> Area: \(area)")
    }

    getCircleDetails(radius: 5.0)
}

// prob3()

// problem 4: Shopping Receipt
func prob4() {
    let item1 = 12.99
    let item2 = 8.50
    let item3 = 15.25

    func receipt(subtotal: Double) {
        let tax = subtotal * 0.085
        let total = subtotal + tax

        print(">> Subtotal: $\(String(format: "%.2f", subtotal))")
        print(">> Tax (8.5%): $\(String(format: "%.2f", tax))")
        print(">> Total: $\(String(format: "%.2f", total))")
    }
    receipt(subtotal: item1 + item2 + item3)
}

// prob4()

// problem 5: Type conversion challenge
func prob5() {
    let first = "42"
    let second = 10
    let third = 3.14

    let result = Int(first)! + second - Int(third)

    print(">> Result: \(result)")
}

prob5()
