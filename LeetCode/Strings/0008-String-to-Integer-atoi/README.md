# 0008. String to Integer (atoi)

🔗 [LeetCode Problem](https://leetcode.com/problems/string-to-integer-atoi/)

- **Difficulty:** Medium
- **Category:** String
- **Language:** Swift
- **Approach:** Single Pass + String Parsing

## Problem Statement

Convert a string into a signed 32-bit integer.

- Ignore leading spaces.
- Handle an optional positive or negative sign.
- Read consecutive digits.
- Stop at the first non-digit character.
- Return 0 if no digits are found.
- Keep the result within the signed 32-bit integer range.

## Examples

| Input | Output |
|---|---:|
| `"42"` | 42 |
| `"   -042"` | -42 |
| `"1337c0d3"` | 1337 |
| `"0-1"` | 0 |
| `"words and 987"` | 0 |

## 💡 The Trick

Build the number digit by digit using a simple formula.

```swift
result = result * 10 + digit
```

Multiplying by 10 shifts the existing digits one decimal
place to the left, making room for the next digit.

### Example

Input: `"123"`

| Character | Calculation | Result |
|---|---|---:|
| 1 | 0 × 10 + 1 | 1 |
| 2 | 1 × 10 + 2 | 12 |
| 3 | 12 × 10 + 3 | 123 |

## Approach

Maintain three variables.

| Variable | Initial Value | Purpose |
|---|---|---|
| result | 0 | Build the integer |
| sign | 1 | Handle positive and negative numbers |
| isStarted | false | Track whether parsing has started |

### Step 1 — Skip Leading Spaces

```swift
if !isStarted && char == " " {
    continue
}
```

Only ignore spaces before parsing starts.

### Step 2 — Handle Sign

```swift
if !isStarted && char == "-" {
    sign = -1
    isStarted = true
    continue
} else if !isStarted && char == "+" {
    isStarted = true
    continue
}
```

Allow only one optional sign before the digits.

### Step 3 — Build the Number

```swift
result = result * 10 + value
```

Convert each digit and append it to the existing result.

### Step 4 — Handle Integer Overflow

The signed 32-bit integer range is:

```swift
Int32.max //  2147483647
Int32.min // -2147483648
```

```swift
if result > Int32.max {
    return sign == 1 ? Int(Int32.max) : Int(Int32.min)
}
```

This implementation uses a 64-bit Swift Int to safely
hold the intermediate result before checking the limit.

### Step 5 — Apply Sign

```swift
return sign * result
```

## Dry Run

Input: `"   -042"`

| Character | Action | isStarted | Sign | Result |
|---|---|---|---:|---:|
| Spaces | Skip | false | 1 | 0 |
| `-` | Update sign | true | -1 | 0 |
| `0` | 0 × 10 + 0 | true | -1 | 0 |
| `4` | 0 × 10 + 4 | true | -1 | 4 |
| `2` | 4 × 10 + 2 | true | -1 | 42 |

Final Result = -1 × 42 = **-42**

## Why isStarted?

Consider the input `"0-1"`.

After processing `0`, the result is still zero, but
parsing has already started.

The next character `-` should stop the conversion.

Using `isStarted` helps handle these cases correctly.

| Input | Output | Reason |
|---|---:|---|
| `"0-1"` | 0 | Sign after a digit |
| `"+-12"` | 0 | Multiple signs |
| `"--12"` | 0 | Multiple signs |
| `"- 42"` | 0 | Space after sign |
| `"12 34"` | 12 | Space between digits |

## Complexity Analysis

| Complexity | Value | Reason |
|---|---|---|
| Time | O(n) | Single traversal |
| Space | O(1) | Constant extra variables |

## Swift-Specific Implementation

Swift provides `wholeNumberValue` to extract the
numeric value of a character.

```swift
let char: Character = "7"
let value = char.wholeNumberValue

// Optional(7)
```

This avoids creating a separate String for each digit.

## Edge Cases

| Input | Output | Scenario |
|---|---:|---|
| `""` | 0 | Empty string |
| `"   "` | 0 | Only spaces |
| `"+42"` | 42 | Positive sign |
| `"00042"` | 42 | Leading zeros |
| `"12abc"` | 12 | Trailing characters |
| `"abc12"` | 0 | Invalid starting character |
| `"12_34"` | 12 | Underscore |
| `"2147483648"` | 2147483647 | Overflow |
| `"-2147483649"` | -2147483648 | Underflow |

## Interview Explanation

I traverse the string once, skipping leading spaces
and handling an optional sign.

For each digit, I multiply the existing result by 10
and add the current digit.

I use a Boolean flag to track whether parsing has
started and stop when I encounter an invalid character.

I also check the 32-bit integer limits during conversion.

The solution takes O(n) time and O(1) additional space.

## Key Learnings

- String parsing
- Single-pass traversal
- Digit-by-digit number construction
- State management using a Boolean flag
- Integer overflow and underflow handling
- Swift wholeNumberValue

## Swift Solution

[View Solution.swift](Solution.swift)
