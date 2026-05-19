import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/models.dart';
import '../../../data/repositories/mock_data.dart';
import '../../widgets/shared_widgets.dart';
import 'prescription_modal.dart';
import '../../../core/localization/app_localizations.dart';

/// Pending Requests Screen — list of incoming prescriptions
class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  String _searchQuery = '';
  List<Prescription> _prescriptions = [];

  @override
  void initState() {
    super.initState();
    _prescriptions = MockData.prescriptions
        .where((p) => p.status == PrescriptionStatus.pending)
        .toList();
  }

  List<Prescription> get _filtered {
    if (_searchQuery.isEmpty) return _prescriptions;
    final q = _searchQuery.toLowerCase();
    return _prescriptions.where((p) {
      final matchesName = context.tr(p.patientName).toLowerCase().contains(q) ||
          p.patientName.toLowerCase().contains(q);
      return matchesName ||
          p.id.toLowerCase().contains(q) ||
          p.patientId.toLowerCase().contains(q);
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
                            icon: Icons.inbox_outlined,
                            title: context.tr('no_requests'),
                            subtitle: context.tr('no_requests_subtitle'),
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
                                _RequestCard(prescription: _filtered[i]),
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
          context.tr('pending_requests'),
          style: AppTypography.textTheme.headlineSmall?.copyWith(
            color: AppColors.onSurface,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(999),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            tooltip: context.tr('filter'),
            icon: const Icon(Icons.filter_list_rounded, size: 20, color: AppColors.secondary),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: (v) => setState(() => _searchQuery = v),
      decoration: InputDecoration(
        hintText: context.tr('search_requests'),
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
// Request Card
// ─────────────────────────────────────────────────────────────────────────────

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.prescription});

  final Prescription prescription;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => _showPrescriptionModal(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _StatusIcon(isUrgent: prescription.isUrgent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr(prescription.patientName),
                      style: AppTypography.textTheme.titleLarge?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      '${context.tr('patient_id')}: #${prescription.patientId}',
                      style: AppTypography.codeStyle.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (prescription.isUrgent)
                const StatusBadge(variant: BadgeVariant.urgent)
              else
                const StatusBadge(variant: BadgeVariant.newBadge),
            ],
          ),
          const SizedBox(height: 12),
          _CountdownTimer(expiresAt: prescription.expiresAt),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.schedule_outlined, size: 14, color: AppColors.secondary),
                  const SizedBox(width: 4),
                  Text(
                    timeAgo(prescription.issuedAt),
                    style: AppTypography.textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    context.tr('view_details'),
                    style: AppTypography.textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.chevron_right_rounded, size: 16, color: AppColors.primary),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showPrescriptionModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PrescriptionModal(prescription: prescription),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.isUrgent});

  final bool isUrgent;

  @override
  Widget build(BuildContext context) {
    final color = isUrgent ? AppColors.error : AppColors.primary;
    final bg = isUrgent
        ? AppColors.error.withValues(alpha: 0.10)
        : AppColors.primary.withValues(alpha: 0.10);

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        isUrgent ? Icons.priority_high_rounded : Icons.person_rounded,
        color: color,
        size: 24,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Countdown Timer Widget
// ─────────────────────────────────────────────────────────────────────────────

class _CountdownTimer extends StatefulWidget {
  const _CountdownTimer({required this.expiresAt});

  final DateTime expiresAt;

  @override
  State<_CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<_CountdownTimer> {
  late Duration _remaining;
  late final Stream<Duration> _stream;

  @override
  void initState() {
    super.initState();
    _remaining = widget.expiresAt.difference(DateTime.now());
    _stream = Stream.periodic(const Duration(seconds: 1), (_) {
      return widget.expiresAt.difference(DateTime.now());
    });
  }

  Color _timerColor(Duration d) {
    if (d.inMinutes >= 3) return AppColors.tertiary;
    if (d.inMinutes >= 1) return const Color(0xFFF57C00);
    return AppColors.error;
  }

  String _format(Duration d) {
    if (d.isNegative) return '00:00';
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration>(
      stream: _stream,
      initialData: _remaining,
      builder: (_, snap) {
        final d = snap.data ?? Duration.zero;
        final color = _timerColor(d);

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.timer_outlined, color: color, size: 16),
              const SizedBox(width: 8),
              Text(
                context.tr('responds_in'),
                style: AppTypography.textTheme.bodySmall?.copyWith(color: color),
              ),
              const Spacer(),
              Text(
                _format(d),
                style: AppTypography.codeStyle.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
