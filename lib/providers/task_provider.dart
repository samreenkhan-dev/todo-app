import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

class TaskProvider with ChangeNotifier {
  final _supabase = Supabase.instance.client;

  List<Task> _tasks = [];
  bool _isLoading = false;

  // Getters
  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;

  // --- 1. Fetch Tasks (Read) ---
  Future<void> fetchTasks() async {
    _isLoading = true;
    notifyListeners(); // Loading dikhane ke liye

    try {
      final response = await _supabase
          .from('tasks')
          .select()
          .order('date', ascending: false);

      final List data = response as List;
      _tasks = data.map((task) => Task.fromMap(task)).toList();

      print("Data Fetched: ${_tasks.length} tasks"); // Debugging ke liye print lagayein
    } catch (e) {
      print("Fetch Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners(); // ✨ Yeh line lazmi hai taake UI update ho
    }
  }

  // --- 2. Add Task (Create) ---
  Future<void> addTask(String title, String category, DateTime date) async {
    try {
      final response = await _supabase.from('tasks').insert({
        'title': title,
        'category': category,
        'date': date.toIso8601String(),
        'is_done': false,
      });

      print("Success: Task saved!");
      await fetchTasks(); // List refresh karne ke liye
    } catch (e) {
      // ✨ Yeh line aapko batayegi ke table mein data kyun nahi ja raha
      print("Supabase Insert Error: $e");
    }
  }

  // --- 3. Toggle Task Status (Update is_done) ---
  Future<void> toggleTask(String id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final newStatus = !_tasks[index].isDone;

      try {
        // Database update
        await _supabase.from('tasks').update({'is_done': newStatus}).eq('id', id);

        // Local state update (for fast UI response)
        _tasks[index].isDone = newStatus;
        notifyListeners();
      } catch (e) {
        debugPrint("Error toggling task: $e");
      }
    }
  }

  // --- 4. Edit Task Details (Update) ---
  Future<void> editTask(
      String id,
      String newTitle,
      {String? newCategory,
        DateTime? newDate} // ✨ newDate parameter yahan add kiya
      ) async {
    try {
      // 1. Database updates map taiyar karein
      final updates = {
        'title': newTitle,
        if (newCategory != null) 'category': newCategory,
        if (newDate != null) 'date': newDate.toIso8601String(), // ✨ Date ko string mein convert kiya
      };

      // 2. Supabase mein update bhejna
      await _supabase.from('tasks').update(updates).eq('id', id);

      // 3. Local list ko update karna (taake Hot Reload ki zaroorat na pare)
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        _tasks[index].title = newTitle;
        if (newCategory != null) _tasks[index].category = newCategory;
        if (newDate != null) _tasks[index].date = newDate; // ✨ Local date update

        notifyListeners(); // Screen refresh karne ke liye
      }
    } catch (e) {
      debugPrint("Error editing task: $e");
      // Optionally: User ko error dikhane ke liye koi snackbar ya flag set karein
    }
  }

  // --- 5. Delete Task (Delete) ---
  Future<void> deleteTask(String id) async {
    try {
      await _supabase.from('tasks').delete().eq('id', id);

      // Local list se remove karna
      _tasks.removeWhere((task) => task.id == id);
      notifyListeners();
    } catch (e) {
      debugPrint("Error deleting task: $e");
    }
  }
}