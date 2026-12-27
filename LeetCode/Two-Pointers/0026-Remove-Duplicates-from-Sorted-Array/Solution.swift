// LeetCode 26 - Remove Duplicates from Sorted Array
// Difficulty: Easy
// Approach: Two Pointers (Same Direction)
// Problem: https://leetcode.com/problems/remove-duplicates-from-sorted-array/

class Solution {

    func removeDuplicates(_ nums: inout [Int]) -> Int {

        // Handle empty array.
        guard !nums.isEmpty else { return 0 }

        // Tracks the index of the last unique element.
        var index = 0

        // Traverse the array starting from the second element.
        for i in 1..<nums.count {

            // Check whether the current element is unique.
            if nums[index] != nums[i] {

                // Place the unique element at the next available position.
                nums[index + 1] = nums[i]

                // Update the last unique element's index.
                index += 1
            }
        }

        // Convert the zero-based index into the unique element count.
        return index + 1
    }
}

// Time Complexity: O(n) - Single traversal
// Space Complexity: O(1) - In-place modification
