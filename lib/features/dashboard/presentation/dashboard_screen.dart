import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../provider/dashboard_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: AppSizes.lg),
              _buildActiveWorkoutSection(context),
              const SizedBox(height: AppSizes.lg),

              _buildSectionTitle('Recommended for you'),
              const SizedBox(height: AppSizes.sm),
              _buildRecommendedList(),
              const SizedBox(height: AppSizes.lg),

              _buildExploreCard(
                title: 'Find me a personal Trainer',
                image: const AssetImage(
                  'assets/images/pexels-mikhail-nilov-6707489.png',
                ),
                onTap: () {},
              ),

              const SizedBox(height: AppSizes.md),

              _buildExploreCard(
                title: 'Find me group classes',
                image: const AssetImage(
                  'assets/images/pexels-mart-production-7894554.png',
                ),
                onTap: () {},
              ),

              const SizedBox(height: AppSizes.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Hello Jenna,', style: AppTextStyles.heading2),
        Text("Let's start exercising", style: AppTextStyles.heading2),
      ],
    );
  }

  Widget _buildActiveWorkoutSection(BuildContext context) {
    final workouts = [
      {
        'image': 'assets/images/pexels-olly-3769707.png',
        'label': 'Morning Run',
      },
      {
        'image': 'assets/images/pexels-cottonbro-4753996.png',
        'label': 'Leg Day',
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: workouts.map((workout) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
            child: _buildWorkoutBannerCard(
              imageUrl: workout['image']!,
              label: workout['label']!,
              onStart: () => context.go('/workout'),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWorkoutBannerCard({
    required String imageUrl,
    required String label,
    required VoidCallback onStart,
    Alignment alignment = Alignment.center,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      child: Stack(
        children: [
          SizedBox(
            height: 160,
            width: double.infinity,
            child: imageUrl.startsWith('http')
                ? Image.network(imageUrl, fit: BoxFit.cover)
                : Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                    alignment: alignment,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.card,
                      child: const Icon(
                        Icons.fitness_center,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
          ),
          Container(
            height: 160,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),
          ),
          Positioned(
            bottom: AppSizes.sm,
            left: AppSizes.sm,
            right: AppSizes.sm,
            child: Center(
              child: SizedBox(
                width: 100,
                height: 30,
                child: ElevatedButton(
                  onPressed: onStart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
                  ),
                  child: const Text(
                    'Start',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: AppTextStyles.heading2);
  }

  Widget _buildRecommendedList() {
    final items = [
      'assets/images/pexels-rethaferguson-3820293.png',
      'assets/images/pexels-jonathanborba-13896072.png',
      'assets/images/pexels-maksgelatin-4775199.png',
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            child: Image.asset(
              items[index],
              width: 108,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 120,
                color: AppColors.card,
                child: const Icon(Icons.image, color: AppColors.textSecondary),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExploreCard({
    required String title,
    required ImageProvider image,
    required VoidCallback onTap,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      child: Stack(
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: Image(
              image: image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppColors.card),
            ),
          ),
          Container(height: 120, color: Colors.black.withOpacity(0.5)),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  TextButton(
                    onPressed: onTap,
                    child: Text(
                      'Explore now',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
