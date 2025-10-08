import 'package:flutter/material.dart';

class DayChipWidget extends StatelessWidget {
  final String day;
  final String slots;
  final bool isSelected;
  final VoidCallback? onTap;

  const DayChipWidget({
    super.key,
    required this.day,
    required this.slots,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? const Color(0xFF00897B) : Colors.grey.shade300,
            ),
          ),
          child: Column(
            children: [
              Text(
                day,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: isSelected ? Colors.black : Colors.black87,
                ),
              ),
              Text(
                slots,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}