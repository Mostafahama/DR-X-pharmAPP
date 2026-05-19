import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/models.dart';
import '../../../data/repositories/mock_data.dart';
import '../../widgets/shared_widgets.dart';
import 'chat_detail_screen.dart';
import '../../../core/localization/app_localizations.dart';

/// Chat List Screen
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final conversations = MockData.conversations;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const GlassTopAppBar(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.all(tokens.spacingMd),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.tr('clinical_chat'),
                            style: AppTypography.textTheme.headlineSmall?.copyWith(
                              color: AppColors.onSurface,
                            ),
                          ),
                          Text(
                            context.tr('chat_subtitle'),
                            style: AppTypography.textTheme.bodySmall?.copyWith(
                              color: AppColors.secondary,
                            ),
                          ),
                          SizedBox(height: tokens.spacingMd),
                          TextField(
                            decoration: InputDecoration(
                              hintText: context.tr('search_conversations'),
                              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.outline),
                            ),
                          ),
                          SizedBox(height: tokens.spacingMd),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: tokens.spacingMd)
                        .copyWith(bottom: 100),
                    sliver: SliverList.separated(
                      separatorBuilder: (_, __) => SizedBox(height: tokens.spacingSm),
                      itemCount: conversations.length,
                      itemBuilder: (context, i) =>
                          _ConversationTile(conversation: conversations[i]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.conversation});

  final ChatConversation conversation;

  @override
  Widget build(BuildContext context) {
    return SolidCard(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ChatDetailScreen(chatId: conversation.id),
        ),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primaryFixed,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.tr(conversation.doctorName),
                        style: AppTypography.textTheme.titleLarge?.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                    ),
                    Text(
                      timeAgo(conversation.lastMessageTime),
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
                Text(
                  context.tr(conversation.doctorSpecialty).toUpperCase(),
                  style: AppTypography.controlLabel.copyWith(
                    color: AppColors.primary,
                    fontSize: 9,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  conversation.lastMessage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: conversation.unreadCount > 0
                        ? AppColors.onSurface
                        : AppColors.secondary,
                    fontWeight: conversation.unreadCount > 0
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          if (conversation.unreadCount > 0) ...[
            const SizedBox(width: 8),
            Container(
              constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${conversation.unreadCount}',
                style: AppTypography.controlLabel.copyWith(
                  color: Colors.white,
                  fontSize: 9,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
