import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'chat_message.dart';

class ChatSession {
  final String id;
  final String pdfName;
  final String pdfPath;
  final List<ChatMessage> messages;
  final DateTime lastMessageAt;

  ChatSession({
    required this.id,
    required this.pdfName,
    required this.pdfPath,
    required this.messages,
    required this.lastMessageAt,
  });

  factory ChatSession.fromJson(Map<String, dynamic> json) {
    return ChatSession(
      id: json['id'],
      pdfName: json['pdfName'],
      pdfPath: json['pdfPath'] ?? '',
      messages: (json['messages'] as List)
          .map((message) => ChatMessage.fromJson(message))
          .toList(),
      lastMessageAt: DateTime.parse(json['lastMessageAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pdfName': pdfName,
      'pdfPath': pdfPath,
      'messages': messages.map((message) => message.toJson()).toList(),
      'lastMessageAt': lastMessageAt.toIso8601String(),
    };
  }

  ChatSession copyWith({
    String? id,
    String? pdfName,
    String? pdfPath,
    List<ChatMessage>? messages,
    DateTime? lastMessageAt,
  }) {
    return ChatSession(
      id: id ?? this.id,
      pdfName: pdfName ?? this.pdfName,
      pdfPath: pdfPath ?? this.pdfPath,
      messages: messages ?? this.messages,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    );
  }
}

class ChatService {
  static const String _chatHistoryKey = 'chat_history';

  Future<void> saveChatSession(ChatSession session) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getChatHistory();
    final index = history.indexWhere((s) => s.id == session.id);
    if (index != -1) {
      history[index] = session;
    } else {
      history.add(session);
    }
    await prefs.setString(
        _chatHistoryKey, jsonEncode(history.map((s) => s.toJson()).toList()));
  }

  Future<List<ChatSession>> getChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyString = prefs.getString(_chatHistoryKey);
    if (historyString == null) {
      return [];
    }
    final historyList = jsonDecode(historyString) as List;
    return historyList.map((json) => ChatSession.fromJson(json)).toList();
  }

  Future<void> deleteChatSession(String sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getChatHistory();
    history.removeWhere((s) => s.id == sessionId);
    await prefs.setString(
        _chatHistoryKey, jsonEncode(history.map((s) => s.toJson()).toList()));
  }

  Future<void> clearChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_chatHistoryKey);
  }
}
