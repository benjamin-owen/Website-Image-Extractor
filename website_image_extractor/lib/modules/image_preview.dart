// A widget that previews an image when selected (along with image info)

import 'package:flutter/material.dart';

class ImagePreview extends StatelessWidget {
  final String imageName;
  final int imageResolutionWidth;
  final int imageResolutionHeight;
  final String imageUrl;

  const ImagePreview({
    super.key,
    required this.imageName,
    required this.imageResolutionWidth,
    required this.imageResolutionHeight,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Image Preview:',
          style: TextStyle(
            fontWeight: FontWeight.bold
          )
        ),
        Text(
          'Name: $imageName',
          maxLines: 1,
          overflow: TextOverflow.ellipsis
        ),
        Text(
          'Resolution: ${imageResolutionWidth}x$imageResolutionHeight',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // Image preview (expands to fill available space while maintaining aspect ratio)
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black
              ),
            ),
            padding: EdgeInsets.all(8),
            child: imageUrl.isEmpty
                ? null
                : Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                  ),
          ),
        ),
      ],
    );
  }
}
