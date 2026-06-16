import 'package:flutter/material.dart';

class UrlSelector extends StatelessWidget {
  const UrlSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text('Enter URL:', textAlign: TextAlign.right),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
        ),
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'URL',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
        ),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              // Handle URL submission
            },
            child: Text('Grab Images'),
          ),
        ),
      ],
    );
  }
}
