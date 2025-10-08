import 'package:flutter/material.dart';

/// Widget reutilizabil pentru specialități (Eye Specialist, Dentist, etc.)
class SpecialtyChipWidget extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;
  final Color? backgroundColor;

  const SpecialtyChipWidget({
    super.key,
    required this.title,
    required this.iconPath,
    this.onTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: backgroundColor ?? const Color(0xFFB2EBF2),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                iconPath,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 80,
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}