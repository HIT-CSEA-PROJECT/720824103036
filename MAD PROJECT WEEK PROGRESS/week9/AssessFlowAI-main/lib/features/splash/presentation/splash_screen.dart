import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/preferences_service.dart';
import '../../../core/widgets/assessflow_logo.dart';
import '../../auth/application/auth_controller.dart';

/// Animated launch experience showcasing the AssessFlowAI crest, wordmark,
/// and tagline before routing to Onboarding (first run) or Foundation Hub.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({
    super.key,
    this.autoNavigate = true,
  });

  /// Allows deterministic widget testing without pending timers if needed.
  final bool autoNavigate;

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoMarkProgress;
  late final Animation<double> _logoScale;
  late final Animation<double> _titleOpacity;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _taglineOpacity;
  late final Animation<double> _loaderProgress;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _logoMarkProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.05, 0.72, curve: Curves.easeOutCubic),
    );
    _logoScale = Tween<double>(begin: 0.76, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.50, curve: Curves.easeOutBack),
      ),
    );
    _titleOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.70, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.22),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 0.72, curve: Curves.easeOutCubic),
      ),
    );
    _taglineOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 0.88, curve: Curves.easeOut),
    );
    _loaderProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 1.0, curve: Curves.easeInOutCubic),
    );

    _controller.forward();

    if (widget.autoNavigate) {
      _navTimer = Timer(const Duration(milliseconds: 2550), _navigateNext);
    }
  }

  Future<void> _navigateNext() async {
    if (!mounted) return;
    final completed = ref.read(preferencesServiceProvider).isOnboardingCompleted;
    if (!completed) {
      context.go(AppRoutes.onboarding);
      return;
    }
    final user = await ref.read(authControllerProvider.notifier).restoreSession();
    if (!mounted) return;
    if (user != null) {
      context.go(user.role.routePath);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: AppColors.splashCanvasGradient,
          ),
          child: Stack(
            children: [
              const Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _SplashTelemetryPainter(),
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        const Spacer(flex: 3),
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, _) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Transform.scale(
                                  scale: _logoScale.value,
                                  child: AssessFlowLogoMark(
                                    size: 110,
                                    progress: _logoMarkProgress.value,
                                    showBadgeBackground: true,
                                    elevated: true,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                FadeTransition(
                                  opacity: _titleOpacity,
                                  child: SlideTransition(
                                    position: _titleSlide,
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          const TextSpan(
                                            text: 'AssessFlow',
                                            style: TextStyle(
                                              fontSize: 34,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: -0.8,
                                              color: AppColors.white,
                                            ),
                                          ),
                                          TextSpan(
                                            text: 'AI',
                                            style: TextStyle(
                                              fontSize: 34,
                                              fontWeight: FontWeight.w800,
                                              letterSpacing: -0.6,
                                              color: AppColors.electricCyan,
                                            ),
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                FadeTransition(
                                  opacity: _taglineOpacity,
                                  child: Column(
                                    children: [
                                      const Text(
                                        AppConstants.tagline,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.25,
                                          color: Color(0xFFDDEAFE),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(alpha: 0.10),
                                          borderRadius: BorderRadius.circular(999),
                                          border: Border.all(
                                            color: AppColors.electricCyan
                                                .withValues(alpha: 0.35),
                                          ),
                                        ),
                                        child: const Text(
                                          AppConstants.productIdentity,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.electricCyan,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const Spacer(flex: 3),
                        AnimatedBuilder(
                          animation: _loaderProgress,
                          builder: (context, _) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ConstrainedBox(
                                  constraints: const BoxConstraints(maxWidth: 180),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: _loaderProgress.value,
                                      minHeight: 4.5,
                                      backgroundColor:
                                          Colors.white.withValues(alpha: 0.14),
                                      valueColor: const AlwaysStoppedAnimation<Color>(
                                        AppColors.electricCyan,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  '${AppConstants.academicCycle} • Android Edition',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white.withValues(alpha: 0.65),
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashTelemetryPainter extends CustomPainter {
  const _SplashTelemetryPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.42);
    final maxR = math.max(size.width, size.height) * 0.62;

    // Soft top-right cyan ambient glow
    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.16),
      size.width * 0.45,
      Paint()
        ..color = AppColors.electricCyan.withValues(alpha: 0.10)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 70),
    );

    // Subtle concentric orbital arcs
    for (var i = 1; i <= 3; i++) {
      final radius = maxR * (0.28 * i);
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.05)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
