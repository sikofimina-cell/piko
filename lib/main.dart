import 'package:flutter/material.dart';

void main() {
  runApp(const PikoApp());
}

class PikoApp extends StatelessWidget {
  const PikoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF111111),
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          surface: Color(0xFF1C1C1C),
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final _pages = const [
    HomePage(),
    SimplePage(title: 'Search'),
    SimplePage(title: 'Create'),
    SimplePage(title: 'Notifications'),
    SimplePage(title: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF111111),
        indicatorColor: const Color(0xFF2A2A2A),
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'Create'),
          NavigationDestination(icon: Icon(Icons.notifications_outlined), label: 'Notifications'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('PIKO', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, letterSpacing: 2)),
            Icon(Icons.chat_bubble_outline),
          ],
        ),
        SizedBox(height: 16),
        PostCard(
          author: 'Lina Haddad',
          time: '2h ago',
          text: 'Golden hour on the coast. Sometimes the best plans are the ones you don\'t make.',
        ),
        SizedBox(height: 12),
        PostCard(
          author: 'Mara Ellis',
          time: '5h ago',
          text: 'New sketches for the autumn series. Feedback welcome.',
        ),
      ],
    );
  }
}

class PostCard extends StatelessWidget {
  final String author;
  final String time;
  final String text;

  const PostCard({super.key, required this.author, required this.time, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF2A2A2A),
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(author, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(time, style: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(text, style: const TextStyle(fontSize: 15, height: 1.5)),
          const SizedBox(height: 12),
          Container(
            height: 190,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text('Photo', style: TextStyle(color: Color(0xFF8A8A8A))),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.favorite_border, size: 22),
              SizedBox(width: 20),
              Icon(Icons.chat_bubble_outline, size: 22),
              SizedBox(width: 20),
              Icon(Icons.send_outlined, size: 22),
            ],
          ),
        ],
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;

  const SimplePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(title, style: const TextStyle(fontSize: 20)));
  }
}
