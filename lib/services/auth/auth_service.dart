import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  //get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Sign in işlemi
  Future<UserCredential> signInWithEmailPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Firestore'a kaydet (await ile)
      await _firestore.collection("Users").doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
        'lastLogin': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    } catch (e) {
      throw Exception('Giriş yapılırken bir hata oluştu: $e');
    }
  }

  // Sign out
  Future<void> signOut() async {
    return await _auth.signOut();
  }

  // Sign up işlemi
  Future<UserCredential> signUpWithEmailPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Firestore'a kaydet (await ile)
      await _firestore.collection("Users").doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'lastLogin': FieldValue.serverTimestamp(),
      });

      print(
        'Kullanıcı başarıyla Firestore\'a kaydedildi: ${userCredential.user!.uid}',
      );

      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Hatası: ${e.code} - ${e.message}');
      throw Exception(e.code);
    } catch (e) {
      print('Genel hata: $e');
      throw Exception('Kayıt olurken bir hata oluştu: $e');
    }
  }

  // Kullanıcının mevcut olup olmadığını kontrol et
  Future<bool> isUserInFirestore(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection("Users")
          .doc(uid)
          .get();
      return doc.exists;
    } catch (e) {
      print('Kullanıcı kontrolü hatası: $e');
      return false;
    }
  }

  // Kullanıcıyı Firestore'a manuel olarak ekle
  Future<void> addUserToFirestore(String uid, String email) async {
    try {
      await _firestore.collection("Users").doc(uid).set({
        'uid': uid,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'lastLogin': FieldValue.serverTimestamp(),
      });
      print('Kullanıcı manuel olarak Firestore\'a eklendi: $uid');
    } catch (e) {
      print('Kullanıcı ekleme hatası: $e');
      throw Exception('Kullanıcı Firestore\'a eklenemedi: $e');
    }
  }
}
