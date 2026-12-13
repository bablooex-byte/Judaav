import 'package:flutter/material.dart';

void main() => runApp(const JudaavApp());

class JudaavApp extends StatelessWidget {
  const JudaavApp({super.key});

  @override
  Widget build(BuildContext context) {
    const forest = Color(0xFF176B50);
    return MaterialApp(
      title: 'judaav',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: forest),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8F3),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('judaav', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Your people. Your moments.',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('A place to share and stay connected.',
              style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    CircleAvatar(child: Text('J')),
                    SizedBox(width: 12),
                    Text('Welcome to judaav', style: TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 18),
                  const Text('Your social world starts here. Share a moment with your community.'),
                  const SizedBox(height: 18),
                  Row(children: [
                    Icon(Icons.favorite_border, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 6),
                    const Text('Like'),
                    const SizedBox(width: 22),
                    const Icon(Icons.mode_comment_outlined),
                    const SizedBox(width: 6),
                    const Text('Comment'),
                  ]),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.people_outline), label: 'Friends'),
          NavigationDestination(icon: Icon(Icons.add_box_outlined), label: 'Create'),
          NavigationDestination(icon: Icon(Icons.chat_outlined), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
