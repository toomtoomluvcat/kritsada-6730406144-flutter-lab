// =====================================================================//  Essential Dart ffr Flutter — Exercises (STARTER)
//  Mobile Application Development
//  Run: dart run dart_exercises.dart   (or paste into DartPad)
// =====================================================================
import 'dart:async';

// ▶ Students put their own KKU student ID here (format 653040123-4).
//   Exercise 8 output depends on it, so every student's output differs.
const String studentId = '673040614-4'; // TODO: your ID

// ---------------------------------------------------------------------
// Test helper (given) — catches errors so unfinished exercises
// show ❌ instead of stopping the whole program.
// ---------------------------------------------------------------------
int passed = 0, total = 0;

void check(String label, Object? Function() actual, Object? expected) {
  total++;
  try {
    final value = actual();
    if ('$value' == '$expected') {
      passed++;
      print('  ✅ $label');
    } else {
      print('  ❌ $label → got: $value | expected: $expected');
    }
  } catch (e) {
    print('  ❌ $label → error: $e');
  }
}

// =====================================================================
// Exercise 1 — Null Safety: ?, ?., ??                     (≈ 8 min)
// Python analogy: Optional[str]; `name or 'Guest'`; getattr chains
// =====================================================================

// 1a. Return 'Hello, <name>!' or 'Hello, Guest!' when name is null.
String? greet(String? name) => 'Hello, ${name ?? 'Guest'}!'; // TODO

// 1b. Return the length of name after trim(); return 0 if name is null.
int nameLength(String? name) => name?.trim().length ?? 0; // TODO

class Address {
  final String? city;
  Address(this.city);
}

class User {
  final String name;
  final Address? address;
  User(this.name, [this.address]);
}

// 1c. Return the user's city, or 'Unknown' if user, address,
//     or city is null. One expression, no if-statements.
String cityOf(User? user){
    return user?.address?.city ?? 'Unknown';
} // TODO

// =====================================================================
// Exercise 2 — late                                        (≈ 4 min)
// =====================================================================
class Session {
  late final String token;

  // 2a. Assign token = '<user>-<length of user>'  e.g. 'manee-5'
  void login(String user) {
    token = '${user}-${user.length}';
    // TODO
  }
}

// 2b. Predict (answer with a letter):
//   What happens if you read `token` BEFORE calling login()?
//     A) returns null   B) returns ''   C) compile-time error
//     D) runtime LateInitializationError
const String q2b = 'D'; // TODO
//   What happens if you call login() TWICE on the same Session?
//     A) token is overwritten   B) runtime LateInitializationError
//     C) compile-time error     D) second call is ignored
const String q2c = 'B'; // TODO

// =====================================================================
// Exercise 3 — var / final / const                         (≈ 6 min)
// Read the lines below (do NOT uncomment them).
//   A: var count = 0;               count = 1;
//   B: final now = DateTime.now();  now = DateTime.now();
//   C: const pi = 3.14159;
//   D: const today = DateTime.now();
//   E: final scores = [1, 2];       scores.add(3);
//   F: const levels = [1, 2];       levels.add(3);
// =====================================================================
const String q3a = 'B,D'; // TODO: lines that are compile-time errors
const String q3b = 'E,F'; // TODO: line that compiles but fails at runtime
// 3c. Which widget CAN be const?  (Flutter, answer with letters)
//   A: Text('Welcome')
//   B: Text('Hi $username')            // username is a runtime variable
//   C: Padding(padding: EdgeInsets.all(8), child: Text('OK'))
//   D: Text(DateTime.now().toString())
const String q3c = 'A,C'; // TODO

// =====================================================================
// Exercise 4 — Collections & Generics                      (≈ 12 min)
// Python analogy: dict.get(k, 0), set(list), list comprehension,
//                 functools.reduce, collections.Counter
// =====================================================================
const Map<String, double> prices = {
  'coffee': 45.0,
  'tea': 35.0,
  'cake': 85.0,
  'sandwich': 65.0,
};

// 4a. Total price of items. Unknown items cost 0. Must NOT crash
//     on an empty list (hint: reduce() vs fold()).
double totalPrice(List<String> items) => items.fold(0.0,(prev,item)=>prev + (prices[item] ?? 0.0)); // TODO
// 4b. Remove duplicates.
Set<String> uniqueItems(List<String> items) => Set.from(items); // TODO

// 4c. Menu names with price > min, in UPPERCASE, in menu order.
//     Use where() and map() — no for-loop.
List<String> menuAbove(double min){
    return prices.entries.where((e)=>e.value > min).map((e)=>e.key.toUpperCase()).toList();
}

// 4d. Count how many times each item appears.
Map<String, int> countItems(List<String> items) {
  return {}; // TODO
}

// 4e. Generic function: return the last element, or fallback if empty.
//     Must work for List<int>, List<String>, ... (use a type parameter T)
// TODO: write lastOr here (and remove the // in its tests in main)

// =====================================================================
// Exercise 5 — Error Handling                              (≈ 8 min)
// Python analogy: class OutOfStock(Exception), try/except/finally,
//                 except ValueError
// =====================================================================
class OutOfStockException implements Exception {
  final String item;
  final int requested;

  final int available;
  OutOfStockException(this.item, this.requested, this.available);

}

final Map<String, int> stock = {'coffee': 3, 'cake': 1};
final List<String> attemptLog = [];

// 5a. Reduce stock by qty. If qty > available (missing item = 0),
//     throw OutOfStockException.
void buy(String item, int qty) {
  // TODO
}

// 5b. Call buy(). Return 'OK' on success, or
//     'Sorry, only <available> <item> left' on OutOfStockException.
//     ALWAYS add item to attemptLog (use finally).
String tryBuy(String item, int qty) {
  return ''; // TODO
}

// 5c. Parse a quantity typed by the user. Invalid input → 1.
int parseQuantity(String input) {
  return -1; // TODO
}

// =====================================================================
// Exercise 6 — Constructors                                (≈ 10 min)
// Python analogy: __init__ with defaults, @classmethod from_json
// =====================================================================
// ▶ Remove the // in front of every line of this class, then
//   replace each TODO with a constructor.
// class Product {
//   final String name;
//   final double price;
//   final String category;
//
//   // 6a. Unnamed constructor: name and price positional,
//   //     category optional named, default 'general'.
//   // TODO
//
//   // 6b. Named constructor Product.free(name): price 0, category 'promo'.
//   //     Use an initializer list.
//   // TODO
//
//   // 6c. Factory Product.fromJson(json): price may be int or double
//   //     in JSON; missing category → 'general';
//   //     negative price → throw FormatException.
//   // TODO
//
//   @override

