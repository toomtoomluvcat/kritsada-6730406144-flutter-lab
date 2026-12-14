import 'package:material_ui/material_ui.dart';

import 'components/custom_font.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:  Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               CustomFont(
                "กฤษฎา แบบทอง",
                fontWeight: FontWeight.w700,
                fontSize: 32,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
