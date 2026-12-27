# DSA in Swift · 30 Problem-Solving Patterns

Learn when to use each pattern, practise it in Swift and compare time and space complexity.

**79 exercises** · 24 completed · 55 to review or solve

Checked boxes mark completed exercises. Each exercise counts once, even when several patterns apply.

## Explore by topic

| Topic | Patterns |
| --- | --- |
| Arrays and search | [1. Two pointers](#1-two-pointers) · [2. Sliding window](#2-sliding-window) · [3. Fast and slow pointers](#3-fast-and-slow-pointers) · [4. Binary search](#4-binary-search) · [5. Prefix sum](#5-prefix-sum) · [6. Hashing with maps and sets](#6-hashing-with-maps-and-sets) |
| Lists and traversal | [7. Linked lists](#7-linked-lists) · [8. Depth-first search](#8-depth-first-search) · [9. Breadth-first search](#9-breadth-first-search) · [10. Backtracking](#10-backtracking) |
| Dynamic programming | [11. DP with memoization](#11-dp-with-memoization) · [12. DP with tabulation](#12-dp-with-tabulation) · [13. Knapsack DP](#13-knapsack-dp) · [14. Longest increasing subsequence](#14-longest-increasing-subsequence) · [15. Interval DP](#15-interval-dp) |
| Greedy and graphs | [16. Greedy algorithms](#16-greedy-algorithms) · [17. Union-Find (DSU)](#17-union-find-dsu) · [18. Topological sort](#18-topological-sort) · [23. Dijkstra’s algorithm](#23-dijkstras-algorithm) · [28. Multi-source BFS](#28-multi-source-bfs) · [29. Graph shortest paths](#29-graph-shortest-paths) |
| Data structures | [19. Heap and priority queue](#19-heap-and-priority-queue) · [20. Monotonic stack](#20-monotonic-stack) · [21. Trie](#21-trie) · [24. Advanced trees](#24-advanced-trees) · [25. Segment and Fenwick trees](#25-segment-and-fenwick-trees) · [30. Design data structures](#30-design-data-structures) |
| Bits, intervals and strings | [22. Bit manipulation](#22-bit-manipulation) · [26. Sweep line](#26-sweep-line) · [27. String matching](#27-string-matching) |

## 1. Two pointers

Use two pointers to traverse an array, string or linked list efficiently.
Depending on the problem, move them in opposite directions, the same direction or at different speeds.

- [x] [167 · Two Sum II - Input Array Is Sorted](https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/)
- [x] [11 · Container With Most Water](https://leetcode.com/problems/container-with-most-water/)
- [x] [125 · Valid Palindrome](https://leetcode.com/problems/valid-palindrome/)
- [x] [283 · Move Zeroes](https://leetcode.com/problems/move-zeroes/)
- [x] [26 · Remove Duplicates from Sorted Array](https://leetcode.com/problems/remove-duplicates-from-sorted-array/)
- [x] [88 · Merge Sorted Array](https://leetcode.com/problems/merge-sorted-array/)
- [x] [680 · Valid Palindrome II](https://leetcode.com/problems/valid-palindrome-ii/)
- [x] [141 · Linked List Cycle](https://leetcode.com/problems/linked-list-cycle/)
- [x] [15 · 3Sum](https://leetcode.com/problems/3sum/)
- [ ] [16 · 3Sum Closest](https://leetcode.com/problems/3sum-closest/)
- [x] [42 · Trapping Rain Water](https://leetcode.com/problems/trapping-rain-water/)

## 2. Sliding window

For a fixed length k, add the incoming value and subtract the outgoing one. If length is unrestricted, review Kadane’s algorithm for LC 53 separately.

- [x] [3 · Longest Substring Without Repeating Characters](https://leetcode.com/problems/longest-substring-without-repeating-characters/)
- [x] Maximum sum of a subarray of length `k`
- [x] [76 · Minimum Window Substring](https://leetcode.com/problems/minimum-window-substring/)

## 3. Fast and slow pointers

Use two speeds to detect a cycle or locate the middle. Test both even and odd lengths.

- [x] [141 · Linked List Cycle](https://leetcode.com/problems/linked-list-cycle/)
- [x] [202 · Happy Number](https://leetcode.com/problems/happy-number/)
- [x] [876 · Middle of the Linked List](https://leetcode.com/problems/middle-of-the-linked-list/)

## 4. Binary search

State which half you can discard. For Koko, search for the smallest feasible speed.

- [x] [33 · Search in Rotated Sorted Array](https://leetcode.com/problems/search-in-rotated-sorted-array/)
- [x] [875 · Koko Eating Bananas](https://leetcode.com/problems/koko-eating-bananas/)
- [x] [162 · Find Peak Element](https://leetcode.com/problems/find-peak-element/)

[Video 1](https://www.youtube.com/watch?v=sjRwKlbZaII)

## 5. Prefix sum

For LC 560, start with `counts = [0: 1]`. Look up `prefixSum - k` before recording the current sum. The dictionary can use O(n) space. For LC 303, store prefix sums for O(1) range queries.

- [x] [560 · Subarray Sum Equals K](https://leetcode.com/problems/subarray-sum-equals-k/)
- [x] [303 · Range Sum Query - Immutable](https://leetcode.com/problems/range-sum-query-immutable/)

[Video 1](https://www.youtube.com/watch?v=2pndAmo_sMA) · [Video 2](https://www.youtube.com/watch?v=KDH4mhFVvHw&t=1742s)

## 6. Hashing with maps and sets

Choose a key that represents the match. In LC 128, start counting only when the predecessor is absent.

- [x] [1 · Two Sum](https://leetcode.com/problems/two-sum/)
- [x] [49 · Group Anagrams](https://leetcode.com/problems/group-anagrams/)
- [x] [128 · Longest Consecutive Sequence](https://leetcode.com/problems/longest-consecutive-sequence/)

[Video 1](https://www.youtube.com/watch?v=P6RZZMu_maU)

## 7. Linked lists

Save `next` before rewiring links. For LRU, pair a dictionary with a doubly linked list and test capacity one.

- [ ] [206 · Reverse Linked List](https://leetcode.com/problems/reverse-linked-list/)
- [ ] [21 · Merge Two Sorted Lists](https://leetcode.com/problems/merge-two-sorted-lists/)
- [ ] [146 · LRU Cache](https://leetcode.com/problems/lru-cache/)

## 8. Depth-first search

Mark each node on discovery. For cloning, record the copy before visiting neighbors to handle cycles. In Swift, use an explicit stack for deep grids.

- [ ] [112 · Path Sum](https://leetcode.com/problems/path-sum/)
- [x] [200 · Number of Islands](https://leetcode.com/problems/number-of-islands/)
- [ ] [133 · Clone Graph](https://leetcode.com/problems/clone-graph/)
- [x] [733 · Flood Fill](https://leetcode.com/problems/flood-fill/)
- [x] [1254 · Number of Closed Islands](https://leetcode.com/problems/number-of-closed-islands/)
- [x] [2685 · Count the Number of Complete Components](https://leetcode.com/problems/count-the-number-of-complete-components/)
- [x] [1971 · Find if Path Exists in Graph](https://leetcode.com/problems/find-if-path-exists-in-graph/)

## 9. Breadth-first search

Process one layer at a time for unweighted distances. In Swift, advance a queue head index to avoid repeated `Array.removeFirst()`.

- [ ] [102 · Binary Tree Level Order Traversal](https://leetcode.com/problems/binary-tree-level-order-traversal/)
- [ ] [1091 · Shortest Path in Binary Matrix](https://leetcode.com/problems/shortest-path-in-binary-matrix/)
- [ ] [994 · Rotting Oranges](https://leetcode.com/problems/rotting-oranges/)

## 10. Backtracking

Choose, recurse and undo. Track the start index to avoid generating duplicate combinations.

- [ ] [51 · N-Queens](https://leetcode.com/problems/n-queens/)
- [ ] [78 · Subsets](https://leetcode.com/problems/subsets/)
- [ ] [39 · Combination Sum](https://leetcode.com/problems/combination-sum/)

## 11. DP with memoization

Define a recursive state, base cases and cache key. For Coin Change, cache impossible amounts too.

- [ ] [509 · Fibonacci Number](https://leetcode.com/problems/fibonacci-number/)
- [ ] [322 · Coin Change](https://leetcode.com/problems/coin-change/)
- [ ] [139 · Word Break](https://leetcode.com/problems/word-break/)

## 12. DP with tabulation

Fill smaller states first. For House Robber, retain only the last two values. Compare the full table with the rolling version.

- [ ] [1143 · Longest Common Subsequence](https://leetcode.com/problems/longest-common-subsequence/)
- [ ] [198 · House Robber](https://leetcode.com/problems/house-robber/)
- [ ] 0/1 Knapsack

## 13. Knapsack DP

For 0/1 choices, iterate capacity backward so the current item cannot be reused. For partition, reject odd totals first.

- See [12. DP with tabulation](#12-dp-with-tabulation) — 0/1 Knapsack
- [ ] [416 · Partition Equal Subset Sum](https://leetcode.com/problems/partition-equal-subset-sum/)

## 14. Longest increasing subsequence

Maintain the smallest tail for each subsequence length. Sort equal-width envelopes by descending height.

- [ ] [300 · Longest Increasing Subsequence](https://leetcode.com/problems/longest-increasing-subsequence/)
- [ ] [354 · Russian Doll Envelopes](https://leetcode.com/problems/russian-doll-envelopes/)

## 15. Interval DP

Solve short intervals first. Try each possible last balloon or matrix split and combine both sides.

- [ ] [312 · Burst Balloons](https://leetcode.com/problems/burst-balloons/)
- [ ] Matrix Chain Multiplication

## 16. Greedy algorithms

Identify the local choice and prove why it preserves a valid solution. For activity selection, take the earliest finish.

- [ ] [55 · Jump Game](https://leetcode.com/problems/jump-game/)
- [ ] Activity Selection
- [ ] [134 · Gas Station](https://leetcode.com/problems/gas-station/)

## 17. Union-Find (DSU)

Compress paths, merge by size and skip edges whose endpoints already share a root. Practice Kruskal on LC 1584.

- [ ] [1584 · Min Cost to Connect All Points](https://leetcode.com/problems/min-cost-to-connect-all-points/)
- [ ] [547 · Number of Provinces](https://leetcode.com/problems/number-of-provinces/)

## 18. Topological sort

For Kahn’s algorithm, enqueue zero-indegree nodes and count processed nodes. In Alien Dictionary, also reject invalid prefixes.

- [x] [207 · Course Schedule](https://leetcode.com/problems/course-schedule/)
- [ ] [269 · Alien Dictionary](https://leetcode.com/problems/alien-dictionary/) · Premium

## 19. Heap and priority queue

Keep a min-heap of size k for the largest k elements. For the median, balance two heaps. Compare heap and sorting approaches for LC 347.

- [ ] [215 · Kth Largest Element in an Array](https://leetcode.com/problems/kth-largest-element-in-an-array/)
- [ ] [23 · Merge k Sorted Lists](https://leetcode.com/problems/merge-k-sorted-lists/)
- [ ] [295 · Find Median from Data Stream](https://leetcode.com/problems/find-median-from-data-stream/)
- [x] [347 · Top K Frequent Elements](https://leetcode.com/problems/top-k-frequent-elements/)

## 20. Monotonic stack

Store indices of unresolved elements. Decide whether equal heights remain on the stack before implementing.

- [ ] [84 · Largest Rectangle in Histogram](https://leetcode.com/problems/largest-rectangle-in-histogram/)
- [ ] [739 · Daily Temperatures](https://leetcode.com/problems/daily-temperatures/)

## 21. Trie

Follow one branch per character. For wildcard search, explore all children only at a dot.

- [ ] [211 · Design Add and Search Words Data Structure](https://leetcode.com/problems/design-add-and-search-words-data-structure/)
- [ ] [642 · Design Search Autocomplete System](https://leetcode.com/problems/design-search-autocomplete-system/) · Premium
- [ ] [212 · Word Search II](https://leetcode.com/problems/word-search-ii/)

## 22. Bit manipulation

Use XOR cancellation for pairs. For a positive power of two, clearing its lowest set bit leaves zero.

- [ ] [136 · Single Number](https://leetcode.com/problems/single-number/)
- [ ] [268 · Missing Number](https://leetcode.com/problems/missing-number/)
- [ ] [231 · Power of Two](https://leetcode.com/problems/power-of-two/)

## 23. Dijkstra’s algorithm

Use a min-heap for nonnegative weights. For flights, track edges used as well as cost. A single best cost per city can discard valid routes.

- [ ] [743 · Network Delay Time](https://leetcode.com/problems/network-delay-time/)
- [ ] [787 · Cheapest Flights Within K Stops](https://leetcode.com/problems/cheapest-flights-within-k-stops/)

## 24. Advanced trees

Decide what each recursive call returns. For BST validation, pass down ancestor bounds, not just the parent value.

- [ ] [236 · Lowest Common Ancestor of a Binary Tree](https://leetcode.com/problems/lowest-common-ancestor-of-a-binary-tree/)
- [ ] [543 · Diameter of Binary Tree](https://leetcode.com/problems/diameter-of-binary-tree/)
- [ ] [98 · Validate Binary Search Tree](https://leetcode.com/problems/validate-binary-search-tree/)

## 25. Segment and Fenwick trees

Practice updates and range queries together. LC 307 changes values, unlike LC 303. For LC 315, compress ranks before counting.

- [ ] [307 · Range Sum Query - Mutable](https://leetcode.com/problems/range-sum-query-mutable/)
- [ ] [315 · Count of Smaller Numbers After Self](https://leetcode.com/problems/count-of-smaller-numbers-after-self/)

## 26. Sweep line

Sort start and end events. For meeting rooms, release a room before allocating another at the same time.

- [ ] [253 · Meeting Rooms II](https://leetcode.com/problems/meeting-rooms-ii/) · Premium
- [ ] [218 · The Skyline Problem](https://leetcode.com/problems/the-skyline-problem/)

## 27. String matching

Build the KMP prefix table or use a rolling hash and verify matches. In Swift, use UTF-8 bytes for these ASCII inputs.

- [ ] [28 · Find the Index of the First Occurrence in a String](https://leetcode.com/problems/find-the-index-of-the-first-occurrence-in-a-string/)
- [ ] [686 · Repeated String Match](https://leetcode.com/problems/repeated-string-match/)

## 28. Multi-source BFS

Enqueue all sources at distance zero. For oranges, count fresh cells and check for unreachable ones.

- [ ] [286 · Walls and Gates](https://leetcode.com/problems/walls-and-gates/) · Premium
- See [9. Breadth-first search](#9-breadth-first-search) — [994 · Rotting Oranges](https://leetcode.com/problems/rotting-oranges/)

## 29. Graph shortest paths

Compare Dijkstra on LC 743, bounded Bellman–Ford on LC 787 and Floyd–Warshall on LC 1334. For k stops, relax from a snapshot for k + 1 rounds.

- See [23. Dijkstra’s algorithm](#23-dijkstras-algorithm) — [743 · Network Delay Time](https://leetcode.com/problems/network-delay-time/)
- See [23. Dijkstra’s algorithm](#23-dijkstras-algorithm) — [787 · Cheapest Flights Within K Stops](https://leetcode.com/problems/cheapest-flights-within-k-stops/)
- [ ] [1334 · Find the City With the Smallest Number of Neighbors at a Threshold Distance](https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/)

## 30. Design data structures

Write down each operation’s complexity and invariants. For RandomizedSet, swap the removed element with the last and update its index.

- See [7. Linked lists](#7-linked-lists) — [146 · LRU Cache](https://leetcode.com/problems/lru-cache/)
- [ ] [460 · LFU Cache](https://leetcode.com/problems/lfu-cache/)
- [ ] [155 · Min Stack](https://leetcode.com/problems/min-stack/)
- [ ] [380 · Insert Delete GetRandom O(1)](https://leetcode.com/problems/insert-delete-getrandom-o1/)

## Extra practice

[13 · Roman to Integer](https://leetcode.com/problems/roman-to-integer/) · String parsing
