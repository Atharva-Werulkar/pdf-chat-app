import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'app_theme.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isUser;
  final String username;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isUser,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            username,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: isUser ? AppTheme.userBubbleColor : AppTheme.aiBubbleColor,
              borderRadius: BorderRadius.circular(0),
              border: Border.all(color: AppTheme.textColor, width: 2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: MarkdownBody(
                    data: message,
                    styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context))
                        .copyWith(
                      p: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isUser ? Colors.white : AppTheme.textColor,
                          ),
                    ),
                  ),
                ),
                if (!isUser)
                  IconButton(
                    icon: const Icon(Icons.copy,
                        size: 18, color: AppTheme.textColor),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: message));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Copied to clipboard'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
