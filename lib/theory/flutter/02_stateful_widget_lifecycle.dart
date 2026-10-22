/*
  ==============================================================================
  📌 FLUTTER PILLAR 2: STATEFULWIDGET COMPLETE LIFECYCLE
  ==============================================================================

  🎨 VISUAL LIFECYCLE FLOWCHART:

  ┌──────────────────────────────────────────────────────────────┐
  │ 1. createState()                                             │
  │    Creates the mutable State object for this widget.         │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼
  ┌──────────────────────────────────────────────────────────────┐
  │ 2. initState()                                               │
  │    Called exactly ONCE when the State object is inserted.     │
  │    • Initialize controllers, listeners, animations.          │
  │    • ⚠️ NO InheritedWidget (Theme.of, MediaQuery) here!      │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼
  ┌──────────────────────────────────────────────────────────────┐
  │ 3. didChangeDependencies()                                   │
  │    Called immediately after initState() AND whenever an      │
  │    InheritedWidget (Theme, MediaQuery, Locale) changes.      │
  │    • SAFE to use BuildContext & InheritedWidgets here!        │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼ ◄──────────────┐
  ┌──────────────────────────────────────────────────────────────┐ │
  │ 4. build()                                                   │ │ setState()
  │    Returns the Widget subtree. Called frequently!            │ │
  │    • Keep pure: NO network requests, NO heavy loops!         │ │
  └───────────────────────────────┬──────────────────────────────┘ │
                                  │                                │
                                  ├────────────────────────────────┘
                                  │ (Parent rebuilds with new props)
                                  ▼
  ┌──────────────────────────────────────────────────────────────┐
  │ 5. didUpdateWidget(oldWidget)                                │
  │    Called when the parent widget rebuilds and provides new   │
  │    parameters/props to this widget (same runtimeType & key). │
  │    • Compare oldWidget vs widget to trigger animations/sync. │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼
  ┌──────────────────────────────────────────────────────────────┐
  │ 6. deactivate()                                              │
  │    State is temporarily removed from tree (can be reparented)│
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼
  ┌──────────────────────────────────────────────────────────────┐
  │ 7. dispose()                                                 │
  │    Called when the State is permanently destroyed.           │
  │    • ⚠️ CRITICAL: Cancel Streams, dispose Controllers/Timers!│
  │    • Failure to dispose leads to MEMORY LEAKS!               │
  └──────────────────────────────────────────────────────────────┘
*/

import 'package:flutter/material.dart';

void main() {
  runApp(const LifecycleDemoApp());
}

class LifecycleDemoApp extends StatelessWidget {
  const LifecycleDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LifecycleParentScreen(),
    );
  }
}

class LifecycleParentScreen extends StatefulWidget {
  const LifecycleParentScreen({super.key});

  @override
  State<LifecycleParentScreen> createState() => _LifecycleParentScreenState();
}

class _LifecycleParentScreenState extends State<LifecycleParentScreen> {
  bool _isChildMounted = true;
  int _parentValue = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pillar 2: StatefulWidget Lifecycle"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _isChildMounted = !_isChildMounted;
                    });
                  },
                  child: Text(_isChildMounted ? "Destroy Child (dispose)" : "Mount Child (initState)"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _parentValue += 10;
                    });
                  },
                  child: const Text("Update Parent Props"),
                ),
              ],
            ),
            const Divider(height: 32),
            if (_isChildMounted)
              LifecycleChildWidget(parentValue: _parentValue)
            else
              const Center(
                child: Text(
                  "Child widget unmounted! (dispose was called)",
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class LifecycleChildWidget extends StatefulWidget {
  final int parentValue;

  const LifecycleChildWidget({super.key, required this.parentValue});

  @override
  State<LifecycleChildWidget> createState() => _LifecycleChildWidgetState();
}

class _LifecycleChildWidgetState extends State<LifecycleChildWidget> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    print("👉 [2] initState() called: One-time setup, initialize controllers");
    _controller = TextEditingController(text: "Initial setup");
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("👉 [3] didChangeDependencies() called: Safe to access Theme/MediaQuery");
  }

  @override
  void didUpdateWidget(covariant LifecycleChildWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("👉 [5] didUpdateWidget() called: Parent changed value from ${oldWidget.parentValue} to ${widget.parentValue}");
  }

  @override
  void deactivate() {
    print("👉 [6] deactivate() called: Widget removed from tree");
    super.deactivate();
  }

  @override
  void dispose() {
    print("👉 [7] dispose() called: Clean up controllers & listeners to avoid memory leaks!");
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("👉 [4] build() called: Rendering UI");
    return Card(
      color: Colors.teal.shade50,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Active Child Widget",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Parent Prop Value: ${widget.parentValue}"),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Cleaned up in dispose()",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
