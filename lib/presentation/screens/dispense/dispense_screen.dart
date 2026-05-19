import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../widgets/shared_widgets.dart';
import '../../../core/localization/app_localizations.dart';

/// Scan & Dispense Screen
class DispenseScreen extends StatefulWidget {
  const DispenseScreen({super.key});

  @override
  State<DispenseScreen> createState() => _DispenseScreenState();
}

class _DispenseScreenState extends State<DispenseScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _scanController;
  late Animation<double> _scanAnimation;
  bool _isScanning = false;
  String? _scannedCode;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _scanAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _scanController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  void _simulateScan() {
    setState(() {
      _isScanning = true;
      _scannedCode = null;
    });
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() {
          _isScanning = false;
          _scannedCode = 'RX-221110';
        });
      }
    });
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
              child: SingleChildScrollView(
                padding: EdgeInsets.all(tokens.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('scan_prescription'),
                      style: AppTypography.textTheme.headlineSmall
                          ?.copyWith(color: AppColors.onSurface),
                    ),
                    Text(
                      context.tr('scan_subtitle'),
                      style: AppTypography.textTheme.bodySmall
                          ?.copyWith(color: AppColors.secondary),
                    ),
                    SizedBox(height: tokens.spacingLg),
                    _buildScannerView(),
                    SizedBox(height: tokens.spacingLg),
                    if (_scannedCode != null) _buildScannedResult(),
                    if (_isScanning) _buildScanningIndicator(),
                    if (_scannedCode == null && !_isScanning)
                      _buildInventoryTable(),
                    SizedBox(height: tokens.spacingXxl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScannerView() {
    return GestureDetector(
      onTap: _simulateScan,
      child: Container(
        height: 220,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A0E16), Color(0xFF1A2340)],
          ),
        ),
        child: Stack(
          children: [
            // Corner brackets
            const Positioned(top: 24, left: 24, child: _ScanCorner(top: true, left: true)),
            const Positioned(top: 24, right: 24, child: _ScanCorner(top: true, left: false)),
            const Positioned(bottom: 24, left: 24, child: _ScanCorner(top: false, left: true)),
            const Positioned(bottom: 24, right: 24, child: _ScanCorner(top: false, left: false)),

            // Scanning line
            AnimatedBuilder(
              animation: _scanAnimation,
              builder: (_, __) {
                final top = 24.0 + _scanAnimation.value * 150.0;
                return Positioned(
                  top: top,
                  left: 24,
                  right: 24,
                  child: Opacity(
                    opacity: _isScanning ? 0.9 : 0.0,
                    child: Container(
                      height: 2,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            AppColors.primaryContainer,
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isScanning
                        ? Icons.qr_code_scanner_rounded
                        : Icons.barcode_reader,
                    color: Colors.white.withValues(alpha: 0.8),
                    size: 48,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isScanning ? context.tr('scanning') : context.tr('align_barcode'),
                    style: AppTypography.controlLabel.copyWith(
                      color: Colors.white.withValues(alpha: 0.7),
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

  Widget _buildScannedResult() {
    return SolidCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.tertiary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.check_circle_outline_rounded,
                    color: AppColors.tertiary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.tr('scan_success'),
                        style: AppTypography.textTheme.titleLarge
                            ?.copyWith(color: AppColors.tertiary)),
                    Text('ID: $_scannedCode',
                        style: AppTypography.codeStyle
                            .copyWith(color: AppColors.secondary)),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, color: AppColors.secondary),
                onPressed: () => setState(() => _scannedCode = null),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LiquidButton(
            label: context.tr('complete_dispensation'),
            icon: Icons.local_pharmacy_outlined,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(context.tr('medication_dispensed'))),
              );
              setState(() => _scannedCode = null);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildScanningIndicator() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircularProgressIndicator(color: AppColors.primary),
            const SizedBox(height: 16),
            Text(context.tr('scanning')),
          ],
        ),
      ),
    );
  }

  Widget _buildInventoryTable() {
    final tokens = context.tokens;
    final rows = [
      ('Amoxicillin 500mg', '21 caps', true),
      ('Ibuprofen 400mg', '10 tabs', true),
      ('Omeprazole 20mg', '30 caps', false),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('INVENTORY QUICK CHECK',
            style: AppTypography.controlLabel.copyWith(color: AppColors.outline)),
        SizedBox(height: tokens.spacingSm),
        SolidCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Row(
                  children: ['MEDICATION', 'QTY', 'STATUS']
                      .map((c) => Expanded(
                            child: Text(c,
                                style: AppTypography.controlLabel
                                    .copyWith(color: AppColors.secondary)),
                          ))
                      .toList(),
                ),
              ),
              ...rows.asMap().entries.map((e) {
                final (name, qty, inStock) = e.value;
                final isLast = e.key == rows.length - 1;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: e.key.isEven
                        ? AppColors.surfaceContainerLowest
                        : AppColors.surfaceContainerLow,
                    borderRadius: isLast
                        ? const BorderRadius.vertical(bottom: Radius.circular(24))
                        : null,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(name,
                            style: AppTypography.textTheme.bodySmall
                                ?.copyWith(
                                    color: AppColors.onSurface,
                                    fontWeight: FontWeight.w500)),
                      ),
                      Expanded(
                        child: Text(qty,
                            style: AppTypography.codeStyle
                                .copyWith(color: AppColors.secondary)),
                      ),
                      Expanded(
                        child: Text(
                          inStock ? 'In Stock' : 'Low Stock',
                          style: AppTypography.controlLabel.copyWith(
                            color: inStock
                                ? AppColors.tertiary
                                : const Color(0xFFF57C00),
                            fontSize: 9,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScanCorner extends StatelessWidget {
  const _ScanCorner({required this.top, required this.left});

  final bool top;
  final bool left;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 28,
        height: 28,
        child: CustomPaint(painter: _CornerPainter(top: top, left: left)),
      );
}

class _CornerPainter extends CustomPainter {
  const _CornerPainter({required this.top, required this.left});

  final bool top;
  final bool left;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryContainer
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    if (top && left) {
      path.moveTo(0, size.height);
      path.lineTo(0, 0);
      path.lineTo(size.width, 0);
    } else if (top && !left) {
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, size.height);
    } else if (!top && left) {
      path.moveTo(0, 0);
      path.lineTo(0, size.height);
      path.lineTo(size.width, size.height);
    } else {
      path.moveTo(0, size.height);
      path.lineTo(size.width, size.height);
      path.lineTo(size.width, 0);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CornerPainter old) => false;
}
