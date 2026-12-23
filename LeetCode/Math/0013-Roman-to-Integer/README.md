# 0013. Roman to Integer

🔗 [LeetCode Problem](https://leetcode.com/problems/roman-to-integer/)

- **Difficulty:** Easy
- **Category:** Math, String
- **Language:** Swift
- **Approach:** Right-to-Left Traversal + Switch

## Problem Statement

Given a valid Roman numeral, convert it into an integer.

## Roman Numeral Mapping

| Symbol | Value |
|--------|-------|
| I | 1 |
| V | 5 |
| X | 10 |
| L | 50 |
| C | 100 |
| D | 500 |
| M | 1000 |

## Examples

| Input | Output |
|-------|--------|
| III | 3 |
| IV | 4 |
| IX | 9 |
| LVIII | 58 |
| MCMXCIV | 1994 |

## 💡 The Trick

Traverse the Roman numeral from **right to left**.

Remember just two rules:

| Condition | Operation |
|-----------|-----------|
| Current >= Previous | Add |
| Current < Previous | Subtract |

Think of `previous` as the value of the symbol
immediately to the right of the current symbol.

### Example 1 — IV

Traverse from right to left.

- V = 5 → Add 5
- I = 1 → Smaller than 5, subtract 1

Result = 5 - 1 = **4**

### Example 2 — VI

Traverse from right to left.

- I = 1 → Add 1
- V = 5 → Greater than 1, add 5

Result = 1 + 5 = **6**

## Why This Trick Works

Roman numerals have six subtraction combinations.

| Roman | Calculation | Result |
|-------|-------------|--------|
| IV | 5 - 1 | 4 |
| IX | 10 - 1 | 9 |
| XL | 50 - 10 | 40 |
| XC | 100 - 10 | 90 |
| CD | 500 - 100 | 400 |
| CM | 1000 - 100 | 900 |

All six combinations follow the same pattern.

A smaller symbol appearing before a larger symbol
contributes a negative value.

Reverse traversal handles all these cases using
a single comparison.

## Algorithm

1. Initialize sum and previous to zero.
2. Traverse the string from right to left.
3. Convert each Roman symbol into its integer value.
4. Add the current value if it is greater than or equal to previous.
5. Otherwise, subtract the current value.
6. Update previous with the current value.
7. Return the final sum.

## Core Logic

```swift
if current >= previous {
    sum = sum + current
} else {
    sum = sum - current
}

previous = current
```

## Dry Run

**Input:** MCMXCIV

**Traversal:** V → I → C → X → M → C → M

| Symbol | Current | Previous | Operation | Sum |
|--------|---------|----------|-----------|-----|
| V | 5 | 0 | +5 | 5 |
| I | 1 | 5 | -1 | 4 |
| C | 100 | 1 | +100 | 104 |
| X | 10 | 100 | -10 | 94 |
| M | 1000 | 10 | +1000 | 1094 |
| C | 100 | 1000 | -100 | 994 |
| M | 1000 | 100 | +1000 | 1994 |

**Output:** 1994

## Complexity Analysis

| Complexity | Value | Explanation |
|------------|-------|-------------|
| Time | O(n) | Each character is visited once |
| Space | O(1) | Fixed number of variables and constant-size mapping |

Where n is the number of characters in the input.

## Why Use Switch Instead of Dictionary?

- Only seven fixed Roman symbols exist.
- Avoids dictionary initialization and explicit hash lookups.
- Avoids optional dictionary values.
- Keeps symbol conversion in a separate helper function.

## Swift-Specific Optimization

Swift's `reversed()` returns a reversed collection view
without creating a separate copy of the string.

```swift
s.reversed()         // O(1) additional space
Array(s.reversed())  // O(n) additional space
```

## Edge Cases

| Input | Output | Scenario |
|-------|--------|----------|
| I | 1 | Single symbol |
| III | 3 | Repeated symbols |
| IV | 4 | Subtraction |
| VI | 6 | Addition |
| MCMXCIV | 1994 | Multiple subtraction pairs |
| MMMCMXCIX | 3999 | Maximum valid input value |

## Interview Explanation

I traverse the Roman numeral from right to left while
maintaining the previously visited value.

If the current value is smaller than the previous value,
I subtract it. Otherwise, I add it.

This naturally handles all six subtraction combinations
in a single traversal with O(n) time complexity and
O(1) additional space.

## Key Learnings

- Reverse traversal
- Pattern recognition
- Mathematical problem-solving
- Swift switch statements
- Constant-space optimization

## Swift Solution

[View Solution.swift](./Solution.swift)
