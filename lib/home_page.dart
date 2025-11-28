import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Color(0xff1e9f6e),
      ),
      body: const Center(
        child: Text("Ini Halaman Home", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
