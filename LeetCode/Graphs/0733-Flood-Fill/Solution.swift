// LeetCode 733 - Flood Fill
// Difficulty: Easy
// Topics: Graph, DFS, Matrix
// https://leetcode.com/problems/flood-fill/
//
// Approach: Recursive Depth-First Search (DFS)
//
// Time Complexity: O(m * n)
// Space Complexity: O(m * n) - Recursion Stack
//
// Where m is the number of rows and n is the number of columns.

class Solution {

    func floodFill(_ image: [[Int]], _ sr: Int, _ sc: Int, _ color: Int) -> [[Int]] {

        // Handle empty image
        if image.isEmpty || image[0].isEmpty {
            return image
        }

        let rows = image.count
        let columns = image[0].count

        // Validate starting coordinates
        guard sr >= 0 && sc >= 0 && sr < rows && sc < columns else {
            return image
        }

        let originalColor = image[sr][sc]

        // Avoid unnecessary traversal and infinite recursion
        if originalColor == color {
            return image
        }

        var mutableImage = image

        // Start DFS from the given pixel
        dfsTraversal(&mutableImage, sr, sc, originalColor, color)

        return mutableImage
    }

    // MARK: - DFS Traversal

    private func dfsTraversal(_ image: inout [[Int]],
                              _ sr: Int,
                              _ sc: Int,
                              _ originalColor: Int,
                              _ color: Int) {

        // Validate boundaries and check the original color
        guard sr >= 0 && sc >= 0 &&
              sr < image.count && sc < image[0].count &&
              image[sr][sc] == originalColor else {
            return
        }

        // Update the color and mark the pixel as visited
        image[sr][sc] = color

        // Explore all four adjacent pixels
        dfsTraversal(&image, sr + 1, sc, originalColor, color) // Down
        dfsTraversal(&image, sr - 1, sc, originalColor, color) // Up
        dfsTraversal(&image, sr, sc + 1, originalColor, color) // Right
        dfsTraversal(&image, sr, sc - 1, originalColor, color) // Left
    }
}
