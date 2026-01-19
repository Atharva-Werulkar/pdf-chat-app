import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'chat_screen.dart';
import 'chat_service.dart';

class ChatHistoryScreen extends StatefulWidget {
  const ChatHistoryScreen({super.key});

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  final ChatService _chatService = ChatService();
  List<ChatSession> _chatHistory = [];

  @override
  void initState() {
    super.initState();
    _loadChatHistory();
  }

  Future<void> _loadChatHistory() async {
    final history = await _chatService.getChatHistory();
    setState(() {
      _chatHistory = history;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await _chatService.clearChatHistory();
              _loadChatHistory();
            },
          ),
        ],
      ),
      body: _chatHistory.isEmpty
          ? const Center(
              child: Text('No chat history found.'),
            )
          : ListView.builder(
              itemCount: _chatHistory.length,
              itemBuilder: (context, index) {
                final session = _chatHistory[index];
                return ListTile(
                  title: Text(session.pdfName),
                  subtitle: Text(
                    'Last message: ${DateFormat.yMd().add_jm().format(session.lastMessageAt)}',
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(session: session),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}