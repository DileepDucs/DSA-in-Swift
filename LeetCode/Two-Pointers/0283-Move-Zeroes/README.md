# 283. Move Zeroes

| Property | Details |
|----------|---------|
| Difficulty | 🟢 Easy |
| Language | Swift |
| Approach | Two Pointers |
| Time Complexity | O(n) |
| Space Complexity | O(1) |

🔗 [LeetCode Problem](https://leetcode.com/problems/move-zeroes/)

💻 [Swift Solution](./Solution.swift)

## Problem Statement

Move all zeroes to the end of the array while maintaining
the relative order of non-zero elements.

The operation must be performed in place.

## Example

```swift
Input:  [0, 1, 0, 3, 12]
Output: [1, 3, 12, 0, 0]
```

## Key Trick 💡

Focus on moving non-zero elements to the front.
Zeroes automatically move to the end.

| Pointer | Responsibility |
|---------|----------------|
| i | Read pointer — finds non-zero elements |
| j | Write pointer — tracks the next available position |

## Approach

1. Initialize `j = 0`.
2. Traverse the array using `i`.
3. Whenever `nums[i] != 0`, swap `nums[i]` and `nums[j]`.
4. Increment `j` only after processing a non-zero element.

## Dry Run

Input: `[0, 1, 0, 3, 12]`

| i | nums[i] before swap | j (before → after) | Array after operation |
|---|---------------------|--------------------|-----------------------|
| 0 | 0 | 0 → 0 | [0, 1, 0, 3, 12] |
| 1 | 1 | 0 → 1 | [1, 0, 0, 3, 12] |
| 2 | 0 | 1 → 1 | [1, 0, 0, 3, 12] |
| 3 | 3 | 1 → 2 | [1, 3, 0, 0, 12] |
| 4 | 12 | 2 → 3 | [1, 3, 12, 0, 0] |

## Swift Learning

Swift provides a built-in method to simplify swapping.

```swift
nums.swapAt(i, j)
```

This replaces the three-line manual swap without changing
the algorithm's complexity.

## Key Takeaways

- Two pointers can move in the same direction.
- Separate reading and writing responsibilities.
- Preserve the relative order of non-zero elements.
- Modify the array in place using constant extra space.

## Related Problems

- [26. Remove Duplicates from Sorted Array](https://leetcode.com/problems/remove-duplicates-from-sorted-array/)
- [27. Remove Element](https://leetcode.com/problems/remove-element/)
