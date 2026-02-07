import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController numberController = TextEditingController();

  String result = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: numberController,
                decoration: InputDecoration(hintText: 'Enter number'),
              ),

              ElevatedButton(
                onPressed: () {
                  final text = numberController.text.trim();

                  if (text.isEmpty) {
                    setState(() {
                      result = 'Please enter a number';
                    });
                    return;
                  }

                  final numValue = int.tryParse(text);
                  if (numValue == null) {
                    setState(() {
                      result = 'Invalid number';
                    });
                    return;
                  }

                  setState(() {
                    result = (numValue % 2 == 0) ? 'Even' : 'Odd';
                  });
                },
                child: Text('Check'),
              ),

              Text(
                result,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
