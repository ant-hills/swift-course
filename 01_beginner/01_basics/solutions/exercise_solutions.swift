// MARK: - Swift Basics - Exercise Solutions
// Solutions to all exercises from exercises.md

import Foundation

print("=== EXERCISE 1: PERSONAL INFORMATION ===\n")

// Create constants and variables for personal information
let firstName = "John"
let lastName = "Smith"
var currentAge = 25
let city = "Seattle"

// Print a sentence using all values
print("My name is \(firstName) \(lastName), I am \(currentAge) years old, and I live in \(city).")

print("\n=== EXERCISE 2: AGE CALCULATOR ===\n")

// Create constants for birth year and current year
let birthYear = 1995
let currentYear = 2024

// Calculate age
let age = currentYear - birthYear

// Print the result
print("I am \(age) years old")

print("\n=== EXERCISE 3: TEMPERATURE CONVERTER ===\n")

// Temperature in Celsius
let celsius = 25.0

// Convert to Fahrenheit: F = C × 9/5 + 32
let fahrenheit = celsius * 9.0 / 5.0 + 32.0

// Print both temperatures
print("\(celsius)°C is \(fahrenheit)°F")

print("\n=== EXERCISE 4: CIRCLE CALCULATOR ===\n")

// Circle radius
let radius = 5.0

// Calculate circumference: 2 × π × radius
let circumference = 2 * Double.pi * radius

// Calculate area: π × radius²
let area = Double.pi * radius * radius

// Print results
print("Circle with radius \(radius):")
print("  Circumference: \(circumference)")
print("  Area: \(area)")

print("\n=== EXERCISE 5: RECTANGLE PROPERTIES ===\n")

// Rectangle dimensions
let width = 10.5
let height = 5.0

// Calculate area: width × height
let rectangleArea = width * height

// Calculate perimeter: 2 × width + 2 × height
let perimeter = 2 * width + 2 * height

// Print results
print("Rectangle \(width) × \(height):")
print("  Area: \(rectangleArea)")
print("  Perimeter: \(perimeter)")

print("\n=== EXERCISE 6: SHOPPING RECEIPT ===\n")

// Item prices
let item1Price = 12.99
let item2Price = 8.50
let item3Price = 15.25

// Calculate subtotal
let subtotal = item1Price + item2Price + item3Price

// Calculate tax (8.5% of subtotal)
let taxRate = 0.085
let tax = subtotal * taxRate

// Calculate total
let total = subtotal + tax

// Print formatted receipt
print("Item 1: $\(item1Price)")
print("Item 2: $\(item2Price)")
print("Item 3: $\(item3Price)")
print("-----------------")
print("Subtotal: $\(String(format: "%.2f", subtotal))")
print("Tax (8.5%): $\(String(format: "%.2f", tax))")
print("Total: $\(String(format: "%.2f", total))")

print("\n=== EXERCISE 7: TIME CONVERTER ===\n")

// Time duration in seconds
let totalSeconds = 3665

// Calculate hours
let hours = totalSeconds / 3600

// Calculate remaining seconds after hours
let remainingAfterHours = totalSeconds % 3600

// Calculate minutes
let minutes = remainingAfterHours / 60

// Calculate final seconds
let seconds = remainingAfterHours % 60

// Print result
print("\(totalSeconds) seconds is equal to:")
print("\(hours) hours, \(minutes) minutes, and \(seconds) seconds")

print("\n=== EXERCISE 8: BMI CALCULATOR ===\n")

// Person's weight and height
let weight = 70.0  // kilograms
let heightMeters = 1.75  // meters

// Calculate BMI: weight / (height × height)
let bmi = weight / (heightMeters * heightMeters)

// Print results
print("Weight: \(weight) kg")
print("Height: \(heightMeters) m")
print("BMI: \(bmi)")

print("\n=== EXERCISE 9: COMPOUND INTEREST ===\n")

// Investment parameters
let principal = 1000.0
let interestRate = 0.05  // 5%
let years = 3

// Calculate final amount: Principal × (1 + rate)^years
// Method 1: Using multiplication
let multiplier = (1 + interestRate) * (1 + interestRate) * (1 + interestRate)
let finalAmount = principal * multiplier

// Method 2: Using pow() function (imported from Foundation)
// let finalAmount = principal * pow(1 + interestRate, Double(years))

// Print results
print("Principal: $\(principal)")
print("Interest Rate: \(interestRate * 100)%")
print("Time: \(years) years")
print("Final Amount: $\(finalAmount)")

print("\n=== EXERCISE 10: TYPE CONVERSION CHALLENGE ===\n")

// Given values
let stringNumber = "42"
let integer = 10
let decimal = 3.14

// Convert string to Int
let convertedString = Int(stringNumber)!  // Using ! to force unwrap (we know it's valid)

// Convert decimal to Int
let convertedDecimal = Int(decimal)

// Perform calculation
let result = convertedString + integer - convertedDecimal

// Print result
print("Result: \(result)")
print("Explanation: \(convertedString) + \(integer) - \(convertedDecimal) = \(result)")

print("\n=== CHALLENGE: DISTANCE CONVERTER ===\n")

// Marathon distance in miles
let miles = 26.2

// Conversion factors
let milesTo Kilometers = 1.60934
let kilometersToMeters = 1000.0
let milesToFeet = 5280.0

// Perform conversions
let kilometers = miles * milesToKilometers
let meters = kilometers * kilometersToMeters
let feet = miles * milesToFeet

// Print results
print("Marathon Distance:")
print("  \(miles) miles")
print("  = \(kilometers) kilometers")
print("  = \(meters) meters")
print("  = \(feet) feet")

print("\n=== BONUS CHALLENGE: GRADE CALCULATOR ===\n")

// Test scores
let test1 = 85.5
let test2 = 92.0
let test3 = 78.5
let test4 = 90.0

// Calculate average
let numberOfTests = 4.0
let totalScore = test1 + test2 + test3 + test4
let average = totalScore / numberOfTests

// Determine if passing (>= 80.0)
let isPassing = average >= 80.0

// Print results
print("Test Scores: \(test1), \(test2), \(test3), \(test4)")
print("Average: \(average)")
print("Passing: \(isPassing)")

print("\n=== ALL EXERCISES COMPLETED! ===")
print("\n💡 Key Takeaways:")
print("  1. Use 'let' for constants, 'var' for variables")
print("  2. Swift is type-safe - convert between types explicitly")
print("  3. Use Double for decimal calculations")
print("  4. String interpolation with \\() makes formatting easy")
print("  5. Break complex calculations into smaller steps")
