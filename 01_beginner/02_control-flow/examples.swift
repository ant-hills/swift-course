// MARK: - Control Flow Examples
import Foundation

print("=== IF STATEMENTS ===\n")

let temperature = 75
if temperature > 70 {
    print("It's warm outside! (\(temperature)°F)")
}

let age = 16
if age >= 18 {
    print("You can vote!")
} else {
    print("You're not old enough to vote yet.")
}

let score = 85
if score >= 90 {
    print("Grade: A")
} else if score >= 80 {
    print("Grade: B")
} else if score >= 70 {
    print("Grade: C")
} else {
    print("Grade: D or F")
}

print("\n=== TERNARY OPERATOR ===\n")

let studentAge = 20
let status = studentAge >= 18 ? "Adult" : "Minor"
print("Status: \(status)")

print("\n=== SWITCH STATEMENTS ===\n")

let grade = "B"
switch grade {
case "A":
    print("Excellent!")
case "B":
    print("Good job!")
case "C":
    print("You passed!")
default:
    print("Other grade")
}

let count = 42
switch count {
case 0:
    print("None")
case 1...10:
    print("A few")
case 11...50:
    print("Some")
case 51...100:
    print("Many")
default:
    print("A lot!")
}

print("\n=== FOR LOOPS ===\n")

for number in 1...5 {
    print("Count: \(number)")
}

let fruits = ["Apple", "Banana", "Orange"]
for fruit in fruits {
    print("Fruit: \(fruit)")
}

for _ in 1...3 {
    print("Hello!")
}

print("\n=== WHILE LOOPS ===\n")

var countdown = 5
while countdown > 0 {
    print(countdown)
    countdown -= 1
}
print("Liftoff!")

print("\n=== CONTROL TRANSFER ===\n")

for number in 1...5 {
    if number == 3 {
        continue
    }
    print(number)
}

print("\n=== FIZZBUZZ EXAMPLE ===\n")

for number in 1...15 {
    if number % 15 == 0 {
        print("FizzBuzz")
    } else if number % 3 == 0 {
        print("Fizz")
    } else if number % 5 == 0 {
        print("Buzz")
    } else {
        print(number)
    }
}
