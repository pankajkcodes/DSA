# DSA & Problem Solving in Dart (my_practice)

A structured collection of Data Structures and Algorithms (DSA) theory, interview machine-coding questions, and curated practice problems (merged from LeetCode, GeeksforGeeks, and Masterji series) implemented in Dart.

---

## 📁 Repository Structure

```
lib/
├── theory/       # Conceptual blueprints, algorithm modules, data structures & Dart types
├── practice/     # Unified DSA practice problems categorized into 8 topic folders
├── interviews/   # Real-world interview problems (Simulation, Reactive Streams, Hashing)
└── main.dart     # Pure Dart CLI entry point & DSA suite runner
```

---

## 🗂️ Modules Overview

### 1. [theory](file:///E:/RSS%20Project%202026/DSA/lib/theory/README.md)
Contains core theoretical guides, complexity maps, and language deep dives:
- **[Senior & Staff Engineer Deep-Dive](file:///E:/RSS%20Project%202026/DSA/lib/theory/SENIOR_DEEP_DIVE.md)**: Dart VM Generational GC (Young Scavenger vs Old Space), 32-bit pointer compression, 64-byte L1 CPU cache lines, Boxed `List<int>` vs Unboxed `TypedData` (`Int32List`/`Uint8List`), Compact `LinkedHashMap` open-addressing table, Persistent Worker Isolates with `TransferableTypedData` zero-copy, and Dart FFI.
- **Algorithms & Patterns**: Hashing, Sliding Window, Two Pointers, Binary Search, Sorting.
- **Data Structures**: Dynamic Array (`List`) memory reallocation & Compact `HashMap` bucket mechanics.
- **Fundamentals & Dart Language**: [Data types & Records](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/01_dart_data_types.dart), [OOP & Mixins](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/02_dart_oop_and_mixins.dart), [Event Loop & Async Architecture](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/03_dart_event_loop_and_async.dart), [Error Handling & Exceptions](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/04_dart_error_handling.dart), and [DSA Preparation Roadmap & Big-O Table](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/05_dsa_roadmap.dart).

### 2. [practice](file:///E:/RSS%20Project%202026/DSA/lib/practice/README.md)
Unified DSA practice problems (42 solved problems) categorized by pattern:
- **`arrays/`**: Remove duplicates, Move zeroes (brute force & in-place optimal), Reverse array, Smaller numbers than current, Array leaders.
- **`binary_search/`**: Search insert position, First occurrence, First & last position, Number of occurrences, Count zeros, Peak element, Capacity to ship packages.
- **`hashing/`**: Two sum, Contains duplicate, First non-repeating character, Intersection of two arrays, Maximum frequency word, Check equal arrays, Longest consecutive sequence, Duplicate elements & indices.
- **`math/`**: Missing number, Palindrome check, Factorial, All divisors, N-th Fibonacci, K-th digit of $a^b$.
- **`sliding_window/`**: Longest substring without repeating characters (Optimal & Brute Force).
- **`stack/`**: Daily temperatures (next greater element), Final prices with special discount (next smaller element).
- **`strings/`**: Reverse words in a dot-separated string.
- **`two_pointers/`**: Container with most water.

### 3. [interviews](file:///E:/RSS%20Project%202026/DSA/lib/interviews/README.md)
Technical interview machine coding questions categorized into:
- **`simulation/`**: Asynchronous Traffic Light Cycle Controller (`Future.delayed`).
- **`streams/`**: Reactive integer stream listening (Even/Odd color mapping).
- **`hashing/`**: Frequency counter of array elements.
