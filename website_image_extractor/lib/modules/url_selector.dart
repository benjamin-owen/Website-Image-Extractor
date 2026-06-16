// A widget that contains the URL entry text field and button to grab images

import 'package:flutter/material.dart';

class UrlSelector extends StatefulWidget {
  const UrlSelector({super.key});

  @override
  State<UrlSelector> createState() => _UrlSelectorState();
}

class _UrlSelectorState extends State<UrlSelector> {
  // Text controller for URL input field
  final TextEditingController _urlController = TextEditingController();

  @override
  void dispose() {
    // Dispose of the text controller
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Enter URL:',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
        ),
        Expanded(
          child: TextField(
            controller: _urlController,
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
              debugPrint('Requested URL: ${_urlController.text}');
            },
            child: Text(
              'Grab Images'
            ),
          ),
        ),
      ],
    );
  }
}
