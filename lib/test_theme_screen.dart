import 'package:flutter/material.dart';

class TestThemeScreen extends StatelessWidget {
  const TestThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text
            const Text(
              'This is a text theme test',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 16),

            // TextField
            const TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your email',
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const SizedBox(height: 16),

            // Checkbox
            Row(
              children: [
                Checkbox(value: true, onChanged: (_) {}),
                const Text('Checkbox test'),
              ],
            ),

            const SizedBox(height: 16),

            // Chip
            const Chip(
              label: Text('Chip Test'),
            ),

            const SizedBox(height: 16),

            // Buttons
            ElevatedButton(
              onPressed: () {},
              child: const Text('Elevated Button'),
            ),

            const SizedBox(height: 8),

            OutlinedButton(
              onPressed: () {},
              child: const Text('Outlined Button'),
            ),

            const SizedBox(height: 16),

            // Bottom Sheet
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => const SizedBox(
                    height: 200,
                    child: Center(child: Text('Bottom Sheet Test')),
                  ),
                );
              },
              child: const Text('Show Bottom Sheet'),
            ),

          ],
        ),
      ),
    );
  }
}
