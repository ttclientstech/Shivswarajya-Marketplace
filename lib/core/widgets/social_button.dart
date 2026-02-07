import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String label;
  final IconData? icon; // Fallback or use SVG asset path in real app
  final VoidCallback onPressed;
  final String? svgPath; // If we had assets

  const SocialButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.svgPath,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 56), // Flexible width
        side: const BorderSide(color: Color(0xFFE0E0E0)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        foregroundColor: Colors.black,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[Icon(icon, size: 24), const SizedBox(width: 8)],
          // In a real app we'd load SVGs here
          Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
