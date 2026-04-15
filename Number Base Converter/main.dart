import 'package:flutter/material.dart';
import 'package:units_converter/properties/numeral_systems.dart';

// steps:
// 1) run: dart --version (command prompt)
// 2) In pubspec.yaml file.
// dependencies:
//   flutter:
//     sdk: flutter
//   units_converter: ^2.0.0 (add this)  # Choose a version compatible with Dart SDK (in my computer is 2.17.0)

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
      home: Exercise4(),
    );
  }
}

class Exercise4 extends StatefulWidget {
  const Exercise4({super.key});

  @override
  State<Exercise4> createState() => _Exercise4State();
}

class _Exercise4State extends State<Exercise4>
    with SingleTickerProviderStateMixin {
  TextEditingController controller = TextEditingController();
  String binaryValue = '';
  String hexadecimalValue = '';
  String octalValue = '';

  // Animation controller for color animations
  late AnimationController _animationController;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.blue,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Base Converter'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              onChanged: (value) {
                convert(value);
                _animationController.forward(
                    from: 0); // Trigger animation on input change
              },
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Decimal',
              ),
            ),
            const SizedBox(height: 20),
            AnimatedBuilder(
              animation: _colorAnimation,
              builder: (context, child) {
                return Column(
                  children: [
                    AnimatedDefaultTextStyle(
                      style: TextStyle(
                        color: _colorAnimation.value,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      duration: const Duration(milliseconds: 500),
                      child: Text(binaryValue == '' ? 'Binary' : binaryValue),
                    ),
                    const SizedBox(height: 10),
                    AnimatedDefaultTextStyle(
                      style: TextStyle(
                        color: _colorAnimation.value,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      duration: const Duration(milliseconds: 500),
                      child: Text(hexadecimalValue == ''
                          ? 'Hexadecimal'
                          : '0x$hexadecimalValue'),
                    ),
                    const SizedBox(height: 10),
                    AnimatedDefaultTextStyle(
                      style: TextStyle(
                        color: _colorAnimation.value,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      duration: const Duration(milliseconds: 500),
                      child: Text(octalValue == '' ? 'Octal' : '0$octalValue'),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void convert(String value) {
    // Chuyển đổi từ Decimal sang các hệ khác
    var number = NumeralSystems()..convert(NUMERAL_SYSTEMS.decimal, value);

    // Lấy giá trị Binary (nhị phân)
    binaryValue = number.binary.stringValue.toString();

    // Lấy giá trị Hexadecimal (thập lục phân)
    hexadecimalValue = number.hexadecimal.stringValue.toString();

    // Lấy giá trị Octal (bát phân)
    octalValue = number.octal.stringValue.toString();

    setState(() {});
  }
}
