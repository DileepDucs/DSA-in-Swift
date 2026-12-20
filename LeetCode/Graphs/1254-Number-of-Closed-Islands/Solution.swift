// LeetCode 1254 - Number of Closed Islands
// Difficulty: Medium
// Approach: Depth-First Search (DFS)
// Time Complexity: O(m × n)
// Space Complexity: O(m × n)

class Solution {

    func closedIsland(_ grid: [[Int]]) -> Int {

        if grid.isEmpty || grid[0].isEmpty {
            return 0
        }

        var mutGrid = grid
        var resultCount = 0

        let rows = grid.count
        let columns = grid[0].count

        for row in 0..<rows {
            for column in 0..<columns {

                if mutGrid[row][column] == 0 {

                    var isClosed = true

                    dfsTraversal(
                        mutGrid: &mutGrid,
                        row,
                        column,
                        isClosed: &isClosed
                    )

                    if isClosed {
                        resultCount += 1
                    }
                }
            }
        }

        return resultCount
    }

    // MARK: - DFS Traversal

    private func dfsTraversal(
        mutGrid: inout [[Int]],
        _ row: Int,
        _ column: Int,
        isClosed: inout Bool
    ) {
        let rows = mutGrid.count
        let columns = mutGrid[0].count

        guard row >= 0 && column >= 0,
              row < rows, column < columns,
              mutGrid[row][column] == 0 else {
            return
        }

        // Check whether land touches the boundary
        if row == 0 || column == 0 ||
           row == rows - 1 || column == columns - 1 {
            isClosed = false
        }

        // Mark as visited
        mutGrid[row][column] = 1

        // Explore all four directions
        dfsTraversal(mutGrid: &mutGrid, row + 1, column, isClosed: &isClosed)
        dfsTraversal(mutGrid: &mutGrid, row - 1, column, isClosed: &isClosed)
        dfsTraversal(mutGrid: &mutGrid, row, column + 1, isClosed: &isClosed)
        dfsTraversal(mutGrid: &mutGrid, row, column - 1, isClosed: &isClosed)
    }
}
