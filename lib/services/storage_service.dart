import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../models/category.dart';

class StorageService {
  static const String tasksBoxName = 'tasks';
  static const String categoriesBoxName = 'categories';

  Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(CategoryAdapter());
    }

    // Open boxes
    await Hive.openBox<Task>(tasksBoxName);
    await Hive.openBox<Category>(categoriesBoxName);

    // Seed initial categories if empty
    final categoriesBox = Hive.box<Category>(categoriesBoxName);
    if (categoriesBox.isEmpty) {
      await categoriesBox.addAll([
        Category(id: 'work', name: 'Work'),
        Category(id: 'studio', name: 'Studio'),
        Category(id: 'personal', name: 'Personal'),
      ]);
    }
  }

  Box<Task> getTasksBox() {
    return Hive.box<Task>(tasksBoxName);
  }

  Box<Category> getCategoriesBox() {
    return Hive.box<Category>(categoriesBoxName);
  }
}
