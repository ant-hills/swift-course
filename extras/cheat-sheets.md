# Swift Cheat Sheets

Quick reference guides for Swift syntax and common patterns.

## Basic Syntax

### Variables and Constants
```swift
let constant = 42          // Immutable
var variable = "Hello"     // Mutable
var explicit: Int = 100    // Explicit type
```

### Data Types
```swift
Int, Double, Float         // Numbers
String, Character          // Text
Bool                       // true/false
Array<T>, [T]             // Lists
Dictionary<K, V>, [K: V]  // Key-value
Set<T>                    // Unique values
```

### Operators
```swift
+ - * / %                 // Arithmetic
== != < > <= >=           // Comparison
&& || !                   // Logical
... ..<                   // Ranges
?? ?. !                   // Optional
```

## Control Flow

```swift
// If
if condition {
} else if otherCondition {
} else {
}

// Ternary
let result = condition ? valueIfTrue : valueIfFalse

// Switch
switch value {
case pattern1:
    break
case pattern2 where condition:
    break
default:
    break
}

// For loop
for item in collection {}
for i in 0..<10 {}
for _ in 1...5 {}

// While
while condition {}
repeat {} while condition
```

## Functions

```swift
// Basic
func name() {}
func name(param: Type) {}
func name() -> ReturnType {}

// Parameters
func name(external internal: Type) {}
func name(_ param: Type) {}        // No label
func name(param: Type = default) {}

// Variadic
func sum(_ numbers: Int...) -> Int {}

// Inout
func swap(_ a: inout Int, _ b: inout Int) {}
```

## Closures

```swift
// Full syntax
let closure = { (param: Type) -> ReturnType in
    return result
}

// Shorthand
numbers.map { $0 * 2 }
numbers.filter { $0 > 10 }
numbers.reduce(0, +)

// Trailing closure
array.sorted { $0 < $1 }
```

## Optionals

```swift
var optional: Int?         // nil by default
optional = 42

// Unwrapping
if let value = optional {}  // Optional binding
guard let value = optional else { return }
let value = optional!       // Force (dangerous!)
let value = optional ?? 0   // Nil coalescing
optional?.method()          // Optional chaining
```

## Collections

```swift
// Array
var array = [1, 2, 3]
array.append(4)
array[0]
array.count, array.isEmpty

// Dictionary
var dict = ["key": "value"]
dict["key"] = "newValue"
dict["key", default: "default"]

// Set
var set: Set = [1, 2, 3]
set.insert(4)
set.contains(3)
```

## Classes and Structs

```swift
// Struct (value type)
struct Point {
    var x: Double
    var y: Double

    func distance() -> Double {}
    mutating func move() {}
}

// Class (reference type)
class Person {
    var name: String
    var age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }

    func greet() {}
}
```

## Protocols

```swift
protocol Drawable {
    var size: Double { get }
    func draw()
}

struct Circle: Drawable {
    var size: Double
    func draw() {}
}

// Protocol extension
extension Drawable {
    func draw() {
        // Default implementation
    }
}
```

## Generics

```swift
func swap<T>(_ a: inout T, _ b: inout T) {}

struct Stack<Element> {
    var items: [Element] = []
    mutating func push(_ item: Element) {}
    mutating func pop() -> Element? {}
}

// Constraints
func findIndex<T: Equatable>(of item: T, in array: [T]) -> Int? {}
```

## Error Handling

```swift
enum MyError: Error {
    case someError
}

func throwingFunc() throws -> String {}

do {
    let result = try throwingFunc()
} catch MyError.someError {
    // Handle
} catch {
    // Handle any error
}

try? throwingFunc()  // Returns optional
try! throwingFunc()  // Force (crashes on error)
```

## Concurrency

```swift
// Async function
func fetchData() async -> String {}

// Calling async
Task {
    let data = await fetchData()
}

// Async let
async let result1 = fetch1()
async let result2 = fetch2()
let combined = await (result1, result2)

// Actor
actor DataStore {
    var data: [String] = []
    func add(_ item: String) {}
}
```

## Common Patterns

### Singleton
```swift
class Manager {
    static let shared = Manager()
    private init() {}
}
```

### Computed Property
```swift
var fullName: String {
    "\(firstName) \(lastName)"
}
```

### Property Observer
```swift
var value: Int = 0 {
    willSet { print("Will set to \(newValue)") }
    didSet { print("Did set from \(oldValue)") }
}
```

### Lazy Property
```swift
lazy var expensive = computeExpensiveValue()
```

### Type Alias
```swift
typealias Coordinate = (x: Double, y: Double)
```

## SwiftUI Basics

```swift
struct ContentView: View {
    @State private var text = ""
    @Binding var sharedValue: Int
    @ObservedObject var viewModel: ViewModel

    var body: some View {
        VStack {
            Text("Hello")
            Button("Tap") { }
            TextField("", text: $text)
        }
    }
}
```

## Useful Extensions

```swift
extension Int {
    var isEven: Bool { self % 2 == 0 }
}

extension Array where Element == Int {
    func sum() -> Int { reduce(0, +) }
}

extension String {
    var trimmed: String {
        trimmingCharacters(in: .whitespaces)
    }
}
```

## Command Line

```swift
// Print
print("Output")
print("Value: \(variable)")

// Read input
if let input = readLine() {}

// Command line args
CommandLine.arguments
```

## Common Mistakes to Avoid

❌ Force unwrapping without checking
❌ Comparing optionals directly
❌ Forgetting `mutating` keyword
❌ Not handling errors
❌ Memory leaks with strong references
❌ Blocking main thread
❌ Not using `guard` for early returns
❌ Hardcoding strings (breaks localization)

## Quick Tips

✅ Prefer `let` over `var`
✅ Use guard for early exits
✅ Use meaningful names
✅ Keep functions small
✅ Comment the why, not the what
✅ Use extensions to organize code
✅ Embrace protocol-oriented design
✅ Profile before optimizing
