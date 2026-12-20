# 1254. Number of Closed Islands

![Difficulty](https://img.shields.io/badge/Medium-orange)
![Swift](https://img.shields.io/badge/Swift-FA7343?logo=swift&logoColor=white)
![DFS](https://img.shields.io/badge/DFS-blue)
![Graph](https://img.shields.io/badge/Graph-purple)
![Matrix](https://img.shields.io/badge/Matrix-green)

🔗 [LeetCode Problem](https://leetcode.com/problems/number-of-closed-islands/) |
💻 [Swift Solution](./Solution.swift) |
📚 [All Solutions](../../../README.md#leetcode-solutions)

---

## Problem Statement

Given an `m × n` binary grid where:

- `0` represents land.
- `1` represents water.

An island is a group of land cells connected horizontally
or vertically.

A closed island is an island completely surrounded by
water, with no land cell touching the grid boundary.

Return the total number of closed islands.

## Example

```swift
let grid = [
    [1,1,1,1,1,1,1,0],
    [1,0,0,0,0,1,1,0],
    [1,0,1,0,1,1,1,0],
    [1,0,0,0,0,1,0,1],
    [1,1,1,1,1,1,1,0]
]

Output: 2
```

## Visual Explanation

| | | | | | | | |
|---|---|---|---|---|---|---|---|
| 🟦 | 🟦 | 🟦 | 🟦 | 🟦 | 🟦 | 🟦 | 🟥 |
| 🟦 | 🟩 | 🟩 | 🟩 | 🟩 | 🟦 | 🟦 | 🟥 |
| 🟦 | 🟩 | 🟦 | 🟩 | 🟦 | 🟦 | 🟦 | 🟥 |
| 🟦 | 🟩 | 🟩 | 🟩 | 🟩 | 🟦 | 🟨 | 🟦 |
| 🟦 | 🟦 | 🟦 | 🟦 | 🟦 | 🟦 | 🟦 | 🟥 |

**Legend**

- 🟦 Water
- 🟩 Closed Island 1
- 🟨 Closed Island 2
- 🟥 Boundary-connected land

**Total Closed Islands = 2**

---

## Intuition

This problem is a variation of
[200. Number of Islands](../0200-Number-of-Islands/).

While traversing an island using DFS, we need to determine
whether any connected land cell touches the grid boundary.

We maintain a Boolean flag called `isClosed`.

- Initially, assume every newly discovered island is closed.
- If any land cell touches the boundary, set `isClosed` to false.
- Continue traversing the entire island.
- Increment the result only if `isClosed` remains true.

## Approach — Depth-First Search (DFS)

1. Create a mutable copy of the input grid.
2. Traverse every cell of the grid.
3. Whenever an unvisited land cell (`0`) is found:
   - Initialize `isClosed = true`.
   - Start DFS traversal.
   - Check whether any land cell touches the boundary.
   - Mark visited land cells as water (`1`).
   - Explore all four directions.
4. After completing DFS, increment the count if the island
   is closed.
5. Return the total count.

### Boundary Condition

```swift
if row == 0 || column == 0 ||
   row == rows - 1 || column == columns - 1 {
    isClosed = false
}
```

### Four-Directional Traversal

| Direction | Coordinates |
|---|---|
| Up | `(row - 1, column)` |
| Down | `(row + 1, column)` |
| Left | `(row, column - 1)` |
| Right | `(row, column + 1)` |

## Why Mark Cells as Visited?

```swift
mutGrid[row][column] = 1
```

Marking visited land cells as water helps us:

- Prevent infinite recursion.
- Avoid processing the same cell multiple times.
- Avoid counting the same island more than once.
- Eliminate the need for a separate visited matrix.

## Common Mistake

Checking only the starting cell's boundary condition
can produce an incorrect result.

Consider the following grid.

```swift
[
    [1,1,1],
    [1,0,1],
    [1,0,1]
]
```

| | | |
|---|---|---|
| 🟦 | 🟦 | 🟦 |
| 🟦 | 🟩 | 🟦 |
| 🟦 | 🟥 | 🟦 |

The starting cell `(1, 1)` is inside the grid.

However, it is connected to `(2, 1)`, which touches
the bottom boundary.

**Expected Output = 0**

The boundary condition must be evaluated for every
land cell in the connected component.

## Why Continue DFS After Finding a Boundary?

Even after setting `isClosed = false`, DFS must continue
exploring the remaining connected land cells.

Returning immediately could leave some cells unvisited,
causing them to be counted as separate islands during
subsequent iterations.

---

## Complexity Analysis

Let `m` be the number of rows and `n` be the number
of columns.

| Complexity | Value |
|---|---|
| Time Complexity | O(m × n) |
| Space Complexity | O(m × n) |
| Recursion Stack | O(m × n) worst case |

### Time Complexity

Every cell is examined during grid traversal, and each
land cell is marked as visited only once.

### Space Complexity

The mutable grid copy requires up to O(m × n) space.

In the worst case, DFS recursion can also reach a depth
of O(m × n).

## Swift-Specific Considerations

### 1. Copy-on-Write

```swift
var mutGrid = grid
```

Swift arrays use copy-on-write semantics, allowing
modification of the local grid while preserving the
original input.

### 2. Using inout Parameters

```swift
mutGrid: inout [[Int]]
isClosed: inout Bool
```

Using `inout` allows recursive calls to update the same
mutable grid and Boolean flag.

### 3. Recursion Depth

Large connected islands may cause deep recursion.

Iterative DFS or BFS can be considered when handling
large grids to avoid stack overflow.

## Alternative Approaches

| Approach | Time | Space |
|---|---|---|
| Recursive DFS with Boolean Flag | O(m × n) | O(m × n) |
| Boundary Flood Fill | O(m × n) | O(m × n) |
| Iterative DFS | O(m × n) | O(m × n) |
| BFS | O(m × n) | O(m × n) |

## Edge Cases

| Scenario | Expected Output |
|---|---|
| Empty grid | 0 |
| All water | 0 |
| All land | 0 |
| Single land cell in a 1 × 1 grid | 0 |
| Single row or column | 0 |
| Single enclosed land cell | 1 |
| Two separate enclosed islands | 2 |
| Island connected to the boundary | 0 |

## Number of Islands vs Number of Closed Islands

| Feature | LeetCode 200 | LeetCode 1254 |
|---|---|---|
| Land | `"1"` | `0` |
| Water | `"0"` | `1` |
| Traversal | DFS / BFS | DFS / BFS |
| Boundary validation | No | Yes |
| Count | All islands | Closed islands only |

## Key Concepts

- Graph Traversal
- Depth-First Search (DFS)
- Connected Components
- Flood Fill
- Matrix Traversal
- Boundary Detection
- Recursion
- Swift Copy-on-Write
- Swift inout Parameters

## Related Problems

- [200. Number of Islands](../0200-Number-of-Islands/)
- [695. Max Area of Island](https://leetcode.com/problems/max-area-of-island/)
- [733. Flood Fill](https://leetcode.com/problems/flood-fill/)
- [1020. Number of Enclaves](https://leetcode.com/problems/number-of-enclaves/)
- [130. Surrounded Regions](https://leetcode.com/problems/surrounded-regions/)
- [827. Making A Large Island](https://leetcode.com/problems/making-a-large-island/)

---

⬅️ [Back to Repository](../../../README.md)
