import 'dart:convert';
import 'package:flutter/material.dart';

class CustomImageView extends StatelessWidget {
  final String? imagePath;
  final double? height;
  final double? width;
  final BoxFit fit;
  final String placeholder;

  const CustomImageView({
    super.key,
    this.imagePath,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.placeholder =
        'assets/images/placeholder.png', // Ensure you have a placeholder or handle it
  });

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.isEmpty) {
      return _buildPlaceholder();
    }

    if (imagePath!.startsWith('data:image')) {
      try {
        final base64String = imagePath!.split(',').last;
        return Image.memory(
          base64Decode(base64String),
          height: height,
          width: width,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
        );
      } catch (e) {
        return _buildPlaceholder();
      }
    } else if (imagePath!.startsWith('http')) {
      return Image.network(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    } else if (imagePath!.startsWith('assets')) {
      return Image.asset(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    }

    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      height: height,
      width: width,
      color: Colors.grey[200],
      child: const Icon(Icons.image, color: Colors.grey),
    );
  }
}
