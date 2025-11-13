# Lesson 02: Control Flow

⏱️ **Time Estimate**: 3 hours
🎯 **Objectives**: Master conditional statements, loops, and control transfer

## Introduction

Control flow allows your programs to make decisions and repeat actions. In this lesson, you'll learn how to direct the flow of your program's execution.

## If Statements

The `if` statement executes code only when a condition is true.

### Basic If

```swift
let temperature = 75

if temperature > 70 {
    print("It's warm outside!")
}
// Output: It's warm outside!
```

### If-Else

```swift
let age = 16

if age >= 18 {
    print("You can vote!")
} else {
    print("You're not old enough to vote yet.")
}
// Output: You're not old enough to vote yet.
```

### If-Else If-Else

```swift
let score = 85

if score >= 90 {
    print("Grade: A")
} else if score >= 80 {
    print("Grade: B")
} else if score >= 70 {
    print("Grade: C")
} else if score >= 60 {
    print("Grade: D")
} else {
    print("Grade: F")
}
// Output: Grade: B
```

### Multiple Conditions

```swift
let age = 25
let hasLicense = true

// Using && (AND) - both conditions must be true
if age >= 18 && hasLicense {
    print("You can drive!")
}

let isWeekend = true
let isHoliday = false

// Using || (OR) - at least one condition must be true
if isWeekend || isHoliday {
    print("Time to relax!")
}
```

## Ternary Operator

A shorthand for simple if-else statements:

```swift
let age = 20
let message = age >= 18 ? "Adult" : "Minor"
print(message)  // Output: Adult

// This is equivalent to:
let message2: String
if age >= 18 {
    message2 = "Adult"
} else {
    message2 = "Minor"
}
```

**When to use**: Simple assignments based on a condition. Avoid for complex logic.

## Switch Statements

Switch statements compare a value against multiple possible matching patterns.

### Basic Switch

```swift
let grade = "B"

switch grade {
case "A":
    print("Excellent!")
case "B":
    print("Good job!")
case "C":
    print("You passed!")
case "D":
    print("Needs improvement.")
case "F":
    print("Failed.")
default:
    print("Invalid grade")
}
// Output: Good job!
```

**Important**: Every switch must be exhaustive. Use `default` to catch any unhandled cases.

### No Implicit Fallthrough

Unlike some other languages, Swift doesn't fall through to the next case:

```swift
let number = 1

switch number {
case 1:
    print("One")
    // Automatically breaks here - no fallthrough!
case 2:
    print("Two")
default:
    print("Other")
}
// Output: One (only!)
```

### Multiple Values in a Case

```swift
let character = "a"

switch character {
case "a", "e", "i", "o", "u":
    print("\(character) is a vowel")
default:
    print("\(character) is a consonant")
}
// Output: a is a vowel
```

### Range Matching

```swift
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
// Output: Some
```

### Where Clauses

Add additional conditions to cases:

```swift
let point = (x: 1, y: 1)

switch point {
case (0, 0):
    print("Origin")
case (let x, 0):
    print("On the x-axis at \(x)")
case (0, let y):
    print("On the y-axis at \(y)")
case (let x, let y) where x == y:
    print("On the diagonal at (\(x), \(y))")
case (let x, let y):
    print("At (\(x), \(y))")
}
// Output: On the diagonal at (1, 1)
```

## For Loops

### For-In Loop

Iterate over sequences like ranges, arrays, and strings:

```swift
// Loop over a range
for number in 1...5 {
    print(number)
}
// Output: 1, 2, 3, 4, 5

// Loop over an array
let fruits = ["Apple", "Banana", "Orange"]
for fruit in fruits {
    print(fruit)
}

// Loop with index
for index in 0..<fruits.count {
    print("\(index): \(fruits[index])")
}
```

### Range Operators

```swift
// Closed range: includes both endpoints
for i in 1...5 {
    print(i)  // 1, 2, 3, 4, 5
}

// Half-open range: excludes upper bound
for i in 1..<5 {
    print(i)  // 1, 2, 3, 4
}

// One-sided range
let numbers = [1, 2, 3, 4, 5]
for num in numbers[2...] {
    print(num)  // 3, 4, 5
}
```

### Ignoring Values

Use `_` when you don't need the value:

```swift
// Print "Hello" 3 times
for _ in 1...3 {
    print("Hello")
}
```

### Stride

Loop with custom intervals:

```swift
// Count by 2s
for i in stride(from: 0, to: 10, by: 2) {
    print(i)  // 0, 2, 4, 6, 8
}

// Countdown
for i in stride(from: 10, through: 0, by: -2) {
    print(i)  // 10, 8, 6, 4, 2, 0
}
```

## While Loops

### While

Repeats while a condition is true:

```swift
var count = 1

while count <= 5 {
    print(count)
    count += 1
}
// Output: 1, 2, 3, 4, 5
```

### Repeat-While

Executes at least once, then repeats while condition is true:

```swift
var number = 1

repeat {
    print(number)
    number += 1
} while number <= 5
// Output: 1, 2, 3, 4, 5

// Key difference: executes at least once even if condition is false
var alreadyFive = 5
repeat {
    print("This runs once!")
} while alreadyFive < 5
// Output: This runs once!
```

## Control Transfer Statements

### Continue

Skip the current iteration and continue with the next:

```swift
for number in 1...5 {
    if number == 3 {
        continue  // Skip 3
    }
    print(number)
}
// Output: 1, 2, 4, 5
```

### Break

Exit the loop entirely:

```swift
for number in 1...10 {
    if number == 6 {
        break  // Stop at 5
    }
    print(number)
}
// Output: 1, 2, 3, 4, 5
```

### Labeled Statements

Control outer loops from inner loops:

```swift
outerLoop: for i in 1...3 {
    for j in 1...3 {
        if i == 2 && j == 2 {
            break outerLoop  // Breaks out of outer loop
        }
        print("(\(i), \(j))")
    }
}
// Output: (1, 1), (1, 2), (1, 3), (2, 1)
```

## Common Patterns

### Finding Maximum

```swift
let numbers = [3, 7, 2, 9, 1]
var maximum = numbers[0]

for number in numbers {
    if number > maximum {
        maximum = number
    }
}

print("Maximum: \(maximum)")  // 9
```

### Counting

```swift
let text = "Hello, World!"
var vowelCount = 0

for character in text.lowercased() {
    switch character {
    case "a", "e", "i", "o", "u":
        vowelCount += 1
    default:
        break
    }
}

print("Vowels: \(vowelCount)")  // 3
```

### Input Validation

```swift
let password = "secret123"
var isValid = false

if password.count >= 8 {
    isValid = true
}

print(isValid ? "Valid password" : "Password too short")
```

## Common Pitfalls

### 1. Infinite Loops

```swift
// ❌ This runs forever!
// var count = 1
// while count > 0 {
//     print(count)
//     count += 1  // count always > 0!
// }

// ✅ Always ensure the condition eventually becomes false
var count = 1
while count <= 5 {
    print(count)
    count += 1  // Eventually count > 5
}
```

### 2. Off-by-One Errors

```swift
// ❌ Misses last element
let items = ["A", "B", "C"]
for i in 0..<items.count - 1 {  // Only goes to index 1!
    print(items[i])
}

// ✅ Correct
for i in 0..<items.count {
    print(items[i])
}

// ✅ Even better - use for-in
for item in items {
    print(item)
}
```

### 3. Missing Default in Switch

```swift
let number = 5

// ❌ Error: Switch must be exhaustive
// switch number {
// case 1:
//     print("One")
// case 2:
//     print("Two")
// }  // What about other numbers?

// ✅ Always handle all cases
switch number {
case 1:
    print("One")
case 2:
    print("Two")
default:
    print("Other")
}
```

## Practice Problems

### Problem 1: FizzBuzz (Medium)
Write a program that prints numbers from 1 to 30, but:
- For multiples of 3, print "Fizz"
- For multiples of 5, print "Buzz"
- For multiples of both 3 and 5, print "FizzBuzz"
- Otherwise, print the number

**Hint**: Use the modulo operator `%` to check divisibility.

### Problem 2: Sum of Even Numbers (Easy)
Calculate the sum of all even numbers from 1 to 100.

**Hint**: Use a for loop and check if `number % 2 == 0`.

### Problem 3: Password Validator (Medium)
Check if a password meets these requirements:
- At least 8 characters long
- Contains at least one number
- Contains at least one uppercase letter

**Hint**: Loop through characters and use Character properties.

### Problem 4: Number Guessing Feedback (Easy)
Given a secret number (e.g., 42) and a guess, provide feedback:
- "Correct!" if guess equals secret
- "Too high!" if guess > secret
- "Too low!" if guess < secret

### Problem 5: Grade Statistics (Hard)
Given an array of test scores, calculate:
- Average score
- Highest score
- Lowest score
- Number of passing grades (>= 60)

## Summary

In this lesson, you learned:
- ✅ If statements and conditional logic
- ✅ Switch statements for pattern matching
- ✅ For loops for iteration
- ✅ While and repeat-while loops
- ✅ Control transfer with break and continue
- ✅ Common programming patterns

## Next Steps

Complete the exercises in `exercises.md`, then move to **Lesson 03: Functions and Closures**!
