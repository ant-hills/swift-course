# Exercises: Swift Basics

Complete these exercises to reinforce what you learned. Try to solve them on your own before checking the solutions!

## How to Use This File

1. Read each problem carefully
2. Try to solve it in Xcode or Swift Playground
3. Use the hints if you get stuck
4. Check your solution against `solutions/exercise_solutions.swift`
5. Make sure your code runs without errors

---

## Exercise 1: Personal Information (Easy)

Create constants and variables to store personal information:
- Your first name (constant)
- Your last name (constant)
- Your current age (variable)
- Your city (constant)

Print a sentence using all four values.

**Hint**: Use `let` for things that won't change, `var` for things that might change. Use string interpolation with `\()`.

**Expected Output**:
```
My name is John Smith, I am 25 years old, and I live in Seattle.
```

---

## Exercise 2: Age Calculator (Easy)

Create a constant for your birth year and a constant for the current year. Calculate your age and print it.

**Hint**: Subtract birth year from current year.

**Expected Output**:
```
I am 29 years old
```

---

## Exercise 3: Temperature Converter (Easy)

Create a constant for a temperature in Celsius (e.g., 25.0). Convert it to Fahrenheit using the formula:

`Fahrenheit = Celsius × 9/5 + 32`

Print both temperatures.

**Hint**: Use `Double` for decimal numbers. Remember to use 9.0 and 5.0 (not 9 and 5) to avoid integer division.

**Expected Output**:
```
25.0°C is 77.0°F
```

---

## Exercise 4: Circle Calculator (Medium)

Create a constant for a circle's radius (e.g., 5.0). Calculate and print:
1. The circumference: `2 × π × radius`
2. The area: `π × radius²`

Use `Double.pi` for π.

**Hint**: `radius²` means `radius * radius`. Access pi with `Double.pi`.

**Expected Output**:
```
Circle with radius 5.0:
  Circumference: 31.41592653589793
  Area: 78.53981633974483
```

---

## Exercise 5: Rectangle Properties (Medium)

Create constants for a rectangle's width (10.5) and height (5.0). Calculate:
1. Area (width × height)
2. Perimeter (2 × width + 2 × height)

Print both results with labels.

**Hint**: Create separate constants for each calculation to make your code clearer.

**Expected Output**:
```
Rectangle 10.5 × 5.0:
  Area: 52.5
  Perimeter: 31.0
```

---

## Exercise 6: Shopping Receipt (Medium)

You're buying three items:
- Item 1: $12.99
- Item 2: $8.50
- Item 3: $15.25

Calculate:
1. Subtotal (sum of all items)
2. Tax (8.5% of subtotal)
3. Total (subtotal + tax)

Print a formatted receipt.

**Hint**: To calculate 8.5%, multiply by 0.085. Round to 2 decimal places for display.

**Expected Output**:
```
Item 1: $12.99
Item 2: $8.50
Item 3: $15.25
-----------------
Subtotal: $36.74
Tax (8.5%): $3.12
Total: $39.86
```

---

## Exercise 7: Time Converter (Medium)

Create a constant for a time duration in seconds (e.g., 3665 seconds). Convert it to hours, minutes, and remaining seconds.

**Hint**:
- Hours = seconds / 3600
- Remaining seconds after hours = seconds % 3600
- Minutes = remaining seconds / 60
- Final seconds = remaining seconds % 60

**Expected Output**:
```
3665 seconds is equal to:
1 hours, 1 minutes, and 5 seconds
```

---

## Exercise 8: BMI Calculator (Hard)

Create constants for a person's weight in kilograms (70.0) and height in meters (1.75). Calculate the Body Mass Index (BMI) using:

`BMI = weight / (height × height)`

Print the weight, height, and BMI.

**Hint**: Use `Double` for all values. Height squared means `height * height`.

**Expected Output**:
```
Weight: 70.0 kg
Height: 1.75 m
BMI: 22.857142857142858
```

---

## Exercise 9: Compound Interest (Hard)

Calculate compound interest with these values:
- Principal (initial amount): $1000.00
- Annual interest rate: 5% (0.05)
- Time: 3 years

Use the simplified formula (no compounding frequency):

`Final Amount = Principal × (1 + rate)³`

Print the principal, rate, years, and final amount.

**Hint**: To calculate (1 + rate)³, you can use `pow()` function: `pow(base, exponent)`, or multiply `(1 + rate) * (1 + rate) * (1 + rate)`.

**Expected Output**:
```
Principal: $1000.0
Interest Rate: 5.0%
Time: 3 years
Final Amount: $1157.625
```

---

## Exercise 10: Type Conversion Challenge (Hard)

You have these values:
```swift
let stringNumber = "42"
let integer = 10
let decimal = 3.14
```

Perform this calculation: (stringNumber converted to Int) + integer - (decimal converted to Int)

Store the result and print it with a descriptive message.

**Hint**:
- Use `Int(stringNumber)` to convert String to Int (this returns an optional, use `!` to unwrap for now)
- Use `Int(decimal)` to convert Double to Int (rounds down)

**Expected Output**:
```
Result: 49
Explanation: 42 + 10 - 3 = 49
```

---

## Challenge: Distance Converter (Advanced)

Create a constant for distance in miles (26.2, which is a marathon distance). Convert it to:
1. Kilometers (1 mile = 1.60934 km)
2. Meters (1 km = 1000 m)
3. Feet (1 mile = 5280 feet)

Print all four measurements in a formatted output.

**Hint**: Calculate each conversion separately using the conversion factors.

**Expected Output**:
```
Marathon Distance:
  26.2 miles
  = 42.164708 kilometers
  = 42164.708 meters
  = 138336.0 feet
```

---

## Bonus Challenge: Grade Calculator (Advanced)

A student has these test scores:
- Test 1: 85.5
- Test 2: 92.0
- Test 3: 78.5
- Test 4: 90.0

Calculate:
1. Average score
2. Determine if passing (average >= 80.0)

**Hint**: Average = (sum of all scores) / number of scores. Use a comparison to get a Bool for passing.

**Expected Output**:
```
Test Scores: 85.5, 92.0, 78.5, 90.0
Average: 86.5
Passing: true
```

---

## Solutions

Check your solutions in `solutions/exercise_solutions.swift`

## Tips for Success

1. **Type the code yourself** - Don't copy-paste
2. **Run your code** - Make sure it works and produces the expected output
3. **Experiment** - Try changing values and see what happens
4. **Debug** - If you get errors, read them carefully and fix them
5. **Compare** - Look at the solutions to learn different approaches

## Next Steps

Once you've completed these exercises, you're ready for **Lesson 02: Control Flow**!
