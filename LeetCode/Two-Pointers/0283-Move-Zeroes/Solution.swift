// LeetCode 283 - Move Zeroes
// Difficulty: Easy
// Approach: Two Pointers (Same Direction)
// Problem: https://leetcode.com/problems/move-zeroes/

class Solution {
    func moveZeroes(_ nums: inout [Int]) {

        // Tracks the next position for a non-zero element.
        var j = 0

        // Traverse the array to find non-zero elements.
        for i in 0..<nums.count {

            if nums[i] != 0 {

                // Move the non-zero element to its correct position.
                let temp = nums[j]
                nums[j] = nums[i]
                nums[i] = temp

                // Advance the write pointer.
                j += 1
            }
        }
    }
}

// Time Complexity: O(n) - Single traversal
// Space Complexity: O(1) - In-place modification
