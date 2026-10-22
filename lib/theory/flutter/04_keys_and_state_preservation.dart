/*
  ==============================================================================
  📌 FLUTTER PILLAR 4: KEYS & STATE PRESERVATION
  ==============================================================================

  🎨 WHY DO WE NEED KEYS? (THE ELEMENT MATCHING PROBLEM)

  WITHOUT KEYS (Elements matched by Type ONLY):
  Widget Tree (Reordered):       [ Tile B ]   [ Tile A ]
                                      ▲            ▲
  Element Tree (Reuses by Type): [ State 1 ]  [ State 2 ]  <── WRONG! State didn't swap!
                                (Keeps Old A) (Keeps Old B)

  WITH VALUEKEYS (Elements matched by Type + Key):
  Widget Tree (Reordered):       [ Tile B (Key: B) ]   [ Tile A (Key: A) ]
                                          ▲                    ▲
  Element Tree (Correctly Swaps):[ State 2 (Key: B) ]  [ State 1 (Key: A) ] 🎯

  ⚡ 30-SECOND DAILY REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  1. ValueKey<T>:   Match by value equality (e.g., `ValueKey(todo.id)`).
                    Use whenever items in a collection can be reordered/deleted!
  2. UniqueKey():   Generates a guaranteed unique key every build.
                    Use to force a widget/element to completely restart its state.
  3. PageStorageKey: Preserves scroll position when switching tabs.
  4. GlobalKey:     Access State across the entire app (e.g. `FormState`, reparenting).
                    ⚠️ Expensive! Use sparingly.
*/

import 'package:flutter/material.dart';

void main() {
  runApp(const KeysDemoApp());
}

class KeysDemoApp extends StatelessWidget {
  const KeysDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pillar 4: Keys & State Preservation"),
          backgroundColor: Colors.purple,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: ReorderableTilesWithKeysDemo(),
        ),
      ),
    );
  }
}

class ReorderableTilesWithKeysDemo extends StatefulWidget {
  const ReorderableTilesWithKeysDemo({super.key});

  @override
  State<ReorderableTilesWithKeysDemo> createState() => _ReorderableTilesWithKeysDemoState();
}

class _ReorderableTilesWithKeysDemoState extends State<ReorderableTilesWithKeysDemo> {
  late List<Widget> _tiles;

  @override
  void initState() {
    super.initState();
    _tiles = [
      // ✅ Using ValueKey ensures state (random color) stays glued to the correct title!
      const ColorfulTile(key: ValueKey("A"), title: "Tile A"),
      const ColorfulTile(key: ValueKey("B"), title: "Tile B"),
    ];
  }

  void _swapTiles() {
    setState(() {
      _tiles.insert(1, _tiles.removeAt(0));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Swap Tiles (Inspect State Preservation with ValueKey):",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _tiles,
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: _swapTiles,
          icon: const Icon(Icons.swap_horiz),
          label: const Text("Swap Tiles"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              "💡 Without ValueKey, swapping widgets swaps the labels but LEAVES THE INTERNAL COLOR STATE IN PLACE because the element tree matches solely on runtimeType!",
              style: TextStyle(fontSize: 13),
            ),
          ),
        ),
      ],
    );
  }
}

class ColorfulTile extends StatefulWidget {
  final String title;

  const ColorfulTile({super.key, required this.title});

  @override
  State<ColorfulTile> createState() => _ColorfulTileState();
}

class _ColorfulTileState extends State<ColorfulTile> {
  late Color _tileColor;

  @override
  void initState() {
    super.initState();
    // Unique color initialized once when State is mounted
    _tileColor = (widget.title == "Tile A") ? Colors.purple.shade300 : Colors.teal.shade300;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: _tileColor,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        widget.title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}
