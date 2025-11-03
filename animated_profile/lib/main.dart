import 'package:flutter/material.dart';

void main() => runApp(const AnimatedProfileApp());

class AnimatedProfileApp extends StatelessWidget {
  const AnimatedProfileApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animated Profile',
      debugShowCheckedModeBanner: false,
      home: const AnimatedProfileScreen(),
    );
  }
}

class AnimatedProfileScreen extends StatefulWidget {
  const AnimatedProfileScreen({super.key});
  @override
  State<AnimatedProfileScreen> createState() => _AnimatedProfileScreenState();
}

class _AnimatedProfileScreenState extends State<AnimatedProfileScreen> {
  bool _show = false;
  @override
  void initState(){
    super.initState();
    Future.delayed(const Duration(milliseconds: 300),() {
      setState(()=>_show=true);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[900],
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 800),
          opacity: _show ? 1 : 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(radius: 60, backgroundImage: AssetImage('assets/profile.jpg')),
              const SizedBox(height: 12),
              Text('Raees Sajid Ali', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text('BSCS Student', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }
}
