import 'package:cloud_firestore/cloud_firestore.dart';

import '../screens/chat_screen.dart';

class Message {
  final String id;
  final String message;
  final String senderId;
  final Timestamp timestamp;
  final PrivacyLevel privacyLevel;

  Message({
    required this.id,
    required this.message,
    required this.senderId,
    required this.timestamp,
    required this.privacyLevel,
  });

  factory Message.fromMap(String id, Map<String, dynamic> data) {
    return Message(
      id: id,
      message: data['message'] ?? '',
      senderId: data['senderId'] ?? '',
      timestamp: data['timestamp'] ?? Timestamp.now(),
      privacyLevel: PrivacyLevel.values.firstWhere(
        (e) => e.toString() == 'PrivacyLevel.${data['privacyLevel']}',
        orElse: () => PrivacyLevel.medium,
      ),
    );
  }
}
