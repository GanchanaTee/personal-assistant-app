import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_event.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_state.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

class TodaysVitaminsWidget extends StatelessWidget {
  const TodaysVitaminsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VitaminBloc, VitaminState>(
      builder: (context, state) {
        if (state is VitaminLoading) {
          return const _LoadingState();
        }

        if (state is! VitaminLoaded) {
          return const SizedBox.shrink();
        }

        final vitamins = state.vitamins;
        final todayIntakes = state.todayIntakes;

        if (vitamins.isEmpty) {
          return const _EmptyState();
        }

        // Count intakes per vitamin
        final intakeCounts = <String, int>{};
        for (final intake in todayIntakes) {
          intakeCounts[intake.vitaminId] =
              (intakeCounts[intake.vitaminId] ?? 0) + 1;
        }

        return Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Today's Vitamins",
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${todayIntakes.length} of ${vitamins.length} taken',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                          ),
                        ],
                      ),
                    ),
                    // Take button
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () =>
                              _showTakeModal(context, vitamins, intakeCounts),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Take',
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Modern progress indicator
                Row(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          // Background track
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          // Progress fill with gradient
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final progress = vitamins.isNotEmpty
                                  ? todayIntakes.length / vitamins.length
                                  : 0;
                              return Container(
                                width: constraints.maxWidth * progress,
                                height: 8,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF4FC3F7), // Light blue
                                      Color(0xFF29B6F6), // Medium blue
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Percentage indicator
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${vitamins.isNotEmpty ? ((todayIntakes.length / vitamins.length) * 100).toInt() : 0}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTakeModal(
    BuildContext context,
    List<Vitamin> vitamins,
    Map<String, int> intakeCounts,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          _TakeVitaminModal(vitamins: vitamins, intakeCounts: intakeCounts),
    );
  }
}

class _TakeVitaminModal extends StatefulWidget {
  final List<Vitamin> vitamins;
  final Map<String, int> intakeCounts;

  const _TakeVitaminModal({required this.vitamins, required this.intakeCounts});

  @override
  State<_TakeVitaminModal> createState() => _TakeVitaminModalState();
}

class _TakeVitaminModalState extends State<_TakeVitaminModal> {
  final Set<String> _selectedVitaminIds = {};

  void _toggleSelection(String vitaminId, bool canTake) {
    if (!canTake) return;
    setState(() {
      if (_selectedVitaminIds.contains(vitaminId)) {
        _selectedVitaminIds.remove(vitaminId);
      } else {
        _selectedVitaminIds.add(vitaminId);
      }
    });
  }

  void _takeSelected(BuildContext context) {
    final bloc = context.read<VitaminBloc>();
    for (final id in _selectedVitaminIds) {
      bloc.add(TakeVitamin(id));
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VitaminBloc, VitaminState>(
      builder: (context, state) {
        if (state is! VitaminLoaded) {
          return const SizedBox.shrink();
        }

        // Recalculate intake counts from current state
        final intakeCounts = <String, int>{};
        for (final intake in state.todayIntakes) {
          intakeCounts[intake.vitaminId] =
              (intakeCounts[intake.vitaminId] ?? 0) + 1;
        }

        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Text(
                      'Take Vitamins',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    if (_selectedVitaminIds.isNotEmpty)
                      Text(
                        '${_selectedVitaminIds.length} selected',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Vitamin list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: widget.vitamins.length,
                  itemBuilder: (context, index) {
                    final vitamin = widget.vitamins[index];
                    final taken = intakeCounts[vitamin.id] ?? 0;
                    final isSelected = _selectedVitaminIds.contains(vitamin.id);
                    final maxDaily = _getMaxDailyFrequency(vitamin.frequency);
                    final atDailyLimit = taken >= maxDaily;
                    return _ModalVitaminTile(
                      vitamin: vitamin,
                      timesTakenToday: taken,
                      maxDaily: maxDaily,
                      isSelected: isSelected,
                      isDisabled:
                          atDailyLimit ||
                          (vitamin.remaining.split('/')[0] == '0'),
                      onTap: () => _toggleSelection(
                        vitamin.id,
                        _canTakeVitamin(vitamin, taken),
                      ),
                    );
                  },
                ),
              ),
              // Bottom action bar
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(
                    top: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: SizedBox(
                    width: double.infinity,
                    child: Material(
                      color: _selectedVitaminIds.isEmpty
                          ? Theme.of(
                              context,
                            ).colorScheme.surfaceContainerHighest
                          : Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        onTap: _selectedVitaminIds.isEmpty
                            ? null
                            : () => _takeSelected(context),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            _selectedVitaminIds.isEmpty
                                ? 'Select vitamins to take'
                                : 'Take',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: _selectedVitaminIds.isEmpty
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant
                                      : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  bool _canTakeVitamin(Vitamin vitamin, int timesTakenToday) {
    final parts = vitamin.remaining.split('/');
    final current = int.tryParse(parts[0]) ?? 0;
    if (current == 0) return false;

    // Check daily frequency limit
    final maxDaily = _getMaxDailyFrequency(vitamin.frequency);
    return timesTakenToday < maxDaily;
  }

  int _getMaxDailyFrequency(String frequency) {
    final freq = frequency.toLowerCase();
    if (freq.contains('once') || freq.contains('1 time')) return 1;
    if (freq.contains('twice') ||
        freq.contains('2 time') ||
        freq.contains('2x'))
      return 2;
    if (freq.contains('thrice') ||
        freq.contains('3 time') ||
        freq.contains('3x'))
      return 3;
    if (freq.contains('4 time') || freq.contains('4x')) return 4;
    // Default to once daily if unclear
    return 1;
  }
}

class _ModalVitaminTile extends StatelessWidget {
  final Vitamin vitamin;
  final int timesTakenToday;
  final int maxDaily;
  final bool isSelected;
  final bool isDisabled;
  final VoidCallback onTap;

  const _ModalVitaminTile({
    required this.vitamin,
    required this.timesTakenToday,
    required this.maxDaily,
    required this.isSelected,
    required this.isDisabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final parts = vitamin.remaining.split('/');
    final current = int.tryParse(parts[0]) ?? 0;
    final total = int.tryParse(parts[1]) ?? 1;
    final remainingPct = total > 0 ? current / total : 0.0;
    final canTake = current > 0 && !isDisabled;

    final urgencyColor = _getUrgencyColor(context, remainingPct);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected
            ? Theme.of(context).colorScheme.primaryContainer
            : Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: canTake ? onTap : null,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Checkbox
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : isDisabled
                        ? Theme.of(context).colorScheme.surfaceContainerHighest
                        : Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: isDisabled
                          ? Theme.of(context).colorScheme.outlineVariant
                          : Theme.of(context).colorScheme.outline,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Icon(Icons.check_rounded, color: Colors.white, size: 18)
                      : null,
                ),
                const SizedBox(width: 16),
                // Vitamin icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isDisabled
                        ? Theme.of(context).colorScheme.surfaceContainerHighest
                        : urgencyColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.medication_rounded,
                      color: isDisabled
                          ? Theme.of(context).colorScheme.onSurfaceVariant
                          : urgencyColor,
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vitamin.name,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDisabled
                                  ? Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant
                                  : null,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDisabled
                                  ? Theme.of(
                                      context,
                                    ).colorScheme.surfaceContainerHighest
                                  : urgencyColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              vitamin.dosage,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: isDisabled
                                        ? Theme.of(
                                            context,
                                          ).colorScheme.onSurfaceVariant
                                        : urgencyColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          Text(
                            vitamin.frequency,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                          Text(
                            '• ${vitamin.timeToEat}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 12,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.inventory_2_outlined,
                                size: 14,
                                color: urgencyColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${vitamin.remaining} remaining',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: urgencyColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                          if (timesTakenToday > 0)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 14,
                                  color: timesTakenToday >= maxDaily
                                      ? Colors.orange
                                      : Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '×$timesTakenToday/$maxDaily today',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: timesTakenToday >= maxDaily
                                            ? Colors.orange
                                            : Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          if (isDisabled && timesTakenToday >= maxDaily)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'Daily limit reached',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getUrgencyColor(BuildContext context, double remainingPct) {
    final colorScheme = Theme.of(context).colorScheme;
    if (remainingPct < 0.2) return colorScheme.error;
    if (remainingPct < 0.5) return colorScheme.tertiary;
    return colorScheme.primary;
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 120,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Icon(
            Icons.medication_outlined,
            size: 56,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No vitamins yet',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first vitamin to start tracking',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
