
class ChatMessage {
  final String text;
  final bool isUser;
  final String username;

  ChatMessage(
      {required this.text, required this.isUser, required this.username});

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      text: json['text'],
      isUser: json['isUser'],
      username: json['username'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'isUser': isUser,
      'username': username,
    };
  }
}
