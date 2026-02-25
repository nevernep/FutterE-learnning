import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/course.dart';

class CourseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Course>> streamCourses() {
    return _db.collection('courses').orderBy('createdAt', descending: false).snapshots().map((snap) =>
      snap.docs.map((d) => Course.fromDoc(d.id, d.data())).toList()
    );
  }

  Future<Course> getCourse(String id) async {
    final doc = await _db.collection('courses').doc(id).get();
    return Course.fromDoc(doc.id, doc.data() ?? {});
  }
}