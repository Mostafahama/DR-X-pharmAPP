import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../widgets/shared_widgets.dart';
import '../../../core/localization/app_localizations.dart';

/// Login Screen — "Welcome Back, Doctor"
/// Design: Liquid Control Tower — glass-morphism login card
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) {
      setState(() => _isLoading = false);
      context.go(Routes.requests);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          // ── Background ambient glows ──────────────────────────────────
          Positioned(
            top: -size.height * 0.10,
            right: -size.width * 0.20,
            child: Container(
              width: 360,
              height: 360,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: size.height * 0.05,
            left: -size.width * 0.20,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.tertiaryFixedDim.withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // ── Main content ──────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                _buildTopAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.tokens.spacingMd,
                      vertical: context.tokens.spacingXl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeroSection(),
                        SizedBox(height: context.tokens.spacingXl),
                        _buildLoginCard(),
                        SizedBox(height: context.tokens.spacingXl),
                        _buildBiometricsSection(),
                        SizedBox(height: context.tokens.spacingMd),
                        _buildRegisterButton(),
                        SizedBox(height: context.tokens.spacingXxl),
                        _buildComplianceFooter(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return GlassTopAppBar(
      title: context.tr('dr_x'),
      actions: [
        IconButton(
          tooltip: context.tr('help'),
          icon: const Icon(Icons.help_outline_rounded, color: AppColors.secondary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildHeroSection() {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('welcome_back_doctor'),
          style: AppTypography.textTheme.headlineLarge?.copyWith(
            color: AppColors.onSurface,
            height: 1.2,
          ),
        ),
        SizedBox(height: tokens.spacingSm),
        Text(
          context.tr('secure_biometric_verification'),
          style: AppTypography.textTheme.bodyMedium?.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginCard() {
    final tokens = context.tokens;
    return GlassCard(
      borderRadius: BorderRadius.circular(tokens.radiusXl),
      padding: EdgeInsets.all(tokens.spacingLg),
      child: Column(
        children: [
          // ID field
          CustomInput(
            controller: _idController,
            label: context.tr('email_or_id'),
            placeholder: context.tr('eg_id'),
            prefixIcon: const Icon(Icons.badge_outlined, color: AppColors.outlineVariant),
            keyboardType: TextInputType.emailAddress,
          ),
          SizedBox(height: tokens.spacingMd),

          // Password field
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr('password'),
                    style: AppTypography.controlLabel.copyWith(
                      color: AppColors.outline,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      context.tr('forgot_password'),
                      style: AppTypography.controlLabel.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.outlineVariant),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.outlineVariant,
                    ),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: tokens.spacingLg),

          // Sign In button
          LiquidButton(
            label: context.tr('sign_in'),
            icon: Icons.arrow_forward_rounded,
            onPressed: _handleSignIn,
            isLoading: _isLoading,
          ),
        ],
      ),
    );
  }

  Widget _buildBiometricsSection() {
    final tokens = context.tokens;
    return Column(
      children: [
        Text(
          context.tr('sign_in_biometrics'),
          style: AppTypography.controlLabel.copyWith(color: AppColors.outline),
        ),
        SizedBox(height: tokens.spacingMd),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _BiometricButton(
              icon: Icons.face_outlined,
              tooltip: context.tr('face_id'),
              onTap: _handleSignIn,
            ),
            SizedBox(width: tokens.spacingLg),
            _BiometricButton(
              icon: Icons.fingerprint_rounded,
              tooltip: context.tr('fingerprint'),
              onTap: _handleSignIn,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        child: Text(context.tr('create_new_account')),
      ),
    );
  }

  Widget _buildComplianceFooter() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_user_outlined, color: AppColors.tertiary, size: 16),
              const SizedBox(width: 6),
              Text(
                context.tr('secure_environment'),
                style: AppTypography.controlLabel.copyWith(
                  color: AppColors.onTertiaryFixedVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          context.tr('privacy_notice'),
          style: AppTypography.controlLabel.copyWith(
            color: AppColors.outline,
            fontSize: 10,
            letterSpacing: 0.3,
            height: 1.6,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _BiometricButton extends StatefulWidget {
  const _BiometricButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_BiometricButton> createState() => _BiometricButtonState();
}

class _BiometricButtonState extends State<_BiometricButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.9 : 1.0,
          duration: AppDurations.micro,
          child: GlassCard(
            padding: const EdgeInsets.all(18),
            borderRadius: BorderRadius.circular(18),
            child: Icon(widget.icon, size: 32, color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
