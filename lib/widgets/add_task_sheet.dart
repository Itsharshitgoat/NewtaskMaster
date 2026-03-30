import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_theme.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class AddTaskSheet extends ConsumerStatefulWidget {
  const AddTaskSheet({super.key});

  @override
  ConsumerState<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends ConsumerState<AddTaskSheet> {
  final TextEditingController _titleController = TextEditingController();
  String _selectedCategory = 'work';
  bool _setDueDate = false;
  DateTime _dueDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveTask() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final newTask = Task(
      id: const Uuid().v4(),
      title: title,
      category: _selectedCategory,
      dueDate: _setDueDate ? _dueDate : null,
      isDone: false,
    );

    ref.read(taskProvider.notifier).addTask(newTask);
    Navigator.of(context).pop();
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      if (!mounted) return;
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_dueDate),
      );
      if (pickedTime != null) {
        setState(() {
          _dueDate = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoryProvider);

    return Container(
      padding: EdgeInsets.only(
        left: AppTheme.spacingLg,
        right: AppTheme.spacingLg,
        top: AppTheme.spacingLg,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppTheme.spacingLg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppTheme.spacingLg),
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          Text(
            'New Task',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: AppTheme.spacingSm),
          Text(
            'What are we accomplishing today?',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppTheme.spacingXl),

          // Task Name
          Text(
            'TASK NAME',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: AppTheme.spacingSm),
          TextField(
            controller: _titleController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'e.g. Design Studio Moodboard',
            ),
          ),
          const SizedBox(height: AppTheme.spacingLg),

          // Category
          Text(
            'CATEGORY',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: AppTheme.spacingSm),
          Wrap(
            spacing: AppTheme.spacingSm,
            runSpacing: AppTheme.spacingSm,
            children: [
              ...categories.map((cat) {
                final isSelected = _selectedCategory == cat.id;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategory = cat.id;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingMd,
                      vertical: AppTheme.spacingSm,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.softBlue.withOpacity(0.3) : AppColors.card,
                      borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                      border: Border.all(
                        color: isSelected ? AppColors.softBlue : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      cat.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isSelected ? AppColors.primary : AppColors.textPrimary,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                    ),
                  ),
                );
              }),
              // Add Category Button
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingLg),

          // Due Date Toggle
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingMd),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppTheme.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Set Due Date',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (_setDueDate) ...[
                        const SizedBox(height: 2),
                        GestureDetector(
                          onTap: _pickDate,
                          child: Text(
                            DateFormat('MMM d, yyyy - h:mm a').format(_dueDate),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.primary,
                                ),
                          ),
                        ),
                      ] else ...[
                        const SizedBox(height: 2),
                        Text(
                          'None',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
                Switch(
                  value: _setDueDate,
                  activeColor: AppColors.primary,
                  onChanged: (val) {
                    setState(() {
                      _setDueDate = val;
                      if (val && _dueDate.isBefore(DateTime.now())) {
                        _dueDate = DateTime.now().add(const Duration(hours: 1));
                      }
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTheme.spacingXl),

          // Create Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveTask,
              child: const Text('Create Task'),
            ),
          ),
        ],
      ),
    );
  }
}
