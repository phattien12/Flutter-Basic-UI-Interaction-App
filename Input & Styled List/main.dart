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
      home: Exercise5(),
    );
  }
}

class Exercise5 extends StatefulWidget {
  const Exercise5({super.key});

  @override
  State<Exercise5> createState() => _Exercise5State();
}

class _Exercise5State extends State<Exercise5> {
  TextEditingController controller = TextEditingController();
  bool isBold = false;
  bool isColor = false;
  bool isLarge = false;

  List<Style> styles = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'User Interaction',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Type a message',
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Bold
                Switch(
                  value: isBold,
                  onChanged: (value) {
                    setState(() {
                      isBold = value;
                    });
                  },
                ),
                const Text('Bold'),

                const SizedBox(),

                // Color
                Switch(
                  value: isColor,
                  onChanged: (value) {
                    setState(() {
                      isColor = value;
                    });
                  },
                ),
                const Text('Color'),

                const SizedBox(),

                // Large
                Switch(
                  value: isLarge,
                  onChanged: (value) {
                    setState(() {
                      isLarge = value;
                    });
                  },
                ),
                const Text('Large'),
              ],
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (controller.text != '') {
                      styles.add(
                          Style(isBold, isColor, isLarge, controller.text));
                    }
                    controller.clear();
                  });
                },
                child: const Text('Save'),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: styles.length,
              itemBuilder: (context, index) {
                return Text(
                  '👉${styles[index].value}',
                  style: styles[index].getStyle(),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class Style {
  bool isBold = false;
  bool isColor = false;
  bool isLarge = false;
  String value;

  Style(this.isBold, this.isColor, this.isLarge, this.value);

  TextStyle getStyle() {
    return TextStyle(
      fontSize: isLarge ? 28 : 16,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      color: isColor ? Colors.blue : Colors.black,
    );
  }
}
