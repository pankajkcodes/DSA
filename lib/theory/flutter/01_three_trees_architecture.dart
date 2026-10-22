/*
  ==============================================================================
  📌 FLUTTER PILLAR 1: THE THREE TREES ARCHITECTURE
  ==============================================================================

  🎨 VISUAL ARCHITECTURE OF FLUTTER'S RENDERING PIPELINE:

  ┌──────────────────────────────────────────────────────────────┐
  │ 1. WIDGET TREE (Blueprints / Configuration)                   │
  │ • Lightweight, immutable, recreated every build().           │
  │ • Like an architectural blueprint of a building.             │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼ (Element.mount() or update())
  ┌──────────────────────────────────────────────────────────────┐
  │ 2. ELEMENT TREE (Identity, Lifecycle & Reconciliation)       │
  │ • Persistent in memory! Manages Widget lifecycle.            │
  │ • Holds the `BuildContext` (BuildContext IS the Element).    │
  │ • Holds State for StatefulWidgets.                           │
  │ • Determines if RenderObject should be updated or rebuilt.   │
  └───────────────────────────────┬──────────────────────────────┘
                                  │
                                  ▼ (createRenderObject())
  ┌──────────────────────────────────────────────────────────────┐
  │ 3. RENDEROBJECT TREE (Geometry, Layout & Painting)            │
  │ • Heavyweight, mutable, handles exact layout constraints,    │
  │   hit-testing, painting to Skia / Impeller canvas.           │
  │ • ONLY re-computes layout when constraints or sizes change.  │
  └──────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Core Question: "Why is Flutter fast even when build() runs frequently?"
  • The Answer:   Flutter rebuilds lightweight WIDGET blueprints, but REUSES
                  the heavy ELEMENT and RENDEROBJECT instances whenever possible!
  • The Secret:   Widget.canUpdate(oldWidget, newWidget):
                  `oldWidget.runtimeType == newWidget.runtimeType && oldWidget.key == newWidget.key`
                  - If TRUE:  Reuses Element and updates RenderObject in-place!
                  - If FALSE: Destroys Element and re-allocates a new RenderObject.
*/

import 'package:flutter/material.dart';

void main() {
  runApp(const ThreeTreesArchitectureDemo());
}

class ThreeTreesArchitectureDemo extends StatelessWidget {
  const ThreeTreesArchitectureDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pillar 1: Three Trees Architecture"),
          backgroundColor: Colors.indigo,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: TreesExplanationWidget(),
        ),
      ),
    );
  }
}

class TreesExplanationWidget extends StatefulWidget {
  const TreesExplanationWidget({super.key});

  @override
  State<TreesExplanationWidget> createState() => _TreesExplanationWidgetState();
}

class _TreesExplanationWidgetState extends State<TreesExplanationWidget> {
  int _counter = 0;
  Color _boxColor = Colors.blue;

  void _increment() {
    setState(() {
      _counter++;
      _boxColor = (_counter % 2 == 0) ? Colors.blue : Colors.deepPurple;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Every time setState() runs, THIS build() creates NEW Widget instances.
    // But the Element (this State) stays ALIVE in memory!
    print("🔄 Widget build() executed! New Widget created, but Element is REUSED.");

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text(
                  "Three Trees in Action",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "Counter: $_counter",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: _boxColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "Reused Element",
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _increment,
          icon: const Icon(Icons.refresh),
          label: const Text("Trigger Rebuild (Inspect Tree Reuse)"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ],
    );
  }
}
