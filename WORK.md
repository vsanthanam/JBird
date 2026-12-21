# Work log: one scanner for all parsing (reverted)

This describes a cleanup attempted on `vsanthanam/new-parse` on 2026-12-21 and then reverted. Nothing from it was committed. The working tree is back at `e5db453`.

The request had three parts:

1. Delete the old decoder.
2. Teach the new encoder the remaining formatting options.
3. Remove the tree parser and use `Tape.swift` for all parsing.

Parts 1 and 3 were written, built and tested. Part 2 was not started. The work stopped when the parse benchmarks came back slower.

## What changed

### Core: `JSON(data)` parses through the tape

**`Sources/JBirdCore/Deserialization/Parser.swift` deleted** (1,814 lines). This was the single-pass tree parser, `JSON.Parser`.

**`Sources/JBirdCore/Deserialization/Deserialization.swift`.** `parse` kept its size-limit check, its nil-base `invalidJSON` check and its post-parse `illegalFragment` checks. Only the middle changed:

```swift
let tape = try Tape.read(start, buffer.count, maxDepth: maxDepth, options: options)
let builder = TreeBuilder(tape.nodes, tape.count, start, options)
return try builder.build()
```

**`Sources/JBirdCore/Deserialization/Tape.swift`** (1,436 to 1,596 lines). The reader used to return `nil` on any failure and understood one option. It now reports the same errors as the tree parser and honors every `DeserializationOptions` value.

- `Tape.read(_:_:maxDepth:options:) throws(JSON.DeserializationError)` replaces the optional-returning `read(_:_:maxDepth:allowByteOrderMark:)`.
- The private `Failure` error is gone. Every function in `TapeReader` throws `JSON.DeserializationError`, and each of the 33 throw sites names a specific case (table below).
- `requireMinified`: no leading or trailing whitespace trim, and `skipWhitespace` returns immediately.
- `allowInvalidUTF8`: long strings skip validation and are marked with a new `Tape.unverified` flag (`0x40`). `Tape.text` builds those with the repairing `String(decoding:as:)`.
- Unterminated containers. The reader relies on the closing `}` or `]` as a sentinel, so input that opens a container but does not end with a closer used to fail without detail. A cold `parseUnterminated(from:)` copies the input with a trailing NUL, points a new `origin` field at the copy so string offsets still refer to the caller's buffer, and runs `parseDocument` on it. That run always throws, and the throw site that fires knows whether it hit the end of input.
- Depth. The tree parser checked depth at the start of each value, so an object over the limit had its first key read before the check. A cold `exceedDepth(at:_:_:) -> Never` reads the key first for objects, then throws `depthLimitExceeded`, or `unexpectedEndOfInput` if nothing follows.
- Duplicate keys. The tree parser found duplicates as each object closed, so a duplicate in an earlier object won over a syntax error later in the document. The reader does not check uniqueness, so `read()` catches a scan failure and, under `requireUniqueKeys`, calls a cold `hasDuplicateKey()` that walks the closed objects in the partial tape and compares unescaped key bytes.
- Trailing whitespace after an unterminated string. The reader trims trailing whitespace before scanning. The tree parser did not, and read it as string content. A cold `truncated(_:)` helper inspects the trimmed bytes to pick the error the tree parser would have reported: a newline or tab after an open string is `invalidString`, after a backslash `invalidEscape`, inside a unicode escape `invalidUnicode`, and only spaces (or nothing) is `unexpectedEndOfInput`.
- `Tape.unescape` went from `private` to internal so the builder can unescape keys.
- The guard that rejected tapes with more than `UInt32.max` nodes moved out of `Tape.read` and into `TapeDocument`, because only the decoder stores node indices as `UInt32`.

| Situation | Error |
| --- | --- |
| Empty input | `unexpectedEndOfInput` |
| Unexpected byte where a value should start | `invalidCharacter` (`unexpectedEndOfInput` at the end) |
| Malformed `true`, `false` or `null` | `invalidLiteral` |
| Malformed number, including one cut off by the end of input | `invalidNumber` |
| Unterminated string | `unexpectedEndOfInput` |
| Control character in a string | `invalidString` |
| Bad escape | `invalidEscape` |
| Bad unicode escape, bad surrogate pair, invalid UTF-8 | `invalidUnicode` |
| Key position holds something other than a string | `missingObjectKey` |
| No colon after a key | `expectedColon` |
| Bad separator in an array or object | `expectedCommaOrBracket` or `expectedCommaOrBrace` (`unexpectedEndOfInput` at the end) |
| Bytes after the root value | `invalidJSON` |
| Nesting past the limit | `depthLimitExceeded` |
| Repeated key under `requireUniqueKeys` | `duplicateKey` |

**`Sources/JBirdCore/Deserialization/TreeBuilder.swift` added** (802 lines). `JSON.TreeBuilder` is a non-copyable struct that takes ownership of the tape, walks it once and returns the `JSON` tree. It is the builder half of the old parser with the scanning removed: the value stack, key-ID stack, frames, key interning on raw bytes, the shape cache, the uniqueness stamps, `closeArray` and `closeObject` were ported unchanged. What is new:

- Frames carry the tape index where their container ends, so the main loop closes a container when the node index reaches that value. No recursion, which `ignoreRecursionDepthLimit` requires.
- Keys are interned straight from the source bytes. Escaped keys are unescaped into a scratch buffer first.
- `omitNullValues` drops nulls in arrays as they are read. `omitNullKeys` and `omitNullValues` filter object members in `closeObject`, as before.
- The builder frees the tape when it is destroyed.

### Decoder: old decoder removed

**Deleted** (2,067 lines): `InternalDecoder.swift`, `ObjectDecoder.swift`, `ArrayDecoder.swift`, `ValueDecoder.swift` and `PrimitiveDecoding.swift` in `Sources/JBirdCodableSupport/Decoder`.

**`TapeDecoder.swift`.** `TapeDocument.init` became throwing. It throws `inputSizeLimitExceeded` for oversized input, `invalidJSON` for a nil base address, and otherwise whatever `Tape.read` throws. `TapeDecoder.withRoot` lost its `otherwise:` fallback parameter.

**`Decoder.swift`.** The three `decode(_:from:)` entry points call `TapeDecoder.withRoot` with no fallback closure. `decodeDecimal(decoder: InternalDecoder)` was removed.

Behavior change: a document with more than 4,294,967,295 tape nodes used to fall back to the old decoder. With the old decoder gone it throws `inputSizeLimitExceeded`. That takes several gigabytes of input.

### Tests

`DeserializationTests.expectTapeParity` was updated to the new `Tape.read` signature. No other test changed.

### Encoder: not started

`Encoder.buffer(userInfo:)` still sends any configuration with `prettyPrinted`, `sortedKeys` or a non-default key encoding strategy to the old `InternalEncoder`. The plan was to teach `EncodingBuffer` those three things and remove that gate, keeping `InternalEncoder` only for out-of-order container writes.

## Verification

All of this was run before the builder loop rewrite described under Performance. That rewrite was only built and timed.

| Check | Result |
| --- | --- |
| `swift build` | Clean on the first build |
| `swift test` | Pass: 777 core tests, 395 Codable tests |
| `swift test -c release` | Pass: 777 core tests, 397 Codable tests |
| Parser differential against `171d164`, 279,343 inputs under 7 option sets | First run: 798 of 1,955,401 lines differed, all the trailing-whitespace error case above, none a pass or fail flip. After the `truncated(_:)` fix: identical |
| Same differential extended with depth-limit inputs and two more option sets (310,113 inputs, 9 option sets) | Identical over 2,791,017 lines |

Not run: the encode and decode differential, lint and format, the 32-bit builds, the Xcode framework builds, older toolchains, Linux, the fuzzer.

## Performance

### Benchmark harness against the morning's numbers

`./.scripts/benchmark run --library jbird`, p50 in microseconds, against the `local` column of `Benchmarks/results.txt` from the same morning:

| Fixture | Parse before | Parse after | Decode before | Decode after |
| --- | ---: | ---: | ---: | ---: |
| 64kb | 57 | 91 | 72 | 107 |
| 1mb | 884 | 1384 | 1101 | 1684 |
| twitter | 584 | 978 | 843 | 1292 |
| canada | 2576 | 4334 | 2689 | 4043 |
| array | 31 | 134 | 28 | 43 |
| integers | 29 | 92 | 27 | 41 |
| numeric | 20 | 49 | 21 | 34 |
| strings | 7.9 | 12 | 8.0 | 12 |
| deeply-nested | 18 | 30 | | |

These comparisons are not trustworthy. When checked afterwards the machine was on battery at 6% with Low Power Mode on. Decode never touches the tree builder and came back 1.5 to 1.6 times slower on every fixture, which fits a slower machine better than a slower decoder. A run of the untouched code under the same conditions was started to settle it and was interrupted, so this is unconfirmed.

### Same-conditions probe

A small executable that parses one fixture in a loop was built twice, against a copy of `e5db453` and against the changed tree, and run back to back. One 1.5 second run per fixture, also on battery. Times are microseconds; p50 includes freeing the tree and best is the fastest parse alone.

| Fixture | p50 before | p50 after | Ratio | Best before | Best after | Ratio |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| strings | 9.4 | 9.3 | 0.99 | 7.6 | 7.5 | 0.98 |
| 64kb | 77.5 | 79.7 | 1.03 | 56.8 | 58.4 | 1.03 |
| 64kb-pretty | 83.2 | 85.8 | 1.03 | 61.7 | 65.0 | 1.05 |
| 1mb | 1220.2 | 1249.8 | 1.02 | 888.5 | 925.2 | 1.04 |
| twitter | 819.3 | 903.0 | 1.10 | 651.9 | 714.6 | 1.10 |
| canada | 3025.0 | 3419.8 | 1.13 | 1712.3 | 2120.3 | 1.24 |
| deeply-nested | 22.2 | 25.8 | 1.16 | 15.1 | 18.8 | 1.25 |
| numeric | 28.8 | 38.4 | 1.33 | 24.5 | 33.8 | 1.38 |
| integers | 40.5 | 55.7 | 1.37 | 31.9 | 46.7 | 1.46 |
| array | 47.3 | 70.0 | 1.48 | 29.3 | 52.1 | 1.78 |

These numbers are after one fix made once the regression showed up. The first version of `build()` kept its cursor into the value stack and its current frame in stored properties, and the compiler reloaded and stored them through `self` on every node. Moving them into locals (`slot`, `limit`, `end`, `isObject`) took the `array` fixture from 128 to 70 microseconds p50.

So the regression that belongs to the change is a few percent on ordinary documents, 10 to 25 percent on `twitter`, `canada` and `deeply-nested`, and 33 to 78 percent on arrays of numbers.

### Why

Parsing became two passes: source to tape, then tape to tree. The old parser wrote each value once, straight into the tree. A sampling profile of the `array` fixture put about half the time in the reader's number loop, a quarter in the builder and the rest in freeing the tree. By that split the tape pass alone costs about as much as the whole old parse of that file, so no builder can bring number arrays back to parity while the tape sits in between.

### Ideas not tried

- Build arrays whose children are all single nodes directly from the tape, skipping the value stack. The array node already says how many children it has and where it ends. This removes a copy per element but keeps two passes.
- Make the reader generic over what it writes to, with one output that fills a tape and one that drives the tree builder. That keeps one scanner in the source and one pass for `JSON(data)`, at the cost of a larger refactor of `TapeReader`, which currently stores open-container bookkeeping in the tape itself.

## Recovering the code

The final `Tape.swift` and `TreeBuilder.swift` are in `temp/` at the root of the repo. They were never run through the formatter.

- `temp/Tape.swift`
- `temp/TreeBuilder.swift`

The other edits are small enough to redo from the descriptions above.
