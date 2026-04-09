import 'package:flutter/material.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

class VitaminsCard extends StatelessWidget {
  final Vitamin vitamin;

  const VitaminsCard({required this.vitamin, super.key});

  Color _getRemainingColor(BuildContext context, double percentage) {
    final colorScheme = Theme.of(context).colorScheme;
    if (percentage < 0.2) return colorScheme.error;
    if (percentage < 0.5) return colorScheme.tertiary;
    return colorScheme.primary;
  }

  Widget _buildImageOrIcon(BuildContext context, double percentage) {
    final size = 56.0;

    // Show default icon if imageUrl is null
    if (vitamin.imageUrl == null) {
      return Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _getRemainingColor(context, percentage).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          Icons.medication_rounded,
          color: _getRemainingColor(context, percentage),
          size: 24,
        ),
      );
    }

    // Show image from URL
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        vitamin.imageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _getRemainingColor(context, percentage).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.medication_rounded,
              color: _getRemainingColor(context, percentage),
              size: 24,
            ),
          );
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final parts = vitamin.remaining.split('/');
    final current = int.tryParse(parts[0]) ?? 0;
    final max = int.tryParse(parts[1]) ?? 1;
    final percentage = current / max;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          // TODO: Show vitamin details
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with image/icon and name
              Row(
                children: [
                  _buildImageOrIcon(context, percentage),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vitamin.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${vitamin.dosage} · ${vitamin.frequency}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  _buildPercentageChip(context, percentage),
                ],
              ),
              const SizedBox(height: 16),

              // Progress section
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildInfoColumn(
                          context,
                          icon: Icons.inventory_2_outlined,
                          label: 'Remaining',
                          value: vitamin.remaining,
                          valueColor: _getRemainingColor(context, percentage),
                        ),
                        _buildInfoColumn(
                          context,
                          icon: Icons.schedule_outlined,
                          label: 'Time to eat',
                          value: vitamin.timeToEat,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: percentage,
                        minHeight: 8,
                        backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getRemainingColor(context, percentage),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPercentageChip(BuildContext context, double percentage) {
    final percentageText = '${(percentage * 100).toInt()}%';
    final color = _getRemainingColor(context, percentage);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        percentageText,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildInfoColumn(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}
