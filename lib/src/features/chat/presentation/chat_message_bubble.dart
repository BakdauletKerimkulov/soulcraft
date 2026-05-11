import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../domain/message_model.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isOwn;

  const ChatMessageBubble({super.key, required this.message, this.isOwn = false});

  String _hhmm(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primaryDark,
            child: Text(message.userAvatar, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(message.userName,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 6),
                    Text(_hhmm(message.createdAt),
                        style: const TextStyle(
                            color: AppColors.purple400, fontSize: 11)),
                  ],
                ),
                gapH4,
                Container(
                  padding: const EdgeInsets.all(Sizes.p10),
                  decoration: BoxDecoration(
                    color: isOwn
                        ? AppColors.primary.withValues(alpha: 0.25)
                        : Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                  ),
                  child: Text(message.text,
                      style: const TextStyle(color: AppColors.purple100)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
