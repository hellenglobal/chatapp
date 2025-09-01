import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/auth/services/user_service.dart';

import '../models/chat_room.dart';
import '../services/chat_service.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final ChatService _chatService = ChatService();
  final UserService _userService = UserService();
  final String _currentUserId = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _chatService.getChatRooms(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data == null || snapshot.data!.docs.isEmpty) {
            return const Center(
                child: Text('No chats yet. Start a new conversation!'));
          }

          final chatRooms = snapshot.data!.docs.map((doc) {
            return ChatRoom.fromMap(
                doc.id, doc.data() as Map<String, dynamic>);
          }).where((chatRoom) => chatRoom.userIds.contains(_currentUserId)).toList();

          return ListView.builder(
            itemCount: chatRooms.length,
            itemBuilder: (context, index) {
              final chatRoom = chatRooms[index];
              final otherUserId =
                  chatRoom.userIds.firstWhere((id) => id != _currentUserId);

              return FutureBuilder<DocumentSnapshot>(
                future: _userService.getUser(otherUserId),
                builder: (context, userSnapshot) {
                  if (userSnapshot.connectionState == ConnectionState.waiting) {
                    return const ListTile(
                      title: Text('Loading...'),
                      leading: CircleAvatar(),
                    );
                  }

                  if (userSnapshot.hasError ||
                      !userSnapshot.hasData ||
                      !userSnapshot.data!.exists) {
                    return const ListTile(
                      title: Text('Unknown User'),
                    );
                  }

                  final userData =
                      userSnapshot.data!.data() as Map<String, dynamic>;
                  final userName = userData['name'] ?? 'No Name';

                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(userName.isNotEmpty
                          ? userName[0].toUpperCase()
                          : '?'),
                    ),
                    title: Text(userName),
                    subtitle:
                        const Text('Tap to open chat'), // Placeholder for last message
                    onTap: () {
                      context.go('/chat/${chatRoom.id}');
                    },
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.go('/new_chat');
        },
        child: const Icon(Icons.add_comment_rounded),
      ),
    );
  }
}
