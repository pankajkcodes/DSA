/*
  ==============================================================================
  📌 FLUTTER PILLAR 7: PERFORMANCE OPTIMIZATION & ISOLATES
  ==============================================================================

  🎨 FLUTTER PERFORMANCE CHECKLIST (60 / 120 FPS):

  ┌──────────────────────────────────────────────────────────────┐
  │ 1. CONST CONSTRUCTORS                                        │
  │ • Canonicalized at compile time.                             │
  │ • Flutter completely SKIPS rebuilding `const` subtrees!      │
  ├──────────────────────────────────────────────────────────────┤
  │ 2. SCOPED REBUILDS                                           │
  │ • Never call setState() at the root Scaffold.                │
  │ • Push state down to leaf widgets with ValueListenableBuilder│
  ├──────────────────────────────────────────────────────────────┤
  │ 3. REPAINT BOUNDARY                                          │
  │ • Wrap fast-animating widgets (spinners, charts) in          │
  │   `RepaintBoundary` to avoid repainting the entire screen.   │
  ├──────────────────────────────────────────────────────────────┤
  │ 4. ISOLATES / COMPUTE()                                      │
  │ • Dart runs on a single event loop. Heavy CPU tasks (sorting │
  │   100k items, JSON parsing) freeze the UI thread!            │
  │ • Offload to background thread with `compute(function, args)`│
  └──────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • Rule 1: Always add `const` to widgets with static properties.
  • Rule 2: Keep build() methods pure and synchronous (O(1)).
  • Rule 3: Heavy CPU task (> 16ms) ──> Offload to `compute()` Isolate.
*/

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const PerformanceDemoApp());
}

class PerformanceDemoApp extends StatelessWidget {
  const PerformanceDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pillar 7: Performance & Isolates"),
          backgroundColor: Colors.indigo,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: IsolateComputeDemo(),
        ),
      ),
    );
  }
}

// Background Top-level / Static function required by compute()
int _heavyFibonacciComputation(int n) {
  int fib(int num) {
    if (num <= 1) return num;
    return fib(num - 1) + fib(num - 2);
  }
  return fib(n);
}

class IsolateComputeDemo extends StatefulWidget {
  const IsolateComputeDemo({super.key});

  @override
  State<IsolateComputeDemo> createState() => _IsolateComputeDemoState();
}

class _IsolateComputeDemoState extends State<IsolateComputeDemo> {
  bool _isLoading = false;
  String _result = "Tap button to run heavy computation without UI lag";

  Future<void> _runHeavyTaskOnIsolate() async {
    setState(() {
      _isLoading = true;
      _result = "Running heavy Fibonacci(40) on background Isolate...";
    });

    // Offload CPU heavy work to background thread using compute()
    // The UI thread remains completely responsive at 60 FPS!
    final int answer = await compute(_heavyFibonacciComputation, 38);

    setState(() {
      _isLoading = false;
      _result = "Computation finished! Fib(38) = $answer";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          "1. Smooth UI Animation (Notice it doesn't freeze!):",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),

        // Wrapped in RepaintBoundary to isolate repainting
        Center(
          child: RepaintBoundary(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade400),
            ),
          ),
        ),
        const SizedBox(height: 24),

        const Text(
          "2. Background Isolate with compute():",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Card(
          color: Colors.indigo.shade50,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              _result,
              style: const TextStyle(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: _isLoading ? null : _runHeavyTaskOnIsolate,
          icon: const Icon(Icons.flash_on),
          label: const Text("Run Heavy CPU Task on Isolate"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
