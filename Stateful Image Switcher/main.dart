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
      home: Exercise3(),
    );
  }
}

class Exercise3 extends StatefulWidget {
  const Exercise3({super.key});

  @override
  State<Exercise3> createState() => _Exercise3State();
}

class _Exercise3State extends State<Exercise3> {
  List<String> images = [
    'https://picsum.photos/250?image=1',
    'https://hanoispiritofplace.com/wp-content/uploads/2018/01/bo-suu-tap-hinh-nen-cuc-chat-danh-cho-dan-18.jpg',
    'https://hanoispiritofplace.com/wp-content/uploads/2018/01/bo-suu-tap-hinh-nen-cuc-chat-danh-cho-dan-6.jpg',
    'https://mega.com.vn/media/news/2605_hinh-nen-cong-nghe-pc54.jpg',
    'https://mega.com.vn/media/news/2605_hinh-nen-cong-nghe-pc22.jpg',
    'https://mega.com.vn/media/news/2605_hinh-nen-cong-nghe-pc16.jpg',
  ];

  String urlImageStop = './assets/images/stop.jpg';

  bool enableChange = true;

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
          onTap: () {
            setState(() {
              enableChange = false;
            });
          },
          child: const Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: enableChange
            ? Image.network(
                images[0],
                fit: BoxFit.cover,
                width: 300,
                height: 200,
              )
            : Image.asset(
                urlImageStop,
                fit: BoxFit.cover,
                width: 300,
                height: 200,
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            images.shuffle();
          });
        },
        child: const Icon(Icons.change_circle),
      ),
    );
  }
}
