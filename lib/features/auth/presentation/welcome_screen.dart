import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_elevation.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../data/auth_repository.dart';

/// Welcome Screen UI matching the reference mockup and strictly mapped to NammaCampus UI OS tokens.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  bool _isDpdpConsent = false;
  bool _isPrivacyPolicyConsent = false;
  bool _isLoading = false;

  bool get _canProceed => _isDpdpConsent && _isPrivacyPolicyConsent;

  Future<void> _handleGoogleSignIn() async {
    if (!_canProceed || _isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final authRepo = ref.read(authRepositoryProvider);
      final userCredential = await authRepo.signInWithGoogle();

      if (userCredential != null && userCredential.user != null) {
        final user = userCredential.user!;
        final exists = await authRepo.checkUserExists(user.uid);

        if (!exists) {
          await authRepo.createUserProfile(
            uid: user.uid,
            email: user.email ?? '',
            analyticsConsent: true,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sign in failed: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Full-Bleed Campus Background Image Layer
          Positioned.fill(
            child: _buildBackgroundHeader(context),
          ),

          // 2. Scrollable Content Layer with Floating Auth Card
          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Container(
                  constraints: BoxConstraints(
                    minHeight: screenHeight - mediaQuery.padding.top - mediaQuery.padding.bottom,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                    vertical: AppSpacing.defaultSpacing,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Top Tagline Text Section
                      _buildTopTaglineSection(),

                      const SizedBox(height: AppSpacing.medium),

                      // Floating Card (All 4 rounded corners visible)
                      _buildFloatingAuthCard(context),

                      const SizedBox(height: AppSpacing.defaultSpacing),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Campus background image with gradient overlay for text readability
  Widget _buildBackgroundHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFCBD5E1),
        image: DecorationImage(
          image: CachedNetworkImageProvider(
            'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=1200&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xDCFFFFFF),
              Color(0x66FFFFFF),
              Color(0x1A000000),
            ],
            stops: [0.0, 0.45, 1.0],
          ),
        ),
      ),
    );
  }

  /// Upper Left Tagline Section ("Your Campus. Your Community. All in One Place.")
  Widget _buildTopTaglineSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        top: AppSpacing.defaultSpacing,
        left: AppSpacing.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Campus.',
            style: AppTypography.screenTitle.copyWith(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              height: 1.15,
            ),
          ),
          Text(
            'Your Community.',
            style: AppTypography.screenTitle.copyWith(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              height: 1.15,
            ),
          ),
          Text(
            'All in One Place.',
            style: AppTypography.screenTitle.copyWith(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }

  /// Floating Card Container (All 4 rounded corners visible)
  Widget _buildFloatingAuthCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.medium),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.dialog),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: AppElevation.level3,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: AppSpacing.small),

          // Logo Branding Header (Replaceable Logo + NammaCampus text)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _LogoPlaceholder(),
              const SizedBox(width: AppSpacing.small),
              RichText(
                text: const TextSpan(
                  style: AppTypography.sectionTitle,
                  children: [
                    TextSpan(
                      text: 'Namma',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                      ),
                    ),
                    TextSpan(
                      text: 'Campus',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.medium),

          // Headline Text
          const Text(
            'From the students.\nFor the students.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.25,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: AppSpacing.small),

          // Subtitle
          const Text(
            'Notes, Question papers, journals and more,\nin one place.',
            textAlign: TextAlign.center,
            style: AppTypography.supportingText,
          ),

          const SizedBox(height: AppSpacing.defaultSpacing),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: AppSpacing.small),

          // Checkbox 1: DPDP Act Consent
          _buildCheckboxTile(
            value: _isDpdpConsent,
            onChanged: (val) {
              setState(() {
                _isDpdpConsent = val ?? false;
              });
            },
            labelPrefix: 'I agree to the ',
            highlightText: 'DPDP Act Consent',
          ),

          // Checkbox 2: Privacy Policy
          _buildCheckboxTile(
            value: _isPrivacyPolicyConsent,
            onChanged: (val) {
              setState(() {
                _isPrivacyPolicyConsent = val ?? false;
              });
            },
            labelPrefix: 'I agree to the ',
            highlightText: 'Privacy Policy',
          ),

          const SizedBox(height: AppSpacing.small),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: AppSpacing.medium),

          // Continue with Google Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _canProceed && !_isLoading ? _handleGoogleSignIn : null,
              style: ElevatedButton.styleFrom(
                elevation: _canProceed ? 2 : 0,
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: _isLoading ? AppColors.primary : AppColors.disabled,
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.pillRadius,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.defaultSpacing,
                ),
              ),
              child: _isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                            backgroundColor: Colors.white.withValues(alpha: 0.35),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Signing in with Google...',
                          style: AppTypography.button.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        const _GoogleGLogo(),
                        Expanded(
                          child: Text(
                            'Continue with Google',
                            textAlign: TextAlign.center,
                            style: AppTypography.button.copyWith(
                              color: _canProceed
                                  ? AppColors.surface
                                  : AppColors.textDisabled,
                            ),
                          ),
                        ),
                        const SizedBox(width: 32),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: AppSpacing.small),
        ],
      ),
    );
  }

  Widget _buildCheckboxTile({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required String labelPrefix,
    required String highlightText,
  }) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(AppRadius.small),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                activeColor: AppColors.primary,
                checkColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: const BorderSide(
                  color: AppColors.border,
                  width: 1.5,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: AppTypography.supportingText.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  children: [
                    TextSpan(text: labelPrefix),
                    TextSpan(
                      text: highlightText,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Replaceable Logo Placeholder Widget (32x32)
class _LogoPlaceholder extends StatelessWidget {
  const _LogoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: const Center(
        child: Icon(
          Icons.widgets_outlined,
          color: AppColors.primary,
          size: 18,
        ),
      ),
    );
  }
}

/// Custom Pixel-Perfect Google 'G' Logo
class _GoogleGLogo extends StatelessWidget {
  const _GoogleGLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: CustomPaint(
          size: const Size(18, 18),
          painter: _GoogleGLogoPainter(),
        ),
      ),
    );
  }
}

class _GoogleGLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w / 2;
    final double cy = h / 2;
    final double r = w / 2;
    final double strokeWidth = w * 0.22;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    // Blue arc
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r - strokeWidth / 2),
      -0.5,
      1.8,
      false,
      paint,
    );

    // Green arc
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r - strokeWidth / 2),
      1.3,
      1.5,
      false,
      paint,
    );

    // Yellow arc
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r - strokeWidth / 2),
      2.8,
      0.9,
      false,
      paint,
    );

    // Red arc
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r - strokeWidth / 2),
      3.7,
      1.3,
      false,
      paint,
    );

    // Blue horizontal bar
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(cx - 1, cy - strokeWidth / 2, r, strokeWidth),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
