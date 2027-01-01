// LeetCode 0008 - String to Integer (atoi)
// https://leetcode.com/problems/string-to-integer-atoi/
//
// Difficulty: Medium
// Category: String
// Approach: Single Pass + String Parsing
//
// Trick:
// Build the number digit by digit.
// result = result * 10 + digit
//
// Use isStarted to handle leading spaces
// and prevent multiple signs.
//
// Time Complexity: O(n)
// Space Complexity: O(1)

class Solution {
    func myAtoi(_ s: String) -> Int {
        var result = 0
        var sign = 1
        var isStarted = false

        for char in s {

            // Skip leading spaces
            if !isStarted && char == " " {
                continue
            }

            // Handle positive and negative signs
            if !isStarted && char == "-" {
                sign = -1
                isStarted = true
                continue
            } else if !isStarted && char == "+" {
                isStarted = true
                continue
            }

            // Build the number digit by digit
            if let value = char.wholeNumberValue {
                isStarted = true
                result = result * 10 + value

                // Handle 32-bit overflow and underflow
                if result > Int32.max {
                    return sign == 1 ? Int(Int32.max) : Int(Int32.min)
                }
            } else {
                break
            }
        }

        return sign * result
    }
}
