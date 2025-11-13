import Foundation

// exercise 1: personal information
func exer1() {
    let firstName = "Nitesh"
    let lastName = "Tudu"
    let age = 24
    let city = "Rourkela"

    print("My nmae is \(firstName) \(lastName), I am \(age) years old, and I live in \(city).")
}

// exer1()

// exercise 5: Rectangel properties
func exer2() {
    let width = 10.5
    let height = 5.0

    print(">> Rectange \(width) * \(height)")
    print(">> Area: \(height * width)")
    print(">> Perimeter: \( 2 * height + 2 * width)")
}

// exer2()

// exercise 7: Time converter
func exer7() {
    let seconds = 3665

    let hours = seconds / 3600
    let remainingSeconds = (seconds % 3600)
    let minutes = remainingSeconds / 60
    let finalSeconds = remainingSeconds % 60

    print(
        ">> \(seconds) seconds is equal to:\n\(hours) hours, \(minutes) minutes, and \(finalSeconds) seconds"
    )
}

// exer7()

// exercise 8: BMI Calculatore
func exer8() {
    let weight = 63.0
    let height = 1.62

    let bmi = weight / (height * height)

    print("Weight: \(weight) kg")
    print("Height: \(height) m")
    print("BMI: \(bmi)")
    print("Formatted BMI: \(String(format: "%.2f", bmi))")

}

// exer8()

// exerise 9: Compound Interest
func exer9() {
    let principal = 1000.00
    let interest = 0.05
    let time = 3

    let finalAmount = principal * pow(1 + interest, Double(time))

    print("Principal: $\(principal)")
    print("Interest Rate: \(interest * 100)%")
    print("Time: \(time) Years")
    print("Final Amount: $\(String(format: "%.3f", finalAmount))")
}

// exer9()

// exercise 10: type conversion
func exer10() {
    let stringNumber = "42"
    let integer = 10
    let decimal = 3.14

    let calculation = Int(stringNumber)! + integer - Int(decimal)

    print("Result: \(calculation)")
    print("Explanation: \(stringNumber) + \(integer) - \(Int(decimal)) = \(calculation)")
}

// exer10()

// chall1: Distance Converter
func chall1() {
    let distance = 26.2

    let kilometers = distance * 1.60934
    let meters = kilometers * 1000.0
    let feet = distance * 5280.0

    print(
        "Marathon Distance: \n\(distance) miles\n= \(kilometers) kilometers\n= \(meters) meters\n= \(feet) feet"
    )
}

// chall1()
