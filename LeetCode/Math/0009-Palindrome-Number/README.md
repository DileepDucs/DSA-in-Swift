# 0009. Palindrome Number

🔗 [LeetCode Problem](https://leetcode.com/problems/palindrome-number/)

- **Difficulty:** Easy
- **Category:** Math
- **Language:** Swift
- **Approach:** Reverse Integer

## Problem Statement

Given an integer `x`, return `true` if it is a palindrome,
otherwise return `false`.

A palindrome reads the same forward and backward.

## Examples

| Input | Output | Explanation |
|-------|--------|-------------|
| 121 | true | Reversed number is 121 |
| -121 | false | Negative number |
| 10 | false | Reversed number is 1 |
| 1221 | true | Reversed number is 1221 |
| 0 | true | Single-digit number |

## Approach

Reverse the given integer using mathematical operations
and compare it with the original number.

### Algorithm

1. Return `false` if the number is negative.
2. Initialize `reverse = 0`.
3. Store the original number in `value`.
4. Extract the last digit using modulo (`% 10`).
5. Append the extracted digit to the reversed number.
6. Remove the last digit using integer division (`/ 10`).
7. Repeat until `value` becomes zero.
8. Compare the reversed number with the original number.

## Core Logic

```swift
reverse = (10 * reverse) + (value % 10)
value = value / 10
```

| Operation | Purpose |
|-----------|---------|
| value % 10 | Extract the last digit |
| reverse * 10 | Shift digits one place to the left |
| value / 10 | Remove the last digit |

## Dry Run

**Input:** `12321`

| Iteration | Value | Extracted Digit | Reverse |
|-----------|-------|-----------------|---------|
| Initial | 12321 | - | 0 |
| 1 | 1232 | 1 | 1 |
| 2 | 123 | 2 | 12 |
| 3 | 12 | 3 | 123 |
| 4 | 1 | 2 | 1232 |
| 5 | 0 | 1 | 12321 |

**Final Comparison**

```swift
12321 == 12321 // true
```

**Output:** `true`

## Complexity Analysis

| Complexity | Value | Explanation |
|------------|-------|-------------|
| Time | O(log n) | One iteration per digit |
| Space | O(1) | Fixed number of variables |

## Edge Cases

- Negative numbers
- Zero
- Single-digit numbers
- Numbers ending with zero
- Even and odd numbers of digits

## Possible Optimization

Reverse only half of the number to reduce the number
of iterations and avoid potential integer overflow.

The asymptotic time and space complexities remain unchanged.

## Key Learnings

- Integer reversal without string conversion
- Digit extraction using modulo
- Integer division
- Constant-space optimization
- Mathematical problem-solving

## Swift Solution

[View Solution.swift](./Solution.swift)
