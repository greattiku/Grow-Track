import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CurrentAchievementCard extends StatelessWidget {
  final String? iconPath;
  final String? icon2;
  final String? title;
  final String? description;
  final int? rewardPoints;

  const CurrentAchievementCard({
    super.key,
    this.icon2,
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
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
iconPath == null ? Icon(Icons.card_giftcard, size: 40, color: Colors.white) : SvgPicture.asset(iconPath!, height: 56, width: 56),
if (rewardPoints != null) ...[
          const SizedBox(height: 8),
          Text("+${rewardPoints!} points", style: const TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold)),
        ]
          ],
        ),
        SizedBox(height: 8,),
        icon2 == null ? Icon(Icons.card_giftcard, size: 40, color: Colors.white) : SvgPicture.asset(icon2!, height: 188, width: 180),

        const SizedBox(height: 5),
        Text(title ?? "No Achievement Yet", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(description ?? "Keep claiming to unlock achievements", style: const TextStyle(color: Colors.white70), textAlign: TextAlign.center),
        
      ],
   );
  }
}
