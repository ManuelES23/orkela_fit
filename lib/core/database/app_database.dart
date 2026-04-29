import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/exercise_dao.dart';
import 'daos/muscle_group_dao.dart';
import 'daos/notification_settings_dao.dart';
import 'daos/rest_day_dao.dart';
import 'daos/training_plan_dao.dart';
import 'daos/user_level_dao.dart';
import 'daos/user_profile_dao.dart';
import 'daos/weight_log_dao.dart';
import 'daos/workout_session_dao.dart';
import 'enums.dart';
import 'tables/exercises.dart';
import 'tables/muscle_groups.dart';
import 'tables/notification_settings.dart';
import 'tables/plan_days.dart';
import 'tables/rest_days.dart';
import 'tables/plan_exercises.dart';
import 'tables/session_exercise_logs.dart';
import 'tables/training_plans.dart';
import 'tables/user_muscle_group_selections.dart';
import 'tables/user_profiles.dart';
import 'tables/user_levels.dart';
import 'tables/weight_logs.dart';
import 'tables/workout_sessions.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UserProfiles,
    MuscleGroups,
    Exercises,
    TrainingPlans,
    PlanDays,
    PlanExercises,
    WorkoutSessions,
    SessionExerciseLogs,
    NotificationSettings,
    UserMuscleGroupSelections,
    WeightLogs,
    RestDays,
    UserLevels,
  ],
  daos: [
    UserProfileDao,
    MuscleGroupDao,
    ExerciseDao,
    TrainingPlanDao,
    WorkoutSessionDao,
    NotificationSettingsDao,
    WeightLogDao,
    RestDayDao,
    UserLevelDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedMuscleGroups();
      await _seedExercises();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await _migrateToV2();
      }
      if (from < 3) {
        await m.createTable(weightLogs);
      }
      if (from < 4) {
        await m.createTable(restDays);
        await customStatement(
          'ALTER TABLE user_profiles ADD COLUMN exercises_per_day INTEGER NOT NULL DEFAULT 0',
        );
        await customStatement(
          "ALTER TABLE user_profiles ADD COLUMN profile_photo_path TEXT NOT NULL DEFAULT ''",
        );
      }
      if (from < 5) {
        await customStatement(
          'ALTER TABLE plan_exercises ADD COLUMN is_manually_added INTEGER NOT NULL DEFAULT 0',
        );
        await _seedBulgarianSplitSquat();
      }
      if (from < 6) {
        await m.createTable(userLevels);
      }
      if (from < 7) {
        await customStatement(
          'ALTER TABLE exercises ADD COLUMN is_time_based INTEGER NOT NULL DEFAULT 0',
        );
        await customStatement(
          'ALTER TABLE plan_exercises ADD COLUMN duration_seconds INTEGER NOT NULL DEFAULT 0',
        );
        // Mark existing time-based exercises
        await customStatement(
          "UPDATE exercises SET is_time_based = 1 WHERE name_key IN ('ex_plank', 'ex_side_plank', 'ex_wall_sit')",
        );
        await customStatement(
          'ALTER TABLE session_exercise_logs ADD COLUMN duration_seconds INTEGER NOT NULL DEFAULT 0',
        );
      }
    },
  );

  Future<void> _migrateToV2() async {
    // Adjust difficulty: push-ups are too hard for true beginners
    await (update(exercises)..where(
      (e) => e.nameKey.isIn(['ex_push_ups', 'ex_wide_push_ups']),
    )).write(const ExercisesCompanion(difficulty: Value(2)));

    // Pull-ups / chin-ups require significant strength
    await (update(exercises)..where(
      (e) => e.nameKey.isIn(['ex_pull_ups', 'ex_chin_ups']),
    )).write(const ExercisesCompanion(difficulty: Value(3)));

    // Insert beginner-friendly alternatives
    await batch((b) {
      b.insertAll(exercises, [
        _ex(
          'ex_wall_push_ups',
          'ex_wall_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_knee_push_ups',
          'ex_knee_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_incline_push_ups',
          'ex_incline_push_ups_desc',
          1,
          ExerciseLocation.both,
          'Chair or Bench',
          1,
        ),
      ]);
    });
  }

  Future<void> _seedMuscleGroups() async {
    await batch((b) {
      b.insertAll(muscleGroups, [
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_chest'),
          iconName: Value('fitness_center'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_back'),
          iconName: Value('accessibility_new'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_shoulders'),
          iconName: Value('sports_gymnastics'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_biceps'),
          iconName: Value('front_hand'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_triceps'),
          iconName: Value('back_hand'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_legs'),
          iconName: Value('directions_walk'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_abs'),
          iconName: Value('self_improvement'),
        ),
        const MuscleGroupsCompanion(
          nameKey: Value('muscle_glutes'),
          iconName: Value('airline_seat_legroom_extra'),
        ),
      ]);
    });
  }

  Future<void> _seedExercises() async {
    await batch((b) {
      b.insertAll(exercises, [
        // ── Chest (muscleGroupId: 1) ──
        _ex(
          'ex_flat_bench_press',
          'ex_flat_bench_press_desc',
          1,
          ExerciseLocation.gym,
          'Bench, Barbell',
          2,
        ),
        _ex(
          'ex_incline_bench_press',
          'ex_incline_bench_press_desc',
          1,
          ExerciseLocation.gym,
          'Incline Bench, Barbell',
          2,
        ),
        _ex(
          'ex_decline_bench_press',
          'ex_decline_bench_press_desc',
          1,
          ExerciseLocation.gym,
          'Decline Bench, Barbell',
          3,
        ),
        _ex(
          'ex_dumbbell_chest_press',
          'ex_dumbbell_chest_press_desc',
          1,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_incline_dumbbell_press',
          'ex_incline_dumbbell_press_desc',
          1,
          ExerciseLocation.both,
          'Dumbbells, Incline Bench',
          2,
        ),
        _ex(
          'ex_dumbbell_flyes',
          'ex_dumbbell_flyes_desc',
          1,
          ExerciseLocation.both,
          'Dumbbells',
          2,
        ),
        _ex(
          'ex_cable_crossover',
          'ex_cable_crossover_desc',
          1,
          ExerciseLocation.gym,
          'Cable Machine',
          2,
        ),
        _ex(
          'ex_push_ups',
          'ex_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          2,
        ),
        _ex(
          'ex_wide_push_ups',
          'ex_wide_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          2,
        ),
        _ex(
          'ex_wall_push_ups',
          'ex_wall_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_knee_push_ups',
          'ex_knee_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_incline_push_ups',
          'ex_incline_push_ups_desc',
          1,
          ExerciseLocation.both,
          'Chair or Bench',
          1,
        ),
        _ex(
          'ex_diamond_push_ups',
          'ex_diamond_push_ups_desc',
          1,
          ExerciseLocation.both,
          'None',
          2,
        ),
        _ex(
          'ex_chest_dips',
          'ex_chest_dips_desc',
          1,
          ExerciseLocation.gym,
          'Parallel Bars',
          2,
        ),
        _ex(
          'ex_pec_deck',
          'ex_pec_deck_desc',
          1,
          ExerciseLocation.gym,
          'Pec Deck Machine',
          1,
        ),

        // ── Back (muscleGroupId: 2) ──
        _ex(
          'ex_pull_ups',
          'ex_pull_ups_desc',
          2,
          ExerciseLocation.both,
          'Pull-up Bar',
          3,
        ),
        _ex(
          'ex_chin_ups',
          'ex_chin_ups_desc',
          2,
          ExerciseLocation.both,
          'Pull-up Bar',
          3,
        ),
        _ex(
          'ex_lat_pulldown',
          'ex_lat_pulldown_desc',
          2,
          ExerciseLocation.gym,
          'Lat Pulldown Machine',
          1,
        ),
        _ex(
          'ex_barbell_row',
          'ex_barbell_row_desc',
          2,
          ExerciseLocation.both,
          'Barbell',
          2,
        ),
        _ex(
          'ex_dumbbell_row',
          'ex_dumbbell_row_desc',
          2,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_seated_cable_row',
          'ex_seated_cable_row_desc',
          2,
          ExerciseLocation.gym,
          'Cable Machine',
          1,
        ),
        _ex(
          'ex_t_bar_row',
          'ex_t_bar_row_desc',
          2,
          ExerciseLocation.gym,
          'T-Bar Row',
          2,
        ),
        _ex(
          'ex_face_pulls',
          'ex_face_pulls_desc',
          2,
          ExerciseLocation.gym,
          'Cable Machine',
          1,
        ),
        _ex(
          'ex_deadlift',
          'ex_deadlift_desc',
          2,
          ExerciseLocation.both,
          'Barbell',
          3,
        ),
        _ex(
          'ex_superman',
          'ex_superman_desc',
          2,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_reverse_snow_angels',
          'ex_reverse_snow_angels_desc',
          2,
          ExerciseLocation.both,
          'None',
          1,
        ),

        // ── Shoulders (muscleGroupId: 3) ──
        _ex(
          'ex_overhead_press',
          'ex_overhead_press_desc',
          3,
          ExerciseLocation.both,
          'Barbell',
          2,
        ),
        _ex(
          'ex_dumbbell_shoulder_press',
          'ex_dumbbell_shoulder_press_desc',
          3,
          ExerciseLocation.both,
          'Dumbbells',
          2,
        ),
        _ex(
          'ex_arnold_press',
          'ex_arnold_press_desc',
          3,
          ExerciseLocation.both,
          'Dumbbells',
          2,
        ),
        _ex(
          'ex_lateral_raises',
          'ex_lateral_raises_desc',
          3,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_front_raises',
          'ex_front_raises_desc',
          3,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_rear_delt_flyes',
          'ex_rear_delt_flyes_desc',
          3,
          ExerciseLocation.both,
          'Dumbbells',
          2,
        ),
        _ex(
          'ex_upright_row',
          'ex_upright_row_desc',
          3,
          ExerciseLocation.both,
          'Barbell or Dumbbells',
          2,
        ),
        _ex(
          'ex_shrugs',
          'ex_shrugs_desc',
          3,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_pike_push_ups',
          'ex_pike_push_ups_desc',
          3,
          ExerciseLocation.both,
          'None',
          2,
        ),
        _ex(
          'ex_military_press',
          'ex_military_press_desc',
          3,
          ExerciseLocation.gym,
          'Barbell, Rack',
          3,
        ),

        // ── Biceps (muscleGroupId: 4) ──
        _ex(
          'ex_barbell_curl',
          'ex_barbell_curl_desc',
          4,
          ExerciseLocation.both,
          'EZ Bar or Barbell',
          1,
        ),
        _ex(
          'ex_dumbbell_curl',
          'ex_dumbbell_curl_desc',
          4,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_hammer_curl',
          'ex_hammer_curl_desc',
          4,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_concentration_curl',
          'ex_concentration_curl_desc',
          4,
          ExerciseLocation.both,
          'Dumbbell',
          1,
        ),
        _ex(
          'ex_preacher_curl',
          'ex_preacher_curl_desc',
          4,
          ExerciseLocation.gym,
          'Preacher Bench, EZ Bar',
          2,
        ),
        _ex(
          'ex_incline_dumbbell_curl',
          'ex_incline_dumbbell_curl_desc',
          4,
          ExerciseLocation.both,
          'Dumbbells, Incline Bench',
          2,
        ),
        _ex(
          'ex_cable_curl',
          'ex_cable_curl_desc',
          4,
          ExerciseLocation.gym,
          'Cable Machine',
          1,
        ),
        _ex(
          'ex_ez_bar_curl',
          'ex_ez_bar_curl_desc',
          4,
          ExerciseLocation.both,
          'EZ Bar',
          1,
        ),
        _ex(
          'ex_reverse_curl',
          'ex_reverse_curl_desc',
          4,
          ExerciseLocation.both,
          'EZ Bar or Dumbbells',
          2,
        ),

        // ── Triceps (muscleGroupId: 5) ──
        _ex(
          'ex_close_grip_bench',
          'ex_close_grip_bench_desc',
          5,
          ExerciseLocation.gym,
          'Bench, Barbell',
          2,
        ),
        _ex(
          'ex_tricep_dips',
          'ex_tricep_dips_desc',
          5,
          ExerciseLocation.both,
          'Chair or Parallel Bars',
          2,
        ),
        _ex(
          'ex_skull_crushers',
          'ex_skull_crushers_desc',
          5,
          ExerciseLocation.both,
          'EZ Bar or Dumbbells',
          2,
        ),
        _ex(
          'ex_tricep_pushdown',
          'ex_tricep_pushdown_desc',
          5,
          ExerciseLocation.gym,
          'Cable Machine',
          1,
        ),
        _ex(
          'ex_overhead_tricep_extension',
          'ex_overhead_tricep_ext_desc',
          5,
          ExerciseLocation.both,
          'Dumbbell',
          1,
        ),
        _ex(
          'ex_kickbacks',
          'ex_kickbacks_desc',
          5,
          ExerciseLocation.both,
          'Dumbbells',
          1,
        ),
        _ex(
          'ex_diamond_push_ups_tricep',
          'ex_diamond_push_ups_tricep_desc',
          5,
          ExerciseLocation.both,
          'None',
          2,
        ),
        _ex(
          'ex_rope_pushdown',
          'ex_rope_pushdown_desc',
          5,
          ExerciseLocation.gym,
          'Cable Machine, Rope',
          1,
        ),

        // ── Legs (muscleGroupId: 6) ──
        _ex(
          'ex_barbell_squat',
          'ex_barbell_squat_desc',
          6,
          ExerciseLocation.gym,
          'Barbell, Rack',
          2,
        ),
        _ex(
          'ex_goblet_squat',
          'ex_goblet_squat_desc',
          6,
          ExerciseLocation.both,
          'Dumbbell',
          1,
        ),
        _ex(
          'ex_leg_press',
          'ex_leg_press_desc',
          6,
          ExerciseLocation.gym,
          'Leg Press Machine',
          1,
        ),
        _ex(
          'ex_lunges',
          'ex_lunges_desc',
          6,
          ExerciseLocation.both,
          'Dumbbells or None',
          1,
        ),
        _ex(
          'ex_bulgarian_split_squat',
          'ex_bulgarian_split_squat_desc',
          6,
          ExerciseLocation.both,
          'Dumbbells',
          2,
        ),
        _ex(
          'ex_leg_curl',
          'ex_leg_curl_desc',
          6,
          ExerciseLocation.gym,
          'Leg Curl Machine',
          1,
        ),
        _ex(
          'ex_leg_extension',
          'ex_leg_extension_desc',
          6,
          ExerciseLocation.gym,
          'Leg Extension Machine',
          1,
        ),
        _ex(
          'ex_calf_raises',
          'ex_calf_raises_desc',
          6,
          ExerciseLocation.both,
          'Dumbbells or None',
          1,
        ),
        _ex(
          'ex_romanian_deadlift',
          'ex_romanian_deadlift_desc',
          6,
          ExerciseLocation.both,
          'Dumbbells or Barbell',
          2,
        ),
        _ex(
          'ex_wall_sit',
          'ex_wall_sit_desc',
          6,
          ExerciseLocation.both,
          'None',
          1,
          isTimeBased: true,
        ),
        _ex(
          'ex_step_ups',
          'ex_step_ups_desc',
          6,
          ExerciseLocation.both,
          'Dumbbells, Step/Chair',
          1,
        ),
        _ex(
          'ex_sumo_squat',
          'ex_sumo_squat_desc',
          6,
          ExerciseLocation.both,
          'Dumbbell',
          1,
        ),
        _ex(
          'ex_front_squat',
          'ex_front_squat_desc',
          6,
          ExerciseLocation.gym,
          'Barbell, Rack',
          3,
        ),
        _ex(
          'ex_hack_squat',
          'ex_hack_squat_desc',
          6,
          ExerciseLocation.gym,
          'Hack Squat Machine',
          2,
        ),

        // ── Abs (muscleGroupId: 7) ──
        _ex(
          'ex_crunches',
          'ex_crunches_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_plank',
          'ex_plank_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
          isTimeBased: true,
        ),
        _ex(
          'ex_side_plank',
          'ex_side_plank_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
          isTimeBased: true,
        ),
        _ex(
          'ex_russian_twist',
          'ex_russian_twist_desc',
          7,
          ExerciseLocation.both,
          'Dumbbell or None',
          1,
        ),
        _ex(
          'ex_leg_raises',
          'ex_leg_raises_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_hanging_leg_raises',
          'ex_hanging_leg_raises_desc',
          7,
          ExerciseLocation.both,
          'Pull-up Bar',
          3,
        ),
        _ex(
          'ex_bicycle_crunches',
          'ex_bicycle_crunches_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_mountain_climbers',
          'ex_mountain_climbers_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_ab_wheel_rollout',
          'ex_ab_wheel_rollout_desc',
          7,
          ExerciseLocation.both,
          'Ab Wheel',
          2,
        ),
        _ex(
          'ex_cable_crunch',
          'ex_cable_crunch_desc',
          7,
          ExerciseLocation.gym,
          'Cable Machine',
          2,
        ),
        _ex(
          'ex_dead_bug',
          'ex_dead_bug_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_flutter_kicks',
          'ex_flutter_kicks_desc',
          7,
          ExerciseLocation.both,
          'None',
          1,
        ),

        // ── Glutes (muscleGroupId: 8) ──
        _ex(
          'ex_hip_thrust',
          'ex_hip_thrust_desc',
          8,
          ExerciseLocation.both,
          'Barbell or Dumbbell, Bench',
          2,
        ),
        _ex(
          'ex_glute_bridge',
          'ex_glute_bridge_desc',
          8,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_single_leg_glute_bridge',
          'ex_single_leg_glute_bridge_desc',
          8,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_donkey_kicks',
          'ex_donkey_kicks_desc',
          8,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_fire_hydrants',
          'ex_fire_hydrants_desc',
          8,
          ExerciseLocation.both,
          'None',
          1,
        ),
        _ex(
          'ex_cable_kickback',
          'ex_cable_kickback_desc',
          8,
          ExerciseLocation.gym,
          'Cable Machine',
          1,
        ),
        _ex(
          'ex_sumo_deadlift',
          'ex_sumo_deadlift_desc',
          8,
          ExerciseLocation.both,
          'Barbell or Dumbbells',
          2,
        ),
        _ex(
          'ex_curtsy_lunge',
          'ex_curtsy_lunge_desc',
          8,
          ExerciseLocation.both,
          'Dumbbells or None',
          1,
        ),
        _ex(
          'ex_bulgarian_split_squat',
          'ex_bulgarian_split_squat_desc',
          8,
          ExerciseLocation.both,
          'Dumbbells or None, Bench',
          2,
        ),
      ]);
    });
  }

  ExercisesCompanion _ex(
    String nameKey,
    String descKey,
    int muscleGroupId,
    ExerciseLocation location,
    String equipment,
    int difficulty, {
    bool isTimeBased = false,
  }) {
    return ExercisesCompanion(
      nameKey: Value(nameKey),
      descriptionKey: Value(descKey),
      muscleGroupId: Value(muscleGroupId),
      location: Value(location),
      equipmentNeeded: Value(equipment),
      difficulty: Value(difficulty),
      isTimeBased: Value(isTimeBased),
    );
  }

  Future<void> _seedBulgarianSplitSquat() async {
    await into(exercises).insert(
      _ex(
        'ex_bulgarian_split_squat',
        'ex_bulgarian_split_squat_desc',
        8,
        ExerciseLocation.both,
        'Dumbbells or None, Bench',
        2,
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'orkela_fit.sqlite'));
    return NativeDatabase(file);
  });
}
