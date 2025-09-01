class ChatRoom {
  final String id;
  final List<String> userIds;

  ChatRoom({required this.id, required this.userIds});

  factory ChatRoom.fromMap(String id, Map<String, dynamic> data) {
    return ChatRoom(
      id: id,
      userIds: List<String>.from(data['userIds'] ?? []),
    );
  }
}
