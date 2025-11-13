// MARK: - Swift Basics Examples
// This file contains all code examples from Lesson 01
// You can run this in Xcode Playground or as a Swift script

import Foundation

print("=== VARIABLES AND CONSTANTS ===\n")

// Constant - value cannot be changed after assignment
let maximumAttempts = 3
print("Maximum attempts allowed: \(maximumAttempts)")

// Variable - value can be changed
var currentAttempt = 0
print("Current attempt: \(currentAttempt)")

currentAttempt = 1  // ✅ This works
print("Updated attempt: \(currentAttempt)")

// Uncommenting this line would cause a compile error:
// maximumAttempts = 5  // ❌ Error: Cannot assign to value

print("\n=== TYPE INFERENCE ===\n")

// Swift automatically figures out types
let age = 25              // Swift infers: Int
let price = 9.99          // Swift infers: Double
let name = "Sarah"        // Swift infers: String
let isActive = true       // Swift infers: Bool

print("Age: \(age) (Type: \(type(of: age)))")
print("Price: \(price) (Type: \(type(of: price)))")
print("Name: \(name) (Type: \(type(of: name)))")
print("Is Active: \(isActive) (Type: \(type(of: isActive)))")

print("\n=== EXPLICIT TYPE ANNOTATION ===\n")

// Specifying types explicitly
let explicitAge: Int = 30
let explicitPrice: Double = 15.99
let explicitName: String = "John"
let explicitIsActive: Bool = false

print("Explicit age: \(explicitAge)")
print("Explicit price: $\(explicitPrice)")

print("\n=== TYPE CONVERSION ===\n")

let integer: Int = 42
let decimal: Double = 3.14

// Must convert explicitly to combine different numeric types
let result1 = Double(integer) + decimal  // Convert Int to Double
let result2 = integer + Int(decimal)     // Convert Double to Int

print("Double(42) + 3.14 = \(result1)")
print("42 + Int(3.14) = \(result2)")

print("\n=== ARITHMETIC OPERATORS ===\n")

let sum = 10 + 5
let difference = 10 - 5
let product = 10 * 5
let quotient = 10 / 5
let remainder = 10 % 3

print("10 + 5 = \(sum)")
print("10 - 5 = \(difference)")
print("10 * 5 = \(product)")
print("10 / 5 = \(quotient)")
print("10 % 3 = \(remainder)")

// Watch out for integer division!
let integerDivision = 7 / 2      // 3 (not 3.5!)
let doubleDivision = 7.0 / 2.0   // 3.5

print("\nInteger division: 7 / 2 = \(integerDivision)")
print("Double division: 7.0 / 2.0 = \(doubleDivision)")

print("\n=== COMPOUND ASSIGNMENT OPERATORS ===\n")

var score = 100
print("Initial score: \(score)")

score += 10    // Same as: score = score + 10
print("After += 10: \(score)")

score -= 5     // Same as: score = score - 5
print("After -= 5: \(score)")

score *= 2     // Same as: score = score * 2
print("After *= 2: \(score)")

score /= 3     // Same as: score = score / 3
print("After /= 3: \(score)")

print("\n=== COMPARISON OPERATORS ===\n")

let a = 5
let b = 10

print("\(a) == \(b): \(a == b)")  // Equal to
print("\(a) != \(b): \(a != b)")  // Not equal to
print("\(a) < \(b): \(a < b)")    // Less than
print("\(a) > \(b): \(a > b)")    // Greater than
print("\(a) <= \(b): \(a <= b)")  // Less than or equal to
print("\(a) >= \(b): \(a >= b)")  // Greater than or equal to

print("\n=== LOGICAL OPERATORS ===\n")

let hasAccount = true
let isVerified = false

print("hasAccount: \(hasAccount)")
print("isVerified: \(isVerified)")
print("!hasAccount (NOT): \(!hasAccount)")
print("hasAccount && isVerified (AND): \(hasAccount && isVerified)")
print("hasAccount || isVerified (OR): \(hasAccount || isVerified)")

print("\n=== STRINGS ===\n")

let greeting = "Hello"
let worldName = "World"

// String concatenation
let fullGreeting = greeting + " " + worldName
print("Concatenation: \(fullGreeting)")

// Multi-line strings
let poem = """
    Roses are red,
    Violets are blue,
    Swift is awesome,
    And so are you!
    """
print("Multi-line string:\n\(poem)")

print("\n=== STRING INTERPOLATION ===\n")

let userAge = 25
let message = "I am \(userAge) years old"
print(message)

let itemPrice = 19.99
let item = "book"
let receipt = "Total: $\(itemPrice) for one \(item)"
print(receipt)

// Expressions in interpolation
let calculation = "2 + 2 = \(2 + 2)"
print(calculation)

print("\n=== STRING OPERATIONS ===\n")

let hello = "Hello"
let world = "World"

// Concatenation
let combined = hello + " " + world
print("Combined: \(combined)")

// Length
print("Length: \(combined.count)")

// Empty check
let empty = ""
print("Is empty string empty? \(empty.isEmpty)")

// Uppercase/lowercase
print("Uppercase: \(combined.uppercased())")
print("Lowercase: \(combined.lowercased())")

print("\n=== PRACTICAL EXAMPLE: AGE CALCULATOR ===\n")

let birthYear = 1995
let currentYear = 2024
let calculatedAge = currentYear - birthYear

print("Birth year: \(birthYear)")
print("Current year: \(currentYear)")
print("Age: \(calculatedAge) years old")

print("\n=== PRACTICAL EXAMPLE: TEMPERATURE CONVERTER ===\n")

let celsius = 25.0
let fahrenheit = celsius * 9.0 / 5.0 + 32.0

print("\(celsius)°C = \(fahrenheit)°F")

print("\n=== PRACTICAL EXAMPLE: CIRCLE CALCULATIONS ===\n")

let radius = 5.0
let circumference = 2 * Double.pi * radius
let area = Double.pi * radius * radius

print("Circle with radius \(radius):")
print("  Circumference: \(circumference)")
print("  Area: \(area)")

print("\n=== DEBUGGING TECHNIQUES ===\n")

// Using print() to debug
let debugValue = 42
print("Debug value: \(debugValue)")

// Using dump() for detailed information
let debugName = "Alice"
print("\nUsing dump():")
dump(debugName)

// Using type(of:) to check types
let mystery = 3.14
print("\nType of mystery: \(type(of: mystery))")

print("\n=== TYPE ALIASES ===\n")

// Creating a custom name for an existing type
typealias AudioSample = UInt16
typealias Distance = Double

let maxAmplitude: AudioSample = 65535
let marathonDistance: Distance = 42.195

print("Max amplitude: \(maxAmplitude)")
print("Marathon distance: \(marathonDistance) km")

print("\n=== ALL EXAMPLES COMPLETED ===")
