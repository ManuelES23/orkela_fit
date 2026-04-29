import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Orkela Fit'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get navPlan;

  /// No description provided for @navTrain.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get navTrain;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Orkela Fit'**
  String get onboardingWelcome;

  /// No description provided for @onboardingWelcomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Your personal training companion. Let\'s set up your profile to create the perfect plan for you.'**
  String get onboardingWelcomeDesc;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingStart;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get onboardingFinish;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get profileAge;

  /// No description provided for @profileWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get profileWeight;

  /// No description provided for @profileHeight.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get profileHeight;

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profileGender;

  /// No description provided for @profileGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get profileGenderMale;

  /// No description provided for @profileGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get profileGenderFemale;

  /// No description provided for @profileGenderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get profileGenderOther;

  /// No description provided for @goalTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your goal?'**
  String get goalTitle;

  /// No description provided for @goalLoseWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose Weight'**
  String get goalLoseWeight;

  /// No description provided for @goalLoseWeightDesc.
  ///
  /// In en, this message translates to:
  /// **'Burn fat and reduce body weight with cardio and high-rep training'**
  String get goalLoseWeightDesc;

  /// No description provided for @goalGainMuscle.
  ///
  /// In en, this message translates to:
  /// **'Gain Muscle'**
  String get goalGainMuscle;

  /// No description provided for @goalGainMuscleDesc.
  ///
  /// In en, this message translates to:
  /// **'Build muscle mass with progressive overload and hypertrophy training'**
  String get goalGainMuscleDesc;

  /// No description provided for @goalMaintain.
  ///
  /// In en, this message translates to:
  /// **'Maintain'**
  String get goalMaintain;

  /// No description provided for @goalMaintainDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your current fitness level with balanced routines'**
  String get goalMaintainDesc;

  /// No description provided for @locationTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you train?'**
  String get locationTitle;

  /// No description provided for @locationHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get locationHome;

  /// No description provided for @locationHomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Training with dumbbells, EZ bar, bodyweight'**
  String get locationHomeDesc;

  /// No description provided for @locationGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get locationGym;

  /// No description provided for @locationGymDesc.
  ///
  /// In en, this message translates to:
  /// **'Full access to machines, barbells, and equipment'**
  String get locationGymDesc;

  /// No description provided for @muscleGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Which areas do you want to train?'**
  String get muscleGroupTitle;

  /// No description provided for @muscleGroupFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full Body'**
  String get muscleGroupFullBody;

  /// No description provided for @muscleGroupSelectAreas.
  ///
  /// In en, this message translates to:
  /// **'Select specific areas'**
  String get muscleGroupSelectAreas;

  /// No description provided for @levelTitle.
  ///
  /// In en, this message translates to:
  /// **'Experience level'**
  String get levelTitle;

  /// No description provided for @levelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// No description provided for @levelBeginnerDesc.
  ///
  /// In en, this message translates to:
  /// **'Less than 6 months of training'**
  String get levelBeginnerDesc;

  /// No description provided for @levelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelIntermediate;

  /// No description provided for @levelIntermediateDesc.
  ///
  /// In en, this message translates to:
  /// **'6 months to 2 years of training'**
  String get levelIntermediateDesc;

  /// No description provided for @levelAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get levelAdvanced;

  /// No description provided for @levelAdvancedDesc.
  ///
  /// In en, this message translates to:
  /// **'More than 2 years of consistent training'**
  String get levelAdvancedDesc;

  /// No description provided for @daysPerWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'How many days per week?'**
  String get daysPerWeekTitle;

  /// No description provided for @daysPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String daysPerWeek(int count);

  /// No description provided for @trainingPlan.
  ///
  /// In en, this message translates to:
  /// **'Training Plan'**
  String get trainingPlan;

  /// No description provided for @generatePlan.
  ///
  /// In en, this message translates to:
  /// **'Generate Plan'**
  String get generatePlan;

  /// No description provided for @regeneratePlan.
  ///
  /// In en, this message translates to:
  /// **'Regenerate Plan'**
  String get regeneratePlan;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current Plan'**
  String get currentPlan;

  /// No description provided for @noPlanYet.
  ///
  /// In en, this message translates to:
  /// **'No plan yet. Generate one based on your profile!'**
  String get noPlanYet;

  /// No description provided for @planDay.
  ///
  /// In en, this message translates to:
  /// **'Day {number}'**
  String planDay(int number);

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exercises;

  /// No description provided for @exerciseSets.
  ///
  /// In en, this message translates to:
  /// **'{count} sets'**
  String exerciseSets(int count);

  /// No description provided for @exerciseReps.
  ///
  /// In en, this message translates to:
  /// **'{count} reps'**
  String exerciseReps(int count);

  /// No description provided for @exerciseRest.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s rest'**
  String exerciseRest(int seconds);

  /// No description provided for @exerciseDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get exerciseDuration;

  /// No description provided for @exerciseDurationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String exerciseDurationSeconds(int seconds);

  /// No description provided for @exerciseWeight.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg'**
  String exerciseWeight(double weight);

  /// No description provided for @workout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get workout;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start Workout'**
  String get startWorkout;

  /// No description provided for @finishWorkout.
  ///
  /// In en, this message translates to:
  /// **'Finish Workout'**
  String get finishWorkout;

  /// No description provided for @workoutInProgress.
  ///
  /// In en, this message translates to:
  /// **'Workout in progress'**
  String get workoutInProgress;

  /// No description provided for @workoutComplete.
  ///
  /// In en, this message translates to:
  /// **'Workout complete!'**
  String get workoutComplete;

  /// No description provided for @workoutDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration: {minutes} min'**
  String workoutDuration(int minutes);

  /// No description provided for @restTimer.
  ///
  /// In en, this message translates to:
  /// **'Rest Timer'**
  String get restTimer;

  /// No description provided for @skipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip Rest'**
  String get skipRest;

  /// No description provided for @setComplete.
  ///
  /// In en, this message translates to:
  /// **'Set {current} of {total}'**
  String setComplete(int current, int total);

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @noWorkoutsYet.
  ///
  /// In en, this message translates to:
  /// **'No workouts yet. Start your first session!'**
  String get noWorkoutsYet;

  /// No description provided for @workoutsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get workoutsThisWeek;

  /// No description provided for @workoutsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get workoutsThisMonth;

  /// No description provided for @sessionDuration.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sessionDuration(int minutes);

  /// No description provided for @setsLogged.
  ///
  /// In en, this message translates to:
  /// **'{count} sets'**
  String setsLogged(int count);

  /// No description provided for @sessionDetails.
  ///
  /// In en, this message translates to:
  /// **'Session Details'**
  String get sessionDetails;

  /// No description provided for @noSessionsOnDate.
  ///
  /// In en, this message translates to:
  /// **'No sessions on this date'**
  String get noSessionsOnDate;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get stats;

  /// No description provided for @totalWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Total Workouts'**
  String get totalWorkouts;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// No description provided for @totalVolume.
  ///
  /// In en, this message translates to:
  /// **'Total Volume'**
  String get totalVolume;

  /// No description provided for @weeklyProgress.
  ///
  /// In en, this message translates to:
  /// **'Weekly Progress'**
  String get weeklyProgress;

  /// No description provided for @avgDuration.
  ///
  /// In en, this message translates to:
  /// **'Avg. Duration'**
  String get avgDuration;

  /// No description provided for @volumeUnit.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get volumeUnit;

  /// No description provided for @daysUnit.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysUnit;

  /// No description provided for @minUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minUnit;

  /// No description provided for @noStatsYet.
  ///
  /// In en, this message translates to:
  /// **'Complete your first workout to see statistics'**
  String get noStatsYet;

  /// No description provided for @last4Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 4 Weeks'**
  String get last4Weeks;

  /// No description provided for @workoutsPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Workouts per Week'**
  String get workoutsPerWeek;

  /// No description provided for @weekAbbr.
  ///
  /// In en, this message translates to:
  /// **'W{number}'**
  String weekAbbr(int number);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get settingsNotificationsEnabled;

  /// No description provided for @settingsNotificationsTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get settingsNotificationsTime;

  /// No description provided for @settingsNotificationsDays.
  ///
  /// In en, this message translates to:
  /// **'Training days'**
  String get settingsNotificationsDays;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to train!'**
  String get notificationTitle;

  /// No description provided for @notificationBody.
  ///
  /// In en, this message translates to:
  /// **'Today: {dayName}'**
  String notificationBody(String dayName);

  /// No description provided for @muscle_chest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscle_chest;

  /// No description provided for @muscle_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get muscle_back;

  /// No description provided for @muscle_shoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscle_shoulders;

  /// No description provided for @muscle_biceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscle_biceps;

  /// No description provided for @muscle_triceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscle_triceps;

  /// No description provided for @muscle_legs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get muscle_legs;

  /// No description provided for @muscle_abs.
  ///
  /// In en, this message translates to:
  /// **'Abs'**
  String get muscle_abs;

  /// No description provided for @muscle_glutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscle_glutes;

  /// No description provided for @ex_flat_bench_press.
  ///
  /// In en, this message translates to:
  /// **'Flat Bench Press'**
  String get ex_flat_bench_press;

  /// No description provided for @ex_flat_bench_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on a flat bench and press the barbell upward. Keep your feet flat on the floor and your back slightly arched.'**
  String get ex_flat_bench_press_desc;

  /// No description provided for @ex_incline_bench_press.
  ///
  /// In en, this message translates to:
  /// **'Incline Bench Press'**
  String get ex_incline_bench_press;

  /// No description provided for @ex_incline_bench_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Press the barbell on an incline bench set to 30-45 degrees. Targets the upper chest.'**
  String get ex_incline_bench_press_desc;

  /// No description provided for @ex_decline_bench_press.
  ///
  /// In en, this message translates to:
  /// **'Decline Bench Press'**
  String get ex_decline_bench_press;

  /// No description provided for @ex_decline_bench_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Press the barbell on a decline bench. Targets the lower chest fibers.'**
  String get ex_decline_bench_press_desc;

  /// No description provided for @ex_dumbbell_chest_press.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Chest Press'**
  String get ex_dumbbell_chest_press;

  /// No description provided for @ex_dumbbell_chest_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on a flat surface and press dumbbells upward. Allows greater range of motion than barbell.'**
  String get ex_dumbbell_chest_press_desc;

  /// No description provided for @ex_incline_dumbbell_press.
  ///
  /// In en, this message translates to:
  /// **'Incline Dumbbell Press'**
  String get ex_incline_dumbbell_press;

  /// No description provided for @ex_incline_dumbbell_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Press dumbbells on an incline bench. Targets upper chest with independent arm movement.'**
  String get ex_incline_dumbbell_press_desc;

  /// No description provided for @ex_dumbbell_flyes.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Flyes'**
  String get ex_dumbbell_flyes;

  /// No description provided for @ex_dumbbell_flyes_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie flat and open arms wide with dumbbells, then bring them together above your chest.'**
  String get ex_dumbbell_flyes_desc;

  /// No description provided for @ex_cable_crossover.
  ///
  /// In en, this message translates to:
  /// **'Cable Crossover'**
  String get ex_cable_crossover;

  /// No description provided for @ex_cable_crossover_desc.
  ///
  /// In en, this message translates to:
  /// **'Stand between cable stations and bring handles together in front of your chest.'**
  String get ex_cable_crossover_desc;

  /// No description provided for @ex_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Push-ups'**
  String get ex_push_ups;

  /// No description provided for @ex_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Classic bodyweight exercise. Keep your body straight and lower your chest to the floor.'**
  String get ex_push_ups_desc;

  /// No description provided for @ex_wide_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Wide Push-ups'**
  String get ex_wide_push_ups;

  /// No description provided for @ex_wide_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Push-ups with hands placed wider than shoulder width. More chest activation.'**
  String get ex_wide_push_ups_desc;

  /// No description provided for @ex_diamond_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Diamond Push-ups'**
  String get ex_diamond_push_ups;

  /// No description provided for @ex_diamond_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Push-ups with hands close together forming a diamond shape. Targets inner chest and triceps.'**
  String get ex_diamond_push_ups_desc;

  /// No description provided for @ex_chest_dips.
  ///
  /// In en, this message translates to:
  /// **'Chest Dips'**
  String get ex_chest_dips;

  /// No description provided for @ex_chest_dips_desc.
  ///
  /// In en, this message translates to:
  /// **'Lean forward on parallel bars and lower yourself. Emphasizes lower chest.'**
  String get ex_chest_dips_desc;

  /// No description provided for @ex_pec_deck.
  ///
  /// In en, this message translates to:
  /// **'Pec Deck'**
  String get ex_pec_deck;

  /// No description provided for @ex_pec_deck_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit on the pec deck machine and bring the pads together in front of your chest.'**
  String get ex_pec_deck_desc;

  /// No description provided for @ex_wall_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Wall Push-ups'**
  String get ex_wall_push_ups;

  /// No description provided for @ex_wall_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Stand facing a wall, place your hands at shoulder height and push your body away. Perfect for beginners.'**
  String get ex_wall_push_ups_desc;

  /// No description provided for @ex_knee_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Knee Push-ups'**
  String get ex_knee_push_ups;

  /// No description provided for @ex_knee_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Push-ups with knees on the floor. Reduces body weight to make the movement easier for beginners.'**
  String get ex_knee_push_ups_desc;

  /// No description provided for @ex_incline_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Incline Push-ups'**
  String get ex_incline_push_ups;

  /// No description provided for @ex_incline_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Push-ups with hands on an elevated surface like a bench or chair. Easier than standard push-ups.'**
  String get ex_incline_push_ups_desc;

  /// No description provided for @ex_pull_ups.
  ///
  /// In en, this message translates to:
  /// **'Pull-ups'**
  String get ex_pull_ups;

  /// No description provided for @ex_pull_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Hang from a bar with overhand grip. Pull yourself up until your chin passes the bar.'**
  String get ex_pull_ups_desc;

  /// No description provided for @ex_chin_ups.
  ///
  /// In en, this message translates to:
  /// **'Chin-ups'**
  String get ex_chin_ups;

  /// No description provided for @ex_chin_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Hang from a bar with underhand grip. Pull yourself up. Also works biceps.'**
  String get ex_chin_ups_desc;

  /// No description provided for @ex_lat_pulldown.
  ///
  /// In en, this message translates to:
  /// **'Lat Pulldown'**
  String get ex_lat_pulldown;

  /// No description provided for @ex_lat_pulldown_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit at the pulldown machine and pull the bar to your chest with a wide grip.'**
  String get ex_lat_pulldown_desc;

  /// No description provided for @ex_barbell_row.
  ///
  /// In en, this message translates to:
  /// **'Barbell Row'**
  String get ex_barbell_row;

  /// No description provided for @ex_barbell_row_desc.
  ///
  /// In en, this message translates to:
  /// **'Bend forward with a flat back and row the barbell toward your lower chest.'**
  String get ex_barbell_row_desc;

  /// No description provided for @ex_dumbbell_row.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Row'**
  String get ex_dumbbell_row;

  /// No description provided for @ex_dumbbell_row_desc.
  ///
  /// In en, this message translates to:
  /// **'Place one knee on a bench and row a dumbbell to your hip. Work one side at a time.'**
  String get ex_dumbbell_row_desc;

  /// No description provided for @ex_seated_cable_row.
  ///
  /// In en, this message translates to:
  /// **'Seated Cable Row'**
  String get ex_seated_cable_row;

  /// No description provided for @ex_seated_cable_row_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit at the cable row machine and pull the handle toward your abdomen.'**
  String get ex_seated_cable_row_desc;

  /// No description provided for @ex_t_bar_row.
  ///
  /// In en, this message translates to:
  /// **'T-Bar Row'**
  String get ex_t_bar_row;

  /// No description provided for @ex_t_bar_row_desc.
  ///
  /// In en, this message translates to:
  /// **'Straddle the T-bar and row the weight toward your chest. Builds back thickness.'**
  String get ex_t_bar_row_desc;

  /// No description provided for @ex_face_pulls.
  ///
  /// In en, this message translates to:
  /// **'Face Pulls'**
  String get ex_face_pulls;

  /// No description provided for @ex_face_pulls_desc.
  ///
  /// In en, this message translates to:
  /// **'Pull the rope attachment toward your face with elbows high. Great for rear delts and posture.'**
  String get ex_face_pulls_desc;

  /// No description provided for @ex_deadlift.
  ///
  /// In en, this message translates to:
  /// **'Deadlift'**
  String get ex_deadlift;

  /// No description provided for @ex_deadlift_desc.
  ///
  /// In en, this message translates to:
  /// **'Stand with feet hip-width, grip the barbell, and lift by extending hips and knees. Full body compound lift.'**
  String get ex_deadlift_desc;

  /// No description provided for @ex_superman.
  ///
  /// In en, this message translates to:
  /// **'Superman'**
  String get ex_superman;

  /// No description provided for @ex_superman_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie face down and simultaneously raise your arms and legs off the floor. Hold briefly.'**
  String get ex_superman_desc;

  /// No description provided for @ex_reverse_snow_angels.
  ///
  /// In en, this message translates to:
  /// **'Reverse Snow Angels'**
  String get ex_reverse_snow_angels;

  /// No description provided for @ex_reverse_snow_angels_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie face down with arms overhead. Sweep arms along the floor in an arc to your sides.'**
  String get ex_reverse_snow_angels_desc;

  /// No description provided for @ex_overhead_press.
  ///
  /// In en, this message translates to:
  /// **'Overhead Press'**
  String get ex_overhead_press;

  /// No description provided for @ex_overhead_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Press a barbell overhead from shoulder height. Stand with feet shoulder width apart.'**
  String get ex_overhead_press_desc;

  /// No description provided for @ex_dumbbell_shoulder_press.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Shoulder Press'**
  String get ex_dumbbell_shoulder_press;

  /// No description provided for @ex_dumbbell_shoulder_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Press dumbbells overhead from shoulder height. Can be done seated or standing.'**
  String get ex_dumbbell_shoulder_press_desc;

  /// No description provided for @ex_arnold_press.
  ///
  /// In en, this message translates to:
  /// **'Arnold Press'**
  String get ex_arnold_press;

  /// No description provided for @ex_arnold_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Start with palms facing you, rotate as you press overhead. Hits all three delt heads.'**
  String get ex_arnold_press_desc;

  /// No description provided for @ex_lateral_raises.
  ///
  /// In en, this message translates to:
  /// **'Lateral Raises'**
  String get ex_lateral_raises;

  /// No description provided for @ex_lateral_raises_desc.
  ///
  /// In en, this message translates to:
  /// **'Raise dumbbells to the sides until arms are parallel to the floor. Targets side delts.'**
  String get ex_lateral_raises_desc;

  /// No description provided for @ex_front_raises.
  ///
  /// In en, this message translates to:
  /// **'Front Raises'**
  String get ex_front_raises;

  /// No description provided for @ex_front_raises_desc.
  ///
  /// In en, this message translates to:
  /// **'Raise dumbbells in front of you to shoulder height. Targets front delts.'**
  String get ex_front_raises_desc;

  /// No description provided for @ex_rear_delt_flyes.
  ///
  /// In en, this message translates to:
  /// **'Rear Delt Flyes'**
  String get ex_rear_delt_flyes;

  /// No description provided for @ex_rear_delt_flyes_desc.
  ///
  /// In en, this message translates to:
  /// **'Bend forward and raise dumbbells to the sides. Targets posterior deltoid.'**
  String get ex_rear_delt_flyes_desc;

  /// No description provided for @ex_upright_row.
  ///
  /// In en, this message translates to:
  /// **'Upright Row'**
  String get ex_upright_row;

  /// No description provided for @ex_upright_row_desc.
  ///
  /// In en, this message translates to:
  /// **'Pull the barbell straight up along your body to chin height. Targets traps and delts.'**
  String get ex_upright_row_desc;

  /// No description provided for @ex_shrugs.
  ///
  /// In en, this message translates to:
  /// **'Shrugs'**
  String get ex_shrugs;

  /// No description provided for @ex_shrugs_desc.
  ///
  /// In en, this message translates to:
  /// **'Hold dumbbells at your sides and raise your shoulders toward your ears.'**
  String get ex_shrugs_desc;

  /// No description provided for @ex_pike_push_ups.
  ///
  /// In en, this message translates to:
  /// **'Pike Push-ups'**
  String get ex_pike_push_ups;

  /// No description provided for @ex_pike_push_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Push-ups with hips raised high, body in inverted V. Targets shoulders like an overhead press.'**
  String get ex_pike_push_ups_desc;

  /// No description provided for @ex_military_press.
  ///
  /// In en, this message translates to:
  /// **'Military Press'**
  String get ex_military_press;

  /// No description provided for @ex_military_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Strict overhead barbell press with no leg drive. Standing or seated with a rack.'**
  String get ex_military_press_desc;

  /// No description provided for @ex_barbell_curl.
  ///
  /// In en, this message translates to:
  /// **'Barbell Curl'**
  String get ex_barbell_curl;

  /// No description provided for @ex_barbell_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Stand and curl a barbell with a supinated grip. Keep elbows at your sides.'**
  String get ex_barbell_curl_desc;

  /// No description provided for @ex_dumbbell_curl.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Curl'**
  String get ex_dumbbell_curl;

  /// No description provided for @ex_dumbbell_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl dumbbells alternating or simultaneously. Control the descent.'**
  String get ex_dumbbell_curl_desc;

  /// No description provided for @ex_hammer_curl.
  ///
  /// In en, this message translates to:
  /// **'Hammer Curl'**
  String get ex_hammer_curl;

  /// No description provided for @ex_hammer_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl dumbbells with a neutral (hammer) grip. Targets brachialis and forearms.'**
  String get ex_hammer_curl_desc;

  /// No description provided for @ex_concentration_curl.
  ///
  /// In en, this message translates to:
  /// **'Concentration Curl'**
  String get ex_concentration_curl;

  /// No description provided for @ex_concentration_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit and curl a dumbbell with your elbow braced against your inner thigh.'**
  String get ex_concentration_curl_desc;

  /// No description provided for @ex_preacher_curl.
  ///
  /// In en, this message translates to:
  /// **'Preacher Curl'**
  String get ex_preacher_curl;

  /// No description provided for @ex_preacher_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl on a preacher bench to isolate the biceps. Use an EZ bar for comfort.'**
  String get ex_preacher_curl_desc;

  /// No description provided for @ex_incline_dumbbell_curl.
  ///
  /// In en, this message translates to:
  /// **'Incline Dumbbell Curl'**
  String get ex_incline_dumbbell_curl;

  /// No description provided for @ex_incline_dumbbell_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl dumbbells while seated on an incline bench. Provides a greater stretch.'**
  String get ex_incline_dumbbell_curl_desc;

  /// No description provided for @ex_cable_curl.
  ///
  /// In en, this message translates to:
  /// **'Cable Curl'**
  String get ex_cable_curl;

  /// No description provided for @ex_cable_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl using a cable machine for constant tension throughout the movement.'**
  String get ex_cable_curl_desc;

  /// No description provided for @ex_ez_bar_curl.
  ///
  /// In en, this message translates to:
  /// **'EZ Bar Curl'**
  String get ex_ez_bar_curl;

  /// No description provided for @ex_ez_bar_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl with an EZ bar. The angled grip reduces wrist strain compared to a straight bar.'**
  String get ex_ez_bar_curl_desc;

  /// No description provided for @ex_reverse_curl.
  ///
  /// In en, this message translates to:
  /// **'Reverse Curl'**
  String get ex_reverse_curl;

  /// No description provided for @ex_reverse_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Curl with a pronated (overhand) grip. Targets brachioradialis and forearms.'**
  String get ex_reverse_curl_desc;

  /// No description provided for @ex_close_grip_bench.
  ///
  /// In en, this message translates to:
  /// **'Close-Grip Bench Press'**
  String get ex_close_grip_bench;

  /// No description provided for @ex_close_grip_bench_desc.
  ///
  /// In en, this message translates to:
  /// **'Bench press with hands placed shoulder width or narrower. Shifts emphasis to triceps.'**
  String get ex_close_grip_bench_desc;

  /// No description provided for @ex_tricep_dips.
  ///
  /// In en, this message translates to:
  /// **'Tricep Dips'**
  String get ex_tricep_dips;

  /// No description provided for @ex_tricep_dips_desc.
  ///
  /// In en, this message translates to:
  /// **'Dips with body upright on parallel bars or a chair. Keep elbows close to your body.'**
  String get ex_tricep_dips_desc;

  /// No description provided for @ex_skull_crushers.
  ///
  /// In en, this message translates to:
  /// **'Skull Crushers'**
  String get ex_skull_crushers;

  /// No description provided for @ex_skull_crushers_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on a bench and lower a bar or dumbbells to your forehead, then extend the arms.'**
  String get ex_skull_crushers_desc;

  /// No description provided for @ex_tricep_pushdown.
  ///
  /// In en, this message translates to:
  /// **'Tricep Pushdown'**
  String get ex_tricep_pushdown;

  /// No description provided for @ex_tricep_pushdown_desc.
  ///
  /// In en, this message translates to:
  /// **'Push a bar or rope attachment downward on a cable machine. Keep elbows pinned.'**
  String get ex_tricep_pushdown_desc;

  /// No description provided for @ex_overhead_tricep_extension.
  ///
  /// In en, this message translates to:
  /// **'Overhead Tricep Extension'**
  String get ex_overhead_tricep_extension;

  /// No description provided for @ex_overhead_tricep_ext_desc.
  ///
  /// In en, this message translates to:
  /// **'Hold a dumbbell overhead with both hands and lower it behind your head.'**
  String get ex_overhead_tricep_ext_desc;

  /// No description provided for @ex_kickbacks.
  ///
  /// In en, this message translates to:
  /// **'Kickbacks'**
  String get ex_kickbacks;

  /// No description provided for @ex_kickbacks_desc.
  ///
  /// In en, this message translates to:
  /// **'Bend forward and extend the dumbbell backward. Squeeze the tricep at full extension.'**
  String get ex_kickbacks_desc;

  /// No description provided for @ex_diamond_push_ups_tricep.
  ///
  /// In en, this message translates to:
  /// **'Diamond Push-ups (Triceps)'**
  String get ex_diamond_push_ups_tricep;

  /// No description provided for @ex_diamond_push_ups_tricep_desc.
  ///
  /// In en, this message translates to:
  /// **'Push-ups with hands in diamond position, focusing on tricep engagement.'**
  String get ex_diamond_push_ups_tricep_desc;

  /// No description provided for @ex_rope_pushdown.
  ///
  /// In en, this message translates to:
  /// **'Rope Pushdown'**
  String get ex_rope_pushdown;

  /// No description provided for @ex_rope_pushdown_desc.
  ///
  /// In en, this message translates to:
  /// **'Push a rope attachment down and apart at the bottom for peak contraction.'**
  String get ex_rope_pushdown_desc;

  /// No description provided for @ex_barbell_squat.
  ///
  /// In en, this message translates to:
  /// **'Barbell Squat'**
  String get ex_barbell_squat;

  /// No description provided for @ex_barbell_squat_desc.
  ///
  /// In en, this message translates to:
  /// **'Place barbell on your upper back and squat until thighs are parallel or below.'**
  String get ex_barbell_squat_desc;

  /// No description provided for @ex_goblet_squat.
  ///
  /// In en, this message translates to:
  /// **'Goblet Squat'**
  String get ex_goblet_squat;

  /// No description provided for @ex_goblet_squat_desc.
  ///
  /// In en, this message translates to:
  /// **'Hold a dumbbell close to your chest and perform a squat. Great for learning squat form.'**
  String get ex_goblet_squat_desc;

  /// No description provided for @ex_leg_press.
  ///
  /// In en, this message translates to:
  /// **'Leg Press'**
  String get ex_leg_press;

  /// No description provided for @ex_leg_press_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit on the leg press machine and push the platform away by extending your legs.'**
  String get ex_leg_press_desc;

  /// No description provided for @ex_lunges.
  ///
  /// In en, this message translates to:
  /// **'Lunges'**
  String get ex_lunges;

  /// No description provided for @ex_lunges_desc.
  ///
  /// In en, this message translates to:
  /// **'Step forward and lower your back knee toward the floor. Alternate legs.'**
  String get ex_lunges_desc;

  /// No description provided for @ex_bulgarian_split_squat.
  ///
  /// In en, this message translates to:
  /// **'Bulgarian Split Squat'**
  String get ex_bulgarian_split_squat;

  /// No description provided for @ex_bulgarian_split_squat_desc.
  ///
  /// In en, this message translates to:
  /// **'Place one foot behind you on a bench. Lower your hips until front thigh is parallel. Targets glutes and quads.'**
  String get ex_bulgarian_split_squat_desc;

  /// No description provided for @ex_leg_curl.
  ///
  /// In en, this message translates to:
  /// **'Leg Curl'**
  String get ex_leg_curl;

  /// No description provided for @ex_leg_curl_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on the leg curl machine and curl your heels toward your glutes.'**
  String get ex_leg_curl_desc;

  /// No description provided for @ex_leg_extension.
  ///
  /// In en, this message translates to:
  /// **'Leg Extension'**
  String get ex_leg_extension;

  /// No description provided for @ex_leg_extension_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit on the leg extension machine and extend your legs forward. Isolates quadriceps.'**
  String get ex_leg_extension_desc;

  /// No description provided for @ex_calf_raises.
  ///
  /// In en, this message translates to:
  /// **'Calf Raises'**
  String get ex_calf_raises;

  /// No description provided for @ex_calf_raises_desc.
  ///
  /// In en, this message translates to:
  /// **'Stand on the balls of your feet and raise your heels. Hold dumbbells for added weight.'**
  String get ex_calf_raises_desc;

  /// No description provided for @ex_romanian_deadlift.
  ///
  /// In en, this message translates to:
  /// **'Romanian Deadlift'**
  String get ex_romanian_deadlift;

  /// No description provided for @ex_romanian_deadlift_desc.
  ///
  /// In en, this message translates to:
  /// **'Hinge at the hips with a slight knee bend, lowering the weight along your legs.'**
  String get ex_romanian_deadlift_desc;

  /// No description provided for @ex_wall_sit.
  ///
  /// In en, this message translates to:
  /// **'Wall Sit'**
  String get ex_wall_sit;

  /// No description provided for @ex_wall_sit_desc.
  ///
  /// In en, this message translates to:
  /// **'Lean against a wall with knees at 90 degrees. Hold the position for time.'**
  String get ex_wall_sit_desc;

  /// No description provided for @ex_step_ups.
  ///
  /// In en, this message translates to:
  /// **'Step-ups'**
  String get ex_step_ups;

  /// No description provided for @ex_step_ups_desc.
  ///
  /// In en, this message translates to:
  /// **'Step up onto a bench or platform, driving through the heel. Alternate legs.'**
  String get ex_step_ups_desc;

  /// No description provided for @ex_sumo_squat.
  ///
  /// In en, this message translates to:
  /// **'Sumo Squat'**
  String get ex_sumo_squat;

  /// No description provided for @ex_sumo_squat_desc.
  ///
  /// In en, this message translates to:
  /// **'Squat with a wide stance and toes pointed out. Hold a dumbbell with both hands.'**
  String get ex_sumo_squat_desc;

  /// No description provided for @ex_front_squat.
  ///
  /// In en, this message translates to:
  /// **'Front Squat'**
  String get ex_front_squat;

  /// No description provided for @ex_front_squat_desc.
  ///
  /// In en, this message translates to:
  /// **'Hold the barbell in front of your shoulders and squat. Emphasizes quads.'**
  String get ex_front_squat_desc;

  /// No description provided for @ex_hack_squat.
  ///
  /// In en, this message translates to:
  /// **'Hack Squat'**
  String get ex_hack_squat;

  /// No description provided for @ex_hack_squat_desc.
  ///
  /// In en, this message translates to:
  /// **'Squat on the hack squat machine. Provides a guided movement for quad focus.'**
  String get ex_hack_squat_desc;

  /// No description provided for @ex_crunches.
  ///
  /// In en, this message translates to:
  /// **'Crunches'**
  String get ex_crunches;

  /// No description provided for @ex_crunches_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back with knees bent. Curl your shoulders off the floor toward your knees.'**
  String get ex_crunches_desc;

  /// No description provided for @ex_plank.
  ///
  /// In en, this message translates to:
  /// **'Plank'**
  String get ex_plank;

  /// No description provided for @ex_plank_desc.
  ///
  /// In en, this message translates to:
  /// **'Hold a push-up position on your forearms. Keep your body in a straight line.'**
  String get ex_plank_desc;

  /// No description provided for @ex_side_plank.
  ///
  /// In en, this message translates to:
  /// **'Side Plank'**
  String get ex_side_plank;

  /// No description provided for @ex_side_plank_desc.
  ///
  /// In en, this message translates to:
  /// **'Support your body sideways on one forearm. Targets obliques and core stability.'**
  String get ex_side_plank_desc;

  /// No description provided for @ex_russian_twist.
  ///
  /// In en, this message translates to:
  /// **'Russian Twist'**
  String get ex_russian_twist;

  /// No description provided for @ex_russian_twist_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit with knees bent, lean back slightly, and rotate your torso side to side.'**
  String get ex_russian_twist_desc;

  /// No description provided for @ex_leg_raises.
  ///
  /// In en, this message translates to:
  /// **'Leg Raises'**
  String get ex_leg_raises;

  /// No description provided for @ex_leg_raises_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back and raise your legs to 90 degrees without bending your knees.'**
  String get ex_leg_raises_desc;

  /// No description provided for @ex_hanging_leg_raises.
  ///
  /// In en, this message translates to:
  /// **'Hanging Leg Raises'**
  String get ex_hanging_leg_raises;

  /// No description provided for @ex_hanging_leg_raises_desc.
  ///
  /// In en, this message translates to:
  /// **'Hang from a bar and raise your legs to 90 degrees. Advanced core exercise.'**
  String get ex_hanging_leg_raises_desc;

  /// No description provided for @ex_bicycle_crunches.
  ///
  /// In en, this message translates to:
  /// **'Bicycle Crunches'**
  String get ex_bicycle_crunches;

  /// No description provided for @ex_bicycle_crunches_desc.
  ///
  /// In en, this message translates to:
  /// **'Alternate bringing each elbow to the opposite knee in a cycling motion.'**
  String get ex_bicycle_crunches_desc;

  /// No description provided for @ex_mountain_climbers.
  ///
  /// In en, this message translates to:
  /// **'Mountain Climbers'**
  String get ex_mountain_climbers;

  /// No description provided for @ex_mountain_climbers_desc.
  ///
  /// In en, this message translates to:
  /// **'In push-up position, alternate driving knees toward your chest rapidly.'**
  String get ex_mountain_climbers_desc;

  /// No description provided for @ex_ab_wheel_rollout.
  ///
  /// In en, this message translates to:
  /// **'Ab Wheel Rollout'**
  String get ex_ab_wheel_rollout;

  /// No description provided for @ex_ab_wheel_rollout_desc.
  ///
  /// In en, this message translates to:
  /// **'Kneel and roll the ab wheel forward, extending your body, then roll back.'**
  String get ex_ab_wheel_rollout_desc;

  /// No description provided for @ex_cable_crunch.
  ///
  /// In en, this message translates to:
  /// **'Cable Crunch'**
  String get ex_cable_crunch;

  /// No description provided for @ex_cable_crunch_desc.
  ///
  /// In en, this message translates to:
  /// **'Kneel in front of a cable machine and crunch downward against resistance.'**
  String get ex_cable_crunch_desc;

  /// No description provided for @ex_dead_bug.
  ///
  /// In en, this message translates to:
  /// **'Dead Bug'**
  String get ex_dead_bug;

  /// No description provided for @ex_dead_bug_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back and alternate extending opposite arm and leg while maintaining a flat back.'**
  String get ex_dead_bug_desc;

  /// No description provided for @ex_flutter_kicks.
  ///
  /// In en, this message translates to:
  /// **'Flutter Kicks'**
  String get ex_flutter_kicks;

  /// No description provided for @ex_flutter_kicks_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back and alternate kicking your legs up and down in short, rapid movements.'**
  String get ex_flutter_kicks_desc;

  /// No description provided for @ex_hip_thrust.
  ///
  /// In en, this message translates to:
  /// **'Hip Thrust'**
  String get ex_hip_thrust;

  /// No description provided for @ex_hip_thrust_desc.
  ///
  /// In en, this message translates to:
  /// **'Sit with your upper back on a bench, place weight on your hips, and thrust upward.'**
  String get ex_hip_thrust_desc;

  /// No description provided for @ex_glute_bridge.
  ///
  /// In en, this message translates to:
  /// **'Glute Bridge'**
  String get ex_glute_bridge;

  /// No description provided for @ex_glute_bridge_desc.
  ///
  /// In en, this message translates to:
  /// **'Lie on your back, feet flat, and raise your hips by squeezing your glutes.'**
  String get ex_glute_bridge_desc;

  /// No description provided for @ex_single_leg_glute_bridge.
  ///
  /// In en, this message translates to:
  /// **'Single-Leg Glute Bridge'**
  String get ex_single_leg_glute_bridge;

  /// No description provided for @ex_single_leg_glute_bridge_desc.
  ///
  /// In en, this message translates to:
  /// **'Perform a glute bridge with one leg extended. Targets each glute individually.'**
  String get ex_single_leg_glute_bridge_desc;

  /// No description provided for @ex_donkey_kicks.
  ///
  /// In en, this message translates to:
  /// **'Donkey Kicks'**
  String get ex_donkey_kicks;

  /// No description provided for @ex_donkey_kicks_desc.
  ///
  /// In en, this message translates to:
  /// **'On all fours, drive one heel up toward the ceiling. Keep the knee at 90 degrees.'**
  String get ex_donkey_kicks_desc;

  /// No description provided for @ex_fire_hydrants.
  ///
  /// In en, this message translates to:
  /// **'Fire Hydrants'**
  String get ex_fire_hydrants;

  /// No description provided for @ex_fire_hydrants_desc.
  ///
  /// In en, this message translates to:
  /// **'On all fours, raise one knee to the side. Targets hip abductors and glutes.'**
  String get ex_fire_hydrants_desc;

  /// No description provided for @ex_cable_kickback.
  ///
  /// In en, this message translates to:
  /// **'Cable Kickback'**
  String get ex_cable_kickback;

  /// No description provided for @ex_cable_kickback_desc.
  ///
  /// In en, this message translates to:
  /// **'Attach an ankle cuff to a low cable and kick your leg backward. Isolates glutes.'**
  String get ex_cable_kickback_desc;

  /// No description provided for @ex_sumo_deadlift.
  ///
  /// In en, this message translates to:
  /// **'Sumo Deadlift'**
  String get ex_sumo_deadlift;

  /// No description provided for @ex_sumo_deadlift_desc.
  ///
  /// In en, this message translates to:
  /// **'Deadlift with a wide stance. Greater glute and inner thigh emphasis.'**
  String get ex_sumo_deadlift_desc;

  /// No description provided for @ex_curtsy_lunge.
  ///
  /// In en, this message translates to:
  /// **'Curtsy Lunge'**
  String get ex_curtsy_lunge;

  /// No description provided for @ex_curtsy_lunge_desc.
  ///
  /// In en, this message translates to:
  /// **'Step one leg diagonally behind the other and lunge. Targets glutes and outer thigh.'**
  String get ex_curtsy_lunge_desc;

  /// No description provided for @selectDayToTrain.
  ///
  /// In en, this message translates to:
  /// **'Select a day to start training'**
  String get selectDayToTrain;

  /// No description provided for @exercisesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} exercises'**
  String exercisesCount(int count);

  /// No description provided for @readyToTrain.
  ///
  /// In en, this message translates to:
  /// **'Ready to train?'**
  String get readyToTrain;

  /// No description provided for @tapToStart.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to start your workout session'**
  String get tapToStart;

  /// No description provided for @watchTutorial.
  ///
  /// In en, this message translates to:
  /// **'Watch tutorial'**
  String get watchTutorial;

  /// No description provided for @weightLog.
  ///
  /// In en, this message translates to:
  /// **'Weight Log'**
  String get weightLog;

  /// No description provided for @addWeight.
  ///
  /// In en, this message translates to:
  /// **'Log Weight'**
  String get addWeight;

  /// No description provided for @currentWeight.
  ///
  /// In en, this message translates to:
  /// **'Current Weight'**
  String get currentWeight;

  /// No description provided for @weightProgress.
  ///
  /// In en, this message translates to:
  /// **'Weight Progress'**
  String get weightProgress;

  /// No description provided for @weightHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get weightHistory;

  /// No description provided for @noWeightLogs.
  ///
  /// In en, this message translates to:
  /// **'No weight logs yet. Tap + to log your current weight.'**
  String get noWeightLogs;

  /// No description provided for @markRestDay.
  ///
  /// In en, this message translates to:
  /// **'Mark rest day'**
  String get markRestDay;

  /// No description provided for @removeRestDay.
  ///
  /// In en, this message translates to:
  /// **'Remove rest day'**
  String get removeRestDay;

  /// No description provided for @restDayMarked.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDayMarked;

  /// No description provided for @exercisesPerDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercises per day'**
  String get exercisesPerDayTitle;

  /// No description provided for @exercisesPerDayAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get exercisesPerDayAuto;

  /// No description provided for @exercisesPerDayAutoDesc.
  ///
  /// In en, this message translates to:
  /// **'Number of exercises adjusts automatically based on your level and goal'**
  String get exercisesPerDayAutoDesc;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @weightReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Log your weight'**
  String get weightReminderTitle;

  /// No description provided for @weightReminderBody.
  ///
  /// In en, this message translates to:
  /// **'It has been 15 days since your last weight log. Update your progress!'**
  String get weightReminderBody;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get addExercise;

  /// No description provided for @dayCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get dayCompleted;

  /// No description provided for @weekComplete.
  ///
  /// In en, this message translates to:
  /// **'Week Complete!'**
  String get weekComplete;

  /// No description provided for @weekProgressCount.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} days'**
  String weekProgressCount(int completed, int total);

  /// No description provided for @estimatedCalories.
  ///
  /// In en, this message translates to:
  /// **'Est. Calories'**
  String get estimatedCalories;

  /// No description provided for @kcalUnit.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get kcalUnit;

  /// No description provided for @swapExercise.
  ///
  /// In en, this message translates to:
  /// **'Swap exercise'**
  String get swapExercise;

  /// No description provided for @removeExercise.
  ///
  /// In en, this message translates to:
  /// **'Remove exercise'**
  String get removeExercise;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelLabel(int level);

  /// No description provided for @xpProgress.
  ///
  /// In en, this message translates to:
  /// **'XP Progress'**
  String get xpProgress;

  /// No description provided for @xpToNextLevel.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to next level'**
  String xpToNextLevel(int xp);

  /// No description provided for @rankRookie.
  ///
  /// In en, this message translates to:
  /// **'Rookie'**
  String get rankRookie;

  /// No description provided for @rankFighter.
  ///
  /// In en, this message translates to:
  /// **'Fighter'**
  String get rankFighter;

  /// No description provided for @rankWarrior.
  ///
  /// In en, this message translates to:
  /// **'Warrior'**
  String get rankWarrior;

  /// No description provided for @rankChampion.
  ///
  /// In en, this message translates to:
  /// **'Champion'**
  String get rankChampion;

  /// No description provided for @rankLegend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get rankLegend;

  /// No description provided for @rankMaster.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get rankMaster;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @workoutsCompletedLabel.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workoutsCompletedLabel;

  /// No description provided for @plansCompletedLabel.
  ///
  /// In en, this message translates to:
  /// **'Plans completed'**
  String get plansCompletedLabel;

  /// No description provided for @bestStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreakLabel;

  /// No description provided for @avgVolumePerSession.
  ///
  /// In en, this message translates to:
  /// **'Avg. Volume'**
  String get avgVolumePerSession;

  /// No description provided for @performanceOverview.
  ///
  /// In en, this message translates to:
  /// **'Performance Overview'**
  String get performanceOverview;

  /// No description provided for @radarConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get radarConsistency;

  /// No description provided for @radarStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get radarStreak;

  /// No description provided for @radarVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get radarVolume;

  /// No description provided for @radarEndurance.
  ///
  /// In en, this message translates to:
  /// **'Endurance'**
  String get radarEndurance;

  /// No description provided for @radarDedication.
  ///
  /// In en, this message translates to:
  /// **'Dedication'**
  String get radarDedication;

  /// No description provided for @xpEarnedMessage.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP earned'**
  String xpEarnedMessage(int xp);

  /// No description provided for @levelUpMessage.
  ///
  /// In en, this message translates to:
  /// **'You reached level {level}!'**
  String levelUpMessage(int level);

  /// No description provided for @difficultyBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get difficultyBeginner;

  /// No description provided for @difficultyIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get difficultyIntermediate;

  /// No description provided for @difficultyAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get difficultyAdvanced;

  /// No description provided for @difficultyLabel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficultyLabel;

  /// No description provided for @workoutCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Complete!'**
  String get workoutCompleteTitle;

  /// No description provided for @workoutSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Summary'**
  String get workoutSummaryTitle;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @setsCompletedLabel.
  ///
  /// In en, this message translates to:
  /// **'Sets completed'**
  String get setsCompletedLabel;

  /// No description provided for @caloriesBurnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories burned'**
  String get caloriesBurnedLabel;

  /// No description provided for @xpGainedLabel.
  ///
  /// In en, this message translates to:
  /// **'XP gained'**
  String get xpGainedLabel;

  /// No description provided for @levelUpCongrats.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You reached level {level}!'**
  String levelUpCongrats(int level);

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{min} min'**
  String minutesShort(int min);

  /// No description provided for @kcalValue.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal'**
  String kcalValue(int kcal);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
