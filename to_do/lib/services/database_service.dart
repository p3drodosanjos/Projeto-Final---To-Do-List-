import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task_model.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();

  DatabaseService._init();

  final CollectionReference<Map<String, dynamic>> _tasks =
      FirebaseFirestore.instance.collection('tasks');

  Future<void> createTask(Task task) async {
    await _tasks.add({
      ...task.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<List<Task>> getTasksByUser(String userId) async {
    final snapshot = await _tasks.where('userId', isEqualTo: userId).get();
    return snapshot.docs.map((document) {
      return Task.fromMap(document.id, document.data());
    }).toList()
      ..sort((first, second) {
        final firstDate = first.createdAt;
        final secondDate = second.createdAt;
        if (firstDate == null && secondDate == null) return 0;
        if (firstDate == null) return 1;
        if (secondDate == null) return -1;
        return secondDate.compareTo(firstDate);
      });
  }

  Future<void> updateTask(Task task) async {
    final id = task.id;
    if (id == null) {
      throw StateError('Não é possível atualizar uma tarefa sem identificação.');
    }

    await _tasks.doc(id).update(task.toMap());
  }

  Future<void> deleteTask(String id) async {
    await _tasks.doc(id).delete();
  }
}
