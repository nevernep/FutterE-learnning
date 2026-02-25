import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get user => _auth.currentUser;

  /// เปลี่ยนจาก getter -> method
  Stream<User?> authStateChanges() {
    return _auth.authStateChanges();
  }

  /// Login ด้วย email และ password
  Future<UserCredential?> signIn(String email, String password) async {
    try {
      final uc = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      notifyListeners();
      return uc;
    } on FirebaseAuthException catch (e) {
      throw Exception(_mapErrorMessage(e));
    }
  }

  /// สมัครสมาชิกใหม่
  Future<UserCredential?> register(String email, String password) async {
    try {
      final uc = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      notifyListeners();
      return uc;
    } on FirebaseAuthException catch (e) {
      throw Exception(_mapErrorMessage(e));
    }
  }

  /// ออกจากระบบ
  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }

  /// แปลง error code ให้อ่านง่าย
  String _mapErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'ไม่พบผู้ใช้นี้';
      case 'wrong-password':
        return 'รหัสผ่านไม่ถูกต้อง';
      case 'email-already-in-use':
        return 'อีเมลนี้มีผู้ใช้แล้ว';
      case 'invalid-email':
        return 'รูปแบบอีเมลไม่ถูกต้อง';
      case 'weak-password':
        return 'รหัสผ่านสั้นเกินไป (ควรอย่างน้อย 6 ตัวอักษร)';
      default:
        return e.message ?? 'เกิดข้อผิดพลาดที่ไม่ทราบสาเหตุ';
    }
  }
}
