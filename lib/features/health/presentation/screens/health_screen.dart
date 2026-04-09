import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_assistant_app/core/routes/app_routes.dart';
import 'package:personal_assistant_app/features/health/presentation/widgets/featured_card.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            // Scrollable content area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Featured Vitamins Card
                    InkWell(
                      onTap: () => context.push(AppRoutes.vitamins),
                      child: const FeaturedCard(
                        title: 'My Vitamins',
                        subtitle: 'Track your daily supplements',
                        icon: Icons.medication_rounded,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Coming Soon Section - fixed at bottom
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildComingSoonCard(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComingSoonCard(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(
              Icons.upcoming_outlined,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'More features coming soon',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Exercise tracking, Nutrition log, and more',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
