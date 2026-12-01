# ``JSON/Number``

## Overview

The `Number` type represents JSON numeric values as defined in [RFC 8259](https://datatracker.ietf.org/doc/html/rfc8259). It provides a type-safe way to work with both integer and floating-point numbers in JSON documents.

JSON numbers are written in base 10 using decimal digits, and have no fixed size. A `Number` holds the exact decimal value it was created from, however long it is, and distinguishes between numbers written as integers and numbers written with a fraction or an exponent.

### Creating JSON Numbers

You can create JSON numbers using Swift's numeric literal syntax:

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "literals")

You can also initialize numbers from types conforming to ``JSONNumberConvertible``:

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "convertible")

Most numeric types in the Swift Standard Library already conform to `JSONNumberConvertible`.

To create a number with more precision than those types can hold, initialize it from its textual representation:

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "text")

### Working with Numeric Values

The `Number` type provides properties to safely extract values and check the number type:

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "inspecting")

### Preserving Precision

A number parsed from JSON keeps every digit it was written with, and is serialized with those same digits. Integers stay integers, and fractions keep their trailing zeros. Only the spelling of an exponent is normalized.

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "precision")

Precision is only lost when you ask for a type that cannot hold the value. Converting to an integer type succeeds when the number is a whole value that fits in that type, regardless of how it is written. Converting to `Double` or `Float` rounds to the nearest representable value, and throws when the number is too large or too small to represent.

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "converting")

### Comparing Numbers

Numbers are compared by value, not by how they are written, and numbers that are equal have the same hash value.

A number created from a `Double` or a `Float` has the value of its shortest decimal representation, which is the text it is serialized as. A floating-point number is therefore always equal to the number parsed from its own JSON.

@Snippet(path: "JBird/Snippets/Number/WorkingWithNumbers", slice: "comparing")

## Topics

### Initializers

- ``init(_:)-(JSONNumberConvertible)``
- ``init(_:)-(String)``

### Decoding JSON number values into Swift types

- ``unboxed()``
- ``convert(into:)``

### Inspecting JSON number values

- ``isInteger``
- ``isFloatingPoint``
- ``isFinite``
- ``isInfinite``
- ``isNaN``
- ``isNonConformingFloatingPointValue``
- ``description``

### Constants

- ``zero``
- ``nan``
- ``infinity``

### Literal Expression Support

- ``IntegerLiteralType``
- ``init(integerLiteral:)``
- ``FloatLiteralType``
- ``init(floatLiteral:)``
