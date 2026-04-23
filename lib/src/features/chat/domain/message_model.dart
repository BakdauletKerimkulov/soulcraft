import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

/// Chat message in a shared channel.
///
/// Firestore path: `/channels/{channelId}/messages/{msgId}`
@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required String userId,
    required String userName,
    required String userAvatar,
    required String text,
    required DateTime createdAt,
    @Default('text') String type,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}
