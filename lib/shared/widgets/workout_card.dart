import 'package:flutter/material.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';

class WorkoutCard extends StatelessWidget {
  final String title;
  final String duration;
  final String imageUrl;
  final VoidCallback onPlay;

  const WorkoutCard({
    super.key,
    required this.title,
    required this.duration,
    required this.imageUrl,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.sm),
      padding: const EdgeInsets.all(AppSizes.sm),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
            child: Image.network(
              imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(duration, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
          IconButton(
            onPressed: onPlay,
            icon: const Icon(
              Icons.play_circle,
              color: AppColors.primary,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}
