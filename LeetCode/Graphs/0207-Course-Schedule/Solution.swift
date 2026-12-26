// LeetCode 207 - Course Schedule
// Difficulty: Medium
// Approach: BFS + Topological Sort (Kahn's Algorithm)
// Problem: https://leetcode.com/problems/course-schedule/
//
// Key Trick:
// If all courses can be processed using BFS, there is no cycle.
// Otherwise, a cycle exists and completing all courses is impossible.

class Solution {

    func canFinish(_ numCourses: Int, _ prerequisites: [[Int]]) -> Bool {

        let graph = Graph()

        // Indegree represents the number of prerequisites
        // required to complete each course.
        var indegree = [Int](repeating: 0, count: numCourses)

        // Step 1: Build the directed graph and calculate indegree.
        for pair in prerequisites {

            let course = pair[0]
            let prerequisite = pair[1]

            // Example: [1, 0] means complete course 0 before course 1.
            // Direction: 0 -> 1
            graph.addEdge(prerequisite, course, bidirectional: false)

            // Increase the prerequisite count for the course.
            indegree[course] += 1
        }

        // Step 2: Perform BFS to detect a cycle.
        return bfs(graph: graph, indegree: indegree)
    }

    func bfs(graph: Graph, indegree: [Int]) -> Bool {

        var indegree = indegree
        var queue = Queue<Int>()
        var completed = 0

        // Step 3: Enqueue all courses with zero prerequisites.
        // These courses can be completed immediately.
        for node in 0..<indegree.count {
            if indegree[node] == 0 {
                queue.enqueue(node)
            }
        }

        // Step 4: Process courses using BFS.
        while !queue.isEmpty {

            guard let current = queue.dequeue() else { break }

            // Mark the current course as completed.
            completed += 1

            // Find all courses dependent on the current course.
            if let neighbors = graph.adjacencyList[current] {

                for neighbor in neighbors {

                    // One prerequisite has been completed.
                    indegree[neighbor] -= 1

                    // If all prerequisites are completed,
                    // the course is ready to be processed.
                    if indegree[neighbor] == 0 {
                        queue.enqueue(neighbor)
                    }
                }
            }
        }

        // Step 5: Check whether all courses were completed.
        // completed == numCourses -> No cycle -> true
        // completed < numCourses  -> Cycle exists -> false
        return completed == indegree.count
    }
}

// MARK: - Graph Implementation

class Graph {

    // Adjacency list representation of the graph.
    var adjacencyList = [Int: [Int]]()

    func addEdge(_ u: Int, _ v: Int, bidirectional: Bool) {

        // Initialize the source vertex if it does not exist.
        if adjacencyList[u] == nil {
            adjacencyList[u] = [Int]()
        }

        // Initialize the destination vertex if it does not exist.
        if adjacencyList[v] == nil {
            adjacencyList[v] = [Int]()
        }

        // Add a directed edge from u to v.
        adjacencyList[u]?.append(v)

        // Add the reverse edge for an undirected graph.
        if bidirectional {
            adjacencyList[v]?.append(u)
        }
    }
}

// MARK: - Generic Queue Implementation (FIFO)

struct Queue<T> {

    private var array = [T]()

    // Insert an element at the end of the queue.
    // Amortized time complexity: O(1)
    mutating func enqueue(_ element: T) {
        array.append(element)
    }

    // Remove and return the first element.
    // Time complexity: O(n) due to element shifting.
    mutating func dequeue() -> T? {
        guard !array.isEmpty else { return nil }
        return array.removeFirst()
    }

    // Return the first element without removing it.
    func peek() -> T? {
        return array.first
    }

    // Check whether the queue is empty.
    var isEmpty: Bool {
        return array.isEmpty
    }

    // Return the total number of elements.
    var count: Int {
        return array.count
    }
}

// MARK: - Complexity Analysis

// V = Number of courses (Vertices)
// E = Number of prerequisites (Edges)
//
// Time Complexity: O(V² + E)
// - Graph construction: O(E)
// - Indegree initialization: O(V)
// - Processing all edges: O(E)
// - Array.removeFirst() across all courses: O(V²) worst case
//
// Space Complexity: O(V + E)
// - Adjacency list: O(V + E)
// - Indegree array: O(V)
// - Queue: O(V)
//
// Optimization:
// Using a head-index-based queue reduces the overall
// time complexity to O(V + E).
