import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Exercise6(),
    );
  }
}

class Exercise6 extends StatelessWidget {
  const Exercise6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          buildWidget('Align Start', MainAxisAlignment.start),
          buildWidget('Align Center', MainAxisAlignment.center),
          buildWidget('Align End', MainAxisAlignment.end),
          buildWidget('Align Space Around', MainAxisAlignment.spaceAround),
          buildWidget('Align Space Between', MainAxisAlignment.spaceBetween),
          buildWidget('Align Space Evenly', MainAxisAlignment.spaceEvenly),
        ],
      )),
    );
  }

  Widget buildWidget(String text, MainAxisAlignment value) {
    return Column(
      children: [
        const SizedBox(
          height: 30,
        ),
        Text(
          text,
        ),
        Container(
          color: Colors.blue,
          child: Row(
            mainAxisAlignment: value,
            children: [
              for (int i = 0; i < 3; i++)
                const Text(
                  '⭐',
                  style: TextStyle(fontSize: 50),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
