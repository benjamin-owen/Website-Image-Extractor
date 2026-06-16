import 'package:flutter/material.dart';

import 'modules/url_selector.dart';
import 'modules/image_preview.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            SizedBox(
              height: 8
            ),
            UrlSelector(),
            SizedBox(
              height: 8
            ),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(width: 8),
                  Expanded(
                    child: ImagePreview(
                      imageName: 'Placeholder Image',
                      imageResolutionWidth: 0,
                      imageResolutionHeight: 0,
                      imageUrl: 'https://www.bensuniverse.com/icons/logo.png',
                    )
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: ImagePreview(
                      imageName: 'Placeholder Image',
                      imageResolutionWidth: 0,
                      imageResolutionHeight: 0,
                      imageUrl: '',
                    ) // TODO remove
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: ImagePreview(
                      imageName: 'Placeholder Image',
                      imageResolutionWidth: 0,
                      imageResolutionHeight: 0,
                      imageUrl: '',
                    ) // TODO remove
                  ),
                  SizedBox(
                    width: 8
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8
            ),
          ],
        ),
      ),
    );
  }
}
