import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart'; 
import 'package:message/models/meesage_models.dart';

class ChatServices extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Kullanıcıları stream olarak alma
  Stream<List<Map<String, dynamic>>> getUserStream() {
    try {
      return _firestore
          .collection("Users")
          .snapshots()
          .map((snapshot) {
            print('Firestore\'dan ${snapshot.docs.length} kullanıcı alındı');
            return snapshot.docs.map((doc) {
              final user = doc.data();
              print('Kullanıcı verisi: $user');
              return user;
            }).toList();
          })
          .handleError((error) {
            print('Firestore stream hatası: $error');
            throw error;
          });
    } catch (e) {
      print('ChatServices getUserStream hatası: $e');
      throw e;
    }
  }

  // Mesaj gönder
  Future<void> sendMessage(String receiverId, String message) async {
    final String currentUserId = _auth.currentUser!.uid;
    final String currentUserEmail = _auth.currentUser!.email!;
    final Timestamp timestamp = Timestamp.now();

    MessageModel newMessage = MessageModel(
      senderId: currentUserId,
      senderEmail: currentUserEmail,
      receiverId: receiverId,
      message: message,
      timestamp: timestamp,
    );

    List<String> ids = [currentUserId, receiverId];
    ids.sort();
    String chatRoomId = ids.join('_');

    await _firestore
        .collection("chat_rooms")
        .doc(chatRoomId)
        .collection("messages")
        .add(newMessage.toMap());
  }

  // Mesajları çek
  Stream<QuerySnapshot> getMessages(String userId, String otherUserId) {
    List<String> ids = [userId, otherUserId];
    ids.sort();
    String chatRoomId = ids.join('_');

    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomId)
        .collection("messages")
        .orderBy("timestamp", descending: false)
        .snapshots();
  }

  // REPORT
  Future<void> reportUser(String messageId, String messageOwnerUserId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) {
      throw Exception('Oturum bulunamadı');
    }

    try {
      await _firestore.collection("Reports").add({
        'reportedByUserId': currentUser.uid,
        'reportedByEmail': currentUser.email,
        'messageId': messageId,
        'messageOwnerUserId': messageOwnerUserId,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Report kaydedilirken hata: $e');
      rethrow;
    }
  }

  // BLOCK
  Future<void> blockUser(String blockedUserId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) {
      throw Exception('Oturum bulunamadı');
    }
    try {
      await _firestore
          .collection('Users')
          .doc(currentUser.uid)
          .collection('BlockedUsers')
          .doc(blockedUserId)
          .set({'blockedAt': FieldValue.serverTimestamp()});
      notifyListeners();
    } catch (e) {
      debugPrint('Kullanıcı engellenirken hata: $e');
      rethrow;
    }
  }

  // UNBLOCK
  Future<void> unblockUser(String blockedUserId) async {
    final currentUser = _auth.currentUser;
    await _firestore
        .collection('Users')
        .doc(currentUser!.uid)
        .collection('BlockedUsers')
        .doc(blockedUserId)
        .delete();

    notifyListeners();
  }

  Stream<List<Map<String, dynamic>>> getBlockedUserStream() {
    final currentUser = _auth.currentUser;
    if (currentUser == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('Users')
        .doc(currentUser.uid)
        .collection('BlockedUsers')
        .snapshots()
        .asyncMap((blockedSnapshot) async {
          // Engellenmiş kullanıcı ID'leri
          final blockedUserIds = blockedSnapshot.docs.map((doc) => doc.id).toList();

          if (blockedUserIds.isEmpty) {
            return [];
          }

          // Engellenmiş kullanıcıların detaylarını çek
          final usersSnapshot = await _firestore
              .collection('Users')
              .where(FieldPath.documentId, whereIn: blockedUserIds)
              .get();

          return usersSnapshot.docs.map((doc) => doc.data()).toList();
        });
  }

  // Engellenmemiş kullanıcıları getir
  Stream<List<Map<String, dynamic>>> getUsersStreamExcludingBlocked() {
    final currentUser = _auth.currentUser;

    return _firestore
        .collection('Users')
        .doc(currentUser!.uid)
        .collection('BlockedUsers')
        .snapshots()
        .asyncMap((snapshot) async {
          // Bloke edilmiş kullanıcı id'leri
          final blockedUserIds = snapshot.docs.map((doc) => doc.id).toList();

          // Tüm kullanıcılar
          final usersSnapshot = await _firestore.collection('Users').get();

          // Engellenmemiş kullanıcıları filtrele
          return usersSnapshot.docs
              .where((doc) =>
                  doc.data()['email'] != currentUser.email &&
                  !blockedUserIds.contains(doc.id))
              .map((doc) => doc.data())
              .toList();
        });
  }
}
