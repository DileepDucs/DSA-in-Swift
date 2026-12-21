# 733. Flood Fill

![Difficulty](https://img.shields.io/badge/Difficulty-Easy-brightgreen)
![Language](https://img.shields.io/badge/Language-Swift-orange)
![Approach](https://img.shields.io/badge/Approach-DFS-blue)

## Problem Link

[LeetCode 733 - Flood Fill](https://leetcode.com/problems/flood-fill/)

## Topics

- Array
- Matrix
- Graph
- Depth-First Search (DFS)
- Recursion

## Problem Statement

Given an `m × n` integer matrix representing an image,
a starting pixel `(sr, sc)` and a new `color`, update the
starting pixel and all connected pixels having the same
original color.

Pixels are connected in four directions:

- Up
- Down
- Left
- Right

Diagonal connections are excluded.

Return the modified image after performing the flood fill.

## Example 1

### Input

```swift
image = [
    [1, 1, 1],
    [1, 1, 0],
    [1, 0, 1]
]

sr = 1
sc = 1
color = 2
```

### Visual Representation

**Before Flood Fill**

🟩🟩🟩  
🟩🟨⬜  
🟩⬜🟩  

**After Flood Fill**

🟦🟦🟦  
🟦🟦⬜  
🟦⬜🟩  

| Color | Description |
|---|---|
| 🟩 | Original color (1) |
| 🟨 | Starting pixel (1) |
| 🟦 | New color (2) |
| ⬜ | Other color (0) |

### Output

```swift
[
    [2, 2, 2],
    [2, 2, 0],
    [2, 0, 1]
]
```

### Explanation

Starting from pixel `(1, 1)`, DFS visits all connected
pixels having the original color `1` and replaces them
with `2`.

The bottom-right pixel `(2, 2)` remains unchanged because
it is only diagonally connected to the starting pixel.

## Example 2

### Input

```swift
image = [
    [0, 0, 0],
    [0, 0, 0]
]

sr = 0
sc = 0
color = 0
```

### Output

```swift
[
    [0, 0, 0],
    [0, 0, 0]
]
```

### Explanation

The original color and the new color are identical.
The algorithm returns the image immediately.

## Approach — Depth-First Search (DFS)

The problem can be treated as a graph traversal problem.

Each pixel represents a node, and its four adjacent
pixels represent potential neighbours.

Starting from the given pixel, recursively visit all
connected pixels that have the same original color.

## Algorithm

1. Handle an empty image.
2. Validate the starting coordinates.
3. Store the original color of the starting pixel.
4. Return immediately if the original and new colors are identical.
5. Create a mutable copy of the image.
6. Start DFS from the given coordinates.
7. For each visited pixel:
   - Check whether the coordinates are within bounds.
   - Check whether the pixel matches the original color.
   - Replace its color with the new color.
   - Recursively explore all four directions.
8. Return the updated image.

## Step-by-Step DFS Traversal

The implementation explores neighbours in the following order:

**Down → Up → Right → Left**

### Step 1 — Start at (1, 1)

🟩🟩🟩  
🟩🟦⬜  
🟩⬜🟩  

### Step 2 — Visit (0, 1)

🟩🟦🟩  
🟩🟦⬜  
🟩⬜🟩  

### Step 3 — Visit (0, 2)

🟩🟦🟦  
🟩🟦⬜  
🟩⬜🟩  

### Step 4 — Visit (0, 0)

🟦🟦🟦  
🟩🟦⬜  
🟩⬜🟩  

### Step 5 — Visit (1, 0)

🟦🟦🟦  
🟦🟦⬜  
🟩⬜🟩  

### Step 6 — Visit (2, 0)

🟦🟦🟦  
🟦🟦⬜  
🟦⬜🟩  

All connected pixels have now been updated.

## Swift Implementation

[View Solution.swift](./Solution.swift)

## Complexity Analysis

Let `m` represent the number of rows and `n` represent
the number of columns.

| Complexity | Worst Case |
|---|---|
| Time Complexity | O(m × n) |
| Auxiliary Space Complexity | O(m × n) |
| Additional Visited Matrix | Not required |

### Time Complexity

Each connected pixel is recolored exactly once.
For every recolored pixel, at most four neighbours
are explored.

In the worst case, all pixels belong to the same
connected component.

### Space Complexity

The recursive DFS call stack can contain up to
`m × n` calls in the worst case.

Swift's copy-on-write array semantics may also require
additional memory when modifying the image.

## Key Observations

### Why is a visited matrix unnecessary?

```swift
image[sr][sc] = color
```

Updating the pixel's color automatically marks it as
visited. Subsequent DFS calls will reject it because
it no longer matches the original color.

### Why check whether both colors are identical?

```swift
if originalColor == color {
    return image
}
```

If both colors are identical, recoloring cannot mark
pixels as visited.

This can cause infinite recursion between neighbouring
pixels.

### Why store the original color?

```swift
let originalColor = image[sr][sc]
```

The original color determines which pixels belong to
the connected component throughout traversal.

## Edge Cases

| Scenario | Expected Behaviour |
|---|---|
| Empty image | Return unchanged image |
| Single pixel | Update the pixel |
| Same original and new color | Return unchanged image |
| All pixels have the same color | Update the entire image |
| Diagonally connected pixels | Remain unchanged if otherwise disconnected |
| Starting pixel on the boundary | Explore valid neighbours |
| Invalid starting coordinates | Return unchanged image |

## Alternative Approaches

| Approach | Time | Space |
|---|---|---|
| Recursive DFS | O(m × n) | O(m × n) |
| Iterative DFS | O(m × n) | O(m × n) |
| BFS | O(m × n) | O(m × n) |

Iterative DFS and BFS avoid recursion stack overflow
for large connected components.

## Related Problems

- [200. Number of Islands](https://leetcode.com/problems/number-of-islands/)
- [695. Max Area of Island](https://leetcode.com/problems/max-area-of-island/)
- [1254. Number of Closed Islands](https://leetcode.com/problems/number-of-closed-islands/)
- [130. Surrounded Regions](https://leetcode.com/problems/surrounded-regions/)
- [1020. Number of Enclaves](https://leetcode.com/problems/number-of-enclaves/)

## Key Takeaways

- A matrix can be represented as an implicit graph.
- DFS is useful for exploring connected components.
- Recoloring can eliminate the need for a visited matrix.
- Boundary validation prevents invalid array access.
- Early returns prevent unnecessary traversal and infinite recursion.
