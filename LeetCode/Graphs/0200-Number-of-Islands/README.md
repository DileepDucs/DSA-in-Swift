# 200. Number of Islands

![Difficulty](https://img.shields.io/badge/Medium-orange)
![Swift](https://img.shields.io/badge/Swift-FA7343?logo=swift&logoColor=white)
![DFS](https://img.shields.io/badge/DFS-blue)
![Graph](https://img.shields.io/badge/Graph-purple)

[LeetCode Problem](https://leetcode.com/problems/number-of-islands/) ·
[Swift Solution](./Solution.swift) ·
[All Solutions](../../../README.md#leetcode-solutions)

## Problem Statement

Given a binary grid containing land (`"1"`) and water (`"0"`),
find the total number of islands.

Land cells are connected horizontally or vertically.
Diagonal connections are excluded.

## Example

```swift
let grid: [[Character]] = [
    ["1","1","0","0","0"],
    ["1","1","0","0","0"],
    ["0","0","1","0","0"],
    ["0","0","0","1","1"]
]

// Output: 3
```

## Visual Explanation

| | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| 0 | 🟩 | 🟩 | 🌊 | 🌊 | 🌊 |
| 1 | 🟩 | 🟩 | 🌊 | 🌊 | 🌊 |
| 2 | 🌊 | 🌊 | 🟨 | 🌊 | 🌊 |
| 3 | 🌊 | 🌊 | 🌊 | 🟥 | 🟥 |

- 🟩 Island 1
- 🟨 Island 2
- 🟥 Island 3
- 🌊 Water

## Intuition

Each land cell represents a node in a graph.

Adjacent land cells are connected by edges.
Each island represents a connected component.

The problem can therefore be solved by counting
connected components using Depth-First Search (DFS).

## Approach

1. Traverse the entire grid.
2. Whenever an unvisited land cell is found, increment
   the island count.
3. Perform DFS to explore all connected land cells.
4. Mark visited cells as water.
5. Continue until the entire grid has been processed.

## Why Mark Cells as Visited?

```swift
grid[row][column] = "0"
```

This prevents repeated traversal, infinite recursion
and duplicate island counting.

It also avoids maintaining a separate visited matrix.

## Complexity Analysis

| Complexity | Value |
|------------|-------|
| Time | O(m × n) |
| Space | O(m × n) |

Each land cell is processed at most once.

In the worst case, the recursion stack can grow
to the total number of cells in the grid.

## Swift-Specific Considerations

Swift arrays use Copy-on-Write (COW).

Creating a mutable copy of the input grid may initially
share storage with the original array.

Modifying the grid can cause additional memory allocation.

Using `inout` allows recursive DFS calls to modify
the same local grid.

## Alternative Approaches

| Approach | Time | Worst-Case Space |
|----------|------|------------------|
| Recursive DFS | O(m × n) | O(m × n) |
| Iterative DFS | O(m × n) | O(m × n) |
| BFS | O(m × n) | O(m × n) |

Iterative DFS can prevent call stack overflow when
processing large connected islands.

## Edge Cases

| Scenario | Expected Output |
|----------|-----------------|
| All water | 0 |
| All land | 1 |
| Single land cell | 1 |
| Single water cell | 0 |
| Two isolated diagonal land cells | 2 |

## Key Concepts

- Graph Traversal
- Depth-First Search
- Connected Components
- Flood Fill
- Matrix Traversal
- Recursion
- Swift Copy-on-Write

## Related Problems

- [695. Max Area of Island](https://leetcode.com/problems/max-area-of-island/)
- [733. Flood Fill](https://leetcode.com/problems/flood-fill/)
- [994. Rotting Oranges](https://leetcode.com/problems/rotting-oranges/)

---

[Back to Repository](../../../README.md)
