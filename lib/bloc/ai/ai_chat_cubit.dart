import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/ai_guide_service.dart';

/// Одно сообщение в чате с AI-гидом.
class ChatMessage extends Equatable {
  final bool fromUser;
  final String text;

  const ChatMessage({required this.fromUser, required this.text});

  ChatMessage append(String part) => ChatMessage(fromUser: fromUser, text: text + part);

  @override
  List<Object> get props => [fromUser, text];
}

class AiChatState extends Equatable {
  final List<ChatMessage> messages;
  final bool sending;

  const AiChatState({this.messages = const [], this.sending = false});

  AiChatState copyWith({List<ChatMessage>? messages, bool? sending}) =>
      AiChatState(messages: messages ?? this.messages, sending: sending ?? this.sending);

  @override
  List<Object> get props => [messages, sending];
}

/// Логика чата: отправить вопрос и по кусочкам дописывать ответ гида.
class AiChatCubit extends Cubit<AiChatState> {
  final AiGuideService _service;

  AiChatCubit(this._service) : super(const AiChatState());

  /// [errorText] — сообщение об ошибке на языке приложения.
  Future<void> send(String text, String lang, String errorText) async {
    final question = text.trim();
    if (question.isEmpty || state.sending) return;
    emit(state.copyWith(
      sending: true,
      messages: [...state.messages, ChatMessage(fromUser: true, text: question), const ChatMessage(fromUser: false, text: '')],
    ));
    try {
      await for (final part in _service.ask(question, lang)) {
        final list = [...state.messages];
        list[list.length - 1] = list.last.append(part);
        emit(state.copyWith(messages: list));
      }
    } catch (e) {
      debugPrint('SAPAR AI ошибка: $e');
      final list = [...state.messages];
      list[list.length - 1] = ChatMessage(fromUser: false, text: errorText);
      emit(state.copyWith(messages: list));
    }
    emit(state.copyWith(sending: false));
  }

  void clear() {
    _service.reset();
    emit(const AiChatState());
  }
}
