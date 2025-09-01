import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../screens/chat_screen.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<QuerySnapshot> getChatRooms() {
    return _firestore.collection('chat_rooms').snapshots();
  }

  Future<String> createChatRoom(String otherUserId) async {
    final currentUser = _auth.currentUser!;
    final userIds = [currentUser.uid, otherUserId];
    userIds.sort();
    final chatRoomId = userIds.join('_');

    await _firestore.collection('chat_rooms').doc(chatRoomId).set({
      'userIds': userIds,
    });

    return chatRoomId;
  }

  Future<void> sendMessage(
      String chatRoomId, String message, PrivacyLevel privacyLevel) async {
    final user = _auth.currentUser;
    if (user != null) {
      final messageRef = await _firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('messages')
          .add({
        'message': message,
        'senderId': user.uid,
        'timestamp': Timestamp.now(),
        'privacyLevel': privacyLevel.toString().split('.').last,
      });

      _scheduleMessageDeletion(chatRoomId, messageRef.id, privacyLevel);
    }
  }

  void _scheduleMessageDeletion(
      String chatRoomId, String messageId, PrivacyLevel privacyLevel) {
    Duration deletionDelay;
    switch (privacyLevel) {
      case PrivacyLevel.high:
        deletionDelay = const Duration(minutes: 1);
        break;
      case PrivacyLevel.medium:
        deletionDelay = const Duration(minutes: 5);
        break;
      case PrivacyLevel.low:
        deletionDelay = const Duration(minutes: 10);
        break;
    }

    Timer(deletionDelay, () {
      _deleteMessage(chatRoomId, messageId);
    });
  }

  Future<void> _deleteMessage(String chatRoomId, String messageId) async {
    await _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .doc(messageId)
        .delete();
  }

  Stream<QuerySnapshot> getMessages(String chatRoomId) {
    return _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
