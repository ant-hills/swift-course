# Lesson 04: Optionals and Error Handling

⏱️ **Time Estimate**: 4 hours
🎯 **Objectives**: Handle nil values safely and manage errors gracefully

## Understanding Optionals

Optionals represent a value that might be absent (nil).

### Why Optionals?

```swift
// Some operations might not return a value
let possibleNumber = "123"
let convertedNumber = Int(possibleNumber)  // Int? (optional Int)

let invalidNumber = "abc"
let failedConversion = Int(invalidNumber)  // nil
```

### Optional Syntax

```swift
var age: Int? = 25    // Optional Int, currently has value
age = nil             // Now has no value

var name: String?     // Defaults to nil if not initialized
```

## Unwrapping Optionals

### 1. Forced Unwrapping (Use with Caution!)

```swift
let possibleNumber = "123"
let number = Int(possibleNumber)!  // Force unwrap with !

// ⚠️ Dangerous if nil!
// let invalid = Int("abc")!  // Runtime crash!
```

### 2. Optional Binding (Recommended)

```swift
let possibleAge = "25"

if let age = Int(possibleAge) {
    print("Age is \(age)")  // Safely use age
} else {
    print("Invalid age")
}

// Guard statement for early exit
func processAge(_ ageString: String) {
    guard let age = Int(ageString) else {
        print("Invalid age")
        return
    }

    print("Age is \(age)")  // age available in rest of function
}
```

### 3. Nil-Coalescing Operator

Provide a default value:

```swift
let optionalName: String? = nil
let name = optionalName ?? "Guest"
print("Hello, \(name)!")  // Hello, Guest!

let optionalAge: Int? = 25
let age = optionalAge ?? 0
print(age)  // 25
```

### 4. Optional Chaining

```swift
class Person {
    var residence: Residence?
}

class Residence {
    var numberOfRooms = 1
}

let person = Person()

// Optional chaining - returns nil if any link is nil
if let roomCount = person.residence?.numberOfRooms {
    print("Room count: \(roomCount)")
} else {
    print("Unable to retrieve room count")
}

person.residence = Residence()
if let roomCount = person.residence?.numberOfRooms {
    print("Room count: \(roomCount)")  // Room count: 1
}
```

## Error Handling

Swift provides structured error handling with try-catch.

### Defining Errors

```swift
enum NetworkError: Error {
    case noConnection
    case timeout
    case invalidURL
}

enum FileError: Error {
    case fileNotFound
    case permissionDenied
    case diskFull
}
```

### Throwing Errors

```swift
func divide(_ a: Int, by b: Int) throws -> Int {
    guard b != 0 else {
        throw DivisionError.divisionByZero
    }
    return a / b
}

enum DivisionError: Error {
    case divisionByZero
}
```

### Handling Errors

```swift
// Do-Catch
do {
    let result = try divide(10, by: 2)
    print("Result: \(result)")
} catch DivisionError.divisionByZero {
    print("Cannot divide by zero!")
} catch {
    print("An error occurred: \(error)")
}

// Try? - Converts result to optional, returns nil on error
let result1 = try? divide(10, by: 2)  // Optional(5)
let result2 = try? divide(10, by: 0)  // nil

// Try! - Force try (crashes if error thrown)
let result3 = try! divide(10, by: 2)  // Use only when certain it won't fail
```

### Multiple Catch Blocks

```swift
func fetchData(from url: String) throws -> String {
    guard !url.isEmpty else {
        throw NetworkError.invalidURL
    }
    // Simulated network call
    return "Data"
}

do {
    let data = try fetchData(from: "")
    print(data)
} catch NetworkError.invalidURL {
    print("The URL is invalid")
} catch NetworkError.noConnection {
    print("No internet connection")
} catch {
    print("Unknown error: \(error)")
}
```

## Practical Examples

### Safe Dictionary Access

```swift
let scores = ["Alice": 95, "Bob": 87]

// Unsafe - force unwrap could crash
// let aliceScore = scores["Alice"]!

// Safe with optional binding
if let aliceScore = scores["Alice"] {
    print("Alice scored \(aliceScore)")
}

// Safe with nil-coalescing
let charlieScore = scores["Charlie"] ?? 0
print("Charlie scored \(charlieScore)")
```

### Input Validation

```swift
func processUserInput(_ input: String?) -> String {
    guard let input = input, !input.isEmpty else {
        return "No input provided"
    }

    guard let number = Int(input) else {
        return "Invalid number"
    }

    return "You entered: \(number)"
}

print(processUserInput(nil))        // No input provided
print(processUserInput(""))         // No input provided
print(processUserInput("abc"))      // Invalid number
print(processUserInput("42"))       // You entered: 42
```

## Common Patterns

### Pyramid of Doom (Bad)

```swift
// ❌ Nested if-lets are hard to read
if let data = fetchData() {
    if let parsed = parseData(data) {
        if let validated = validateData(parsed) {
            processData(validated)
        }
    }
}
```

### Guard Statements (Good)

```swift
// ✅ Early returns make code cleaner
func processUserData() {
    guard let data = fetchData() else { return }
    guard let parsed = parseData(data) else { return }
    guard let validated = validateData(parsed) else { return }
    processData(validated)
}
```

## Practice Problems

### Problem 1: Safe Division (Easy)
Write a function that safely divides two numbers, returning an optional.

### Problem 2: Name Validator (Medium)
Write a function that validates a name (not nil, not empty, at least 2 characters).

### Problem 3: Array Safe Access (Easy)
Access array elements safely using optionals.

### Problem 4: User Registration (Hard)
Create a function that validates username, email, and password, throwing appropriate errors.

### Problem 5: Optional Chaining (Medium)
Model a company with departments and employees using optional chaining.

## Summary

- ✅ Optionals represent values that might be absent
- ✅ Use if-let and guard-let for safe unwrapping
- ✅ Nil-coalescing operator provides defaults
- ✅ Optional chaining safely accesses nested properties
- ✅ Errors provide structured failure handling
- ✅ Try, try?, and try! offer flexibility in error handling

**Next**: Lesson 05: Collections!
