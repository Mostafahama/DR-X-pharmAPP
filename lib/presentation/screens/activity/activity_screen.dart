import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/models.dart';
import '../../../data/repositories/mock_data.dart';
import '../../widgets/shared_widgets.dart';
import '../../../core/localization/app_localizations.dart';

/// Activity Log Screen — prescription history with status indicators
class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  String _searchQuery = '';

  List<ActivityEntry> get _filtered {
    final log = MockData.activityLog;
    if (_searchQuery.isEmpty) return log;
    final q = _searchQuery.toLowerCase();
    return log.where((e) {
      final matchesName = context.tr(e.patientName).toLowerCase().contains(q) ||
          e.patientName.toLowerCase().contains(q);
      return matchesName ||
          e.prescriptionId.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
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
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildHeader(),
                        SizedBox(height: tokens.spacingMd),
                        _buildSearchBar(),
                        SizedBox(height: tokens.spacingMd),
                      ]),
                    ),
                  ),
                  _filtered.isEmpty
                      ? SliverFillRemaining(
                          child: EmptyState(
                            icon: Icons.history_outlined,
                            title: context.tr('no_activity'),
                            subtitle: context.tr('no_activity_subtitle'),
                          ),
                        )
                      : SliverPadding(
                          padding: EdgeInsets.symmetric(
                            horizontal: tokens.spacingMd,
                          ).copyWith(bottom: 100),
                          sliver: SliverList.separated(
                            separatorBuilder: (_, __) =>
                                SizedBox(height: tokens.spacingSm),
                            itemCount: _filtered.length,
                            itemBuilder: (context, i) =>
                                _ActivityCard(entry: _filtered[i]),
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

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          context.tr('prescription_activity'),
          style: AppTypography.textTheme.headlineSmall?.copyWith(
            color: AppColors.onSurface,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.calendar_month_outlined,
            size: 18,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: (v) => setState(() => _searchQuery = v),
      decoration: InputDecoration(
        hintText: context.tr('filter_activity'),
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.outline),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear_rounded, color: AppColors.outline),
                onPressed: () => setState(() => _searchQuery = ''),
              )
            : null,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Activity Card
// ─────────────────────────────────────────────────────────────────────────────

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.entry});

  final ActivityEntry entry;

  @override
  Widget build(BuildContext context) {
    final (icon, iconColor, iconBg, badgeVariant, actionLabel) = _resolve(entry.status);

    return SolidCard(
      onTap: () => _showDetail(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr(entry.patientName),
                      style: AppTypography.textTheme.titleLarge?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      '${context.tr('prescription_id')}: #${entry.prescriptionId}',
                      style: AppTypography.codeStyle.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              StatusBadge(variant: badgeVariant),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: AppColors.surfaceContainer, height: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.schedule_outlined, size: 14, color: AppColors.secondary),
                  const SizedBox(width: 4),
                  Text(
                    _formatTimestamp(context, entry.timestamp),
                    style: AppTypography.textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
              Text(
                context.tr(actionLabel),
                style: AppTypography.textTheme.labelMedium?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  (IconData, Color, Color, BadgeVariant, String) _resolve(ActivityStatus s) {
    return switch (s) {
      ActivityStatus.dispensed => (
        Icons.check_circle_outline_rounded,
        AppColors.tertiary,
        AppColors.tertiary.withValues(alpha: 0.10),
        BadgeVariant.dispensed,
        'view_record',
      ),
      ActivityStatus.accepted => (
        Icons.task_alt_rounded,
        AppColors.primary,
        AppColors.primary.withValues(alpha: 0.10),
        BadgeVariant.accepted,
        'view_record',
      ),
      ActivityStatus.pending => (
        Icons.hourglass_top_rounded,
        const Color(0xFFF57C00),
        const Color(0xFFFFF3E0),
        BadgeVariant.pending,
        'take_action',
      ),
      ActivityStatus.canceled => (
        Icons.cancel_outlined,
        AppColors.error,
        AppColors.error.withValues(alpha: 0.10),
        BadgeVariant.canceled,
        'reason',
      ),
    };
  }

  String _formatTimestamp(BuildContext context, DateTime dt) {
    final now = DateTime.now();
    final isToday = now.day == dt.day && now.month == dt.month && now.year == dt.year;
    final isYesterday = now.difference(dt).inDays == 1;
    final prefix = isToday ? context.tr('today') : isYesterday ? context.tr('yesterday') : '${dt.day}/${dt.month}';
    return '$prefix, ${formatTime(dt)}';
  }

  void _showDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ActivityDetailSheet(entry: entry),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Activity Detail Sheet
// ─────────────────────────────────────────────────────────────────────────────

class _ActivityDetailSheet extends StatelessWidget {
  const _ActivityDetailSheet({required this.entry});

  final ActivityEntry entry;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: EdgeInsets.all(tokens.spacingLg),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Text(
            context.tr(entry.patientName),
            style: AppTypography.textTheme.headlineSmall?.copyWith(
              color: AppColors.onSurface,
            ),
          ),
          Text(
            '${context.tr('prescription')}: #${entry.prescriptionId}',
            style: AppTypography.codeStyle.copyWith(color: AppColors.secondary),
          ),
          SizedBox(height: tokens.spacingLg),
          _DetailRow(label: context.tr('status'), value: context.tr(entry.status.name).toUpperCase()),
          _DetailRow(label: context.tr('time'), value: formatTime(entry.timestamp)),
          _DetailRow(label: context.tr('date'), value:
              '${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year}'),
          if (entry.notes != null) ...[
            SizedBox(height: tokens.spacingSm),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(entry.notes!,
                style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant),
              ),
            ),
          ],
          SizedBox(height: tokens.spacingXl),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.tr('close_dialog')),
          ),
          SizedBox(height: tokens.spacingMd),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.secondary),
            ),
          ),
          Text(
            value,
            style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.onSurface),
          ),
        ],
      ),
    );
  }
}
