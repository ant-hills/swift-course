# Lesson: Protocols and Generics

⏱️ **Time Estimate**: 8 hours
🎯 **Objectives**: Master protocol-oriented programming and generic types

## Protocols

Protocols define a blueprint of methods, properties, and requirements.

### Basic Protocol

```swift
protocol Drawable {
    func draw()
}

struct Circle: Drawable {
    func draw() {
        print("Drawing a circle")
    }
}

struct Square: Drawable {
    func draw() {
        print("Drawing a square")
    }
}

let shapes: [Drawable] = [Circle(), Square()]
for shape in shapes {
    shape.draw()
}
```

### Protocol Properties

```swift
protocol Named {
    var name: String { get }
    var fullName: String { get set }
}

struct Person: Named {
    var name: String
    var fullName: String
}
```

### Protocol Methods

```swift
protocol Togglable {
    mutating func toggle()
}

struct LightSwitch: Togglable {
    var isOn = false

    mutating func toggle() {
        isOn.toggle()
    }
}
```

### Protocol Inheritance

```swift
protocol Identifiable {
    var id: String { get }
}

protocol Timestamped: Identifiable {
    var createdAt: Date { get }
}

struct Article: Timestamped {
    var id: String
    var createdAt: Date
    var title: String
}
```

### Protocol Extensions

Provide default implementations:

```swift
protocol Greetable {
    var name: String { get }
    func greet()
}

extension Greetable {
    func greet() {
        print("Hello, \(name)!")
    }
}

struct Student: Greetable {
    var name: String
    // Gets default greet() implementation
}

let student = Student(name: "Alice")
student.greet()  // Hello, Alice!
```

### Protocol Composition

```swift
protocol Named {
    var name: String { get }
}

protocol Aged {
    var age: Int { get }
}

func celebrate(person: Named & Aged) {
    print("\(person.name) is \(person.age) years old!")
}
```

## Generics

Write flexible, reusable functions and types.

### Generic Functions

```swift
// Without generics - need multiple functions
func swapInts(_ a: inout Int, _ b: inout Int) {
    let temp = a
    a = b
    b = temp
}

// With generics - one function works for all types
func swap<T>(_ a: inout T, _ b: inout T) {
    let temp = a
    a = b
    b = temp
}

var x = 5, y = 10
swap(&x, &y)  // Works with Int

var str1 = "hello", str2 = "world"
swap(&str1, &str2)  // Works with String
```

### Generic Types

```swift
struct Stack<Element> {
    private var items: [Element] = []

    mutating func push(_ item: Element) {
        items.append(item)
    }

    mutating func pop() -> Element? {
        items.popLast()
    }

    func peek() -> Element? {
        items.last
    }
}

var intStack = Stack<Int>()
intStack.push(1)
intStack.push(2)
print(intStack.pop())  // Optional(2)

var stringStack = Stack<String>()
stringStack.push("Hello")
```

### Type Constraints

```swift
// T must conform to Equatable
func findIndex<T: Equatable>(of item: T, in array: [T]) -> Int? {
    for (index, element) in array.enumerated() {
        if element == item {
            return index
        }
    }
    return nil
}

let numbers = [1, 2, 3, 4, 5]
if let index = findIndex(of: 3, in: numbers) {
    print("Found at index \(index)")
}
```

### Associated Types

```swift
protocol Container {
    associatedtype Item
    mutating func append(_ item: Item)
    var count: Int { get }
    subscript(i: Int) -> Item { get }
}

struct IntArray: Container {
    typealias Item = Int  // Can be inferred

    private var items: [Int] = []

    mutating func append(_ item: Int) {
        items.append(item)
    }

    var count: Int {
        items.count
    }

    subscript(i: Int) -> Int {
        items[i]
    }
}
```

### Where Clauses

```swift
func allItemsMatch<C1: Container, C2: Container>(
    _ container1: C1,
    _ container2: C2
) -> Bool where C1.Item == C2.Item, C1.Item: Equatable {
    guard container1.count == container2.count else {
        return false
    }

    for i in 0..<container1.count {
        if container1[i] != container2[i] {
            return false
        }
    }

    return true
}
```

## Real-World Examples

### Repository Pattern with Protocols

```swift
protocol Repository {
    associatedtype Entity
    func save(_ entity: Entity)
    func fetchAll() -> [Entity]
    func fetch(id: String) -> Entity?
}

struct User {
    var id: String
    var name: String
}

class UserRepository: Repository {
    typealias Entity = User

    private var users: [String: User] = [:]

    func save(_ user: User) {
        users[user.id] = user
    }

    func fetchAll() -> [User] {
        Array(users.values)
    }

    func fetch(id: String) -> User? {
        users[id]
    }
}
```

### Generic Result Type

```swift
enum Result<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)
}

func fetchUser(id: String) -> Result<User, NetworkError> {
    // Simulated network call
    if id.isEmpty {
        return .failure(.invalidID)
    }
    return .success(User(id: id, name: "Alice"))
}

enum NetworkError: Error {
    case invalidID
    case notFound
}
```

## Practice Problems

### Problem 1: Comparable Protocol (Medium)
Create a `Book` struct that conforms to `Comparable` to sort by page count.

### Problem 2: Generic Pair (Easy)
Create a generic `Pair<T, U>` type that holds two values of potentially different types.

### Problem 3: Protocol-Oriented Shapes (Medium)
Design a protocol hierarchy for geometric shapes with area calculation.

### Problem 4: Generic Queue (Hard)
Implement a generic Queue data structure with enqueue, dequeue, and peek operations.

### Problem 5: Constrained Generic Function (Medium)
Write a generic function that only works with numeric types (Int, Double, Float).

## Summary

- ✅ Protocols define interfaces and contracts
- ✅ Protocol extensions provide default implementations
- ✅ Generics enable code reuse across types
- ✅ Type constraints restrict generic parameters
- ✅ Associated types make protocols generic
- ✅ Protocol-oriented programming is a Swift paradigm

**Next**: Lesson 02 - Concurrency Basics!
