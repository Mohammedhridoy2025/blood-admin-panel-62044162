import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('হোম'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.go('/profile'),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '"এক বন্ধুর রক্ত, অন্য বন্ধুর জীবন"',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.go('/register'),
              child: const Text('রক্তদাতা হোন'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/requests'),
              child: const Text('জরুরি রক্ত প্রয়োজন?'),
            ),
             const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/find-donors'),
              child: const Text('রক্তদাতা খুঁজুন'),
            ),
          ],
        ),
      ),
    );
  }
}
