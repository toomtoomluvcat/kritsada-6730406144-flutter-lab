import 'package:material_ui/material_ui.dart';

// This entrypoint lets the lab run Problem 1 directly with `flutter run -t`.
void main() {
  runApp(const StudentProfile());
}

/// Problem 1 screen showing the student's name and ID as separate details.
/// Keep them separate so each value can have its own text style.
class StudentProfile extends StatelessWidget {
  const StudentProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Keep the Material 3 seed and AppBar theme color aligned with the page.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.amber),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        // The AppBarTheme sets the default; this color keeps this page explicit.
        appBar: AppBar(
          title: const Text("Student Profile"),
          backgroundColor: Colors.amber,
          centerTitle: true,
        ),
        // Center positions the vertical Column; its children render name first, ID second.
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Update the profile values here; styles can change independently.
              Text(
                'Kritsada Beapthong',
                style: (TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ),
              Text(
                '673040614-4',
                style: (TextStyle(fontStyle: FontStyle.italic, fontSize: 24)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
