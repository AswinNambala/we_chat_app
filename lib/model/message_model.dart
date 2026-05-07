import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String message;
  final String receiverId;
  final String senderId;
  final String senderEmail;
  final Timestamp timestamp;

  MessageModel(
      {required this.message,
      required this.receiverId,
      required this.senderEmail,
      required this.senderId,
      required this.timestamp});

  Map<String, dynamic> toMap() {
    return {
      'message' : message,
      'receiverId' : receiverId,
      'senderId' : senderId,
      'senderEmail' : senderEmail,
      'timestamp' : timestamp
    };
  }
}