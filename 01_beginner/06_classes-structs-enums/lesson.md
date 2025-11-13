# Lesson 06: Classes, Structs, and Enums

⏱️ **Time Estimate**: 5 hours
🎯 **Objectives**: Create custom types and understand value vs reference semantics

## Structures

Structures are value types that group related data.

### Defining a Struct

```swift
struct Person {
    var name: String
    var age: Int
}

// Create an instance
var person = Person(name: "Alice", age: 25)
print(person.name)  // Alice

// Modify properties
person.age = 26
```

### Struct Methods

```swift
struct Rectangle {
    var width: Double
    var height: Double

    // Computed property
    var area: Double {
        width * height
    }

    // Method
    func perimeter() -> Double {
        2 * (width + height)
    }

    // Mutating method (modifies struct)
    mutating func scale(by factor: Double) {
        width *= factor
        height *= factor
    }
}

var rect = Rectangle(width: 10, height: 5)
print(rect.area)           // 50.0
print(rect.perimeter())    // 30.0
rect.scale(by: 2)
print(rect.width)          // 20.0
```

### Value Semantics

```swift
var original = Person(name: "Bob", age: 30)
var copy = original
copy.name = "Bobby"

print(original.name)  // Bob (unchanged)
print(copy.name)      // Bobby
```

## Classes

Classes are reference types with inheritance support.

### Defining a Class

```swift
class Person {
    var name: String
    var age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }

    func greet() {
        print("Hello, I'm \(name)")
    }
}

let person = Person(name: "Charlie", age: 35)
person.greet()  // Hello, I'm Charlie
```

### Reference Semantics

```swift
let original = Person(name: "David", age: 40)
let reference = original
reference.name = "Dave"

print(original.name)  // Dave (changed!)
print(reference.name) // Dave
```

### Inheritance

```swift
class Animal {
    var name: String

    init(name: String) {
        self.name = name
    }

    func makeSound() {
        print("Some sound")
    }
}

class Dog: Animal {
    var breed: String

    init(name: String, breed: String) {
        self.breed = breed
        super.init(name: name)
    }

    override func makeSound() {
        print("Woof!")
    }
}

let dog = Dog(name: "Buddy", breed: "Golden Retriever")
dog.makeSound()  // Woof!
```

## Classes vs Structs

| Feature | Struct | Class |
|---------|--------|-------|
| Type | Value | Reference |
| Inheritance | No | Yes |
| Mutability | `mutating` needed | Direct modification |
| Default init | Automatic | Manual required |
| Use when | Simple data, immutability | Shared state, inheritance |

## Enumerations

Enums define a group of related values.

### Basic Enum

```swift
enum Direction {
    case north
    case south
    case east
    case west
}

var heading = Direction.north
heading = .south  // Shorthand when type is known

// Switch with enums
switch heading {
case .north:
    print("Going north")
case .south:
    print("Going south")
case .east:
    print("Going east")
case .west:
    print("Going west")
}
```

### Associated Values

Store additional data with enum cases:

```swift
enum Barcode {
    case upc(Int, Int, Int, Int)
    case qrCode(String)
}

let productBarcode = Barcode.upc(8, 85909, 51226, 3)
let websiteQR = Barcode.qrCode("https://example.com")

switch productBarcode {
case .upc(let system, let manufacturer, let product, let check):
    print("UPC: \(system)-\(manufacturer)-\(product)-\(check)")
case .qrCode(let code):
    print("QR Code: \(code)")
}
```

### Raw Values

```swift
enum Planet: Int {
    case mercury = 1
    case venus
    case earth
    case mars
}

let earth = Planet.earth
print(earth.rawValue)  // 3

// Create from raw value
if let planet = Planet(rawValue: 2) {
    print(planet)  // venus
}
```

## Properties

### Stored Properties

```swift
struct Point {
    var x: Double
    var y: Double
}
```

### Computed Properties

```swift
struct Circle {
    var radius: Double

    var diameter: Double {
        get { radius * 2 }
        set { radius = newValue / 2 }
    }

    var area: Double {
        Double.pi * radius * radius
    }
}
```

### Property Observers

```swift
class BankAccount {
    var balance: Double = 0.0 {
        willSet {
            print("About to set balance to \(newValue)")
        }
        didSet {
            print("Balance changed from \(oldValue) to \(balance)")
        }
    }
}
```

## Initializers

### Struct Init

```swift
struct Temperature {
    var celsius: Double

    init(celsius: Double) {
        self.celsius = celsius
    }

    init(fahrenheit: Double) {
        self.celsius = (fahrenheit - 32) * 5 / 9
    }
}

let t1 = Temperature(celsius: 25)
let t2 = Temperature(fahrenheit: 77)
```

### Class Init

```swift
class Person {
    var name: String
    var age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }

    convenience init(name: String) {
        self.init(name: name, age: 0)
    }
}
```

## Extensions

Add functionality to existing types:

```swift
extension Int {
    func squared() -> Int {
        self * self
    }
}

let result = 5.squared()  // 25

extension String {
    var isValidEmail: Bool {
        contains("@") && contains(".")
    }
}

print("test@example.com".isValidEmail)  // true
```

## Practice Problems

### Problem 1: Student Struct (Easy)
Create a Student struct with name, age, and grade properties. Add a method to check if passing.

### Problem 2: Vehicle Class (Medium)
Create a Vehicle class with make, model, year. Create Car and Motorcycle subclasses.

### Problem 3: Traffic Light Enum (Easy)
Create a TrafficLight enum with cases and a method to return the next light.

### Problem 4: Temperature Class (Medium)
Create a class that stores temperature and converts between Celsius and Fahrenheit.

### Problem 5: Shopping Cart (Hard)
Model a shopping cart with items, quantities, and total price calculation.

## Summary

- ✅ Structs are value types, classes are reference types
- ✅ Use structs for simple data, classes for shared state
- ✅ Enums represent a fixed set of related values
- ✅ Properties can be stored or computed
- ✅ Extensions add functionality to existing types
- ✅ Initializers set up initial state

**Next**: Capstone Project - Build Your First Mac App!
