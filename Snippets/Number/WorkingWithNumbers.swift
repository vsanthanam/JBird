// Create `JSON.Number` values from literals or from numeric types, and inspect them.

// snippet.hide
import JBirdCore

// snippet.show
// snippet.literals
let intValue: JSON.Number = 42
let doubleValue: JSON.Number = 3.14
// snippet.end

// snippet.convertible
let fromInt = JSON.Number(42)
let fromDouble = JSON.Number(3.14)
// snippet.end

// snippet.text
let precise = JSON.Number("3.14159265358979323846264338327950288")
let large = JSON.Number("340282366920938463463374607431768211456")
// snippet.end

// snippet.inspecting
let number: JSON.Number = 42

// Check if the number is an integer
if number.isInteger {
    // Extract the integer value
    let intValue = try number.convert(into: Int.self) // 42
    // snippet.hide
    print(intValue)
    // snippet.show
}

// Check if the number is a double
if number.isFloatingPoint {
    // Extract the double value
    let doubleValue = try number.convert(into: Double.self)
    // snippet.hide
    print(doubleValue)
    // snippet.show
}
// snippet.end

// snippet.precision
let json = try JSON(jsonString: "[18446744073709551615, 0.1234567890123456789012345678901234567890, 1.50]")
let serialized = try JSON.string(from: json) // [18446744073709551615,0.1234567890123456789012345678901234567890,1.50]
// snippet.end

// snippet.converting
let whole = try JSON(jsonString: "1e2").numberValue
let integer = try whole.convert(into: Int.self) // 100

let fraction = try JSON(jsonString: "1.5").numberValue
let truncated = try? fraction.convert(into: Int.self) // nil

let huge = try JSON(jsonString: "1e400").numberValue
let double = try? huge.convert(into: Double.self) // nil
// snippet.end

// snippet.comparing
let one = try JSON(jsonString: "1").numberValue
let alsoOne = try JSON(jsonString: "1.0").numberValue
let areEqual = one == alsoOne // true

let tenth = try JSON(jsonString: "0.1").numberValue
let matchesDouble = tenth == JSON.Number(0.1) // true
// snippet.end

// snippet.hide
print(intValue == fromInt, doubleValue == fromDouble)
print(precise ?? 0, large ?? 0, serialized, integer, truncated ?? 0, double ?? 0, areEqual, matchesDouble)
