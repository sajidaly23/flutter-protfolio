import 'package:flutter/material.dart';

void main() => runApp(const ResponsiveApp());

class ResponsiveApp extends StatelessWidget {
  const ResponsiveApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Portfolio',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;
    return Scaffold(
      appBar: AppBar(title: const Text('Portfolio')),
      drawer: isWide ? null : const Drawer(child: Center(child: Text('Menu'))),
      body: Row(
        children: [
          if (isWide) Container(width: 200, color: Colors.grey[200], child: const Center(child: Text('Menu'))),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const CircleAvatar(radius: 60, backgroundImage: AssetImage('assets/profile.jpg')),
                const SizedBox(height: 12),
                const Text('Raees Sajid Ali', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Card(child: ListTile(title: const Text('About'), subtitle: const Text('BSCS Student'))),
                Card(child: ListTile(title: const Text('Projects'), subtitle: const Text('LearnHub, IMX'))),
              ],
            ),
          )
        ],
      ),
    );
  }
}
