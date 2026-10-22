# 📱 Flutter Architecture & Fundamentals: Master Reference

A comprehensive, production-grade guide covering the **7 core architectural pillars of Flutter**, designed for daily revision and technical interview mastery.

---

## 🗂️ The 7 Core Architectural Pillars

```mermaid
flowchart TD
    P1["1. Three Trees Architecture<br>Widget ──> Element ──> RenderObject"]
    P2["2. StatefulWidget Lifecycle<br>createState to dispose"]
    P3["3. Layout & Constraints<br>Constraints down, Sizes up, Parent sets position"]
    P4["4. Keys & State Preservation<br>ValueKey, UniqueKey, GlobalKey"]
    P5["5. InheritedWidget & Context<br>Scoped context lookup & subscriptions"]
    P6["6. Async UI Builders<br>FutureBuilder & StreamBuilder state machines"]
    P7["7. Performance & Isolates<br>const caching, RepaintBoundary, compute()"]

    P1 --> P2 --> P3 --> P4 --> P5 --> P6 --> P7
```

---

## ⚡ 30-Second Revision Cheat Sheet

| Pillar | Core File | Key Principle to Remember | Top Interview Question |
| :--- | :--- | :--- | :--- |
| **1. The Three Trees** | [01_three_trees_architecture.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/01_three_trees_architecture.dart) | Widgets are rebuilt freely; Elements & RenderObjects are reused via `canUpdate()`. | *"Why is Flutter fast despite rebuilding widgets so frequently?"* |
| **2. Lifecycle** | [02_stateful_widget_lifecycle.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/02_stateful_widget_lifecycle.dart) | `initState` $\to$ `didChangeDependencies` $\to$ `build` $\to$ `didUpdateWidget` $\to$ `dispose`. | *"Why shouldn't you access InheritedWidgets inside initState()?"* |
| **3. Constraints** | [03_layout_and_constraints.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/03_layout_and_constraints.dart) | *"Constraints go down, Sizes go up, Parent sets position."* | *"How do you fix 'Vertical viewport was given unbounded height'?"* |
| **4. Keys** | [04_keys_and_state_preservation.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/04_keys_and_state_preservation.dart) | Keys preserve state across reorders when `runtimeType` matches. | *"When do you need ValueKey vs GlobalKey?"* |
| **5. InheritedWidget** | [05_inherited_widget_and_context.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/05_inherited_widget_and_context.dart) | `dependOnInheritedWidgetOfExactType` subscribes only the calling element. | *"What is BuildContext under the hood? (Answer: It IS the Element!)"* |
| **6. Async UI** | [06_async_ui_builders.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/06_async_ui_builders.dart) | Never instantiate a `Future` inside `build()`; always do it in `initState()`. | *"Why does FutureBuilder refetch on keyboard pop or parent rebuild?"* |
| **7. Performance** | [07_performance_and_isolates.dart](file:///E:/RSS%20Project%202026/DSA/lib/theory/flutter/07_performance_and_isolates.dart) | `const` skips rebuilds; `RepaintBoundary` isolates paint; `compute()` offloads heavy CPU. | *"How do you prevent a heavy 500ms algorithm from dropping 60 FPS frames?"* |

---

### 💻 Running the Live Flutter Demos
Every single file above is a complete, standalone, runnable Flutter application:
```bash
flutter run lib/theory/flutter/01_three_trees_architecture.dart
flutter run lib/theory/flutter/02_stateful_widget_lifecycle.dart
flutter run lib/theory/flutter/03_layout_and_constraints.dart
flutter run lib/theory/flutter/04_keys_and_state_preservation.dart
flutter run lib/theory/flutter/05_inherited_widget_and_context.dart
flutter run lib/theory/flutter/06_async_ui_builders.dart
flutter run lib/theory/flutter/07_performance_and_isolates.dart
```
