// =====================================================================
//  Essential Dart for Flutter — Exercises (STARTER)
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
  var freq =<String,int>{};
  for  (var item in items){
    freq[item] = (freq[item] ?? 0) +1;
  }
  return freq; // TODO
}

// 4e. Generic function: return the last element, or fallback if empty.
//     Must work for List<int>, List<String>, ... (use a type parameter T)
T lastOr<T>(List<T> items,T fallback){
    return items.isEmpty ? fallback:items.last;
}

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
//   throw OutOfStockException.
void buy(String item, int qty) {
  // TODO
  final on_stock  = stock[item] ?? 0 ;
  if (qty > on_stock){
    throw OutOfStockException(item,qty,on_stock);
  }
  stock[item] = on_stock - qty;
}

// 5b. Call buy(). Return 'OK' on success, or
//     'Sorry, only <available> <item> left' on OutOfStockException.
//     ALWAYS add item to attemptLog (use finally).
String tryBuy(String item, int qty) {
  try{
    attemptLog.add(item);
    buy(item,qty);
    return  'OK'; // TODO
  } on OutOfStockException catch(error) {
    return 'Sorry, only ${error.available} ${error.item} left';
  }

}

// 5c. Parse a quantity typed by the user. Invalid input → 1.
int parseQuantity(String input) {
  try{
     int qty = int.parse(input);
     return qty;
  } on FormatException{
    return 1;

  }
}

// =====================================================================
// Exercise 6 — Constructors                                (≈ 10 min)
// Python analogy: __init__ with defaults, @classmethod from_json
// =====================================================================
// ▶ Remove the // in front of every line of this class, then
//   replace each TODO with a constructor.
class Product {
  final String name;
  final double price;
  final String category;

  // 6a. Unnamed constructor: name and price positional,
  //     category optional named, default 'general'.
  Product(this.name, this.price, {this.category = 'general'});

  // 6b. Named constructor Product.free(name): price 0, category 'promo'.
  //     Use an initializer list.
  Product.free(this.name) : price = 0.0, category = 'promo';

  // 6c. Factory Product.fromJson(json): price may be int or double
  //     in JSON; missing category → 'general';
  //     negative price → throw FormatException.
  factory Product.fromJson(Map<String, dynamic> json) {
    final price = (json['price'] as num).toDouble();
    if (price < 0) {
      throw FormatException('Price must not be negative');
    }
    return Product(
      json['name'] as String,
      price,
      category: json['category'] as String? ?? 'general',
    );
  }

  @override
  String toString() => '$name (฿${price.toStringAsFixed(2)}, $category)';
}

// =====================================================================
// Exercise 7 — Extension Methods                           (≈ 6 min)
// =====================================================================
extension StudentIdValidation on String {
  // 7a. true if the string looks like '653040123-4' (9 digits, '-', 1 digit)
  bool get isValidKkuId =>
      length == 11 && RegExp(r'^[0-9]{9}-[0-9]$').hasMatch(this);

  // 7b. First letter of each word, uppercase: 'dart flutter app' → 'DFA'
  String get initials => trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .map((word) => word[0].toUpperCase())
      .join();
}

extension BahtFormat on double {
  // 7c. 12.5 → '฿12.50'
  String get baht => '฿${toStringAsFixed(2)}';
}

// =====================================================================
// Exercise 8 — Timer                                       (≈ 6 min)
// Python analogy: threading.Timer / a loop with time.sleep()
// =====================================================================

// 8a. Every 100 ms add the next number counting down from `from` to 1,
//     then add 'Lift off!', cancel the timer, and complete the future.
Future<List<String>> countdown(int from) {
  final completer = Completer<List<String>>();
  final out = <String>[];
  // TODO: Timer.periodic(...) — use timer.tick, out.add(...),
  //       timer.cancel(), completer.complete(out)
  Timer.periodic(const Duration(milliseconds: 100), (timer) {
    final remaining = from - timer.tick + 1;
    if (remaining > 0) {
      out.add('$remaining');
    }
    if (remaining <= 1) {
      out.add('Lift off!');
      timer.cancel();
      completer.complete(out);
    }
  });
  return completer.future;
}

// 8b. Predict the printed order (answer as a string, e.g. 'ABC'):
//   print('A');
//   Timer.run(() => print('B'));
//   print('C');
const String q8b = 'ACB'; // TODO

// =====================================================================
// ⭐ Bonus — Debouncer (Timer + ?.)  (for students who finish early)
// Typical use: wait until the user stops typing before searching.
// =====================================================================
class Debouncer {
  final Duration delay;
  Timer? _timer;
  Debouncer(this.delay);

  // Cancel the previous pending action (if any), then schedule this one.
  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() => _timer?.cancel();
}

// =====================================================================
// Tests
// =====================================================================
Future<void> main() async {
  print('Student: $studentId\n');

  print('Exercise 1 — Null safety');
  check('greet(null)', () => greet(null), 'Hello, Guest!');
  check('greet("Manee")', () => greet('Manee'), 'Hello, Manee!');
  check('nameLength("  Dart  ")', () => nameLength('  Dart  '), 4);
  check('nameLength(null)', () => nameLength(null), 0);
  check('cityOf(null)', () => cityOf(null), 'Unknown');
  check('cityOf(no address)', () => cityOf(User('Mana')), 'Unknown');
  check('cityOf(null city)', () => cityOf(User('Mana', Address(null))), 'Unknown');
  check('cityOf(Khon Kaen)', () => cityOf(User('Mana', Address('Khon Kaen'))), 'Khon Kaen');

  print('\nExercise 2 — late');
  check('login token', () {
    final s = Session()..login('manee');
    return s.token;
  }, 'manee-5');

  print('\nExercise 4 — Collections & Generics');
  check('totalPrice([])', () => totalPrice([]), 0.0);
  check('totalPrice(coffee, cake, unknown)',
      () => totalPrice(['coffee', 'cake', 'unknown']), 130.0);
  check('uniqueItems', () => uniqueItems(['tea', 'cake', 'tea']), {'tea', 'cake'});
  check('menuAbove(50)', () => menuAbove(50), ['CAKE', 'SANDWICH']);
  check('countItems', () => countItems(['coffee', 'cake', 'coffee', 'tea']),
      {'coffee': 2, 'cake': 1, 'tea': 1});
  check('lastOr<int>([], 0)', () => lastOr<int>([], 0), 0);
  check('lastOr(["a","b"], "z")', () => lastOr(['a', 'b'], 'z'), 'b');

  print('\nExercise 5 — Error handling');
  check('tryBuy(coffee, 2)', () => tryBuy('coffee', 2), 'OK');
  check('stock after buy', () => stock['coffee'], 1);
  check('tryBuy(cake, 5)', () => tryBuy('cake', 5), 'Sorry, only 1 cake left');
  check('tryBuy(tea, 1)', () => tryBuy('tea', 1), 'Sorry, only 0 tea left');
  check('attemptLog (finally)', () => attemptLog, ['coffee', 'cake', 'tea']);
  check('parseQuantity(" 4 ")', () => parseQuantity(' 4 '), 4);
  check('parseQuantity("two")', () => parseQuantity('two'), 1);

  print('\nExercise 6 — Constructors');
  // ▶ Remove the // below when your constructors are written
  // check('unnamed', () => Product('Latte', 55), 'Latte (฿55.00, general)');
  // check('named param', () => Product('Brownie', 40, category: 'bakery'),
  //     'Brownie (฿40.00, bakery)');
  // check('Product.free', () => Product.free('Sticker'), 'Sticker (฿0.00, promo)');
  // check('fromJson (int price)', () => Product.fromJson({'name': 'Mocha', 'price': 60}),
  //     'Mocha (฿60.00, general)');
  // check('fromJson (negative)', () {
  //   try {
  //     Product.fromJson({'name': 'Bad', 'price': -5});
  //     return 'no error';
  //   } on FormatException {
  //     return 'FormatException';
  //   }
  // }, 'FormatException');

  print('\nExercise 7 — Extension methods');
  // ▶ Remove the // below when your extensions are written
  // check('my studentId is valid', () => studentId.isValidKkuId, true);
  // check('"6530401234"', () => '6530401234'.isValidKkuId, false);
  // check('"65304012-34"', () => '65304012-34'.isValidKkuId, false);
  // check('initials', () => '  dart flutter   app '.initials, 'DFA');
  // check('12.5.baht', () => 12.5.baht, '฿12.50');

  print('\nExercise 8 — Timer');
  final start = int.parse(studentId[studentId.length - 1]) + 3;
  final expected = [for (var i = start; i > 0; i--) '$i', 'Lift off!'];
  final result = await countdown(start).timeout(
    const Duration(seconds: 3),
    onTimeout: () => ['timeout — did you complete the future?'],
  );
  check('countdown($start)', () => result, expected);
  print('  Your countdown: ${result.join(' ')}');

  print('\n⭐ Bonus — Debouncer');
  final calls = <String>[];
  final d = Debouncer(const Duration(milliseconds: 100));
  d.run(() => calls.add('k'));
  d.run(() => calls.add('kk'));
  d.run(() => calls.add('kku'));
  await Future.delayed(const Duration(milliseconds: 300));
  check('only last call runs', () => calls, ['kku']);
  d.dispose();

  print('\nScore: $passed / $total  (+ written answers q2b, q2c, q3a–q3c, q8b)');
}
