import 'package:flutter/material.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../domain/message_model.dart';
import 'chat_message_bubble.dart';

class ChatMessagesList extends StatelessWidget {
  final List<ChatMessage> messages;

  const ChatMessagesList({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return Center(
        child: Text('Нет сообщений. Начните разговор!'.hardcoded,
            style: const TextStyle(color: AppColors.purple300)),
      );
    }
    return ListView(
      reverse: false,
      children: messages
          .map((m) => ChatMessageBubble(message: m))
          .toList(),
    );
  }
}
