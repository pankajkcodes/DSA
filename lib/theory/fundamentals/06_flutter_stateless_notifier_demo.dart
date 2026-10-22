/*
  ==============================================================================
  📌 FUNDAMENTALS 3: FLUTTER STATE & REBUILD OPTIMIZATION (VALUENOTIFIER)
  ==============================================================================

  ⚡ 30-SECOND INTERVIEW REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Problem with setState():
    Calling setState() on an ancestor widget rebuilds the ENTIRE widget subtree,
    including heavy static layout components (Scaffold, AppBar, etc.).
  • The Solution (ValueNotifier + ValueListenableBuilder):
    1. Scopes the rebuild strictly to the leaf widget wrapped by ValueListenableBuilder.
    2. The parent StatelessWidget build() is called ONLY ONCE.
    3. Keeps widget tree performance optimal at 60/120 FPS.
*/

import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: HomePage(),
    ),
  );
}

final ValueNotifier<int> counter = ValueNotifier(0);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    print("🏠 HomePage build called (Called only ONCE!)");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rebuild Optimization Test"),
      ),
      body: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: counter,
          builder: (context, value, child) {
            print("🔄 Counter Widget rebuild (Only this tiny leaf widget rebuilds!)");

            return Text(
              "Count: $value",
              style: const TextStyle(fontSize: 24),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter.value++;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
