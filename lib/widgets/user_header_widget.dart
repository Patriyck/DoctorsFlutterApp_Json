import 'package:flutter/material.dart';

/// Widget reutilizabil pentru header-ul cu informații utilizator
class UserHeaderWidget extends StatelessWidget {
  final String name;
  final String location;
  final String avatarPath;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onAvatarTap;

  const UserHeaderWidget({
    super.key,
    required this.name,
    required this.location,
    required this.avatarPath,
    this.onNotificationTap,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onAvatarTap,
          child: CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage(avatarPath),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 14,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    location,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none, size: 28),
          onPressed: onNotificationTap,
        ),
      ],
    );
  }
}