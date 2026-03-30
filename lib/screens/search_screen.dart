import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_theme.dart';
import '../providers/task_provider.dart';
import '../widgets/task_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchedTasks = ref.watch(searchedTasksProvider);

    return Scaffold(
      backgroundColor: AppColors.background.withOpacity(0.98),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingLg,
                vertical: AppTheme.spacingMd,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                    onPressed: () {
                      ref.read(searchQueryProvider.notifier).state = '';
                      Navigator.of(context).pop();
                    },
                  ),
                  const SizedBox(width: AppTheme.spacingSm),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: 'Search tasks...',
                        prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
                      ),
                      onChanged: (value) {
                        ref.read(searchQueryProvider.notifier).state = value;
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: searchedTasks.isEmpty
                  ? Center(
                      child: Text(
                        'No results found.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingLg,
                        vertical: AppTheme.spacingSm,
                      ),
                      itemCount: searchedTasks.length,
                      itemBuilder: (context, index) {
                        final task = searchedTasks[index];
                        return TaskCard(
                          title: task.title,
                          categoryName: task.category,
                          isDone: task.isDone,
                          dueDate: task.dueDate,
                          onToggle: () {
                            ref.read(taskProvider.notifier).toggleTaskDone(task.id);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
