# Lesson 03: Functions and Closures

⏱️ **Time Estimate**: 4 hours
🎯 **Objectives**: Master functions, parameters, return values, and closures

## Functions

Functions are reusable blocks of code that perform specific tasks.

### Basic Function

```swift
func greet() {
    print("Hello, World!")
}

greet()  // Call the function
// Output: Hello, World!
```

### Functions with Parameters

```swift
func greet(name: String) {
    print("Hello, \(name)!")
}

greet(name: "Alice")  // Output: Hello, Alice!
```

### Multiple Parameters

```swift
func greet(name: String, age: Int) {
    print("Hello, \(name)! You are \(age) years old.")
}

greet(name: "Bob", age: 25)
```

### Return Values

```swift
func add(a: Int, b: Int) -> Int {
    return a + b
}

let sum = add(a: 5, b: 3)
print(sum)  // Output: 8

// Single-expression functions can omit 'return'
func multiply(a: Int, b: Int) -> Int {
    a * b  // Implicit return
}
```

### Multiple Return Values (Tuples)

```swift
func minMax(array: [Int]) -> (min: Int, max: Int) {
    var currentMin = array[0]
    var currentMax = array[0]

    for value in array[1...] {
        if value < currentMin {
            currentMin = value
        } else if value > currentMax {
            currentMax = value
        }
    }

    return (currentMin, currentMax)
}

let bounds = minMax(array: [3, 7, 2, 9, 1])
print("Min: \(bounds.min), Max: \(bounds.max)")
```

### Argument Labels

```swift
// External label: 'from', Internal parameter: 'name'
func greet(from name: String) {
    print("Greetings from \(name)!")
}

greet(from: "Charlie")

// Omit external label with underscore
func add(_ a: Int, _ b: Int) -> Int {
    a + b
}

add(5, 3)  // No labels needed!
```

### Default Parameter Values

```swift
func greet(name: String, greeting: String = "Hello") {
    print("\(greeting), \(name)!")
}

greet(name: "Alice")  // Uses default "Hello"
greet(name: "Bob", greeting: "Hi")  // Custom greeting
```

### Variadic Parameters

```swift
func average(_ numbers: Double...) -> Double {
    var total = 0.0
    for number in numbers {
        total += number
    }
    return total / Double(numbers.count)
}

print(average(1, 2, 3, 4, 5))  // 3.0
```

### Inout Parameters

Modify parameters that persist outside the function:

```swift
func swapValues(_ a: inout Int, _ b: inout Int) {
    let temp = a
    a = b
    b = temp
}

var x = 5
var y = 10
swapValues(&x, &y)  // Use & to pass by reference
print("x: \(x), y: \(y)")  // x: 10, y: 5
```

## Function Types

Functions are first-class types in Swift:

```swift
func add(_ a: Int, _ b: Int) -> Int {
    a + b
}

// Store function in a variable
let mathFunction: (Int, Int) -> Int = add
print(mathFunction(3, 5))  // 8

// Pass function as parameter
func printResult(_ math: (Int, Int) -> Int, _ a: Int, _ b: Int) {
    print("Result: \(math(a, b))")
}

printResult(add, 10, 20)  // Result: 30
```

## Closures

Closures are self-contained blocks of functionality - like anonymous functions.

### Basic Closure

```swift
let greet = {
    print("Hello from closure!")
}

greet()  // Call the closure
```

### Closure with Parameters and Return

```swift
let add = { (a: Int, b: Int) -> Int in
    return a + b
}

print(add(5, 3))  // 8
```

### Closure Shorthand

```swift
let numbers = [1, 2, 3, 4, 5]

// Full syntax
let doubled1 = numbers.map({ (number: Int) -> Int in
    return number * 2
})

// Type inference
let doubled2 = numbers.map({ number in
    return number * 2
})

// Implicit return
let doubled3 = numbers.map({ number in number * 2 })

// Shorthand argument names
let doubled4 = numbers.map({ $0 * 2 })

// Trailing closure (when closure is last parameter)
let doubled5 = numbers.map { $0 * 2 }

print(doubled5)  // [2, 4, 6, 8, 10]
```

### Common Closure Methods

```swift
let numbers = [1, 2, 3, 4, 5, 6]

// map: Transform each element
let squared = numbers.map { $0 * $0 }
// [1, 4, 9, 16, 25, 36]

// filter: Keep elements matching condition
let evens = numbers.filter { $0 % 2 == 0 }
// [2, 4, 6]

// reduce: Combine all elements into single value
let sum = numbers.reduce(0) { $0 + $1 }
// 21

// sorted: Sort elements
let sorted = numbers.sorted { $0 > $1 }  // Descending
// [6, 5, 4, 3, 2, 1]
```

### Capturing Values

```swift
func makeIncrementer(increment: Int) -> () -> Int {
    var total = 0

    let incrementer: () -> Int = {
        total += increment
        return total
    }

    return incrementer
}

let incrementByTwo = makeIncrementer(increment: 2)
print(incrementByTwo())  // 2
print(incrementByTwo())  // 4
print(incrementByTwo())  // 6
```

## Practice Problems

### Problem 1: Area Calculator (Easy)
Write a function that calculates the area of a rectangle given width and height.

### Problem 2: Temperature Converter (Easy)
Create functions to convert Celsius to Fahrenheit and vice versa.

### Problem 3: Is Even (Easy)
Write a function that returns true if a number is even, false otherwise.

### Problem 4: Filter Evens (Medium)
Use `filter` to get only even numbers from an array.

### Problem 5: Sum with Reduce (Medium)
Use `reduce` to calculate the sum of an array of numbers.

### Problem 6: Custom Sort (Medium)
Sort an array of strings by their length using `sorted`.

### Problem 7: Fibonacci (Hard)
Write a function that returns the nth Fibonacci number.

### Problem 8: Map Transform (Medium)
Given an array of prices, use `map` to add 10% tax to each.

## Summary

- ✅ Functions organize reusable code
- ✅ Parameters can have default values and labels
- ✅ Functions can return multiple values using tuples
- ✅ Closures are inline anonymous functions
- ✅ map, filter, reduce are powerful functional tools
- ✅ Closures can capture and modify external values

**Next**: Complete exercises, then move to **Lesson 04: Optionals and Error Handling**!
