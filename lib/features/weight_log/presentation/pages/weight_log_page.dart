import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../bloc/weight_log_bloc.dart';

class WeightLogPage extends StatelessWidget {
  const WeightLogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.weightLog)),
      body: BlocBuilder<WeightLogBloc, WeightLogState>(
        builder: (context, state) {
          return switch (state.status) {
            WeightLogStatus.initial || WeightLogStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            WeightLogStatus.loaded => _WeightLogContent(state: state),
            WeightLogStatus.error => Center(
              child: Text(state.errorMessage ?? l10n.error),
            ),
          };
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.onPrimary,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final l10n = context.l10n;
    final controller = TextEditingController();

    showDialog<void>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(l10n.addWeight),
            content: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.profileWeight,
                suffixText: 'kg',
              ),
              autofocus: true,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () {
                  final value = double.tryParse(controller.text.trim());
                  if (value != null && value > 0) {
                    context.read<WeightLogBloc>().add(
                      WeightLogAdded(
                        weight: value,
                        reminderTitle: l10n.weightReminderTitle,
                        reminderBody: l10n.weightReminderBody,
                      ),
                    );
                    Navigator.pop(dialogContext);
                  }
                },
                child: Text(l10n.save),
              ),
            ],
          ),
    );
  }
}

class _WeightLogContent extends StatelessWidget {
  const _WeightLogContent({required this.state});

  final WeightLogState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (state.logs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryGreen.withValues(alpha: 0.1),
                ),
                child: const Icon(
                  Icons.monitor_weight_outlined,
                  size: 48,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.noWeightLogs,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.darkOnSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Summary card
        _WeightSummary(state: state),
        const SizedBox(height: 16),
        // Chart
        if (state.logs.length >= 2) ...[
          _WeightChart(state: state),
          const SizedBox(height: 16),
        ],
        // History list
        _WeightHistory(state: state),
      ],
    );
  }
}

class _WeightSummary extends StatelessWidget {
  const _WeightSummary({required this.state});

  final WeightLogState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final change = state.weightChange;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.currentWeight,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${state.latestWeight?.toStringAsFixed(1)} kg',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            if (change != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color:
                      change <= 0
                          ? AppColors.primaryGreen.withValues(alpha: 0.15)
                          : AppColors.secondaryOrange.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      change <= 0 ? Icons.trending_down : Icons.trending_up,
                      size: 18,
                      color:
                          change <= 0
                              ? AppColors.primaryGreen
                              : AppColors.secondaryOrange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${change > 0 ? '+' : ''}${change.toStringAsFixed(1)} kg',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color:
                            change <= 0
                                ? AppColors.primaryGreen
                                : AppColors.secondaryOrange,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _WeightChart extends StatelessWidget {
  const _WeightChart({required this.state});

  final WeightLogState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    // Show last 10 entries, oldest first
    final entries = state.logs.reversed.toList();
    final displayEntries =
        entries.length > 10 ? entries.sublist(entries.length - 10) : entries;

    final weights = displayEntries.map((e) => e.weight).toList();
    final minW = weights.reduce((a, b) => a < b ? a : b) - 2;
    final maxW = weights.reduce((a, b) => a > b ? a : b) + 2;

    final spots = <FlSpot>[];
    for (var i = 0; i < displayEntries.length; i++) {
      spots.add(FlSpot(i.toDouble(), displayEntries[i].weight));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.weightProgress,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  minY: minW,
                  maxY: maxW,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: ((maxW - minW) / 4).clamp(1, 10),
                    getDrawingHorizontalLine:
                        (value) => FlLine(
                          color: AppColors.darkOutline,
                          strokeWidth: 0.5,
                        ),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= displayEntries.length) {
                            return const SizedBox.shrink();
                          }
                          final date = displayEntries[idx].loggedAt;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateFormat('d/M').format(date),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppColors.darkOnSurfaceVariant,
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                        interval: 1,
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${value.toInt()}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.darkOnSurfaceVariant,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      tooltipRoundedRadius: 8,
                      getTooltipItems:
                          (spots) =>
                              spots
                                  .map(
                                    (spot) => LineTooltipItem(
                                      '${spot.y.toStringAsFixed(1)} kg',
                                      theme.textTheme.bodySmall!.copyWith(
                                        color: AppColors.onPrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                  .toList(),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      preventCurveOverShooting: true,
                      color: AppColors.primaryGreen,
                      barWidth: 3,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.primaryGreen.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeightHistory extends StatelessWidget {
  const _WeightHistory({required this.state});

  final WeightLogState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.weightHistory,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...state.logs.map((log) {
              final dateStr = DateFormat('d MMM yyyy').format(log.loggedAt);
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.monitor_weight_outlined,
                  color: AppColors.primaryGreen,
                ),
                title: Text(
                  '${log.weight.toStringAsFixed(1)} kg',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  dateStr,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.darkOnSurfaceVariant,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  color: AppColors.darkDisabled,
                  onPressed: () {
                    context.read<WeightLogBloc>().add(
                      WeightLogDeleted(id: log.id),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
