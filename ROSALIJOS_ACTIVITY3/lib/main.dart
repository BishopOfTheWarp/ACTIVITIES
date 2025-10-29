import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ButtonDemo(),
    );
  }
}

class ButtonDemo extends StatefulWidget {
  const ButtonDemo({super.key});

  @override
  State<ButtonDemo> createState() => _ButtonDemoState();
}

class _ButtonDemoState extends State<ButtonDemo> {
  String displayText = "Hello go press a button below.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons & User Interaction')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              displayText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 30),

            // ElevatedButton
            ElevatedButton(
              onPressed: () {
                setState(() {
                  displayText = "You pressed the ElevatedButton!";
                });
              },
              child: const Text("Elevated Button"),
            ),

            const SizedBox(height: 15),

            // TextButton
            TextButton(
              onPressed: () {
                setState(() {
                  displayText = "You pressed the TextButton!";
                });
              },
              child: const Text(
                "Text Button",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
