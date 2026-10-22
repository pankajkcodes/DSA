/*
  ==============================================================================
  📌 FLUTTER PILLAR 3: LAYOUT SYSTEM & CONSTRAINTS
  ==============================================================================

  🎨 THE GOLDEN RULE OF FLUTTER LAYOUT:

                 ┌───────────────────────────┐
                 │     1. PARENT WIDGET      │
                 └─────────────┬─────────────┘
                               │
            CONSTRAINTS GO DOWN│ (minWidth, maxWidth, minHeight, maxHeight)
                               ▼
                 ┌───────────────────────────┐
                 │      2. CHILD WIDGET      │
                 └─────────────┬─────────────┘
                               │
                  SIZES GO UP  │ (Decides its exact Size within constraints)
                               ▼
                 ┌───────────────────────────┐
                 │  3. PARENT SETS POSITION  │ (Offset x, y)
                 └───────────────────────────┘

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Tight Constraints: minWidth == maxWidth && minHeight == maxHeight (e.g. Screen).
  • Loose Constraints: minWidth == 0, maxWidth == X.
  • Unbounded:         maxHeight == double.infinity (e.g. Column, ListView).

  🚨 THE 2 MOST COMMON FLUTTER LAYOUT ERRORS:
  1. "Vertical viewport was given unbounded height":
     - Cause: Placing `ListView` directly inside `Column` (both have infinite height!).
     - Fix: Wrap `ListView` in `Expanded` or set `shrinkWrap: true`.
  2. "A RenderFlex overflowed by xxx pixels":
     - Cause: Content in Row/Column exceeds the screen width/height.
     - Fix: Wrap flexible content in `Expanded` or `Flexible`.
*/

import 'package:flutter/material.dart';

void main() {
  runApp(const LayoutConstraintsApp());
}

class LayoutConstraintsApp extends StatelessWidget {
  const LayoutConstraintsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pillar 3: Layout & Constraints"),
          backgroundColor: Colors.deepOrange,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: LayoutRulesDemo(),
        ),
      ),
    );
  }
}

class LayoutRulesDemo extends StatelessWidget {
  const LayoutRulesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Expanded vs Flexible Demonstration
        const Text(
          "1. Expanded vs Flexible in Row:",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              color: Colors.blue.shade300,
              padding: const EdgeInsets.all(8),
              child: const Text("Fixed (80px)"),
            ),
            // Expanded forces child to fill ALL remaining space (tight constraint)
            Expanded(
              child: Container(
                color: Colors.amber.shade300,
                padding: const EdgeInsets.all(8),
                child: const Text("Expanded (Takes remaining)"),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // 2. Solving the "ListView in Column" Unbounded Error
        const Text(
          "2. Safe ListView inside Column (Wrapped in Expanded):",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),

        // ⚠️ Without Expanded, ListView inside Column throws "Vertical viewport unbounded"!
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text("${index + 1}")),
                  title: Text("Bounded Item #${index + 1}"),
                  subtitle: const Text("Parent provides finite bounded constraint"),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 3. LayoutBuilder: Responsive Width / Height Inspection
        LayoutBuilder(
          builder: (context, constraints) {
            return Container(
              padding: const EdgeInsets.all(8),
              color: Colors.deepOrange.shade50,
              child: Text(
                "LayoutBuilder MaxWidth: ${constraints.maxWidth.toInt()}px "
                "(${constraints.maxWidth > 600 ? 'Tablet/Desktop Layout' : 'Mobile Layout'})",
                style: TextStyle(color: Colors.deepOrange.shade900, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
      ],
    );
  }
}
