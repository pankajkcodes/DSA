/*
  ==============================================================================
  📌 FUNDAMENTALS 2: DART OOP, MIXINS & ADVANCED CONSTRUCTORS
  ==============================================================================

  🎨 VISUAL COMPARISON: EXTENDS vs. IMPLEMENTS vs. WITH

  ┌─────────────────────────────────────────────────────────────────────────┐
  │ 1. EXTENDS (Single Inheritance - "IS-A")                                │
  │ • Can only extend ONE class.                                            │
  │ • Inherits behavior and state from parent; can override methods.        │
  │ • Example: class Dog extends Animal { ... }                             │
  ├─────────────────────────────────────────────────────────────────────────┤
  │ 2. IMPLEMENTS (Interface Contract - "CAN-DO")                           │
  │ • Can implement MULTIPLE classes (every Dart class is an implicit interface).│
  │ • Reuses ZERO code! MUST re-implement every property and method!        │
  │ • Example: class SmartDog implements Pet, Trainable { ... }             │
  ├─────────────────────────────────────────────────────────────────────────┤
  │ 3. WITH (Mixins - Plug & Play Code Reuse)                               │
  │ • Share concrete behavior across multiple class hierarchies.            │
  │ • Does NOT require parent-child inheritance!                            │
  │ • Example: class Bird extends Animal with Flying, Logging { ... }       │
  └─────────────────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND CONSTRUCTOR REVISION CHEAT SHEET
  ------------------------------------------------------------------------------
  1. Generative:   `User(this.name, this.age);` (Standard initialization)
  2. Named:        `User.guest() : name = "Guest", age = 0;`
  3. Const:        `const User(this.name, this.age);` (Canonicalized in memory)
  4. Factory:      `factory User.fromJson(...)` (Can return cache, singleton, or subtype)
  5. Redirecting:  `User.unnamed() : this("Anonymous", 0);`
*/

// --- 1. MIXINS (Shared capabilities) ---
mixin Flying {
  void fly() => print("  🕊️ Flying high in the sky!");
}

mixin Swimming {
  void swim() => print("  🏊 Swimming smoothly in water!");
}

// --- 2. ABSTRACT CLASS & INHERITANCE ---
abstract class Animal {
  final String name;
  Animal(this.name);

  void makeSound(); // abstract method
}

// Duck IS-AN Animal, and HAS Flying + Swimming mixins!
class Duck extends Animal with Flying, Swimming {
  Duck(super.name);

  @override
  void makeSound() => print("  🦆 $name says: Quack Quack!");
}

// --- 3. ADVANCED FACTORY CONSTRUCTOR (SINGLETON & JSON) ---
class DatabaseService {
  final String dbName;
  static DatabaseService? _instance; // Singleton cache

  // Private named constructor
  DatabaseService._internal(this.dbName);

  // Factory constructor: returns cached singleton instead of allocating new memory
  factory DatabaseService({String dbName = "ProductionDB"}) {
    _instance ??= DatabaseService._internal(dbName);
    return _instance!;
  }
}

// Factory for JSON polymorphism / model creation
class User {
  final int id;
  final String name;

  const User({required this.id, required this.name});

  // Factory constructor creating an object from a Map
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'Anonymous',
    );
  }

  @override
  String toString() => "User(id: $id, name: '$name')";
}

void main() {
  print("=" * 65);
  print("  🏛️ DART OOP, MIXINS & ADVANCED CONSTRUCTORS");
  print("=" * 65);

  // 1. Mixins & Polymorphism Demo
  print("\n▶ 1. Mixins in Action (Plugging behaviors into classes):");
  Duck donald = Duck("Donald");
  donald.makeSound();
  donald.fly();  // from Flying mixin
  donald.swim(); // from Swimming mixin

  // 2. Singleton Factory Constructor Demo
  print("\n" + "─" * 65);
  print("▶ 2. Factory Constructor (Singleton Pattern):");
  DatabaseService db1 = DatabaseService(dbName: "AppDB_1");
  DatabaseService db2 = DatabaseService(dbName: "AppDB_2");

  print("  db1 DB Name: ${db1.dbName}");
  print("  db2 DB Name: ${db2.dbName}");
  print("  Are db1 and db2 the EXACT same instance in memory? ${identical(db1, db2)}");

  // 3. Factory fromJson Mapping Demo
  print("\n" + "─" * 65);
  print("▶ 3. Factory fromJson Pattern (Essential for API Parsing):");
  Map<String, dynamic> apiResponse = {"id": 101, "name": "Pankaj"};
  User user = User.fromJson(apiResponse);
  print("  Parsed from JSON: $user");

  // 4. Cascade Notation (..) Demo
  print("\n" + "─" * 65);
  print("▶ 4. Cascade Notation (..) for Fluent Configuration:");
  List<int> numbers = [3, 1, 4, 1, 5]
    ..sort()
    ..remove(1);
  print("  Configured list using cascade (..): $numbers");

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Need code reuse without subclassing? ──> Use `mixin` with `with`.");
  print("  • Need to return a cached instance or parsed subtype? ──> Use `factory`.");
  print("  • Need strict interface contracts? ──> Use `implements`.");
  print("=" * 65);
}
