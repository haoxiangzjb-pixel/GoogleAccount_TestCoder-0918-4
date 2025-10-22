import 'package:flutter/material.dart';

class RandomGreetingWidget extends StatelessWidget {
  const RandomGreetingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Hello, Flutter User!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}