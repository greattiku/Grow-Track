import 'package:flutter/material.dart';

class CurrentAchievementCard extends StatelessWidget {
  final String? iconPath;
  final String? title;
  final String? description;
  final int? rewardPoints;

  const CurrentAchievementCard({
    super.key,
    this.iconPath,
    this.title,
    this.description,
    this.rewardPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.blue.shade700,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            height: 96,
            width: 96,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: iconPath == null ? Icon(Icons.card_giftcard, size: 40, color: Colors.white) : Image.asset(iconPath!, height: 56, width: 56),
            ),
          ),
          const SizedBox(height: 12),
          Text(title ?? "No Achievement Yet", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(description ?? "Keep claiming to unlock achievements", style: const TextStyle(color: Colors.white70), textAlign: TextAlign.center),
          if (rewardPoints != null) ...[
            const SizedBox(height: 8),
            Text("+${rewardPoints!} points", style: const TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold)),
          ]
        ],
      ),
    );
  }
}
