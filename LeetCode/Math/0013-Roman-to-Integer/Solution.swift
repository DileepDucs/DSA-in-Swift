// LeetCode 0013 - Roman to Integer
// https://leetcode.com/problems/roman-to-integer/
//
// Difficulty: Easy
// Category: Math, String
// Approach: Right-to-Left Traversal + Switch
//
// Trick:
// Traverse the string from right to left.
// If current >= previous, add the current value.
// If current < previous, subtract the current value.
//
// Time Complexity: O(n)
// Space Complexity: O(1)

class Solution {
    func romanToInt(_ s: String) -> Int {
        var sum = 0
        var previous = 0

        // Traverse from right to left
        for value in s.reversed() {
            let current = getRomantoInt(char: value)

            // Apply addition or subtraction rule
            if current >= previous {
                sum = sum + current
            } else {
                sum = sum - current
            }

            previous = current
        }

        return sum
    }

    // Convert Roman symbol to integer
    func getRomantoInt(char: Character) -> Int {
        switch char {
        case "I":
            return 1
        case "V":
            return 5
        case "X":
            return 10
        case "L":
            return 50
        case "C":
            return 100
        case "D":
            return 500
        case "M":
            return 1000
        default:
            return 0
        }
    }
}
