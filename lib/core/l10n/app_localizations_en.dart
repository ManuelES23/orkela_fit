// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Orkela Fit';

  @override
  String get navHome => 'Home';

  @override
  String get navPlan => 'Plan';

  @override
  String get navTrain => 'Train';

  @override
  String get navHistory => 'History';

  @override
  String get navProfile => 'Profile';

  @override
  String get onboardingWelcome => 'Welcome to Orkela Fit';

  @override
  String get onboardingWelcomeDesc => 'Your personal training companion. Let\'s set up your profile to create the perfect plan for you.';

  @override
  String get onboardingStart => 'Get Started';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingFinish => 'Finish';

  @override
  String get profileName => 'Name';

  @override
  String get profileAge => 'Age';

  @override
  String get profileWeight => 'Weight (kg)';

  @override
  String get profileHeight => 'Height (cm)';

  @override
  String get profileGender => 'Gender';

  @override
  String get profileGenderMale => 'Male';

  @override
  String get profileGenderFemale => 'Female';

  @override
  String get profileGenderOther => 'Other';

  @override
  String get goalTitle => 'What is your goal?';

  @override
  String get goalLoseWeight => 'Lose Weight';

  @override
  String get goalLoseWeightDesc => 'Burn fat and reduce body weight with cardio and high-rep training';

  @override
  String get goalGainMuscle => 'Gain Muscle';

  @override
  String get goalGainMuscleDesc => 'Build muscle mass with progressive overload and hypertrophy training';

  @override
  String get goalMaintain => 'Maintain';

  @override
  String get goalMaintainDesc => 'Keep your current fitness level with balanced routines';

  @override
  String get locationTitle => 'Where do you train?';

  @override
  String get locationHome => 'Home';

  @override
  String get locationHomeDesc => 'Training with dumbbells, EZ bar, bodyweight';

  @override
  String get locationGym => 'Gym';

  @override
  String get locationGymDesc => 'Full access to machines, barbells, and equipment';

  @override
  String get muscleGroupTitle => 'Which areas do you want to train?';

  @override
  String get muscleGroupFullBody => 'Full Body';

  @override
  String get muscleGroupSelectAreas => 'Select specific areas';

  @override
  String get levelTitle => 'Experience level';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelBeginnerDesc => 'Less than 6 months of training';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelIntermediateDesc => '6 months to 2 years of training';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get levelAdvancedDesc => 'More than 2 years of consistent training';

  @override
  String get daysPerWeekTitle => 'How many days per week?';

  @override
  String daysPerWeek(int count) {
    return '$count days';
  }

  @override
  String get trainingPlan => 'Training Plan';

  @override
  String get generatePlan => 'Generate Plan';

  @override
  String get regeneratePlan => 'Regenerate Plan';

  @override
  String get currentPlan => 'Current Plan';

  @override
  String get noPlanYet => 'No plan yet. Generate one based on your profile!';

  @override
  String planDay(int number) {
    return 'Day $number';
  }

  @override
  String get exercises => 'Exercises';

  @override
  String exerciseSets(int count) {
    return '$count sets';
  }

  @override
  String exerciseReps(int count) {
    return '$count reps';
  }

  @override
  String exerciseRest(int seconds) {
    return '${seconds}s rest';
  }

  @override
  String get exerciseDuration => 'Duration';

  @override
  String exerciseDurationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String exerciseWeight(double weight) {
    return '$weight kg';
  }

  @override
  String get workout => 'Workout';

  @override
  String get startWorkout => 'Start Workout';

  @override
  String get finishWorkout => 'Finish Workout';

  @override
  String get workoutInProgress => 'Workout in progress';

  @override
  String get workoutComplete => 'Workout complete!';

  @override
  String workoutDuration(int minutes) {
    return 'Duration: $minutes min';
  }

  @override
  String get restTimer => 'Rest Timer';

  @override
  String get skipRest => 'Skip Rest';

  @override
  String setComplete(int current, int total) {
    return 'Set $current of $total';
  }

  @override
  String get history => 'History';

  @override
  String get noWorkoutsYet => 'No workouts yet. Start your first session!';

  @override
  String get workoutsThisWeek => 'This week';

  @override
  String get workoutsThisMonth => 'This month';

  @override
  String sessionDuration(int minutes) {
    return '$minutes min';
  }

  @override
  String setsLogged(int count) {
    return '$count sets';
  }

  @override
  String get sessionDetails => 'Session Details';

  @override
  String get noSessionsOnDate => 'No sessions on this date';

  @override
  String get stats => 'Statistics';

  @override
  String get totalWorkouts => 'Total Workouts';

  @override
  String get currentStreak => 'Current Streak';

  @override
  String get totalVolume => 'Total Volume';

  @override
  String get weeklyProgress => 'Weekly Progress';

  @override
  String get avgDuration => 'Avg. Duration';

  @override
  String get volumeUnit => 'kg';

  @override
  String get daysUnit => 'days';

  @override
  String get minUnit => 'min';

  @override
  String get noStatsYet => 'Complete your first workout to see statistics';

  @override
  String get last4Weeks => 'Last 4 Weeks';

  @override
  String get workoutsPerWeek => 'Workouts per Week';

  @override
  String weekAbbr(int number) {
    return 'W$number';
  }

  @override
  String get settings => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsEnabled => 'Enabled';

  @override
  String get settingsNotificationsTime => 'Reminder time';

  @override
  String get settingsNotificationsDays => 'Training days';

  @override
  String get profile => 'Profile';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get confirm => 'Confirm';

  @override
  String get error => 'Error';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get notificationTitle => 'Time to train!';

  @override
  String notificationBody(String dayName) {
    return 'Today: $dayName';
  }

  @override
  String get muscle_chest => 'Chest';

  @override
  String get muscle_back => 'Back';

  @override
  String get muscle_shoulders => 'Shoulders';

  @override
  String get muscle_biceps => 'Biceps';

  @override
  String get muscle_triceps => 'Triceps';

  @override
  String get muscle_legs => 'Legs';

  @override
  String get muscle_abs => 'Abs';

  @override
  String get muscle_glutes => 'Glutes';

  @override
  String get ex_flat_bench_press => 'Flat Bench Press';

  @override
  String get ex_flat_bench_press_desc => 'Lie on a flat bench and press the barbell upward. Keep your feet flat on the floor and your back slightly arched.';

  @override
  String get ex_incline_bench_press => 'Incline Bench Press';

  @override
  String get ex_incline_bench_press_desc => 'Press the barbell on an incline bench set to 30-45 degrees. Targets the upper chest.';

  @override
  String get ex_decline_bench_press => 'Decline Bench Press';

  @override
  String get ex_decline_bench_press_desc => 'Press the barbell on a decline bench. Targets the lower chest fibers.';

  @override
  String get ex_dumbbell_chest_press => 'Dumbbell Chest Press';

  @override
  String get ex_dumbbell_chest_press_desc => 'Lie on a flat surface and press dumbbells upward. Allows greater range of motion than barbell.';

  @override
  String get ex_incline_dumbbell_press => 'Incline Dumbbell Press';

  @override
  String get ex_incline_dumbbell_press_desc => 'Press dumbbells on an incline bench. Targets upper chest with independent arm movement.';

  @override
  String get ex_dumbbell_flyes => 'Dumbbell Flyes';

  @override
  String get ex_dumbbell_flyes_desc => 'Lie flat and open arms wide with dumbbells, then bring them together above your chest.';

  @override
  String get ex_cable_crossover => 'Cable Crossover';

  @override
  String get ex_cable_crossover_desc => 'Stand between cable stations and bring handles together in front of your chest.';

  @override
  String get ex_push_ups => 'Push-ups';

  @override
  String get ex_push_ups_desc => 'Classic bodyweight exercise. Keep your body straight and lower your chest to the floor.';

  @override
  String get ex_wide_push_ups => 'Wide Push-ups';

  @override
  String get ex_wide_push_ups_desc => 'Push-ups with hands placed wider than shoulder width. More chest activation.';

  @override
  String get ex_diamond_push_ups => 'Diamond Push-ups';

  @override
  String get ex_diamond_push_ups_desc => 'Push-ups with hands close together forming a diamond shape. Targets inner chest and triceps.';

  @override
  String get ex_chest_dips => 'Chest Dips';

  @override
  String get ex_chest_dips_desc => 'Lean forward on parallel bars and lower yourself. Emphasizes lower chest.';

  @override
  String get ex_pec_deck => 'Pec Deck';

  @override
  String get ex_pec_deck_desc => 'Sit on the pec deck machine and bring the pads together in front of your chest.';

  @override
  String get ex_wall_push_ups => 'Wall Push-ups';

  @override
  String get ex_wall_push_ups_desc => 'Stand facing a wall, place your hands at shoulder height and push your body away. Perfect for beginners.';

  @override
  String get ex_knee_push_ups => 'Knee Push-ups';

  @override
  String get ex_knee_push_ups_desc => 'Push-ups with knees on the floor. Reduces body weight to make the movement easier for beginners.';

  @override
  String get ex_incline_push_ups => 'Incline Push-ups';

  @override
  String get ex_incline_push_ups_desc => 'Push-ups with hands on an elevated surface like a bench or chair. Easier than standard push-ups.';

  @override
  String get ex_pull_ups => 'Pull-ups';

  @override
  String get ex_pull_ups_desc => 'Hang from a bar with overhand grip. Pull yourself up until your chin passes the bar.';

  @override
  String get ex_chin_ups => 'Chin-ups';

  @override
  String get ex_chin_ups_desc => 'Hang from a bar with underhand grip. Pull yourself up. Also works biceps.';

  @override
  String get ex_lat_pulldown => 'Lat Pulldown';

  @override
  String get ex_lat_pulldown_desc => 'Sit at the pulldown machine and pull the bar to your chest with a wide grip.';

  @override
  String get ex_barbell_row => 'Barbell Row';

  @override
  String get ex_barbell_row_desc => 'Bend forward with a flat back and row the barbell toward your lower chest.';

  @override
  String get ex_dumbbell_row => 'Dumbbell Row';

  @override
  String get ex_dumbbell_row_desc => 'Place one knee on a bench and row a dumbbell to your hip. Work one side at a time.';

  @override
  String get ex_seated_cable_row => 'Seated Cable Row';

  @override
  String get ex_seated_cable_row_desc => 'Sit at the cable row machine and pull the handle toward your abdomen.';

  @override
  String get ex_t_bar_row => 'T-Bar Row';

  @override
  String get ex_t_bar_row_desc => 'Straddle the T-bar and row the weight toward your chest. Builds back thickness.';

  @override
  String get ex_face_pulls => 'Face Pulls';

  @override
  String get ex_face_pulls_desc => 'Pull the rope attachment toward your face with elbows high. Great for rear delts and posture.';

  @override
  String get ex_deadlift => 'Deadlift';

  @override
  String get ex_deadlift_desc => 'Stand with feet hip-width, grip the barbell, and lift by extending hips and knees. Full body compound lift.';

  @override
  String get ex_superman => 'Superman';

  @override
  String get ex_superman_desc => 'Lie face down and simultaneously raise your arms and legs off the floor. Hold briefly.';

  @override
  String get ex_reverse_snow_angels => 'Reverse Snow Angels';

  @override
  String get ex_reverse_snow_angels_desc => 'Lie face down with arms overhead. Sweep arms along the floor in an arc to your sides.';

  @override
  String get ex_overhead_press => 'Overhead Press';

  @override
  String get ex_overhead_press_desc => 'Press a barbell overhead from shoulder height. Stand with feet shoulder width apart.';

  @override
  String get ex_dumbbell_shoulder_press => 'Dumbbell Shoulder Press';

  @override
  String get ex_dumbbell_shoulder_press_desc => 'Press dumbbells overhead from shoulder height. Can be done seated or standing.';

  @override
  String get ex_arnold_press => 'Arnold Press';

  @override
  String get ex_arnold_press_desc => 'Start with palms facing you, rotate as you press overhead. Hits all three delt heads.';

  @override
  String get ex_lateral_raises => 'Lateral Raises';

  @override
  String get ex_lateral_raises_desc => 'Raise dumbbells to the sides until arms are parallel to the floor. Targets side delts.';

  @override
  String get ex_front_raises => 'Front Raises';

  @override
  String get ex_front_raises_desc => 'Raise dumbbells in front of you to shoulder height. Targets front delts.';

  @override
  String get ex_rear_delt_flyes => 'Rear Delt Flyes';

  @override
  String get ex_rear_delt_flyes_desc => 'Bend forward and raise dumbbells to the sides. Targets posterior deltoid.';

  @override
  String get ex_upright_row => 'Upright Row';

  @override
  String get ex_upright_row_desc => 'Pull the barbell straight up along your body to chin height. Targets traps and delts.';

  @override
  String get ex_shrugs => 'Shrugs';

  @override
  String get ex_shrugs_desc => 'Hold dumbbells at your sides and raise your shoulders toward your ears.';

  @override
  String get ex_pike_push_ups => 'Pike Push-ups';

  @override
  String get ex_pike_push_ups_desc => 'Push-ups with hips raised high, body in inverted V. Targets shoulders like an overhead press.';

  @override
  String get ex_military_press => 'Military Press';

  @override
  String get ex_military_press_desc => 'Strict overhead barbell press with no leg drive. Standing or seated with a rack.';

  @override
  String get ex_barbell_curl => 'Barbell Curl';

  @override
  String get ex_barbell_curl_desc => 'Stand and curl a barbell with a supinated grip. Keep elbows at your sides.';

  @override
  String get ex_dumbbell_curl => 'Dumbbell Curl';

  @override
  String get ex_dumbbell_curl_desc => 'Curl dumbbells alternating or simultaneously. Control the descent.';

  @override
  String get ex_hammer_curl => 'Hammer Curl';

  @override
  String get ex_hammer_curl_desc => 'Curl dumbbells with a neutral (hammer) grip. Targets brachialis and forearms.';

  @override
  String get ex_concentration_curl => 'Concentration Curl';

  @override
  String get ex_concentration_curl_desc => 'Sit and curl a dumbbell with your elbow braced against your inner thigh.';

  @override
  String get ex_preacher_curl => 'Preacher Curl';

  @override
  String get ex_preacher_curl_desc => 'Curl on a preacher bench to isolate the biceps. Use an EZ bar for comfort.';

  @override
  String get ex_incline_dumbbell_curl => 'Incline Dumbbell Curl';

  @override
  String get ex_incline_dumbbell_curl_desc => 'Curl dumbbells while seated on an incline bench. Provides a greater stretch.';

  @override
  String get ex_cable_curl => 'Cable Curl';

  @override
  String get ex_cable_curl_desc => 'Curl using a cable machine for constant tension throughout the movement.';

  @override
  String get ex_ez_bar_curl => 'EZ Bar Curl';

  @override
  String get ex_ez_bar_curl_desc => 'Curl with an EZ bar. The angled grip reduces wrist strain compared to a straight bar.';

  @override
  String get ex_reverse_curl => 'Reverse Curl';

  @override
  String get ex_reverse_curl_desc => 'Curl with a pronated (overhand) grip. Targets brachioradialis and forearms.';

  @override
  String get ex_close_grip_bench => 'Close-Grip Bench Press';

  @override
  String get ex_close_grip_bench_desc => 'Bench press with hands placed shoulder width or narrower. Shifts emphasis to triceps.';

  @override
  String get ex_tricep_dips => 'Tricep Dips';

  @override
  String get ex_tricep_dips_desc => 'Dips with body upright on parallel bars or a chair. Keep elbows close to your body.';

  @override
  String get ex_skull_crushers => 'Skull Crushers';

  @override
  String get ex_skull_crushers_desc => 'Lie on a bench and lower a bar or dumbbells to your forehead, then extend the arms.';

  @override
  String get ex_tricep_pushdown => 'Tricep Pushdown';

  @override
  String get ex_tricep_pushdown_desc => 'Push a bar or rope attachment downward on a cable machine. Keep elbows pinned.';

  @override
  String get ex_overhead_tricep_extension => 'Overhead Tricep Extension';

  @override
  String get ex_overhead_tricep_ext_desc => 'Hold a dumbbell overhead with both hands and lower it behind your head.';

  @override
  String get ex_kickbacks => 'Kickbacks';

  @override
  String get ex_kickbacks_desc => 'Bend forward and extend the dumbbell backward. Squeeze the tricep at full extension.';

  @override
  String get ex_diamond_push_ups_tricep => 'Diamond Push-ups (Triceps)';

  @override
  String get ex_diamond_push_ups_tricep_desc => 'Push-ups with hands in diamond position, focusing on tricep engagement.';

  @override
  String get ex_rope_pushdown => 'Rope Pushdown';

  @override
  String get ex_rope_pushdown_desc => 'Push a rope attachment down and apart at the bottom for peak contraction.';

  @override
  String get ex_barbell_squat => 'Barbell Squat';

  @override
  String get ex_barbell_squat_desc => 'Place barbell on your upper back and squat until thighs are parallel or below.';

  @override
  String get ex_goblet_squat => 'Goblet Squat';

  @override
  String get ex_goblet_squat_desc => 'Hold a dumbbell close to your chest and perform a squat. Great for learning squat form.';

  @override
  String get ex_leg_press => 'Leg Press';

  @override
  String get ex_leg_press_desc => 'Sit on the leg press machine and push the platform away by extending your legs.';

  @override
  String get ex_lunges => 'Lunges';

  @override
  String get ex_lunges_desc => 'Step forward and lower your back knee toward the floor. Alternate legs.';

  @override
  String get ex_bulgarian_split_squat => 'Bulgarian Split Squat';

  @override
  String get ex_bulgarian_split_squat_desc => 'Place one foot behind you on a bench. Lower your hips until front thigh is parallel. Targets glutes and quads.';

  @override
  String get ex_leg_curl => 'Leg Curl';

  @override
  String get ex_leg_curl_desc => 'Lie on the leg curl machine and curl your heels toward your glutes.';

  @override
  String get ex_leg_extension => 'Leg Extension';

  @override
  String get ex_leg_extension_desc => 'Sit on the leg extension machine and extend your legs forward. Isolates quadriceps.';

  @override
  String get ex_calf_raises => 'Calf Raises';

  @override
  String get ex_calf_raises_desc => 'Stand on the balls of your feet and raise your heels. Hold dumbbells for added weight.';

  @override
  String get ex_romanian_deadlift => 'Romanian Deadlift';

  @override
  String get ex_romanian_deadlift_desc => 'Hinge at the hips with a slight knee bend, lowering the weight along your legs.';

  @override
  String get ex_wall_sit => 'Wall Sit';

  @override
  String get ex_wall_sit_desc => 'Lean against a wall with knees at 90 degrees. Hold the position for time.';

  @override
  String get ex_step_ups => 'Step-ups';

  @override
  String get ex_step_ups_desc => 'Step up onto a bench or platform, driving through the heel. Alternate legs.';

  @override
  String get ex_sumo_squat => 'Sumo Squat';

  @override
  String get ex_sumo_squat_desc => 'Squat with a wide stance and toes pointed out. Hold a dumbbell with both hands.';

  @override
  String get ex_front_squat => 'Front Squat';

  @override
  String get ex_front_squat_desc => 'Hold the barbell in front of your shoulders and squat. Emphasizes quads.';

  @override
  String get ex_hack_squat => 'Hack Squat';

  @override
  String get ex_hack_squat_desc => 'Squat on the hack squat machine. Provides a guided movement for quad focus.';

  @override
  String get ex_crunches => 'Crunches';

  @override
  String get ex_crunches_desc => 'Lie on your back with knees bent. Curl your shoulders off the floor toward your knees.';

  @override
  String get ex_plank => 'Plank';

  @override
  String get ex_plank_desc => 'Hold a push-up position on your forearms. Keep your body in a straight line.';

  @override
  String get ex_side_plank => 'Side Plank';

  @override
  String get ex_side_plank_desc => 'Support your body sideways on one forearm. Targets obliques and core stability.';

  @override
  String get ex_russian_twist => 'Russian Twist';

  @override
  String get ex_russian_twist_desc => 'Sit with knees bent, lean back slightly, and rotate your torso side to side.';

  @override
  String get ex_leg_raises => 'Leg Raises';

  @override
  String get ex_leg_raises_desc => 'Lie on your back and raise your legs to 90 degrees without bending your knees.';

  @override
  String get ex_hanging_leg_raises => 'Hanging Leg Raises';

  @override
  String get ex_hanging_leg_raises_desc => 'Hang from a bar and raise your legs to 90 degrees. Advanced core exercise.';

  @override
  String get ex_bicycle_crunches => 'Bicycle Crunches';

  @override
  String get ex_bicycle_crunches_desc => 'Alternate bringing each elbow to the opposite knee in a cycling motion.';

  @override
  String get ex_mountain_climbers => 'Mountain Climbers';

  @override
  String get ex_mountain_climbers_desc => 'In push-up position, alternate driving knees toward your chest rapidly.';

  @override
  String get ex_ab_wheel_rollout => 'Ab Wheel Rollout';

  @override
  String get ex_ab_wheel_rollout_desc => 'Kneel and roll the ab wheel forward, extending your body, then roll back.';

  @override
  String get ex_cable_crunch => 'Cable Crunch';

  @override
  String get ex_cable_crunch_desc => 'Kneel in front of a cable machine and crunch downward against resistance.';

  @override
  String get ex_dead_bug => 'Dead Bug';

  @override
  String get ex_dead_bug_desc => 'Lie on your back and alternate extending opposite arm and leg while maintaining a flat back.';

  @override
  String get ex_flutter_kicks => 'Flutter Kicks';

  @override
  String get ex_flutter_kicks_desc => 'Lie on your back and alternate kicking your legs up and down in short, rapid movements.';

  @override
  String get ex_hip_thrust => 'Hip Thrust';

  @override
  String get ex_hip_thrust_desc => 'Sit with your upper back on a bench, place weight on your hips, and thrust upward.';

  @override
  String get ex_glute_bridge => 'Glute Bridge';

  @override
  String get ex_glute_bridge_desc => 'Lie on your back, feet flat, and raise your hips by squeezing your glutes.';

  @override
  String get ex_single_leg_glute_bridge => 'Single-Leg Glute Bridge';

  @override
  String get ex_single_leg_glute_bridge_desc => 'Perform a glute bridge with one leg extended. Targets each glute individually.';

  @override
  String get ex_donkey_kicks => 'Donkey Kicks';

  @override
  String get ex_donkey_kicks_desc => 'On all fours, drive one heel up toward the ceiling. Keep the knee at 90 degrees.';

  @override
  String get ex_fire_hydrants => 'Fire Hydrants';

  @override
  String get ex_fire_hydrants_desc => 'On all fours, raise one knee to the side. Targets hip abductors and glutes.';

  @override
  String get ex_cable_kickback => 'Cable Kickback';

  @override
  String get ex_cable_kickback_desc => 'Attach an ankle cuff to a low cable and kick your leg backward. Isolates glutes.';

  @override
  String get ex_sumo_deadlift => 'Sumo Deadlift';

  @override
  String get ex_sumo_deadlift_desc => 'Deadlift with a wide stance. Greater glute and inner thigh emphasis.';

  @override
  String get ex_curtsy_lunge => 'Curtsy Lunge';

  @override
  String get ex_curtsy_lunge_desc => 'Step one leg diagonally behind the other and lunge. Targets glutes and outer thigh.';

  @override
  String get selectDayToTrain => 'Select a day to start training';

  @override
  String exercisesCount(int count) {
    return '$count exercises';
  }

  @override
  String get readyToTrain => 'Ready to train?';

  @override
  String get tapToStart => 'Tap a day to start your workout session';

  @override
  String get watchTutorial => 'Watch tutorial';

  @override
  String get weightLog => 'Weight Log';

  @override
  String get addWeight => 'Log Weight';

  @override
  String get currentWeight => 'Current Weight';

  @override
  String get weightProgress => 'Weight Progress';

  @override
  String get weightHistory => 'History';

  @override
  String get noWeightLogs => 'No weight logs yet. Tap + to log your current weight.';

  @override
  String get markRestDay => 'Mark rest day';

  @override
  String get removeRestDay => 'Remove rest day';

  @override
  String get restDayMarked => 'Rest day';

  @override
  String get exercisesPerDayTitle => 'Exercises per day';

  @override
  String get exercisesPerDayAuto => 'Auto';

  @override
  String get exercisesPerDayAutoDesc => 'Number of exercises adjusts automatically based on your level and goal';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get weightReminderTitle => 'Log your weight';

  @override
  String get weightReminderBody => 'It has been 15 days since your last weight log. Update your progress!';

  @override
  String get addExercise => 'Add exercise';

  @override
  String get dayCompleted => 'Completed';

  @override
  String get weekComplete => 'Week Complete!';

  @override
  String weekProgressCount(int completed, int total) {
    return '$completed of $total days';
  }

  @override
  String get estimatedCalories => 'Est. Calories';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get swapExercise => 'Swap exercise';

  @override
  String get removeExercise => 'Remove exercise';

  @override
  String levelLabel(int level) {
    return 'Level $level';
  }

  @override
  String get xpProgress => 'XP Progress';

  @override
  String xpToNextLevel(int xp) {
    return '$xp XP to next level';
  }

  @override
  String get rankRookie => 'Rookie';

  @override
  String get rankFighter => 'Fighter';

  @override
  String get rankWarrior => 'Warrior';

  @override
  String get rankChampion => 'Champion';

  @override
  String get rankLegend => 'Legend';

  @override
  String get rankMaster => 'Master';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String get workoutsCompletedLabel => 'Workouts';

  @override
  String get plansCompletedLabel => 'Plans completed';

  @override
  String get bestStreakLabel => 'Best streak';

  @override
  String get avgVolumePerSession => 'Avg. Volume';

  @override
  String get performanceOverview => 'Performance Overview';

  @override
  String get radarConsistency => 'Consistency';

  @override
  String get radarStreak => 'Streak';

  @override
  String get radarVolume => 'Volume';

  @override
  String get radarEndurance => 'Endurance';

  @override
  String get radarDedication => 'Dedication';

  @override
  String xpEarnedMessage(int xp) {
    return '+$xp XP earned';
  }

  @override
  String levelUpMessage(int level) {
    return 'You reached level $level!';
  }

  @override
  String get difficultyBeginner => 'Beginner';

  @override
  String get difficultyIntermediate => 'Intermediate';

  @override
  String get difficultyAdvanced => 'Advanced';

  @override
  String get difficultyLabel => 'Difficulty';

  @override
  String get workoutCompleteTitle => 'Workout Complete!';

  @override
  String get workoutSummaryTitle => 'Workout Summary';

  @override
  String get durationLabel => 'Duration';

  @override
  String get setsCompletedLabel => 'Sets completed';

  @override
  String get caloriesBurnedLabel => 'Calories burned';

  @override
  String get xpGainedLabel => 'XP gained';

  @override
  String levelUpCongrats(int level) {
    return 'Congratulations! You reached level $level!';
  }

  @override
  String get continueButton => 'Continue';

  @override
  String minutesShort(int min) {
    return '$min min';
  }

  @override
  String kcalValue(int kcal) {
    return '$kcal kcal';
  }
}
