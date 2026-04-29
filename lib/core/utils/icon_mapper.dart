import 'package:flutter/material.dart';
import 'package:orkela_fit/core/l10n/app_localizations.dart';

/// Maps icon name strings stored in the database to [IconData].
IconData iconDataFromName(String name) {
  return switch (name) {
    'fitness_center' => Icons.fitness_center,
    'accessibility_new' => Icons.accessibility_new,
    'sports_gymnastics' => Icons.sports_gymnastics,
    'front_hand' => Icons.front_hand,
    'back_hand' => Icons.back_hand,
    'directions_walk' => Icons.directions_walk,
    'self_improvement' => Icons.self_improvement,
    'airline_seat_legroom_extra' => Icons.airline_seat_legroom_extra,
    _ => Icons.circle,
  };
}

/// Maps muscle group name keys from the database to localized strings.
String localizedMuscleGroupName(AppLocalizations l10n, String nameKey) {
  return switch (nameKey) {
    'muscle_chest' => l10n.muscle_chest,
    'muscle_back' => l10n.muscle_back,
    'muscle_shoulders' => l10n.muscle_shoulders,
    'muscle_biceps' => l10n.muscle_biceps,
    'muscle_triceps' => l10n.muscle_triceps,
    'muscle_legs' => l10n.muscle_legs,
    'muscle_abs' => l10n.muscle_abs,
    'muscle_glutes' => l10n.muscle_glutes,
    _ => nameKey,
  };
}
