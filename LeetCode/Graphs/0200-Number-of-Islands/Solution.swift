//
//  Solution.swift
//  DSA-in-Swift
//
//  Author: Dileep Kumar Jaiswal
//
//  LeetCode 200 - Number of Islands
//  Difficulty: Medium
//  Approach: Depth-First Search (DFS)
//  Pattern: Connected Components / Flood Fill
//
//  Time Complexity: O(m * n)
//  Space Complexity: O(m * n)
//
//  https://leetcode.com/problems/number-of-islands/
//

class Solution {

    func numIslands(_ grid: [[Character]]) -> Int {
        guard !grid.isEmpty, !grid[0].isEmpty else {
            return 0
        }

        var grid = grid
        var islandCount = 0

        let rows = grid.count
        let columns = grid[0].count

        for row in 0..<rows {
            for column in 0..<columns {
                guard grid[row][column] == "1" else {
                    continue
                }

                islandCount += 1

                // Explore all connected land cells
                dfs(&grid, row, column, rows, columns)
            }
        }

        return islandCount
    }

    private func dfs(
        _ grid: inout [[Character]],
        _ row: Int,
        _ column: Int,
        _ rows: Int,
        _ columns: Int
    ) {
        guard row >= 0, row < rows,
              column >= 0, column < columns,
              grid[row][column] == "1" else {
            return
        }

        // Mark the current cell as visited
        grid[row][column] = "0"

        // Explore all four directions
        dfs(&grid, row + 1, column, rows, columns)
        dfs(&grid, row - 1, column, rows, columns)
        dfs(&grid, row, column + 1, rows, columns)
        dfs(&grid, row, column - 1, rows, columns)
    }
}
