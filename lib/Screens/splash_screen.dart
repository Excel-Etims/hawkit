import 'package:flutter/material.dart';
import 'package:hawkit/Auth/auth_gate.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Color(0xFF5f04f6),
        child: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => AuthGate()),
            );
          },
          child: Image(image: AssetImage('images/hawkit.png')),
        ),
      ),
    );
  }
}
