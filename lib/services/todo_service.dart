import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/todo.dart';

class TodoService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user ID
  String get _userId => _auth.currentUser!.uid;

  // Get todo dari current user
  Stream<List<Todo>> getTodos() {
    return _firestore
        .collection('todos')
        .where('userId', isEqualTo: _userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => Todo.fromFirestore(doc)).toList();
        });
  }

  // Add new todo
  Future<void> addTodo(String title, String description) async {
    //TODO: handle create todo
  }

  // Update todo
  Future<void> updateTodo(Todo todo) async {
    //TODO: handle update todo
  }

  // Delete todo
  Future<void> deleteTodo(String todoId) async {
    //TODO: handle delete todo
  }

  // Toggle todo completion status
  Future<void> toggleTodoCompletion(Todo todo) async {
    //TODO: handle toggle status todo
  }
}
