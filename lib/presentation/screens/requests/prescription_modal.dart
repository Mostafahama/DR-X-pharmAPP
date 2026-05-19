import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/models.dart';
import '../../widgets/shared_widgets.dart';
import '../../../core/localization/app_localizations.dart';

/// Prescription Response Modal — time-sensitive drug availability form
class PrescriptionModal extends StatefulWidget {
  const PrescriptionModal({super.key, required this.prescription});

  final Prescription prescription;

  @override
  State<PrescriptionModal> createState() => _PrescriptionModalState();
}

class _PrescriptionModalState extends State<PrescriptionModal> {
  late List<PrescribedDrug> _drugs;
  bool _isSubmitting = false;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _drugs = List.from(widget.prescription.drugs);
  }

  void _toggleAvailability(int index, bool value) {
    setState(() {
      _drugs[index] = _drugs[index].copyWith(isAvailable: value);
    });
  }

  Future<void> _submitResponse() async {
    final available = _drugs.where((d) => d.isAvailable).length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => _ConfirmDialog(
        availableCount: available,
        totalCount: _drugs.length,
      ),
    );
    if (confirmed != true) return;

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() {
        _isSubmitting = false;
        _submitted = true;
      });
      await Future.delayed(const Duration(milliseconds: 1200));
      if (mounted) Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final available = _drugs.where((d) => d.isAvailable).length;

    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      maxChildSize: 0.97,
      minChildSize: 0.5,
      builder: (_, controller) => Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: AppShadows.level4,
        ),
        child: Column(
          children: [
            // Drag handle
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),

            // Header
            Padding(
              padding: EdgeInsets.fromLTRB(tokens.spacingMd, 4, tokens.spacingMd, tokens.spacingMd),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr('prescription_received'),
                          style: AppTypography.textTheme.headlineSmall?.copyWith(
                            color: AppColors.onSurface,
                          ),
                        ),
                        Text(
                          'RX-${widget.prescription.id}',
                          style: AppTypography.codeStyle.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: context.tr('close_dialog'),
                    icon: const Icon(Icons.close_rounded, color: AppColors.secondary),
                    onPressed: () => _confirmClose(),
                  ),
                ],
              ),
            ),

            if (_submitted)
              _buildSuccessView()
            else
              Expanded(
                child: ListView(
                  controller: controller,
                  padding: EdgeInsets.symmetric(horizontal: tokens.spacingMd),
                  children: [
                    // Timer
                    _ModalTimer(expiresAt: widget.prescription.expiresAt),
                    SizedBox(height: tokens.spacingMd),

                    // Doctor info
                    _InfoSection(
                      title: context.tr('prescribing_doctor'),
                      icon: Icons.medical_services_outlined,
                      color: AppColors.primary,
                      rows: [
                        (context.tr('name'), context.tr(widget.prescription.doctorName)),
                        (context.tr('specialty'), context.tr(widget.prescription.doctorSpecialty)),
                      ],
                    ),
                    SizedBox(height: tokens.spacingSm),

                    // Patient info
                    _InfoSection(
                      title: context.tr('patient'),
                      icon: Icons.person_outline_rounded,
                      color: AppColors.secondary,
                      rows: [
                        (context.tr('name'), context.tr(widget.prescription.patientName)),
                        (context.tr('age'), '${widget.prescription.patientAge} ${context.tr('years')}'),
                        (context.tr('phone'), widget.prescription.patientPhone),
                      ],
                    ),
                    SizedBox(height: tokens.spacingMd),

                    // Drugs list
                    Text(
                      context.tr('prescribed_medications'),
                      style: AppTypography.controlLabel.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                    SizedBox(height: tokens.spacingSm),
                    ...List.generate(_drugs.length, (i) => _DrugRow(
                      drug: _drugs[i],
                      index: i + 1,
                      onToggle: (v) => _toggleAvailability(i, v),
                    )),

                    SizedBox(height: tokens.spacingMd),

                    // Summary chip
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '${context.tr('summary')}: ${_drugs.length} ${context.tr('medications')} — $available ${context.tr('available')}, '
                        '${_drugs.length - available} ${context.tr('out_of_stock')}',
                        style: AppTypography.textTheme.bodyMedium?.copyWith(
                          color: AppColors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    SizedBox(height: tokens.spacingXl),

                    // Action buttons
                    LiquidButton(
                      label: context.tr('submit_response'),
                      icon: Icons.check_circle_outline_rounded,
                      onPressed: _submitResponse,
                      isLoading: _isSubmitting,
                    ),
                    SizedBox(height: tokens.spacingSm),
                    OutlinedButton(
                      onPressed: () => _confirmClose(),
                      child: Text(context.tr('cancel_dismiss')),
                    ),
                    SizedBox(height: tokens.spacingXxl),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmClose() async {
    final close = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(context.tr('dismiss_prescription')),
        content: Text(
          context.tr('dismiss_warning'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.tr('stay')),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(context.tr('dismiss')),
          ),
        ],
      ),
    );
    if (close == true && mounted) Navigator.of(context).pop(false);
  }

  Widget _buildSuccessView() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.tertiary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: AppColors.tertiary,
                size: 44,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              context.tr('response_submitted'),
              style: AppTypography.textTheme.headlineSmall?.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.tr('doctor_notified'),
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Modal Timer — large countdown in the modal
// ─────────────────────────────────────────────────────────────────────────────

class _ModalTimer extends StatefulWidget {
  const _ModalTimer({required this.expiresAt});

  final DateTime expiresAt;

  @override
  State<_ModalTimer> createState() => _ModalTimerState();
}

class _ModalTimerState extends State<_ModalTimer> {
  late final Stream<Duration> _stream;

  @override
  void initState() {
    super.initState();
    _stream = Stream.periodic(const Duration(seconds: 1), (_) {
      return widget.expiresAt.difference(DateTime.now());
    });
  }

  Color _color(Duration d) {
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
      initialData: widget.expiresAt.difference(DateTime.now()),
      builder: (_, snap) {
        final d = snap.data ?? Duration.zero;
        final color = _color(d);

        return AnimatedContainer(
          duration: AppDurations.normal,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
          ),
          child: Row(
            children: [
              Icon(Icons.timer_outlined, color: color, size: 24),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('time_remaining'),
                    style: AppTypography.controlLabel.copyWith(color: color),
                  ),
                  Text(
                    _format(d),
                    style: AppTypography.timerStyle.copyWith(color: color, fontSize: 36),
                  ),
                ],
              ),
              const Spacer(),
              if (d.inMinutes < 2)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    context.tr('urgent'),
                    style: AppTypography.controlLabel.copyWith(color: Colors.white),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Drug Row — availability toggle
// ─────────────────────────────────────────────────────────────────────────────

class _DrugRow extends StatelessWidget {
  const _DrugRow({
    required this.drug,
    required this.index,
    required this.onToggle,
  });

  final PrescribedDrug drug;
  final int index;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.4), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$index',
              style: AppTypography.textTheme.labelSmall?.copyWith(
                color: AppColors.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  drug.name,
                  style: AppTypography.textTheme.titleSmall?.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                Text(
                  '${drug.quantity.toStringAsFixed(0)} ${drug.unit}  ·  '
                  '${drug.unitPrice.toStringAsFixed(2)} ${context.tr('egp_ea')}',
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Availability toggle
          GestureDetector(
            onTap: () => onToggle(!drug.isAvailable),
            child: AnimatedContainer(
              duration: AppDurations.normal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: drug.isAvailable
                    ? AppColors.tertiary.withValues(alpha: 0.12)
                    : AppColors.error.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    drug.isAvailable ? Icons.check_rounded : Icons.close_rounded,
                    size: 14,
                    color: drug.isAvailable ? AppColors.tertiary : AppColors.error,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    drug.isAvailable ? context.tr('avail') : context.tr('n_a'),
                    style: AppTypography.controlLabel.copyWith(
                      color: drug.isAvailable ? AppColors.tertiary : AppColors.error,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Info Section Widget
// ─────────────────────────────────────────────────────────────────────────────

class _InfoSection extends StatelessWidget {
  const _InfoSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.rows,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.4), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: AppTypography.controlLabel.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...rows.map((row) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 80,
                  child: Text(
                    row.$1,
                    style: AppTypography.textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    row.$2,
                    style: AppTypography.textTheme.titleSmall?.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Confirm Dialog
// ─────────────────────────────────────────────────────────────────────────────

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({
    required this.availableCount,
    required this.totalCount,
  });

  final int availableCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.tr('confirm_response')),
      content: Text(
        '${context.tr('confirm_submit_availability_prefix')} $availableCount ${context.tr('of')} $totalCount ${context.tr('confirm_submit_availability_suffix')}',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.tr('review')),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size(80, 40),
            backgroundColor: AppColors.primary,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.tr('confirm')),
        ),
      ],
    );
  }
}
