import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class FirebaseService {
  final CollectionReference tasksCollection = FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask(Task task) async {
    await tasksCollection.add(task.toMap());
  }

  Stream<List<Task>> getTasks() {
    return tasksCollection.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Task.fromMap(doc.id, doc.data() as Map<String, dynamic>)).toList()
    );
  }

  Future<void> updateTask(Task task) async {
    await tasksCollection.doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String id) async {
    await tasksCollection.doc(id).delete();
  }
}
