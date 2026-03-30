import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../models/category.dart';
import '../services/storage_service.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

class TaskNotifier extends StateNotifier<List<Task>> {
  final StorageService _storageService;

  TaskNotifier(this._storageService) : super([]) {
    _loadTasks();
  }

  void _loadTasks() {
    final box = _storageService.getTasksBox();
    state = box.values.toList().cast<Task>();
  }

  Future<void> addTask(Task task) async {
    final box = _storageService.getTasksBox();
    await box.put(task.id, task);
    _loadTasks();
  }

  Future<void> updateTask(Task task) async {
    final box = _storageService.getTasksBox();
    await box.put(task.id, task);
    _loadTasks();
  }

  Future<void> toggleTaskDone(String id) async {
    final box = _storageService.getTasksBox();
    final task = box.get(id);
    if (task != null) {
      final updatedTask = task.copyWith(isDone: !task.isDone);
      await box.put(id, updatedTask);
      _loadTasks();
    }
  }

  Future<void> deleteTask(String id) async {
    final box = _storageService.getTasksBox();
    await box.delete(id);
    _loadTasks();
  }
}

final taskProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return TaskNotifier(storageService);
});

final categoryProvider = Provider<List<Category>>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return storageService.getCategoriesBox().values.toList().cast<Category>();
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchedTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(taskProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  if (query.isEmpty) {
    return tasks;
  }

  return tasks.where((task) {
    return task.title.toLowerCase().contains(query);
  }).toList();
});
