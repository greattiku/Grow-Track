import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
    return Column(
      children: [
        Row(
          children: [
iconPath == null ? Icon(Icons.card_giftcard, size: 40, color: Colors.white) : SvgPicture.asset(iconPath!, height: 56, width: 56),
if (rewardPoints != null) ...[
          const SizedBox(height: 8),
          Text("+${rewardPoints!} points", style: const TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold)),
        ]
          ],
        )
        ,
        const SizedBox(height: 12),
        Text(title ?? "No Achievement Yet", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(description ?? "Keep claiming to unlock achievements", style: const TextStyle(color: Colors.white70), textAlign: TextAlign.center),
        
      ],
    );
  }
}
