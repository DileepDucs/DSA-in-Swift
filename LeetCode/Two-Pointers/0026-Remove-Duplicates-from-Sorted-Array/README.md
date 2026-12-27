# 26. Remove Duplicates from Sorted Array

| Property | Details |
|----------|---------|
| Difficulty | 🟢 Easy |
| Language | Swift |
| Approach | Two Pointers |
| Time Complexity | O(n) |
| Space Complexity | O(1) |

🔗 [LeetCode Problem](https://leetcode.com/problems/remove-duplicates-from-sorted-array/)

💻 [Swift Solution](./Solution.swift)

## Problem Statement

Remove duplicates from a sorted array in place so that each
unique element appears only once in the first `k` positions.

Return the total number `k` of unique elements.

## Example

```swift
Input:  [0, 0, 1, 1, 1, 2, 2, 3, 3, 4]
Output: 5
Array:  [0, 1, 2, 3, 4, _, _, _, _, _]
```

## Key Trick 💡

Since the array is sorted, duplicate elements are adjacent.

Compare the current element with the last unique element.
Whenever they differ, move the current element to the next
available position.

| Pointer | Responsibility |
|---------|----------------|
| i | Reads each element |
| index | Tracks the last unique element |

## Approach

1. Initialize `index = 0`.
2. Start traversal from the second element.
3. Compare `nums[index]` with `nums[i]`.
4. If different, write the element at `index + 1`.
5. Increment `index` only when a unique element is found.
6. Return `index + 1`.

## Dry Run

Input: `[1, 1, 2, 2, 3]`

| i | nums[i] | index after operation | Unique elements |
|---|---------|-----------------------|-----------------|
| Initial | 1 | 0 | [1] |
| 1 | 1 | 0 | [1] |
| 2 | 2 | 1 | [1, 2] |
| 3 | 2 | 1 | [1, 2] |
| 4 | 3 | 2 | [1, 2, 3] |

## Why Return index + 1?

Array indexing starts from zero.

```swift
index = 2
uniqueCount = index + 1 // 3
```

## Key Takeaways

- Sorted arrays group duplicate elements together.
- Compare against the last unique element.
- Avoid additional arrays or sets.
- Elements beyond the first `k` positions are irrelevant.

## Related Problems

- [283. Move Zeroes](https://leetcode.com/problems/move-zeroes/)
- [27. Remove Element](https://leetcode.com/problems/remove-element/)
- [80. Remove Duplicates from Sorted Array II](https://leetcode.com/problems/remove-duplicates-from-sorted-array-ii/)
