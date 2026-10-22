/*
  ==============================================================================
  📌 FLUTTER PILLAR 5: INHERITEDWIDGET & BUILDCONTEXT DEEP DIVE
  ==============================================================================

  🎨 HOW INHERITEDWIDGET WORKS UNDER THE HOOD:

  ┌──────────────────────────────────────────────────────────────┐
  │ AppStateProvider (InheritedWidget)                           │
  │ • Holds shared data: `themeMode`, `user`, `cartItems`        │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼
                    ┌───────────────────────────┐
                    │ MiddleWidget (Unaware)    │  <── Does NOT rebuild!
                    └─────────────┬─────────────┘
                                  │
                                  ▼
  ┌──────────────────────────────────────────────────────────────┐
  │ LeafWidget: `AppStateProvider.of(context)`                   │
  │ • Calls `context.dependOnInheritedWidgetOfExactType<T>()`     │
  │ • Automatically SUBSCRIBES to updates!                       │
  │ • When data changes, ONLY this leaf widget rebuilds!         │
  └──────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • What is BuildContext?  `BuildContext` IS the Element in the Element Tree!
  • How `of(context)` works:
    - `dependOnInheritedWidgetOfExactType<T>()` ──> Read + Subscribe (Rebuilds when changed).
    - `getInheritedWidgetOfExactType<T>()`     ──> Read ONLY (No rebuild subscription).
  • `updateShouldNotify(oldWidget)`:
    Returns `bool`. If `true`, all subscribed dependent elements are marked dirty and rebuilt.
*/

import 'package:flutter/material.dart';

void main() {
  runApp(const InheritedWidgetDemoApp());
}

// 1. CUSTOM INHERITED WIDGET
class CounterInheritedWidget extends InheritedWidget {
  final int count;
  final VoidCallback onIncrement;

  const CounterInheritedWidget({
    super.key,
    required this.count,
    required this.onIncrement,
    required super.child,
  });

  // Helper method for easy context lookup
  static CounterInheritedWidget of(BuildContext context) {
    final CounterInheritedWidget? result =
        context.dependOnInheritedWidgetOfExactType<CounterInheritedWidget>();
    assert(result != null, 'No CounterInheritedWidget found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(CounterInheritedWidget oldWidget) {
    // Only notify dependents if the count actually changed
    return oldWidget.count != count;
  }
}

// 2. ROOT APP WRAPPER
class InheritedWidgetDemoApp extends StatefulWidget {
  const InheritedWidgetDemoApp({super.key});

  @override
  State<InheritedWidgetDemoApp> createState() => _InheritedWidgetDemoAppState();
}

class _InheritedWidgetDemoAppState extends State<InheritedWidgetDemoApp> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CounterInheritedWidget(
      count: _counter,
      onIncrement: _increment,
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: IntermediateWidget()),
            ),
          ),
        ),
      ),
    );
  }
}

// Intermediate widget that does NOT read the count (Will NOT rebuild unnecessarily!)
class IntermediateWidget extends StatelessWidget {
  const IntermediateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    print("🌲 IntermediateWidget build() called (Called only ONCE!)");

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Text(
          "Pillar 5: Custom InheritedWidget",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        CounterDisplayLeaf(),
        SizedBox(height: 16),
        IncrementButtonLeaf(),
      ],
    );
  }
}

// Leaf widget 1: Subscribes to the count
class CounterDisplayLeaf extends StatelessWidget {
  const CounterDisplayLeaf({super.key});

  @override
  Widget build(BuildContext context) {
    print("🎯 CounterDisplayLeaf build() called (Rebuilds on change!)");
    final inherited = CounterInheritedWidget.of(context);

    return Text(
      "Current Count: ${inherited.count}",
      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigo),
    );
  }
}

// Leaf widget 2: Triggers increment
class IncrementButtonLeaf extends StatelessWidget {
  const IncrementButtonLeaf({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = CounterInheritedWidget.of(context);

    return ElevatedButton.icon(
      onPressed: inherited.onIncrement,
      icon: const Icon(Icons.add),
      label: const Text("Increment via InheritedWidget"),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
    );
  }
}
