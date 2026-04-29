import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/l10n/l10n_extension.dart';
import '../../../stats/domain/services/level_service.dart';
import '../../data/repositories/profile_repository.dart';
import '../bloc/profile_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navProfile),
        actions: [
          IconButton(
            icon: const Icon(Icons.monitor_weight_outlined),
            onPressed: () => context.go('/profile/weight-log'),
            tooltip: l10n.weightLog,
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.go('/profile/settings'),
            tooltip: l10n.settings,
          ),
        ],
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return switch (state.status) {
            ProfileStatus.initial || ProfileStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            ProfileStatus.empty => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.person_off,
                    size: 48,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.navProfile,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
            ProfileStatus.loaded => _ProfileContent(
              profile: state.profile!,
              userLevel: state.userLevel,
            ),
            ProfileStatus.error => Center(
              child: Text(state.errorMessage ?? ''),
            ),
          };
        },
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.profile, this.userLevel});

  final dynamic profile;
  final UserLevel? userLevel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _ProfileHeader(
            name: profile.name as String,
            photoPath: profile.profilePhotoPath as String,
            userLevel: userLevel,
          ),
          const SizedBox(height: 24),
          _InfoCard(
            children: [
              _InfoRow(
                icon: Icons.person,
                label: l10n.profileName,
                value: profile.name as String,
              ),
              _InfoRow(
                icon: Icons.cake,
                label: l10n.profileAge,
                value: '${profile.age}',
              ),
              _InfoRow(
                icon: Icons.wc,
                label: l10n.profileGender,
                value: _genderLabel(l10n, profile.gender as Gender),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _InfoCard(
            children: [
              _InfoRow(
                icon: Icons.monitor_weight,
                label: l10n.profileWeight,
                value: '${(profile.weight as double).toStringAsFixed(1)} kg',
              ),
              _InfoRow(
                icon: Icons.height,
                label: l10n.profileHeight,
                value: '${(profile.height as double).toStringAsFixed(0)} cm',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _InfoCard(
            children: [
              _InfoRow(
                icon: Icons.track_changes,
                label: l10n.goalTitle,
                value: _goalLabel(l10n, profile.goal as FitnessGoal),
              ),
              _InfoRow(
                icon: Icons.location_on,
                label: l10n.locationTitle,
                value: _locationLabel(
                  l10n,
                  profile.trainingLocation as TrainingLocation,
                ),
              ),
              _InfoRow(
                icon: Icons.trending_up,
                label: l10n.levelTitle,
                value: _levelLabel(
                  l10n,
                  profile.experienceLevel as ExperienceLevel,
                ),
              ),
              _InfoRow(
                icon: Icons.calendar_today,
                label: l10n.daysPerWeekTitle,
                value: l10n.daysPerWeek(profile.daysPerWeek as int),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _genderLabel(dynamic l10n, Gender gender) {
    return switch (gender) {
      Gender.male => l10n.profileGenderMale as String,
      Gender.female => l10n.profileGenderFemale as String,
      Gender.other => l10n.profileGenderOther as String,
    };
  }

  String _goalLabel(dynamic l10n, FitnessGoal goal) {
    return switch (goal) {
      FitnessGoal.loseWeight => l10n.goalLoseWeight as String,
      FitnessGoal.gainMuscle => l10n.goalGainMuscle as String,
      FitnessGoal.maintain => l10n.goalMaintain as String,
    };
  }

  String _locationLabel(dynamic l10n, TrainingLocation location) {
    return switch (location) {
      TrainingLocation.home => l10n.locationHome as String,
      TrainingLocation.gym => l10n.locationGym as String,
    };
  }

  String _levelLabel(dynamic l10n, ExperienceLevel level) {
    return switch (level) {
      ExperienceLevel.beginner => l10n.levelBeginner as String,
      ExperienceLevel.intermediate => l10n.levelIntermediate as String,
      ExperienceLevel.advanced => l10n.levelAdvanced as String,
    };
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.name,
    required this.photoPath,
    this.userLevel,
  });

  final String name;
  final String photoPath;
  final UserLevel? userLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasPhoto = photoPath.isNotEmpty && File(photoPath).existsSync();

    return Column(
      children: [
        GestureDetector(
          onTap: () => _showPhotoOptions(context),
          child: Stack(
            children: [
              CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.primaryGreen.withValues(alpha: 0.1),
                backgroundImage: hasPhoto ? FileImage(File(photoPath)) : null,
                child:
                    hasPhoto
                        ? null
                        : const Icon(
                          Icons.person,
                          size: 48,
                          color: AppColors.primaryGreen,
                        ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryGreen,
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    size: 16,
                    color: AppColors.onPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          name,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        if (userLevel != null) ...[
          const SizedBox(height: 8),
          _LevelBadge(userLevel: userLevel!),
        ],
      ],
    );
  }

  void _showPhotoOptions(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<ProfileBloc>();
    final repo = context.read<ProfileRepository>();

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Text(l10n.takePhoto),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  final path = await repo.pickAndSavePhoto(ImageSource.camera);
                  if (path != null) {
                    bloc.add(ProfilePhotoChanged(photoPath: path));
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(l10n.chooseFromGallery),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  final path = await repo.pickAndSavePhoto(ImageSource.gallery);
                  if (path != null) {
                    bloc.add(ProfilePhotoChanged(photoPath: path));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: children),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primaryGreen),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.darkOnSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelBadge extends StatelessWidget {
  const _LevelBadge({required this.userLevel});

  final UserLevel userLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final titleKey = LevelThresholds.levelTitle(userLevel.currentLevel);
    final title = _localizedTitle(l10n, titleKey);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryGreen.withValues(alpha: 0.2),
            AppColors.secondaryOrange.withValues(alpha: 0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryGreen.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _levelIcon(userLevel.currentLevel),
            size: 16,
            color: AppColors.primaryGreen,
          ),
          const SizedBox(width: 6),
          Text(
            '$title - ${l10n.levelLabel(userLevel.currentLevel)}',
            style: theme.textTheme.labelMedium?.copyWith(
              color: AppColors.primaryGreen,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${userLevel.totalXp} XP',
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppColors.secondaryOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  IconData _levelIcon(int level) {
    if (level <= 5) return Icons.star_outline;
    if (level <= 10) return Icons.sports_mma;
    if (level <= 15) return Icons.shield_outlined;
    if (level <= 20) return Icons.emoji_events;
    if (level <= 30) return Icons.whatshot;
    return Icons.military_tech;
  }

  String _localizedTitle(dynamic l10n, String titleKey) {
    return switch (titleKey) {
      'rookie' => l10n.rankRookie as String,
      'fighter' => l10n.rankFighter as String,
      'warrior' => l10n.rankWarrior as String,
      'champion' => l10n.rankChampion as String,
      'legend' => l10n.rankLegend as String,
      'master' => l10n.rankMaster as String,
      _ => titleKey,
    };
  }
}
