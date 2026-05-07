import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:we_chat_app/data/model/message_model.dart';

class ChatServices extends ChangeNotifier {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Stream<List<Map<String, dynamic>>> getUserStream() {
    return firestore.collection("Users").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final user = doc.data();
        return user;
      }).toList();
    });
  }

  Stream<List<Map<String, dynamic>>> searchUserWithEmail(String userEmail) {
    return firestore.collection('Users').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => doc.data()).where((user) {
        final email = user['email']?.toString().toLowerCase() ?? '';
        return email.contains(userEmail.toLowerCase());
      }).toList();
    });
  }

  Future<void> sendMessage(String message, String receiverId) async {
    final currentId = auth.currentUser!.uid;
    final currentEmail = auth.currentUser!.email;
    final Timestamp timestamp = Timestamp.now();

    var newMessage = MessageModel(
        message: message,
        receiverId: receiverId,
        senderEmail: currentEmail!,
        senderId: currentId,
        timestamp: timestamp);

    List<String> ids = [currentId, receiverId];
    ids.sort();
    String chatRoomId = ids.join('_');
    await firestore
        .collection("chat_rooms")
        .doc(chatRoomId)
        .collection("message")
        .add(newMessage.toMap());
  }

  Stream<QuerySnapshot> getMessages(String userId, String otherUserId) {
    List<String> ids = [userId, otherUserId];
    ids.sort();
    String chatRoomId = ids.join('_');
    return firestore
        .collection("chat_rooms")
        .doc(chatRoomId)
        .collection("message")
        .orderBy("timestamp", descending: false)
        .snapshots();
  }

  Stream<String> getLastMessage(String userId, String otherUserId) {
    List<String> ids = [userId, otherUserId];
    ids.sort();
    String chatRoomId = ids.join('_');
    return firestore
        .collection("chat_rooms")
        .doc(chatRoomId)
        .collection("message")
        .orderBy("timestamp", descending: true)
        .limit(1)
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first['message'] ?? '';
      } else {
        return "No messages yet";
      }
    });
  }

  Future<void> reportUser(String messageId, String userId) async {
    final currentUser = auth.currentUser;
    final report = {
      'reportedBy': currentUser!.uid,
      'messageId': messageId,
      'messageOwnerId': userId,
      'timestamp': FieldValue.serverTimestamp()
    };
    await firestore.collection('Reports').add(report);
  }

  Future<void> blockedUserId(String userId) async {
    final currentUser = auth.currentUser;
    await firestore
        .collection('Users')
        .doc(currentUser!.uid)
        .collection('BlockedUsers')
        .doc(userId)
        .set({});
    notifyListeners();
  }

  Future<void> unBlockUserId(String blockedUserId) async {
    final currentUser = auth.currentUser;
    await firestore
        .collection('Users')
        .doc(currentUser!.uid)
        .collection('BlockedUsers')
        .doc(blockedUserId)
        .delete();
  }

  Stream<List<Map<String, dynamic>>> getBlockedUserList(String userId) {
    return firestore
        .collection('Users')
        .doc(userId)
        .collection('BlockedUsers')
        .snapshots()
        .asyncMap((snapshot) async {
      final blockedUserIds = snapshot.docs.map((e) => e.id).toList();
      final userDocs = await Future.wait(blockedUserIds
          .map((e) => firestore.collection('Users').doc(e).get()));
      return userDocs.map((doc) => doc.data() as Map<String, dynamic>).toList();
    });
  }

  Stream<List<Map<String, dynamic>>> getUserListExcludingBlockedUser() {
    final currentUser = auth.currentUser;
    return firestore
        .collection('Users')
        .doc(currentUser!.uid)
        .collection('BlockedUsers')
        .snapshots()
        .asyncMap((snapshot) async {
      final blockedUserIds = snapshot.docs.map((e) => e.id).toList();
      final userDocs = await firestore.collection('Users').get();
      return userDocs.docs
          .where((doc) =>
              doc.data()['email'] != currentUser.email &&
              !blockedUserIds.contains(doc.id))
          .map((docs) => docs.data())
          .toList();
    });
  }
}