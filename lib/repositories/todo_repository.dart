import '../utils/app_imports.dart';

class TodoRepository {
  final _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _userCollection() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception("User not logged in");
    return FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .collection("todos");
  }

  Future<void> insert(TodoItem item) async {
    final id = item.id;
    await _userCollection().doc(id).set(item.toMap());
    await TodoHive.box.put(id, item);
  }

  Future<void> update(TodoItem item) async {
    await TodoHive.box.put(item.id, item);
    await _userCollection().doc(item.id).update(item.toMap());
  }

  Future<void> delete(String id) async {
    await TodoHive.box.delete(id);
    await _userCollection().doc(id).delete();
  }

  Future<List<TodoItem>> getAll() async {
    final snapshot = await _userCollection().get();

    final todos = snapshot.docs.map((doc) {
      final data = doc.data();
      data["id"] = doc.id;
      return TodoItem.fromMap(data);
    }).toList();

    for (var item in todos) {
      await TodoHive.box.put(item.id, item);
    }

    return todos;
  }
}
