import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/widgets.dart';
import '../application/principal_controller.dart';
import '../domain/principal_models.dart';

/// Server-mediated Ask AssessFlow AI Assistant for the Principal.
///
/// Calls `POST /api/principal/ai`, which keeps Gemini credentials strictly on
/// the server and grounds answers in real Prisma institutional data.
/// Never fabricates AI replies when `GEMINI_API_KEY` is unconfigured.
class PrincipalAiTab extends ConsumerStatefulWidget {
  const PrincipalAiTab({
    super.key,
    required this.aiProviderConfigured,
  });

  final bool? aiProviderConfigured;

  @override
  ConsumerState<PrincipalAiTab> createState() => _PrincipalAiTabState();
}

class _PrincipalAiTabState extends ConsumerState<PrincipalAiTab> {
  final _promptController = TextEditingController();
  final _scrollController = ScrollController();

  static const List<String> _suggestedPrompts = [
    'Summarize overall institutional performance under AR2025.',
    'Which departments have the highest academic risk right now?',
    'How is our attendance compared to the 80% threshold?',
    'Give me 3 priority actions for HODs this week.',
  ];

  @override
  void dispose() {
    _promptController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _send(String prompt) async {
    final trimmed = prompt.trim();
    if (trimmed.isEmpty) return;
    _promptController.clear();
    await ref.read(principalAiChatProvider.notifier).sendPrompt(trimmed);
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = ref.watch(principalAiChatProvider);
    final palette = context.palette;
    final isDark = context.isDarkMode;

    return Column(
      children: [
        Expanded(
          child: ListView(
            controller: _scrollController,
            padding: EdgeInsets.fromLTRB(
              Responsive.horizontalPadding(context),
              16,
              Responsive.horizontalPadding(context),
              16,
            ),
            children: [
              // AI Header Hero
              AssessFlowHeroCard(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: const Icon(
                        Icons.auto_awesome_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ask AssessFlow AI',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Server-side Gemini insights grounded in authorized institutional data.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.86),
                                ),
                          ),
                        ],
                      ),
                    ),
                    if (chat.messages.isNotEmpty)
                      IconButton(
                        tooltip: 'Clear chat',
                        onPressed: () =>
                            ref.read(principalAiChatProvider.notifier).clear(),
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              if (widget.aiProviderConfigured == false) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.warning
                        .withValues(alpha: isDark ? 0.16 : 0.10),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.warning,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'GEMINI_API_KEY is not configured on the backend server yet. Live AI replies require setting the key in your Vercel environment variables (no fake replies are generated).',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(height: 1.35),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              if (chat.messages.isEmpty) ...[
                Text(
                  'Suggested Executive Prompts',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _suggestedPrompts
                      .map(
                        (prompt) => ActionChip(
                          avatar: const Icon(
                            Icons.auto_awesome_rounded,
                            size: 16,
                            color: AppColors.primaryBlue,
                          ),
                          label: Text(
                            prompt,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          onPressed: chat.isSending ? null : () => _send(prompt),
                        ),
                      )
                      .toList(),
                ),
              ] else ...[
                ...chat.messages.map((msg) => _ChatBubble(message: msg)),
                if (chat.isSending)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: AssessFlowCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Analyzing institutional data...',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: palette.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),

        // Input Composer
        Container(
          padding: EdgeInsets.fromLTRB(
            Responsive.horizontalPadding(context),
            10,
            Responsive.horizontalPadding(context),
            12,
          ),
          decoration: BoxDecoration(
            color: palette.cardSurface,
            border: Border(top: BorderSide(color: palette.border)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _promptController,
                  textInputAction: TextInputAction.send,
                  onSubmitted: chat.isSending ? null : _send,
                  decoration: InputDecoration(
                    hintText: 'Ask about performance, attendance, or risks...',
                    filled: true,
                    fillColor: palette.elevatedSurface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: chat.isSending
                    ? null
                    : () => _send(_promptController.text),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
                child: const Icon(Icons.send_rounded, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final PrincipalAiMessage message;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isUser = message.isUser;
    final bgColor = isUser
        ? AppColors.primaryBlue
        : message.isError
            ? AppColors.danger.withValues(alpha: 0.12)
            : palette.cardSurface;
    final fgColor = isUser
        ? Colors.white
        : message.isError
            ? AppColors.danger
            : palette.textPrimary;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        constraints: const BoxConstraints(maxWidth: 340),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: isUser
              ? null
              : Border.all(
                  color: message.isError
                      ? AppColors.danger.withValues(alpha: 0.35)
                      : palette.border,
                ),
        ),
        child: SelectableText(
          message.text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: fgColor,
                height: 1.4,
              ),
        ),
      ),
    );
  }
}
