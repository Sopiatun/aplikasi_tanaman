import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        backgroundColor: Color(0xff1e9f6e),
      ),
      body: const Center(
        child: Text("Ini Halaman Profil", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
