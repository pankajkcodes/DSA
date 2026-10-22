/*
  ==============================================================================
  📌 FUNDAMENTALS 4: ERROR & EXCEPTION HANDLING MASTERCLASS
  ==============================================================================

  🎨 EXCEPTION vs. ERROR HIERARCHY:

  ┌─────────────────────────────────────────────────────────────┐
  │ 1. EXCEPTION (Recoverable Conditions - CATCH & HANDLE)       │
  │ • Situations you CAN anticipate and recover from:           │
  │   - Network timeout, invalid user input, file missing       │
  │ • Examples: FormatException, TimeoutException, SocketException│
  ├─────────────────────────────────────────────────────────────┤
  │ 2. ERROR (Programmer Bugs / Fatal Flaws - FIX YOUR CODE!)   │
  │ • Violations of code contracts. Should NOT be caught!       │
  │ • Examples: RangeError (index out of bounds), TypeError,    │
  │   NoSuchMethodError, StackOverflowError                     │
  └─────────────────────────────────────────────────────────────┘

  ⚡ 30-SECOND SYNTAX CHEAT SHEET:
  ------------------------------------------------------------------------------
  ```dart
  try {
    // Risky code
  } on SocketException catch (e) {
    // Handle specific typed network exception
  } on FormatException catch (e, stackTrace) {
    // Access error AND stack trace
    log(e.toString(), stackTrace: stackTrace);
    rethrow; // Pass up to global crash reporter
  } catch (e) {
    // Catch-all fallback
  } finally {
    // ALWAYS runs (close files, sockets, loading spinners)
  }
  ```
*/

// --- CUSTOM APPLICATION EXCEPTION ---
class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException(this.statusCode, this.message);

  @override
  String toString() => "ApiException (Status: $statusCode): $message";
}

// Simulated API Call
String parseUserData(String rawJson) {
  if (rawJson.isEmpty) {
    throw const ApiException(400, "Empty payload received from server");
  }
  if (!rawJson.startsWith("{")) {
    throw const FormatException("Malformed JSON string");
  }
  return "Parsed user: Alex";
}

void main() {
  print("=" * 65);
  print("  🛡️ DART ERROR & EXCEPTION HANDLING PATTERNS");
  print("=" * 65);

  // 1. Specific Typed Catch with 'on'
  print("\n▶ 1. Typed Exception Handling ('on Type catch (e)'):");
  try {
    parseUserData("");
  } on ApiException catch (e) {
    print("  Caught Custom API Exception: $e (Status: ${e.statusCode})");
  } catch (e) {
    print("  Generic fallback catch: $e");
  }

  // 2. StackTrace and 'finally' block
  print("\n" + "─" * 65);
  print("▶ 2. StackTrace & 'finally' Guarantee:");
  bool isConnectionClosed = false;

  try {
    print("  Connecting to server resource...");
    parseUserData("INVALID_FORMAT");
  } on FormatException catch (e, stackTrace) {
    print("  Caught FormatException: ${e.message}");
    print("  First line of stack trace: ${stackTrace.toString().split('\n').first}");
  } finally {
    isConnectionClosed = true;
    print("  Finally block executed! Server connection safely closed: $isConnectionClosed");
  }

  // 3. Functional Result Pattern (Modern Alternative to Throwing Exceptions)
  print("\n" + "─" * 65);
  print("▶ 3. Functional Result Pattern (Either Success or Failure):");

  (String?, String?) safeDivision(int a, int b) {
    if (b == 0) {
      return (null, "DivisionByZeroError: denominator cannot be zero"); // (data, error)
    }
    return ("Result: ${a ~/ b}", null);
  }

  var (data1, error1) = safeDivision(10, 2);
  print("  Safe Divide 10 / 2: data='$data1', error='$error1'");

  var (data2, error2) = safeDivision(10, 0);
  print("  Safe Divide 10 / 0: data='$data2', error='$error2'");

  print("\n" + "=" * 65);
  print("💡 DAILY MENTAL MODEL:");
  print("  • Exceptions = Catchable runtime events (Network, JSON parsing).");
  print("  • Errors = Programmer bugs (Index out of range) ──> Fix code, don't catch!");
  print("  • Clean resources in `finally` (always guaranteed to execute).");
  print("=" * 65);
}
