# 207. Course Schedule

| Property | Details |
|----------|---------|
| Difficulty | 🟡 Medium |
| Language | Swift |
| Topic | Graph, BFS, Topological Sort |
| Algorithm | Kahn's Algorithm |

🔗 [LeetCode Problem](https://leetcode.com/problems/course-schedule/)

💻 [Swift Solution](./Solution.swift)

---

## 1. Problem Statement

There are `numCourses` courses numbered from `0` to `numCourses - 1`.

Each prerequisite pair `[a, b]` means that course `b` must be completed before taking course `a`.

Return `true` if all courses can be completed. Otherwise, return `false`.

---

## 2. Examples

### Example 1

```swift
Input: numCourses = 2
prerequisites = [[1, 0]]

Output: true
```

Course 0 must be completed before Course 1.

```mermaid
graph LR
    A[0] --> B[1]
```

### Example 2

```swift
Input: numCourses = 2
prerequisites = [[1, 0], [0, 1]]

Output: false
```

Both courses depend on each other, creating a cycle.

```mermaid
graph LR
    A[0] --> B[1]
    B --> A
```

---

## 3. Key Trick 💡

The problem is about detecting a cycle in a directed graph.

- No cycle → All courses can be completed.
- Cycle exists → All courses cannot be completed.

### Remember the direction

```swift
[course, prerequisite]

[1, 0]
```

Always create an edge from prerequisite to course.

```swift
graph.addEdge(prerequisite, course, bidirectional: false)
indegree[course] += 1
```

### What is Indegree?

Indegree is the number of incoming edges to a node.

In this problem, it represents the number of remaining prerequisites.

| Indegree | Meaning |
|----------|---------|
| 0 | Ready to take the course |
| 1 | One prerequisite remaining |
| 2 | Two prerequisites remaining |

**Remember: Zero indegree means ready to process.**

---

## 4. Approach – Kahn's Algorithm (BFS)

1. Create a directed graph using an adjacency list.
2. Calculate the indegree of every course.
3. Enqueue all courses having zero indegree.
4. Dequeue a course and increment the completed count.
5. Decrease the indegree of its neighboring courses.
6. Enqueue neighbors whose indegree becomes zero.
7. Repeat until the queue becomes empty.
8. Compare completed courses with the total number of courses.

```swift
return completed == numCourses
```

---

## 5. Dry Run

### Input

```swift
numCourses = 4
prerequisites = [[1,0], [2,0], [3,1], [3,2]]
```

### Graph Representation

```mermaid
graph TD
    A[0] --> B[1]
    A --> C[2]
    B --> D[3]
    C --> D
```

### Adjacency List

```swift
0: [1, 2]
1: [3]
2: [3]
3: []
```

### Initial Indegree

```swift
indegree = [0, 1, 1, 2]
```

### BFS Traversal

| Step | Processed | Queue | Indegree | Completed |
|------|-----------|-------|----------|-----------|
| Initial | - | [0] | [0,1,1,2] | 0 |
| 1 | 0 | [1,2] | [0,0,0,2] | 1 |
| 2 | 1 | [2] | [0,0,0,1] | 2 |
| 3 | 2 | [3] | [0,0,0,0] | 3 |
| 4 | 3 | [] | [0,0,0,0] | 4 |

### Final Result

```swift
completed = 4
numCourses = 4

return 4 == 4 // true
```

✅ All courses can be completed.

---

## 6. How Does It Detect a Cycle?

### Input

```swift
numCourses = 3
prerequisites = [[1,0], [2,1], [0,2]]
```

```mermaid
graph LR
    A[0] --> B[1]
    B --> C[2]
    C --> A
```

```swift
indegree = [1, 1, 1]
queue = []
completed = 0
```

Every course has a prerequisite, so no course can be processed.

```swift
return 0 == 3 // false
```

❌ A cycle exists.

---

## 7. Complexity Analysis

Where:

- V = Number of courses (Vertices)
- E = Number of prerequisites (Edges)

| Operation | Time Complexity |
|-----------|-----------------|
| Build Graph | O(E) |
| Initialize Indegree | O(V) |
| Traverse Edges | O(E) |
| Queue removals using removeFirst() | O(V²) worst case |

| Complexity | Current Solution | Optimized Solution |
|------------|------------------|--------------------|
| Time | O(V² + E) | O(V + E) |
| Space | O(V + E) | O(V + E) |

### Swift Optimization

Swift's Array.removeFirst() takes O(n) time because the remaining elements are shifted.

Using a head index avoids shifting elements.

```swift
var queue = [Int]()
var head = 0

while head < queue.count {
    let current = queue[head]
    head += 1

    // Process neighbors
}
```

This reduces dequeue time to O(1).

---

## 8. Edge Cases

| numCourses | Prerequisites | Output |
|------------|---------------|--------|
| 1 | [] | true |
| 2 | [[1,0]] | true |
| 2 | [[1,0],[0,1]] | false |
| 3 | [] | true |
| 3 | [[1,0],[0,1]] | false |
| 1 | [[0,0]] | false |

---

## 9. Interview Explanation 🎯

I used Kahn's Algorithm, which is a BFS-based topological sorting algorithm.

First, I built a directed graph and calculated the indegree of each course.

I added all courses with zero indegree to a queue because they have no pending prerequisites.

While processing each course, I decreased the indegree of its dependent courses.

Whenever a course's indegree became zero, I added it to the queue.

Finally, if the number of completed courses equals the total number of courses, the graph has no cycle and all courses can be completed.

---

## 10. Key Takeaways

- Topological sorting works on Directed Acyclic Graphs (DAGs).
- Kahn's Algorithm uses BFS and indegree.
- Zero indegree means no pending dependencies.
- Each processed edge reduces indegree by one.
- Unprocessed courses indicate the presence of a cycle.

### Quick Revision

**Build Graph → Calculate Indegree → Enqueue Zero Indegree → BFS → Count Completed → Detect Cycle**

---

## Related Problems

- [210. Course Schedule II](https://leetcode.com/problems/course-schedule-ii/)
- [802. Find Eventual Safe States](https://leetcode.com/problems/find-eventual-safe-states/)
- [1462. Course Schedule IV](https://leetcode.com/problems/course-schedule-iv/)
