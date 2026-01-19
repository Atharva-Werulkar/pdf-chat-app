import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:read_pdf_text/read_pdf_text.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:uuid/uuid.dart';

import 'app_theme.dart';
import 'chat_bubble.dart';
import 'chat_history_screen.dart';
import 'chat_message.dart';
import 'chat_service.dart';
import 'profile_screen.dart';

class ChatScreen extends StatefulWidget {
  final ChatSession? session;

  const ChatScreen({super.key, this.session});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ChatService _chatService = ChatService();
  final Uuid _uuid = const Uuid();
  List<ChatMessage> _messages = [];
  String _pdfText = "";
  bool _isLoading = false;
  String? _pdfName;
  File? _pdfFile;
  String _username = "User";
  ChatSession? _currentSession;
  bool _isTyping = false;

  final PdfViewerController _pdfViewerController = PdfViewerController();

  @override
  void initState() {
    super.initState();
    _loadUsername();
    if (widget.session != null) {
      _loadSession(widget.session!);
    }
  }

  Future<void> _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('username') ?? 'User';
    });
  }

  Future<void> _loadSession(ChatSession session) async {
    final file = File(session.pdfPath);
    if (await file.exists()) {
      final text = await ReadPdfText.getPDFtext(session.pdfPath);
      setState(() {
        _currentSession = session;
        _messages = session.messages;
        _pdfName = session.pdfName;
        _pdfFile = file;
        _pdfText = text;
      });
    } else {
      _showError('The PDF file for this session could not be found.');
    }
  }

  void _sendMessage() async {
    if (_textController.text.isEmpty) return;
    if (_pdfText.isEmpty && _currentSession == null) {
      _showError('Please upload a PDF first.');
      return;
    }

    final userMessage = ChatMessage(
      text: _textController.text,
      isUser: true,
      username: _username,
    );

    setState(() {
      _messages.add(userMessage);
      _isLoading = true;
      _isTyping = true;
    });

    _textController.clear();
    _scrollToBottom();
    await _saveChat();

    try {
      final prompt =
          "You are an AI that answers questions based on this PDF. Here is the PDF content: [$_pdfText]. Question: [${userMessage.text}]";

      final response = await http
          .post(
            Uri.parse(
              'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${dotenv.env['GEMINI_API_KEY']}',
            ),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'contents': [
                {
                  'parts': [
                    {'text': prompt},
                  ],
                },
              ],
            }),
          )
          .timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final aiMessage = ChatMessage(
          text: responseData['candidates'][0]['content']['parts'][0]['text'],
          isUser: false,
          username: 'AI',
        );
        setState(() {
          _messages.add(aiMessage);
        });
      } else {
        _showError(
          'Failed to get response from Gemini API. Status code: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      _showError('The request to Gemini API timed out.');
    } catch (e) {
      _showError('An error occurred: $e');
    } finally {
      setState(() {
        _isLoading = false;
        _isTyping = false;
      });
      _scrollToBottom();
      await _saveChat();
    }
  }

  Future<void> _saveChat() async {
    if (_pdfFile == null) return;

    if (_currentSession == null) {
      _currentSession = ChatSession(
        id: _uuid.v4(),
        pdfName: _pdfName!,
        pdfPath: _pdfFile!.path,
        messages: _messages,
        lastMessageAt: DateTime.now(),
      );
    } else {
      _currentSession = _currentSession!.copyWith(
        messages: _messages,
        lastMessageAt: DateTime.now(),
      );
    }

    if (_currentSession != null) {
      await _chatService.saveChatSession(_currentSession!);
    }
  }

  void _pickPDF() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null) {
        final path = result.files.single.path!;
        final file = File(path);
        final text = await ReadPdfText.getPDFtext(path);
        setState(() {
          _pdfFile = file;
          _pdfText = text;
          _pdfName = result.files.single.name;
          _messages.clear();
          _currentSession = null;
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Successfully uploaded and parsed $_pdfName.'),
          ),
        );
      }
    } catch (e) {
      _showError('Failed to pick or parse PDF: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _clearChat() {
    setState(() {
      _messages.clear();
    });
    if (_currentSession != null) {
      _chatService.deleteChatSession(_currentSession!.id);
      _currentSession = null;
    }
  }

  void _closePDF() {
    setState(() {
      _pdfFile = null;
      _pdfName = null;
      _pdfText = "";
      _messages.clear();
      _currentSession = null;
    });
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _pdfName ?? 'PDF Chat Buddy',
          style: _pdfName != null
              ? Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)
              : Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          if (_pdfFile != null)
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: _closePDF,
              tooltip: 'Close PDF',
            ),
        ],
      ),
      drawer: _pdfFile == null ? _buildDrawer() : null,
      body: _pdfFile == null ? _buildEmptyState() : _buildTwoPanelLayout(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppTheme.primaryColor),
            child: Text(
              'PDF Chat Buddy',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: AppTheme.backgroundColor),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context)
                  .push(
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  )
                  .then((_) => _loadUsername());
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Chat History'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ChatHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.upload_file, size: 100, color: Colors.grey),
          const SizedBox(height: 20),
          Text(
            'Upload a PDF to start chatting!',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _pickPDF,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              textStyle: const TextStyle(fontSize: 18),
            ),
            child: const Text('Upload PDF'),
          ),
        ],
      ),
    );
  }

  Widget _buildTwoPanelLayout() {
    return Column(
      children: [
        Expanded(
          flex: 2,
          child: SfPdfViewer.file(_pdfFile!, controller: _pdfViewerController),
        ),
        const Divider(height: 1),
        Expanded(
          flex: 3,
          child: Column(
            children: [
              Expanded(child: _buildChatList()),
              if (_isTyping) _buildTypingIndicator(),
              _buildTextComposer(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChatList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16.0),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return ChatBubble(
          message: message.text,
          isUser: message.isUser,
          username: message.username,
        );
      },
    );
  }

  Widget _buildTypingIndicator() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: 8),
          Text('AI is typing...'),
        ],
      ),
    );
  }

  Widget _buildTextComposer() {
    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        border: Border.all(color: AppTheme.textColor, width: 2),
        borderRadius: BorderRadius.circular(0),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: const InputDecoration(
                hintText: 'Ask about the PDF...',
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
              onSubmitted: (value) => _sendMessage(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: AppTheme.textColor),
            onPressed: _sendMessage,
          ),
        ],
      ),
    );
  }
}
