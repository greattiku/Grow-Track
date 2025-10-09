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
    return Padding(
      padding: const EdgeInsets.only(top: 8,right: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              iconPath == null
                  ? Icon(Icons.card_giftcard, size: 40, color: Colors.white)
                  : SvgPicture.asset(iconPath!, height: 20, width: 56),
              if (rewardPoints != null) ...[
                const SizedBox(height: 8),
                Text(
                  "+${rewardPoints!} points",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          icon2 == null
              ? Icon(Icons.card_giftcard, size: 40, color: Colors.white)
              : SvgPicture.asset(icon2!, height: 120, width: 180), 
          Text(
            title ?? "No Achievement Yet",
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
               color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            )
          ),
          Text(
            description ?? "Keep claiming to unlock achievements",
            style:Theme.of(context).textTheme.bodyMedium?.copyWith(
               color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
