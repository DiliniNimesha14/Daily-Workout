import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../shared/widgets/primary_button.dart';
import '../provider/workout_provider.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WorkoutProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeroImage(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Tags ──
                  _buildTags(provider),
                  const SizedBox(height: AppSizes.md),

                  // ── Start Training Button ──
                  PrimaryButton(label: 'Start Training', onPressed: () {}),
                  const SizedBox(height: AppSizes.lg),

                  // ── Round 01 ──
                  _buildRoundSection(
                    title: 'Round 01',
                    exercises: [
                      {
                        'name': 'Side Stretch Left',
                        'duration': '3x',
                        'image': 'assets/images/exercise1.png',
                      },
                      {
                        'name': 'Side Stretch Right',
                        'duration': '3x',
                        'image': 'assets/images/exercise1.png',
                      },
                    ],
                  ),
                  const SizedBox(height: AppSizes.md),

                  // ── Round 02 ──
                  _buildRoundSection(
                    title: 'Round 02',
                    exercises: [
                      {
                        'name': 'Side Stretch Left',
                        'duration': '3x',
                        'image': 'assets/images/exercise1.png',
                      },
                    ],
                  ),
                  const SizedBox(height: AppSizes.lg),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 400,
          width: double.infinity,
          child: Image.asset(
            'assets/images/pexels-hero-workout.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 350,
              color: AppColors.card,
              child: const Icon(
                Icons.fitness_center,
                color: AppColors.textSecondary,
                size: 60,
              ),
            ),
          ),
        ),

        // Dark gradient overlay
        Container(
          height: 400,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.5)],
            ),
          ),
        ),

        Positioned(
          top: 5,
          left: AppSizes.md,
          child: SafeArea(
            child: GestureDetector(
              onTap: () => context.go('/dashboard'),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ),
        // 👈 Title inside image at bottom
        Positioned(
          bottom: AppSizes.md,
          left: AppSizes.md,
          right: AppSizes.md,
          child: Text(
            'Full Body Workout',
            style: AppTextStyles.heading1.copyWith(
              color: Colors.white,
              shadows: [
                Shadow(blurRadius: 8, color: Colors.black.withOpacity(0.8)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTags(WorkoutProvider provider) {
    final tags = [
      {'label': 'Cardio', 'color': AppColors.tagCardio},
      {'label': 'Boxing', 'color': AppColors.tagBoxing},
      {'label': 'Zumba', 'color': AppColors.tagZumba},
      {'label': 'Hiking', 'color': AppColors.tagHiking},
    ];

    return Wrap(
      spacing: AppSizes.sm,
      children: tags.map((tag) {
        final isSelected = provider.selectedTag == tag['label'];
        return GestureDetector(
          onTap: () => provider.selectTag(tag['label'] as String),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: AppSizes.xs,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? (tag['color'] as Color)
                  : (tag['color'] as Color).withOpacity(0.3),
              borderRadius: BorderRadius.circular(AppSizes.radiusFull),
            ),
            child: Text(
              tag['label'] as String,
              style: AppTextStyles.bodyMedium.copyWith(
                color: Colors.white,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRoundSection({
    required String title,
    required List<Map<String, String>> exercises,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // 👈 one single white card
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Round title inside the card
          Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(
                color: const Color.fromARGB(255, 0, 0, 0),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(height: 1),

          // Exercises
          ...exercises.asMap().entries.map((entry) {
            final index = entry.key;
            final exercise = entry.value;
            return Column(
              children: [
                _buildExerciseItem(exercise),
                if (index < exercises.length - 1)
                  const Divider(
                    height: 1,
                    indent: AppSizes.md,
                    endIndent: AppSizes.md,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildExerciseItem(Map<String, String> exercise) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.sm),
      child: Row(
        children: [
          // Exercise image
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
            child: Image.asset(
              exercise['image']!,
              width: 56,
              height: 50,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 56,
                height: 56,
                color: AppColors.surface,
                child: const Icon(
                  Icons.directions_run,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSizes.md),

          // Name + duration
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise['name']!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: const Color.fromARGB(255, 0, 0, 0),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  exercise['duration']!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Play button
          Container(
            width: 36,
            height: 36,
            margin: const EdgeInsets.only(right: 8),
            decoration: const BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(18),
              child: const Icon(
                Icons.play_arrow,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
