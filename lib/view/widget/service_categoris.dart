
import 'package:flutter/material.dart';

class CustomServiceItem extends StatelessWidget {
  final IconData icon;
  final String name;
  final Color backgroundColor;
  final Color iconColor;
  final double avatarSize;

  const CustomServiceItem({
    super.key,
    required this.icon,
    required this.name,
    this.backgroundColor = const Color(0xFFEAF5DC),
    this.iconColor = const Color(0xFF00C853),
    this.avatarSize = 60,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: avatarSize / 2,
            backgroundColor: backgroundColor,
            child: Icon(
              icon,
              size: avatarSize * 0.45,
              color: iconColor,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF292929),
            ),
          ),
        ],
      );
  }
}
