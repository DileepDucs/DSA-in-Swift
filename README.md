# Data Structures & Algorithms in Swift

![Swift](https://img.shields.io/badge/Swift-FA7343?style=flat&logo=swift&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=flat&logo=xcode&logoColor=white)
![LeetCode](https://img.shields.io/badge/LeetCode-FFA116?style=flat&logo=leetcode&logoColor=black)
![Status](https://img.shields.io/badge/Status-In%20Progress-brightgreen)

A collection of data structures, algorithms and LeetCode solutions
implemented in Swift, with a focus on clean code, problem-solving
patterns and performance optimization.

I maintain this repository to explore different approaches,
understand time and space complexity, and share my learning
with the Swift developer community.

[LeetCode](https://leetcode.com/u/dileepducs/) ·
[Medium](https://medium.com/@dileep.ducs) ·
[LinkedIn](https://www.linkedin.com/in/dileepj/)

---

## 📑 Table of Contents
- [LeetCode Solutions](#leetcode-solutions)
- [Data Structures](#data-structures)
- [Algorithms](#algorithms)
- [Problem-Solving Patterns](#problem-solving-patterns)
- [My Approach](#my-approach)
- [Getting Started](#getting-started)
- [Technical Articles](#technical-articles)

## 🧠 Problem-Solving Patterns

A learning roadmap covering 30 essential DSA patterns,
key techniques and practice problems in Swift.

- [Explore 30 Problem-Solving Patterns](./Patterns/README.md)

## LeetCode Solutions

A growing collection of LeetCode problems solved in Swift,
with detailed explanations, visual examples, complexity
analysis and Swift-specific implementation considerations.

Each solution can be explored independently without
opening the Xcode project.

### Graphs

| # | Problem | Difficulty | Approach | Time | Space | Solution |
|---|---|---|---|---|---|---|
| 200 | [Number of Islands](./LeetCode/Graphs/0200-Number-of-Islands/) | 🟠 Medium | DFS | O(m × n) | O(m × n) | [Swift](./LeetCode/Graphs/0200-Number-of-Islands/Solution.swift) |
| 733 | [Flood Fill](./LeetCode/Graphs/0733-Flood-Fill/) | 🟢 Easy | DFS + Recoloring | O(m × n) | O(m × n) | [Swift](./LeetCode/Graphs/0733-Flood-Fill/Solution.swift) |
| 1254 | [Number of Closed Islands](./LeetCode/Graphs/1254-Number-of-Closed-Islands/) | 🟠 Medium | DFS + Boundary Detection | O(m × n) | O(m × n) | [Swift](./LeetCode/Graphs/1254-Number-of-Closed-Islands/Solution.swift) |
| 207 | [Course Schedule](./0207-Course-Schedule/) | 🟠 Medium | BFS + Topological Sort (Kahn's Algorithm) | O(V² + E) | O(V + E) | [Swift](./0207-Course-Schedule/Solution.swift) |


### Math

| # | Problem | Difficulty | Approach | Time | Space | Solution |
|---|---------|------------|----------|------|-------|----------|
| 0009 | [Palindrome Number](https://leetcode.com/problems/palindrome-number/) | Easy | Reverse Integer | O(log n) | O(1) | [Swift](./LeetCode/Math/0009-Palindrome-Number/Solution.swift) · [Explanation](./LeetCode/Math/0009-Palindrome-Number/README.md) |
| 0013 | [Roman to Integer](https://leetcode.com/problems/roman-to-integer/) | Easy | Reverse Traversal + Switch | O(n) | O(1) | [Swift](./LeetCode/Math/0013-Roman-to-Integer/Solution.swift) · [Explanation](./LeetCode/Math/0013-Roman-to-Integer/README.md) |

### Strings

| # | Problem | Difficulty | Approach | Time | Space | Solution |
|---|---|---|---|---|---|---|
| 0008 | [String to Integer (atoi)](https://leetcode.com/problems/string-to-integer-atoi/) | 🟠 Medium | Single Pass + String Parsing | O(n) | O(1) | [Swift](LeetCode/Strings/0008-String-to-Integer-atoi/Solution.swift) · [Explanation](LeetCode/Strings/0008-String-to-Integer-atoi/README.md) |

[Browse all LeetCode solutions →](./LeetCode/)

---

## Data Structures

| # | Data Structure | Implementation |
|---|---|---|
| 01 | Array | [Swift](Datastructure/DS/ArrayDS.swift) |
| 02 | Stack | [Swift](Datastructure/DS/Stack.swift) |
| 03 | Min Stack | [Swift](Datastructure/DS/MinStack.swift) |
| 04 | Queue | [Swift](Datastructure/DS/Queue.swift) |
| 05 | Linked List | [Swift](Datastructure/DS/LinkedList.swift) |
| 06 | Doubly Linked List | [Swift](Datastructure/DS/DoublyLinkedList.swift) |
| 07 | Tree | [Swift](Datastructure/DS/Tree.swift) |
| 08 | Trie | [Swift](Datastructure/DS/Trie.swift) |
| 09 | Graph | [Swift](Datastructure/DS/Graph) |
| 10 | LRU Cache | [Swift](Datastructure/DS/LRUCache.swift) |

## Algorithms

| Category | Solutions |
|---|---|
| Array Problems | [View Code](Datastructure/DS/ArrayDS.swift) |
| String Problems | [View Code](Datastructure/DS/String.swift) |
| Dynamic Programming | [View Code](Datastructure/DS/DynamicProgramming.swift) |
| Graph Algorithms | [View Code](Datastructure/DS/Graph) |
| Number Problems | [View Code](Datastructure/DS/Number.swift) |

## Problem-Solving Patterns

Topics I am practicing and documenting:

| Pattern | Key Concepts |
|---|---|
| Hashing | Frequency counting, fast lookup |
| Two Pointers | Sorted arrays, palindrome problems |
| Sliding Window | Substrings and subarrays |
| Binary Search | Efficient searching |
| BFS | Level-order traversal, shortest paths |
| DFS | Graph traversal, connected components |
| Backtracking | Permutations and combinations |
| Dynamic Programming | Memoization and tabulation |
| Heap | Top K elements and priority queues |
| Prefix Sum | Range queries and subarray problems |
| Greedy | Locally optimal decisions |

## My Approach

For each problem, I aim to:

1. Understand the problem and constraints.
2. Identify edge cases.
3. Start with a straightforward solution.
4. Explore alternative and optimized approaches.
5. Analyze time and space complexity.
6. Write clean, readable Swift code.
7. Validate the solution with test cases.

## Getting Started

Clone the repository:

    git clone https://github.com/DileepDucs/DSA-in-Swift.git

Navigate to the project:

    cd DSA-in-Swift

Open in Xcode:

    open Datastructure.xcodeproj

## Technical Articles

I share my learning and engineering experiences on Medium,
covering topics such as:

- Data Structures and Algorithms in Swift
- Stack Implementation in Swift
- Protocol-Oriented Programming
- SOLID Principles
- Clean Architecture
- Generative AI and RAG

[Explore my Medium articles →](https://medium.com/@dileep.ducs)

---

## About Me

**Dileep Kumar Jaiswal**

Senior iOS & tvOS Engineer with 11+ years of software engineering
experience, passionate about scalable mobile architecture,
performance engineering and problem-solving.

[GitHub](https://github.com/DileepDucs) ·
[LinkedIn](https://www.linkedin.com/in/dileepj/) ·
[Medium](https://medium.com/@dileep.ducs) ·
[LeetCode](https://leetcode.com/u/dileepducs/)

---

⭐ If you find this repository helpful, consider giving it a star.
