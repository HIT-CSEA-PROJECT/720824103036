import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/api_exception.dart';
import '../data/principal_repository.dart';
import '../domain/principal_models.dart';

final principalOverviewProvider =
    FutureProvider.autoDispose<PrincipalOverviewData>((ref) async {
  return ref.watch(principalRepositoryProvider).fetchOverview();
});

class PrincipalAiChatState {
  const PrincipalAiChatState({
    this.messages = const [],
    this.isSending = false,
  });

  final List<PrincipalAiMessage> messages;
  final bool isSending;

  PrincipalAiChatState copyWith({
    List<PrincipalAiMessage>? messages,
    bool? isSending,
  }) {
    return PrincipalAiChatState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
    );
  }
}

class PrincipalAiChatController extends Notifier<PrincipalAiChatState> {
  @override
  PrincipalAiChatState build() => const PrincipalAiChatState();

  Future<void> sendPrompt(String rawPrompt) async {
    final prompt = rawPrompt.trim();
    if (prompt.isEmpty || state.isSending) return;

    final updated = [
      ...state.messages,
      PrincipalAiMessage(
        isUser: true,
        text: prompt,
        timestamp: DateTime.now(),
      ),
    ];
    state = state.copyWith(messages: updated, isSending: true);

    try {
      final reply = await ref.read(principalRepositoryProvider).askAi(prompt);
      state = state.copyWith(
        messages: [
          ...updated,
          PrincipalAiMessage(
            isUser: false,
            text: reply,
            timestamp: DateTime.now(),
          ),
        ],
        isSending: false,
      );
    } on ApiException catch (e) {
      state = state.copyWith(
        messages: [
          ...updated,
          PrincipalAiMessage(
            isUser: false,
            text: e.message,
            timestamp: DateTime.now(),
            isError: true,
          ),
        ],
        isSending: false,
      );
    } catch (_) {
      state = state.copyWith(
        messages: [
          ...updated,
          PrincipalAiMessage(
            isUser: false,
            text: 'Unable to reach Ask AssessFlow AI right now.',
            timestamp: DateTime.now(),
            isError: true,
          ),
        ],
        isSending: false,
      );
    }
  }

  void clear() {
    state = const PrincipalAiChatState();
  }
}

final principalAiChatProvider =
    NotifierProvider<PrincipalAiChatController, PrincipalAiChatState>(
  PrincipalAiChatController.new,
);
