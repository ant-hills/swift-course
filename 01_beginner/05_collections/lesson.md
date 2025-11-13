# Lesson 05: Collections

⏱️ **Time Estimate**: 4 hours
🎯 **Objectives**: Master arrays, dictionaries, and sets

## Arrays

Ordered collections of values of the same type.

### Creating Arrays

```swift
// Empty array
var numbers: [Int] = []
var names = [String]()

// Array with values
let scores = [95, 87, 92, 88]
let fruits = ["Apple", "Banana", "Orange"]

// Array with repeated value
let zeros = Array(repeating: 0, count: 5)  // [0, 0, 0, 0, 0]
```

### Accessing Elements

```swift
let fruits = ["Apple", "Banana", "Orange"]

let first = fruits[0]           // "Apple"
let last = fruits[fruits.count - 1]  // "Orange"

// Safe access
let firstSafe = fruits.first    // Optional("Apple")
let lastSafe = fruits.last      // Optional("Orange")
```

### Modifying Arrays

```swift
var numbers = [1, 2, 3]

// Append
numbers.append(4)             // [1, 2, 3, 4]
numbers += [5, 6]             // [1, 2, 3, 4, 5, 6]

// Insert
numbers.insert(0, at: 0)      // [0, 1, 2, 3, 4, 5, 6]

// Remove
numbers.removeLast()          // [0, 1, 2, 3, 4, 5]
numbers.remove(at: 0)         // [1, 2, 3, 4, 5]

// Update
numbers[0] = 10               // [10, 2, 3, 4, 5]
```

### Array Methods

```swift
let numbers = [1, 2, 3, 4, 5]

numbers.count           // 5
numbers.isEmpty         // false
numbers.contains(3)     // true
numbers.reversed()      // [5, 4, 3, 2, 1]
numbers.sorted()        // [1, 2, 3, 4, 5]

// Higher-order functions
numbers.map { $0 * 2 }       // [2, 4, 6, 8, 10]
numbers.filter { $0 % 2 == 0 }  // [2, 4]
numbers.reduce(0, +)         // 15
```

## Dictionaries

Unordered collections of key-value pairs.

### Creating Dictionaries

```swift
// Empty dictionary
var ages: [String: Int] = [:]
var scores = [String: Int]()

// Dictionary with values
let studentGrades = [
    "Alice": 95,
    "Bob": 87,
    "Charlie": 92
]
```

### Accessing Values

```swift
let ages = ["Alice": 25, "Bob": 30]

// Returns optional
let aliceAge = ages["Alice"]        // Optional(25)
let charlieAge = ages["Charlie"]    // nil

// With default value
let defaultAge = ages["Charlie", default: 0]  // 0
```

### Modifying Dictionaries

```swift
var scores = ["Alice": 95, "Bob": 87]

// Add/Update
scores["Charlie"] = 92       // Add new
scores["Alice"] = 98         // Update existing

// Update with return value
let oldValue = scores.updateValue(90, forKey: "Bob")  // Returns old value

// Remove
scores["Charlie"] = nil      // Remove Charlie
scores.removeValue(forKey: "Bob")  // Returns removed value
```

### Iterating Dictionaries

```swift
let ages = ["Alice": 25, "Bob": 30, "Charlie": 35]

// Iterate key-value pairs
for (name, age) in ages {
    print("\(name) is \(age) years old")
}

// Just keys or values
for name in ages.keys {
    print(name)
}

for age in ages.values {
    print(age)
}
```

## Sets

Unordered collections of unique values.

### Creating Sets

```swift
// Empty set
var numbers = Set<Int>()

// Set with values
let fruits: Set = ["Apple", "Banana", "Orange"]
```

### Set Operations

```swift
var numbers = Set([1, 2, 3, 4])

// Add
numbers.insert(5)              // {1, 2, 3, 4, 5}

// Remove
numbers.remove(3)              // {1, 2, 4, 5}

// Check membership
numbers.contains(4)            // true

// Set operations
let set1: Set = [1, 2, 3, 4]
let set2: Set = [3, 4, 5, 6]

set1.union(set2)               // {1, 2, 3, 4, 5, 6}
set1.intersection(set2)        // {3, 4}
set1.subtracting(set2)         // {1, 2}
set1.symmetricDifference(set2) // {1, 2, 5, 6}
```

## Choosing the Right Collection

- **Array**: Ordered list, duplicates allowed, indexed access
- **Dictionary**: Key-value lookup, unique keys
- **Set**: Unique values, fast membership testing

## Practice Problems

### Problem 1: Array Manipulation (Easy)
Create an array of numbers 1-10, double each value, filter evens.

### Problem 2: Grade Book (Medium)
Create a dictionary of student grades, calculate average.

### Problem 3: Unique Elements (Easy)
Remove duplicates from an array using a Set.

### Problem 4: Word Counter (Medium)
Count word frequency in a sentence using a dictionary.

### Problem 5: Set Operations (Medium)
Find common elements between two arrays using sets.

## Summary

- ✅ Arrays store ordered collections
- ✅ Dictionaries provide key-value storage
- ✅ Sets store unique unordered values
- ✅ Higher-order functions (map, filter, reduce) transform collections
- ✅ Choose collections based on your use case

**Next**: Lesson 06: Classes, Structs, and Enums!
