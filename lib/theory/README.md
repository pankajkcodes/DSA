# 🧠 DSA Master Dashboard: Daily Visual Revision & Cheat Sheet

A visual, high-yield reference designed for **daily 10-minute revision** before coding sessions and interviews.

---

## 🚦 Problem-Solving Decision Tree

Use this mental flowchart whenever you read a new problem to immediately identify the optimal algorithm:

```mermaid
flowchart TD
    Start["📌 Read Constraints & Problem Statement"] --> Sorted{"Is the collection SORTED or MONOTONIC?"}
    
    Sorted -- "YES" --> RangeOrPair{"Looking for target/boundary OR pair sum?"}
    RangeOrPair -- "Target / Boundary / Min-Max" --> BS["🎯 Binary Search — O(log n)<br>Exact match, Lower bound, Answer space"]
    RangeOrPair -- "Pair Sum / 2 Elements" --> TP["👉 Converging Two Pointers — O(n)<br>left=0, right=n-1"]
    
    Sorted -- "NO" --> Contiguous{"Is it a CONTIGUOUS subarray or substring?"}
    Contiguous -- "YES" --> SW["🪟 Sliding Window — O(n)<br>Expand right, shrink left when invalid"]
    Contiguous -- "NO" --> LookupOrFreq{"Need fast search, frequency count, or pairs?"}
    
    LookupOrFreq -- "YES" --> Hash["⚡ Hashing — O(1) avg<br>Set for duplicates, Map for counts & complements"]
    LookupOrFreq -- "NO" --> NextGreater{"Looking for NEXT greater or smaller element?"}
    NextGreater -- "YES" --> Stack["🥞 Monotonic Stack — O(n)<br>Keep elements in strictly increasing/decreasing order"]
    NextGreater -- "NO" --> SortFirst["🔄 Sort the Array First — O(n log n)<br>Unlocks Binary Search & Two Pointers"]
```

---

## ⚡ 30-Second Pattern Quick Reference

| Pattern | Weight | Trigger Words in Questions | Visual Mental Model | Time / Space |
| :--- | :---: | :--- | :--- | :---: |
| **[01_hashing.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/01_hashing.dart)** | **50%** | `"Find if exists"`, `"Count frequency"`, `"Check duplicate"`, `"Two Sum"` | `Key ──> [Hash Code] ──> Value` | $O(n)$ / $O(n)$ |
| **[02_sliding_window.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/02_sliding_window.dart)** | **20%** | `"Contiguous subarray"`, `"Window of size K"`, `"Longest substring"` | `[ L ─── Window ─── R ] ──>` | $O(n)$ / $O(1)$ |
| **[03_two_pointer.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/03_two_pointer.dart)** | **10%** | `"Sorted pair sum"`, `"Palindrome"`, `"In-place remove"`, `"Container"` | `L ───>             <─── R` | $O(n)$ / $O(1)$ |
| **[04_binary_search.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/04_binary_search.dart)** | **15%** | `"Sorted array"`, `"Search insert"`, `"Find peak"`, `"Min capacity"` | `[  Discard  |  MID  |  Keep  ]` | $O(\log n)$ / $O(1)$ |
| **[05_sorting.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/05_sorting.dart)** | **5%** | `"Order elements"`, `"Merge intervals"`, `"Divide & conquer"` | `Divide ──> Sort ──> Merge` | $O(n \log n)$ / $O(1)$ |

---

## ⏱️ Constraints vs. Maximum Allowed Time Complexity

Before writing any code, look at $N$ in the problem description:

```
N <= 20       ───> O(2^N) or O(N!)     (Recursion / Backtracking)
N <= 500      ───> O(N³) or O(N²)      (Nested loops / Floyd-Warshall)
N <= 5,000    ───> O(N²)               (Two nested loops)
N <= 100,000  ───> O(N log N) or O(N)  (Sorting, Binary Search, Sliding Window, Hashing)
N <= 10^9     ───> O(log N) or O(1)    (Binary Search on Answer, Math formula)
```

> [!TIP]
> **Competitive Programming Rule of Thumb:** 
> Modern CPUs execute roughly $\approx 10^8$ operations per second.
> If $N = 10^5$, an $O(N^2)$ algorithm does $10^{10}$ operations $\to$ **Time Limit Exceeded (TLE)**! You MUST use $O(N \log N)$ or $O(N)$.

---

## 🎨 Visual Pattern Breakdown

### 1. Sliding Window Mechanics
```
Array: [ 2,  1,  5,  1,  3,  2 ],  K = 3

Step 1: [ 2   1   5 ] 1   3   2   ──> Sum = 8
          L       R
Step 2:   2 [ 1   5   1 ] 3   2   ──> Slide: Drop 2, Add 1 ──> Sum = 7
              L       R
Step 3:   2   1 [ 5   1   3 ] 2   ──> Slide: Drop 1, Add 3 ──> Sum = 9 (MAX!)
                  L       R
```

### 2. Two Pointers Converging Mechanics
```
Sorted: [ 1,  2,  4,  6,  8,  11,  15 ], Target = 14

Step 1:   1   2   4   6   8   11   15  ──> 1 + 15 = 16 (> 14) ──> R moves left
          L                         R
Step 2:   1   2   4   6   8   11   15  ──> 1 + 11 = 12 (< 14) ──> L moves right
          L                   R
Step 3:   1   2   4   6   8   11   15  ──> 2 + 11 = 13 (< 14) ──> L moves right
              L               R
Step 4:   1   2   4   6   8   11   15  ──> 4 + 11 = 15 (> 14) ──> R moves left
                  L           R
Step 5:   1   2   4   6   8   11   15  ──> 6 + 8  = 14 (MATCH!) 🎯
                      L   R
```

### 3. Binary Search Halving Mechanics
```
Sorted: [ 10,  20,  30,  40,  50,  60,  70 ], Target = 60

Step 1:   10   20   30  [40]  50   60   70  ──> mid=40 < 60 ──> Discard left half
          L             MID             R
Step 2:   ──Discard──   [50   60   70]     ──> L = mid + 1
                         L    MID   R      ──> mid=60 == 60 ──> FOUND! 🎯
```

---

## 🏛️ Senior & Staff Engineer Deep-Dive (5+ YoE)
For Senior L5+, Technical Architects, and Staff candidates:
* **[Read the Senior Engineering Deep-Dive (SENIOR_DEEP_DIVE.md)](file:///E:/RSS%20Project%202026/DSA/lib/theory/SENIOR_DEEP_DIVE.md)**:
  * **Dart VM Mechanics**: Generational GC (Young Scavenger vs Old Space), Pointer Compression, Inline Caching.
  * **Engine Pipeline**: 8-phase frame execution from Vsync to Rasterization, Impeller vs Skia shader jank.
  * **Boundary Mechanics**: `relayoutBoundary` (4 conditions) vs `isRepaintBoundary`.
  * **Concurrency & IPC**: Persistent Worker Isolates, `TransferableTypedData` zero-copy, Dart FFI vs MethodChannel.
  * **Hardware Locality**: CPU L1/L2 cache lines, Boxed `List<int>` vs `Int32List`/`Uint8List`, Compact `LinkedHashMap`.

---

## 🗂️ Module Directory Links

* **Algorithms & Patterns**:
  * [01_hashing.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/01_hashing.dart) — O(1) Fast lookup & frequency counting.
  * [02_sliding_window.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/02_sliding_window.dart) — Contiguous range optimization.
  * [03_two_pointer.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/03_two_pointer.dart) — Converging & fast-slow pointer traversal.
  * [04_binary_search.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/04_binary_search.dart) — Divide & conquer search on answers.
  * [05_sorting.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/algorithms/05_sorting.dart) — QuickSort, MergeSort & Native TimSort.
* **Data Structures**:
  * [01_list.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/data_structures/01_list.dart) — Dynamic Array memory & amortized append.
  * [02_hash_map.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/data_structures/02_hash_map.dart) — Hash table collisions & bucket layout.
* **Fundamentals & Language**:
  * [01_dart_data_types.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/01_dart_data_types.dart) — Records, null safety & division operators.
  * [02_dart_oop_and_mixins.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/02_dart_oop_and_mixins.dart) — `extends` vs `implements` vs `with`, factory constructors & singletons.
  * [03_dart_event_loop_and_async.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/03_dart_event_loop_and_async.dart) — Microtask vs Event Queue priority, `sync*` vs `async*`.
  * [04_dart_error_handling.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/04_dart_error_handling.dart) — `Exception` vs `Error`, try/on/catch/rethrow/finally & Result pattern.
  * [05_dsa_roadmap.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/05_dsa_roadmap.dart) — Master preparation blueprint & Big-O constraints table.
  * [06_flutter_stateless_notifier_demo.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/fundamentals/06_flutter_stateless_notifier_demo.dart) — Rebuild optimization with ValueNotifier.
* **[Flutter Architecture & Fundamentals (7 Pillars)](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/README.md)**:
  * [01_three_trees_architecture.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/01_three_trees_architecture.dart) — Widget, Element, and RenderObject lifecycle & reuse.
  * [02_stateful_widget_lifecycle.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/02_stateful_widget_lifecycle.dart) — Complete lifecycle from `initState` to `dispose`.
  * [03_layout_and_constraints.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/03_layout_and_constraints.dart) — Layout rules & unbounded height/overflow error fixes.
  * [04_keys_and_state_preservation.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/04_keys_and_state_preservation.dart) — ValueKey, UniqueKey, and GlobalKey state matching.
  * [05_inherited_widget_and_context.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/05_inherited_widget_and_context.dart) — How `BuildContext` and `of(context)` propagate state.
  * [06_async_ui_builders.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/06_async_ui_builders.dart) — FutureBuilder, StreamBuilder, and connection states.
  * [07_performance_and_isolates.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/07_performance_and_isolates.dart) — 60/120 FPS optimization with `const`, `RepaintBoundary`, and `compute()`.

---

### 💻 Fast Terminal Execution
Test and print the interactive walkthrough directly:
```bash
dart run lib/theory/algorithms/01_hashing.dart
dart run lib/theory/algorithms/02_sliding_window.dart
dart run lib/theory/algorithms/03_two_pointer.dart
dart run lib/theory/algorithms/04_binary_search.dart
dart run lib/theory/algorithms/05_sorting.dart
```
