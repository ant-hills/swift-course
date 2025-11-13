# Lesson 01: Swift Basics

⏱️ **Time Estimate**: 3 hours
🎯 **Objectives**: Understand variables, constants, basic types, and operators

## Introduction

Welcome to your first Swift lesson! In this lesson, you'll learn the foundation of Swift programming: how to store and work with data.

## Variables and Constants

Swift uses two keywords to declare data storage:
- `var` for variables (can change)
- `let` for constants (cannot change)

### Why Use Constants?

Swift encourages using `let` whenever possible because:
1. **Safety**: Prevents accidental changes
2. **Performance**: Compiler can optimize better
3. **Clarity**: Shows your intent to other developers

### Code Example

```swift
// Constant - value cannot be changed after assignment
let maximumAttempts = 3

// Variable - value can be changed
var currentAttempt = 0

currentAttempt = 1  // ✅ This works
// maximumAttempts = 5  // ❌ Error: Cannot assign to value: 'maximumAttempts' is a 'let' constant
```

**Rule of thumb**: Use `let` by default, change to `var` only when you need to modify the value.

## Data Types

Swift is a type-safe language. Every value has a specific type.

### Basic Types

| Type | Description | Example |
|------|-------------|---------|
| `Int` | Whole numbers | `42`, `-10`, `0` |
| `Double` | Decimal numbers (64-bit) | `3.14159`, `0.1` |
| `Float` | Decimal numbers (32-bit) | `3.14` |
| `String` | Text | `"Hello, World!"` |
| `Bool` | True or false | `true`, `false` |
| `Character` | Single character | `"A"`, `"$"` |

### Type Inference

Swift can automatically figure out types:

```swift
let age = 25              // Swift infers: Int
let price = 9.99          // Swift infers: Double
let name = "Sarah"        // Swift infers: String
let isActive = true       // Swift infers: Bool
```

### Explicit Type Annotation

You can also specify types explicitly:

```swift
let age: Int = 25
let price: Double = 9.99
let name: String = "Sarah"
let isActive: Bool = true
```

**When to use explicit types:**
- When the type isn't obvious from the value
- When you want a specific type (e.g., `Float` instead of `Double`)
- For documentation and clarity

### Type Safety

Swift prevents mixing incompatible types:

```swift
let integer: Int = 42
let decimal: Double = 3.14

// let result = integer + decimal  // ❌ Error: Cannot convert value of type 'Double' to expected argument type 'Int'

// You must convert explicitly:
let result = Double(integer) + decimal  // ✅ Works: 45.14
let result2 = integer + Int(decimal)     // ✅ Works: 45
```

## Operators

### Arithmetic Operators

```swift
let sum = 10 + 5        // 15 - Addition
let difference = 10 - 5 // 5  - Subtraction
let product = 10 * 5    // 50 - Multiplication
let quotient = 10 / 5   // 2  - Division
let remainder = 10 % 3  // 1  - Remainder (modulo)
```

**Watch out for integer division:**

```swift
let result1 = 7 / 2      // 3 (not 3.5!) - Integer division
let result2 = 7.0 / 2.0  // 3.5 - Double division
```

### Compound Assignment Operators

```swift
var score = 100
score += 10    // score is now 110 (same as: score = score + 10)
score -= 5     // score is now 105
score *= 2     // score is now 210
score /= 3     // score is now 70
```

### Comparison Operators

```swift
let a = 5
let b = 10

a == b    // false - Equal to
a != b    // true  - Not equal to
a < b     // true  - Less than
a > b     // false - Greater than
a <= b    // true  - Less than or equal to
a >= b    // false - Greater than or equal to
```

### Logical Operators

```swift
let hasAccount = true
let isVerified = false

!hasAccount          // false - NOT (negation)
hasAccount && isVerified  // false - AND (both must be true)
hasAccount || isVerified  // true  - OR (at least one must be true)
```

## Strings

Strings are fundamental in Swift. Here's how to work with them:

### Creating Strings

```swift
let greeting = "Hello"
let name = "World"

// Multi-line strings use triple quotes
let poem = """
    Roses are red,
    Violets are blue,
    Swift is awesome,
    And so are you!
    """
```

### String Interpolation

Embed values into strings using `\()`:

```swift
let age = 25
let message = "I am \(age) years old"  // "I am 25 years old"

let price = 19.99
let item = "book"
let receipt = "Total: $\(price) for one \(item)"  // "Total: $19.99 for one book"

// You can even use expressions
let total = "2 + 2 = \(2 + 2)"  // "2 + 2 = 4"
```

### String Operations

```swift
let hello = "Hello"
let world = "World"

// Concatenation
let greeting = hello + " " + world  // "Hello World"

// Length
let length = greeting.count  // 11

// Empty check
let empty = ""
empty.isEmpty  // true

// Uppercase/lowercase
greeting.uppercased()  // "HELLO WORLD"
greeting.lowercased()  // "hello world"
```

## Comments

Comments are ignored by the compiler and help explain code:

```swift
// This is a single-line comment

/*
   This is a multi-line comment
   It can span multiple lines
*/

/**
 This is a documentation comment
 - Used for generating documentation
 - Can include special formatting
 */
```

## Type Aliases

Create custom names for existing types:

```swift
typealias AudioSample = UInt16

let maxAmplitude: AudioSample = 65535
// AudioSample is just another name for UInt16
```

## Common Pitfalls

### 1. Forgetting Type Conversion

```swift
let integer = 42
let decimal = 3.14

// ❌ This won't work:
// let result = integer + decimal

// ✅ Do this instead:
let result = Double(integer) + decimal
```

### 2. Integer Division Surprise

```swift
let half = 5 / 2  // 2, not 2.5!

// If you want 2.5, use Double:
let actualHalf = 5.0 / 2.0  // 2.5
```

### 3. String Indices Are Not Integers

```swift
let text = "Hello"
// ❌ You cannot do: text[0]
// Strings in Swift use String.Index, not integers
// (We'll cover this later in the collections lesson)
```

## Debugging Tips

### 1. Use `print()` to see values

```swift
let result = 10 + 5
print("Result is: \(result)")  // Output: Result is: 15
```

### 2. Use `dump()` for detailed output

```swift
let name = "Alice"
dump(name)  // Shows detailed information about the value
```

### 3. Use `type(of:)` to check types

```swift
let mystery = 42
print(type(of: mystery))  // Output: Int
```

## Practice Problems

### Problem 1: Variables and Constants (Easy)
Create a constant for your birth year and a variable for the current year. Calculate and print your age.

**Hint**: Use subtraction and string interpolation.

**Expected Output**: "I am X years old"

### Problem 2: Temperature Converter (Easy)
Create a constant for a temperature in Celsius (e.g., 25.0). Convert it to Fahrenheit using the formula: F = C × 9/5 + 32

**Hint**: Remember to use Double for decimal calculations.

**Expected Output**: "25.0°C is 77.0°F"

### Problem 3: Circle Calculator (Medium)
Create a constant for a circle's radius. Calculate and print:
- Circumference (2 × π × radius)
- Area (π × radius × radius)

Use `Double.pi` for π.

**Hint**: You can access pi using `Double.pi`

**Expected Output**:
```
Radius: 5.0
Circumference: 31.41592653589793
Area: 78.53981633974483
```

### Problem 4: Shopping Receipt (Medium)
You're buying 3 items:
- Item 1: $12.99
- Item 2: $8.50
- Item 3: $15.25

Calculate the subtotal, tax (8.5%), and total. Print a formatted receipt.

**Expected Output**:
```
Subtotal: $36.74
Tax (8.5%): $3.12
Total: $39.86
```

### Problem 5: Type Conversion Challenge (Hard)
You have these values:
```swift
let a = "42"        // String
let b = 10          // Int
let c = 3.14        // Double
```

Convert and calculate: (a as Int) + b - (c as Int)

**Hint**: Use `Int()` to convert String to Int, and Int() to convert Double to Int

**Expected Output**: "Result: 49"

## Summary

In this lesson, you learned:
- ✅ The difference between `var` and `let`
- ✅ Swift's basic data types: Int, Double, String, Bool
- ✅ Type safety and type inference
- ✅ Arithmetic, comparison, and logical operators
- ✅ String creation and interpolation
- ✅ Common pitfalls and debugging techniques

## Next Steps

Move on to `exercises.md` to practice what you've learned, then check your solutions against the `solutions/` folder.

After mastering the basics, continue to **Lesson 02: Control Flow** to learn how to make decisions in your code!
