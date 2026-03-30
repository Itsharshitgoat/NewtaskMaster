import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_theme.dart';
import '../providers/task_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    final completedTasksCount = tasks.where((t) => t.isDone).length;
    final totalTasksCount = tasks.length;
    final completionRate = totalTasksCount > 0 ? (completedTasksCount / totalTasksCount * 100).toStringAsFixed(0) : '0';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacingLg,
            vertical: AppTheme.spacingMd,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar
              Container(
                width: 100,
                height: 100,
                margin: const EdgeInsets.only(top: AppTheme.spacingLg, bottom: AppTheme.spacingMd),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
                child: const Icon(
                  Icons.person,
                  size: 50,
                  color: AppColors.primary,
                ),
              ),

              // Name
              Text(
                'Jane Doe',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: AppTheme.spacingSm),
              Text(
                'jane.doe@example.com',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppTheme.spacingXl),

              // Stats Cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'Total Tasks',
                      totalTasksCount.toString(),
                      Icons.list_alt,
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMd),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'Completed',
                      completedTasksCount.toString(),
                      Icons.check_circle_outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spacingMd),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'Efficiency',
                      '$completionRate%',
                      Icons.trending_up,
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMd),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'Current Streak',
                      '5 Days',
                      Icons.local_fire_department_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spacingXl),

              // Settings Option
              _buildSettingOption(context, 'Account Details', Icons.person_outline),
              _buildSettingOption(context, 'Notifications', Icons.notifications_none),
              _buildSettingOption(context, 'Appearance', Icons.color_lens_outlined),
              _buildSettingOption(context, 'Privacy & Security', Icons.lock_outline),
              const SizedBox(height: AppTheme.spacingLg),
              _buildSettingOption(context, 'Log Out', Icons.logout, isDestructive: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: AppTheme.spacingMd),
          Text(
            value,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingOption(BuildContext context, String title, IconData icon, {bool isDestructive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppTheme.radiusButton),
      ),
      child: ListTile(
        leading: Icon(icon, color: isDestructive ? AppColors.accent : AppColors.primary),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isDestructive ? AppColors.accent : AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
        ),
        trailing: Icon(Icons.chevron_right, color: AppColors.textSecondary.withOpacity(0.5)),
        onTap: () {},
      ),
    );
  }
}
