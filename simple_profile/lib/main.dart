import 'package:flutter/material.dart';

void main() => runApp(const SimpleProfileApp());

class SimpleProfileApp extends StatelessWidget {
  const SimpleProfileApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Profile',
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const CircleAvatar(radius: 60, backgroundImage: AssetImage('assets/profile.jpg')),
            const SizedBox(height: 16),
            const Text('Raees Sajid Ali', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('BSCS Student', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              child: ListTile(
                leading: const Icon(Icons.email),
                title: const Text('raeessajidali10@gmail.com'),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.phone),
                title: const Text('+923554719818'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
