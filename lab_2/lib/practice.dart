import 'package:flutter/material.dart';

void main() {
  runApp(const Practice());
}

class Practice extends StatelessWidget {
  const Practice({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.amber,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text("Student Profile")),
        body: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Container(
                margin:const EdgeInsets.only(top:16),
                child: const Column(children:  [
                  Text("Kritsada beapthong",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                  Text("Computer engineering",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                  Text("673040614-4"),
                ],
)              ),
            ],
          ),
        ),
      ),
    );
  }
}
