import 'package:flutter/material.dart';

void main() => runApp(const StudentResumeApp());

class StudentResumeApp extends StatelessWidget {
  const StudentResumeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Resume',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Resume')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, backgroundImage: AssetImage('assets/profile.jpg')),
            const SizedBox(height: 12),
            const Text('Raees Sajid Ali', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ResumePage()));
              },
              child: const Text('View Resume'),
            )
          ],
        ),
      ),
    );
  }
}

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Resume')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Education', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('BS Computer Science (In Progress) - KIU'),
          SizedBox(height: 12),
          Text('Skills', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('Flutter, Dart, Firebase, Git, UI/UX, HTML/CSS'),
          SizedBox(height: 12),
          Text('Hobbies', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('Coding, Hiking, Reading'),
        ],
      ),
    );
  }
}
