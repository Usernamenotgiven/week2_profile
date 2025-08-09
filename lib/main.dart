import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Stateless widget for the profile section
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("My Profile"),
          backgroundColor: Colors.blueAccent,
        ),
        body: const ProfileScreen(),
      ),
    );
  }
}

// Stateful widget for displaying counter and button
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _likes = 0;

  void _incrementLikes() {
    setState(() {
      _likes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Profile image
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blueAccent, width: 3),
              image: const DecorationImage(
                image: AssetImage('assets/2416221.jpg'), // Put your image in assets folder
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Name
          const Text(
            "Pradeep Selvakumar",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          // Short bio
          const Text(
            "Flutter Developer | Tech Enthusiast | Lifelong Learner",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          // Row with likes and button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Likes: $_likes",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                onPressed: _incrementLikes,
                child: const Text("Like ❤️"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
