/*
  ==============================================================================
  📌 FLUTTER PILLAR 6: ASYNC UI BUILDERS (FUTUREBUILDER & STREAMBUILDER)
  ==============================================================================

  🎨 ASYNC STATE MACHINE:

  ┌──────────────────────────────────────────────────────────────┐
  │ AsyncSnapshot<T> State Machine:                              │
  │                                                              │
  │ 1. ConnectionState.waiting ──> Display CircularProgressIndicator │
  │ 2. snapshot.hasError       ──> Display Error Icon & Message  │
  │ 3. snapshot.hasData        ──> Display Populated UI Data     │
  └──────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  • FutureBuilder:  One-time async operation (HTTP REST API, reading local file/DB).
  • StreamBuilder:  Continuous event stream (WebSockets, Firebase, sensor data, timers).

  🚨 THE #1 CRITICAL FUTUREBUILDER BUG:
  NEVER DO THIS:
  `FutureBuilder(future: fetchUser(), ...)`  <── WRONG! Re-fetches on EVERY rebuild!

  ALWAYS DO THIS:
  Assign future to a member variable in `initState()`:
  ```dart
  late Future<User> _userFuture;
  @override
  void initState() {
    super.initState();
    _userFuture = fetchUser(); // Called ONCE!
  }
  ```
*/

import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const AsyncBuildersDemoApp());
}

class AsyncBuildersDemoApp extends StatelessWidget {
  const AsyncBuildersDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pillar 6: FutureBuilder & StreamBuilder"),
          backgroundColor: Colors.blueGrey,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: AsyncShowcaseWidget(),
        ),
      ),
    );
  }
}

class AsyncShowcaseWidget extends StatefulWidget {
  const AsyncShowcaseWidget({super.key});

  @override
  State<AsyncShowcaseWidget> createState() => _AsyncShowcaseWidgetState();
}

class _AsyncShowcaseWidgetState extends State<AsyncShowcaseWidget> {
  late Future<String> _dataFuture;
  late Stream<int> _tickerStream;

  @override
  void initState() {
    super.initState();
    // 1. Initialize Future in initState so rebuilds don't re-trigger network calls
    _dataFuture = _fetchMockData();

    // 2. Stream emitting an incremented integer every second
    _tickerStream = Stream.periodic(const Duration(seconds: 1), (count) => count);
  }

  Future<String> _fetchMockData() async {
    await Future.delayed(const Duration(seconds: 2));
    return "User Profile loaded successfully from API!";
  }

  void _refetch() {
    setState(() {
      _dataFuture = _fetchMockData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section 1: FutureBuilder
        const Text("1. FutureBuilder (One-time fetch):", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        FutureBuilder<String>(
          future: _dataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()));
            } else if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}", style: const TextStyle(color: Colors.red));
            } else if (snapshot.hasData) {
              return Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green),
                      const SizedBox(width: 8),
                      Expanded(child: Text(snapshot.data!)),
                    ],
                  ),
                ),
              );
            }
            return const Text("No data");
          },
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: _refetch,
          icon: const Icon(Icons.refresh),
          label: const Text("Refetch Future Data"),
        ),
        const Divider(height: 32),

        // Section 2: StreamBuilder
        const Text("2. StreamBuilder (Live continuous updates):", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        StreamBuilder<int>(
          stream: _tickerStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Text("Waiting for stream connection...");
            }
            return Card(
              color: Colors.blue.shade50,
              child: ListTile(
                leading: const Icon(Icons.stream, color: Colors.blue),
                title: Text("Live Stream Ticks: ${snapshot.data ?? 0}s"),
                subtitle: const Text("Emitting new state every second"),
              ),
            );
          },
        ),
      ],
    );
  }
}
