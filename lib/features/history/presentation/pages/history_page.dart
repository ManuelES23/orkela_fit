import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/utils/exercise_l10n.dart';
import '../../data/repositories/history_repository.dart';
import '../bloc/history_bloc.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.history)),
      body: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) {
          return switch (state.status) {
            HistoryStatus.initial || HistoryStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            HistoryStatus.loaded => _HistoryContent(state: state),
            HistoryStatus.error => Center(
              child: Text(state.errorMessage ?? l10n.error),
            ),
          };
        },
      ),
    );
  }
}

class _HistoryContent extends StatelessWidget {
  const _HistoryContent({required this.state});

  final HistoryState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        _WorkoutCalendar(state: state),
        const Divider(height: 1),
        Expanded(
          child:
              state.selectedDate != null
                  ? _DaySessions(state: state)
                  : Center(
                    child: Text(
                      l10n.selectDayToTrain,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.darkOnSurfaceVariant,
                      ),
                    ),
                  ),
        ),
      ],
    );
  }
}

class _WorkoutCalendar extends StatelessWidget {
  const _WorkoutCalendar({required this.state});

  final HistoryState state;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final focusedDay = state.focusedDate ?? now;
    final selectedDay = state.selectedDate;

    return TableCalendar<void>(
      firstDay: DateTime(2024),
      lastDay: now.add(const Duration(days: 365)),
      focusedDay: focusedDay,
      selectedDayPredicate:
          (day) => selectedDay != null && isSameDay(day, selectedDay),
      onDaySelected: (selectedDay, focusedDay) {
        context.read<HistoryBloc>().add(HistoryDaySelected(date: selectedDay));
      },
      onPageChanged: (focusedDay) {
        context.read<HistoryBloc>().add(
          HistoryMonthChanged(year: focusedDay.year, month: focusedDay.month),
        );
      },
      calendarFormat: CalendarFormat.month,
      availableCalendarFormats: const {CalendarFormat.month: ''},
      startingDayOfWeek: StartingDayOfWeek.monday,
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: Theme.of(
          context,
        ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        leftChevronIcon: const Icon(
          Icons.chevron_left,
          color: AppColors.primaryGreen,
        ),
        rightChevronIcon: const Icon(
          Icons.chevron_right,
          color: AppColors.primaryGreen,
        ),
      ),
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: Theme.of(
          context,
        ).textTheme.labelSmall!.copyWith(color: AppColors.darkOnSurfaceVariant),
        weekendStyle: Theme.of(
          context,
        ).textTheme.labelSmall!.copyWith(color: AppColors.darkDisabled),
      ),
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        todayDecoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryGreen, width: 1.5),
        ),
        todayTextStyle: Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: AppColors.primaryGreen),
        selectedDecoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primaryGreen,
        ),
        selectedTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: AppColors.onPrimary,
          fontWeight: FontWeight.bold,
        ),
        defaultTextStyle: Theme.of(context).textTheme.bodyMedium!,
        weekendTextStyle: Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: AppColors.darkOnSurfaceVariant),
      ),
      calendarBuilders: CalendarBuilders(
        markerBuilder: (context, date, _) {
          final normalized = DateTime(date.year, date.month, date.day);
          final isTrained = state.trainedDates.contains(normalized);
          final isRest = state.restDates.contains(normalized);

          if (!isTrained && !isRest) return null;

          return Positioned(
            bottom: 4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isTrained)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondaryOrange,
                    ),
                  ),
                if (isTrained && isRest) const SizedBox(width: 2),
                if (isRest)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.darkDisabled,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DaySessions extends StatelessWidget {
  const _DaySessions({required this.state});

  final HistoryState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final summaries = state.selectedDaySessions;
    final selectedDate = state.selectedDate!;
    final normalizedDate = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
    );
    final isRestDay = state.restDates.contains(normalizedDate);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Rest day toggle button
        _RestDayToggle(date: selectedDate, isRestDay: isRestDay),
        const SizedBox(height: 12),
        if (summaries.isEmpty && !isRestDay)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.event_busy,
                  size: 48,
                  color: AppColors.darkDisabled,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.noSessionsOnDate,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.darkOnSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        if (isRestDay && summaries.isEmpty)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.hotel,
                  size: 48,
                  color: AppColors.darkDisabled,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.restDayMarked,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.darkOnSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ...summaries.map((summary) => _SessionCard(summary: summary)),
      ],
    );
  }
}

class _RestDayToggle extends StatelessWidget {
  const _RestDayToggle({required this.date, required this.isRestDay});

  final DateTime date;
  final bool isRestDay;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return OutlinedButton.icon(
      onPressed: () {
        context.read<HistoryBloc>().add(HistoryRestDayToggled(date: date));
      },
      icon: Icon(isRestDay ? Icons.hotel : Icons.hotel_outlined, size: 18),
      label: Text(isRestDay ? l10n.removeRestDay : l10n.markRestDay),
      style: OutlinedButton.styleFrom(
        foregroundColor:
            isRestDay
                ? AppColors.secondaryOrange
                : AppColors.darkOnSurfaceVariant,
        side: BorderSide(
          color: isRestDay ? AppColors.secondaryOrange : AppColors.darkOutline,
        ),
      ),
    );
  }
}

class _SessionCard extends StatefulWidget {
  const _SessionCard({required this.summary});

  final SessionSummary summary;

  @override
  State<_SessionCard> createState() => _SessionCardState();
}

class _SessionCardState extends State<_SessionCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final session = widget.summary.session;
    final timeFormat = DateFormat.Hm();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap:
            widget.summary.exerciseDetails.isNotEmpty
                ? () => setState(() => _expanded = !_expanded)
                : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.primaryGreen.withValues(alpha: 0.15),
                    ),
                    child: const Icon(
                      Icons.fitness_center,
                      color: AppColors.primaryGreen,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          timeFormat.format(session.startTime),
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.timer_outlined,
                              size: 14,
                              color: AppColors.darkOnSurfaceVariant,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.sessionDuration(session.durationMinutes),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.darkOnSurfaceVariant,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Icon(
                              Icons.repeat,
                              size: 14,
                              color: AppColors.darkOnSurfaceVariant,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.setsLogged(widget.summary.totalSets),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.darkOnSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (widget.summary.exerciseDetails.isNotEmpty)
                    Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: AppColors.darkOnSurfaceVariant,
                    ),
                  if (session.completed)
                    const Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: Icon(
                        Icons.check_circle,
                        color: AppColors.primaryGreen,
                        size: 20,
                      ),
                    ),
                ],
              ),
              if (_expanded) ...[
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 12),
                ...widget.summary.exerciseDetails.map(
                  (detail) => _ExerciseDetailRow(detail: detail),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ExerciseDetailRow extends StatelessWidget {
  const _ExerciseDetailRow({required this.detail});

  final ExerciseDetail detail;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final name = localizedExerciseName(l10n, detail.exercise.nameKey);

    // Build sets summary: e.g. "3x12 @ 20kg"
    final setsSummary = detail.logs
        .map((log) {
          final reps = '${log.reps}';
          final weight =
              log.weight > 0 ? ' @ ${log.weight.toStringAsFixed(1)}kg' : '';
          return '$reps$weight';
        })
        .join(', ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, size: 6, color: AppColors.primaryGreen),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${l10n.setsLogged(detail.logs.length)}: $setsSummary',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.darkOnSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
