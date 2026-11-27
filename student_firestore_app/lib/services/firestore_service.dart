import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student.dart';

class FirestoreService {
  final CollectionReference students =
      FirebaseFirestore.instance.collection('students');

  // Add student
  Future<void> addStudent(String name, String rollNo) async {
    await students.add({
      'name': name,
      'rollNo': rollNo,
    });
  }

  // Get students
  Stream<List<Student>> getStudents() {
    return students.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Student.fromFirestore(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  // Delete student
  Future<void> deleteStudent(String id) async {
    await students.doc(id).delete();
  }
}