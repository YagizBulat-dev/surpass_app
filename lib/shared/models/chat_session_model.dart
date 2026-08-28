import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'chat_session_model.freezed.dart';
part 'chat_session_model.g.dart';

const _uuid = Uuid();

@freezed
class ChatSessionModel with _$ChatSessionModel {
  const factory ChatSessionModel({
    required String id,
    required String title,
    required List<Map<String, String>> messages,
    required DateTime createdAt,
    @Default(false) bool isActive,
  }) = _ChatSessionModel;

  factory ChatSessionModel.fromJson(Map<String, dynamic> json) =>
      _$ChatSessionModelFromJson(json);

  factory ChatSessionModel.create({String? title}) => ChatSessionModel(
        id: _uuid.v4(),
        title: title ?? 'New Chat',
        messages: const [],
        createdAt: DateTime.now(),
      );
}
