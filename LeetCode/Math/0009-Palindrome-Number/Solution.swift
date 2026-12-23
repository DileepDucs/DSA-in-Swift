// LeetCode 0009 - Palindrome Number
// https://leetcode.com/problems/palindrome-number/
//
// Difficulty: Easy
// Category: Math
// Approach: Reverse Integer
//
// Time Complexity: O(log n)
// Space Complexity: O(1)

class Solution {
    func isPalindrome(_ x: Int) -> Bool {
        if x < 0 {
            return false
        }

        var reverse = 0
        var value = x

        while value != 0 {
            reverse = (10 * reverse) + (value % 10)
            value = value / 10
        }

        if x == reverse {
            return true
        } else {
            return false
        }
    }
}
