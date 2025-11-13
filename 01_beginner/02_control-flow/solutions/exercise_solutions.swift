// MARK: - Control Flow Exercise Solutions
import Foundation

print("=== EXERCISE 1: TEMPERATURE CLASSIFIER ===\n")

let temperature = 68
if temperature < 50 {
    print("Cold")
} else if temperature <= 75 {
    print("Moderate")
} else {
    print("Hot")
}

print("\n=== EXERCISE 2: EVEN OR ODD ===\n")

let number = 42
if number % 2 == 0 {
    print("\(number) is even")
} else {
    print("\(number) is odd")
}

print("\n=== EXERCISE 3: FIZZBUZZ ===\n")

for num in 1...30 {
    if num % 15 == 0 {
        print("FizzBuzz")
    } else if num % 3 == 0 {
        print("Fizz")
    } else if num % 5 == 0 {
        print("Buzz")
    } else {
        print(num)
    }
}

print("\n=== EXERCISE 4: SUM OF NUMBERS ===\n")

var sum = 0
for i in 1...100 {
    sum += i
}
print("Sum of 1 to 100: \(sum)")

print("\n=== EXERCISE 5: MULTIPLICATION TABLE ===\n")

for i in 1...10 {
    print("7 × \(i) = \(7 * i)")
}

print("\n=== EXERCISE 6: GRADE CALCULATOR ===\n")

let test1 = 85.0, test2 = 92.0, test3 = 78.0, test4 = 90.0, test5 = 88.0
let average = (test1 + test2 + test3 + test4 + test5) / 5.0
let letterGrade: String
if average >= 90 {
    letterGrade = "A"
} else if average >= 80 {
    letterGrade = "B"
} else if average >= 70 {
    letterGrade = "C"
} else {
    letterGrade = "F"
}
print("Average: \(average), Grade: \(letterGrade)")

print("\n=== EXERCISE 7: PRIME NUMBER CHECKER ===\n")

let checkNumber = 17
var isPrime = checkNumber > 1
if checkNumber > 1 {
    for i in 2..<checkNumber {
        if checkNumber % i == 0 {
            isPrime = false
            break
        }
    }
}
print("\(checkNumber) is \(isPrime ? "prime" : "not prime")")

print("\n=== EXERCISE 8: PATTERN PRINTING ===\n")

for row in 1...5 {
    for _ in 1...row {
        print("*", terminator: "")
    }
    print()
}

print("\n=== EXERCISE 9: FIND MAXIMUM ===\n")

let numbers = [3, 7, 2, 9, 1, 5]
var maximum = numbers[0]
for num in numbers {
    if num > maximum {
        maximum = num
    }
}
print("Maximum: \(maximum)")

print("\n=== EXERCISE 10: VOWEL COUNTER ===\n")

let text = "Hello World"
var vowelCount = 0
for char in text.lowercased() {
    if "aeiou".contains(char) {
        vowelCount += 1
    }
}
print("Vowels in '\(text)': \(vowelCount)")
