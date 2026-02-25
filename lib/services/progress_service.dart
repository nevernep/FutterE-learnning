import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProgressService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference _progressRef(String uid) => _db.collection('users').doc(uid).collection('progress');

  Future<void> markCompleted(String courseId, String lessonId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    final docId = '$courseId\_$lessonId';
    await _progressRef(uid).doc(docId).set({
      'courseId': courseId,
      'lessonId': lessonId,
      'completed': true,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> savePosition(String courseId, String lessonId, int position) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    final docId = '$courseId\_$lessonId';
    await _progressRef(uid).doc(docId).set({
      'courseId': courseId,
      'lessonId': lessonId,
      'completed': false,
      'position': position,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Stream<QuerySnapshot> streamUserProgress() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return const Stream.empty();
    return _progressRef(uid).snapshots();
  }

  Future<Map<String, dynamic>> getProgressMap(String courseId, String lessonId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return {};
    final docId = '$courseId\_$lessonId';
    final doc = await _progressRef(uid).doc(docId).get();
    return doc.exists ? doc.data() as Map<String, dynamic> : {};
  }
}