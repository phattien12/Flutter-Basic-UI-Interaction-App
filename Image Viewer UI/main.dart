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
      home: Exercise2(),
    );
  }
}

class Exercise2 extends StatelessWidget {
  const Exercise2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter Image Viewer',
        ),
        actions: const [
          Icon(Icons.more_vert),
        ],
        leading: InkWell(
          onTap: () {},
          child: const Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: Image.network(
          'https://picsum.photos/250?image=1',
          fit: BoxFit.cover,
          width: 300,
          height: 200,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.change_circle),
      ),
    );
  }
}
