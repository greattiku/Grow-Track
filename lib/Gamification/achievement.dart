import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/current_achievement_card.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/app_constant.dart';

import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smart_habit_tracker/utils/images.dart';

class AchievementCard extends StatelessWidget {
  final String? iconPath;
  final String? title;
  final String? description;
  final bool unlocked;
  final int? requirement;

  const AchievementCard({
    super.key,
    this.iconPath,
    this.title,
    this.description,
    this.unlocked = false,
    this.requirement,
  });

  @override
  Widget build(BuildContext context) {
    Color _applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}
    final theme = Theme.of(context);
    return Column(
       mainAxisSize:MainAxisSize.min, // Use min size to prevent unnecessary space
      children: [
        Container(
          width: 120,
         height: 150,
           padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: 
              unlocked ? theme.colorScheme.primary : theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
             // SizedBox(height: 10),
            //  Spacer(),
              unlocked?
              SvgPicture.asset(
                iconPath ?? 'assets/placeholder.svg',
               height: 80,
              ): Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(360),
                  color:  Color.fromARGB(255, 66, 65, 65)// _applyOpacity(const Color.fromARGB(255, 50, 52, 55),0.0),
                ),
                child: Icon(Icons.lock,color:  Color.fromARGB(255, 245, 240, 240),),),
              SizedBox(height: 8),
            //  Spacer(),
              Text(
                title ?? "",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.whiteTextColor,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
                overflow:
                    TextOverflow.ellipsis,maxLines: 1, // Prevents overflow on long titles
              ),
        
              Text(
                description != null ? '$description' : '',
                //  requirement != null ? '$requirement-day Streak' : '',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.whiteTextColor,
                  fontSize: 8,
                ),
                textAlign: TextAlign.center,
                 overflow: TextOverflow.ellipsis,
                      maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class CustomTabLabel extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Alignment alignment;

  const CustomTabLabel({
    super.key,
    required this.text,
    required this.isSelected,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: alignment,
      child: Text(
        text,
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.onSecondary,
          fontSize: 16,
        ),
      ),
    );
  }
}


