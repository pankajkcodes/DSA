/*
  ==============================================================================
  📌 FUNDAMENTALS 3: DART EVENT LOOP & ASYNCHRONOUS ARCHITECTURE
  ==============================================================================

  🎨 VISUAL EVENT LOOP ARCHITECTURE:

  ┌─────────────────────────────────────────────────────────────┐
  │ 1. SYNCHRONOUS CODE (Call Stack)                            │
  │ • Executes immediately until completion. Blocks everything! │
  └──────────────────────────────┬──────────────────────────────┘
                                 │
                                 ▼
  ┌─────────────────────────────────────────────────────────────┐
  │ 2. MICROTASK QUEUE (High Priority Async)                    │
  │ • scheduleMicrotask(), Future.microtask()                   │
  │ • MUST EMPTY COMPLETELY before any event is processed!      │
  └──────────────────────────────┬──────────────────────────────┘
                                 │
                                 ▼
  ┌─────────────────────────────────────────────────────────────┐
  │ 3. EVENT QUEUE (Normal Priority Async)                      │
  │ • Future(), Timer(), I/O, User Gestures, Socket events      │
  │ • Processed one at a time in FIFO order.                    │
  └─────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND INTERVIEW TRICK QUESTION:
  ------------------------------------------------------------------------------
  Question: "In what order will these run?"
    print('A');
    Future(() => print('B'));
    scheduleMicrotask(() => print('C'));
    print('D');

  Answer:
    1. A (Sync first)
    2. D (Sync continues)
    3. C (Microtask queue always runs BEFORE Event queue!)
    4. B (Event queue runs last)
*/

import 'dart:async';

// Generator 1: Synchronous Iterable using sync* and yield
Iterable<int> countUpTo(int max) sync* {
  for (int i = 1; i <= max; i++) {
    yield i; // Lazily computed when requested!
  }
}

// Generator 2: Asynchronous Stream using async* and yield
Stream<String> countdownTimer(int seconds) async* {
  for (int i = seconds; i > 0; i--) {
    await Future.delayed(const Duration(milliseconds: 300));
    yield "⏱️ Tick: $i second(s) remaining";
  }
  yield "🚀 Liftoff!";
}

void main() async {
  print("=" * 65);
  print("  ⚡ DART EVENT LOOP, QUEUES & ASYNC GENERATORS");
  print("=" * 65);

  // 1. THE CLASSIC EVENT LOOP EXECUTION ORDER TEST
  print("\n▶ 1. Event Loop Queue Priority Demonstration:");
  print("  [1] Synchronous: Start of main()");

  // Enqueued to normal Event Queue
  Future(() {
    print("  [4] Event Queue: Standard Future() callback executed");
  });

  // Enqueued to high-priority Microtask Queue
  scheduleMicrotask(() {
    print("  [3] Microtask Queue: High-priority microtask executed");
  });

  print("  [2] Synchronous: End of main() call stack");

  // Wait a moment to allow the event loop to flush
  await Future.delayed(const Duration(milliseconds: 50));

  // 2. Synchronous Generator (sync* / yield) Demo
  print("\n" + "─" * 65);
  print("▶ 2. Synchronous Generator (sync* & yield):");
  final numbers = countUpTo(3);
  print("  Iterable created lazily. Iterating now:");
  for (int n in numbers) {
    print("  -> Yielded: $n");
  }

  // 3. Asynchronous Stream Generator (async* / yield) Demo
  print("\n" + "─" * 65);
  print("▶ 3. Asynchronous Stream Generator (async* & yield):");
  await for (String event in countdownTimer(3)) {
    print("  $event");
  }

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Sync Code > Microtasks > Event Queue (Futures/Timers).");
  print("  • Need on-demand lazy collection? ──> Use `sync*` with `yield`.");
  print("  • Need continuous async stream? ──> Use `async*` with `yield`.");
  print("=" * 65);
}
