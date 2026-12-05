import 'package:flutter/material.dart';

void main() {
  runApp(BoxMargin());
}

class BoxMargin extends StatelessWidget {
  const BoxMargin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red, width: 2),
                color: Colors.red[200],
                borderRadius: BorderRadius.circular(4),
              ),

              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text("Kritsadda"),
                  SizedBox(width: 12),
                  Text("Beapthong"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
