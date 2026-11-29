# Fuzzing Support

For complex changes, especially those involving the parser, it is a good idea to run the library against a [software fuzzer](https://en.wikipedia.org/wiki/Fuzzing).

To facilitate this process, the repository includes a harness that runs the parser under [libFuzzer](https://llvm.org/docs/LibFuzzer.html) with [AddressSanitizer](https://clang.llvm.org/docs/AddressSanitizer.html) enabled.

## What the Harness Checks

The harness parses every generated input under several sets of deserialization options. An input fails if:

- The parser crashes, or AddressSanitizer reports a memory error such as a read past the end of the input.
- A stricter set of options accepts an input that the default options reject, or the two produce different values.
- A value that was accepted cannot be serialized, or does not parse back to an equal value after it is serialized.

## Setup

libFuzzer ships with the toolchains from [swift.org](https://www.swift.org/install/), but not with Xcode.

On macOS, install [swiftly](https://www.swift.org/install/macos/), then install the toolchain named in `.swift-version` by running `swiftly install` from the root of the repository. The harness is built with that toolchain automatically.

On Linux, any toolchain from swift.org works, and the harness is built with whichever `swift` is on your `PATH`.

Windows is not supported.

## Running the Fuzzer

From the root of the repository, run:

```bash
$ mise run fuzz
```

This builds the harness and fuzzes until you interrupt it, or until an input fails. Options after `--` are passed to libFuzzer:

```bash
# Stop after ten minutes
$ mise run fuzz -- -max_total_time=600

# Replay the corpus once and exit
$ mise run fuzz -- -runs=0

# Generate inputs of up to 64 KB, instead of the default 4 KB
$ mise run fuzz -- -max_len=65536

# Fuzz with four processes at once
$ mise run fuzz -- -jobs=4 -workers=4
```

Run `mise run fuzz -- -help=1` to see every option.

The fuzzer starts from the examples in `corpus`, and uses the tokens in `json.dict` to build inputs that look like JSON. Inputs that reach new code are saved to `findings/corpus`, so later runs pick up where earlier ones stopped. The `findings` directory is not checked in.

## Understanding Results

While it runs, libFuzzer prints a line each time an input reaches new code. The `cov` value is the number of code locations reached so far, and `exec/s` is the number of inputs tried per second.

When an input fails, libFuzzer prints the reason along with a stack trace, writes the input to `findings`, and stops. The file is named for the kind of failure, for example `crash-<hash>` or `timeout-<hash>`.

### Reproducing a Failure

To run the harness on a saved input:

```bash
$ mise run fuzz:reproduce -- Fuzzer/findings/crash-<hash>
```

To shrink a failing input to the smallest one that still fails:

```bash
$ mise run fuzz:reproduce -- Fuzzer/findings/crash-<hash> -minimize_crash=1 -max_total_time=60
```

The shrunken input is written to `findings` as `minimized-from-<hash>`.

### Adding to the Corpus

If the fuzzer finds a bug, add the input that exposed it to `corpus` along with the fix, and add a test for it to the test suite. Keep the inputs in `corpus` small, since the fuzzer works best when it starts from short examples.
