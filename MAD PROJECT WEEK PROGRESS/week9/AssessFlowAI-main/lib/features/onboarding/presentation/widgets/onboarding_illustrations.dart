import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/app_badges.dart';

/// Custom geometric vector illustrations for the three onboarding screens.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    super.key,
    required this.slideIndex,
  });

  final int slideIndex;

  @override
  Widget build(BuildContext context) {
    return switch (slideIndex) {
      0 => const _SimplifiedJourneyStage(),
      1 => const _PerformanceAnalyticsStage(),
      _ => const _AiPotentialStage(),
    };
  }
}

/// Slide 1: Unified academic modules orbiting a crisp mobile core.
class _SimplifiedJourneyStage extends StatelessWidget {
  const _SimplifiedJourneyStage();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final scale = math.min(w / 320, h / 250).clamp(0.75, 1.25);

        return Center(
          child: SizedBox(
            width: 310 * scale,
            height: 242 * scale,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background orbital glow
                Container(
                  width: 210 * scale,
                  height: 210 * scale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primaryBlue.withValues(alpha: 0.16),
                        AppColors.electricCyan.withValues(alpha: 0.05),
                        Colors.transparent,
                      ],
                    ),
                    border: Border.all(
                      color: palette.primaryBlue.withValues(alpha: 0.14),
                      width: 1.4,
                    ),
                  ),
                ),

                // Center Device Card
                Container(
                  width: 162 * scale,
                  padding: EdgeInsets.all(14 * scale),
                  decoration: BoxDecoration(
                    gradient: AppColors.brandHeroGradient,
                    borderRadius: BorderRadius.circular(22 * scale),
                    boxShadow: AppSpacing.subtleGlowShadow(AppColors.deepBlue),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.18),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8 * scale,
                              vertical: 3 * scale,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.electricCyan.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'AR2025',
                              style: TextStyle(
                                color: AppColors.electricCyan,
                                fontSize: 10 * scale,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.verified_rounded,
                            size: 16 * scale,
                            color: AppColors.electricCyan,
                          ),
                        ],
                      ),
                      SizedBox(height: 12 * scale),
                      Text(
                        'Semester Hub',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14 * scale,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4 * scale),
                      Text(
                        'All courses & deadlines synced',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.78),
                          fontSize: 10.5 * scale,
                        ),
                      ),
                      SizedBox(height: 12 * scale),
                      Container(
                        height: 6 * scale,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: FractionallySizedBox(
                          widthFactor: 0.78,
                          alignment: Alignment.centerLeft,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.electricCyan,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Floating Pill Top-Left: Attendance
                Positioned(
                  left: 4 * scale,
                  top: 22 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.event_available_rounded,
                    label: 'Attendance',
                    color: palette.success,
                  ),
                ),

                // Floating Pill Top-Right: Lab Records
                Positioned(
                  right: 4 * scale,
                  top: 34 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.biotech_rounded,
                    label: 'Digital Labs',
                    color: palette.cyan,
                  ),
                ),

                // Floating Pill Bottom-Left: Quizzes
                Positioned(
                  left: 10 * scale,
                  bottom: 24 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.quiz_rounded,
                    label: 'Quizzes',
                    color: palette.primaryBlue,
                  ),
                ),

                // Floating Pill Bottom-Right: Certificates
                Positioned(
                  right: 8 * scale,
                  bottom: 18 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.workspace_premium_rounded,
                    label: 'Credentials',
                    color: AppColors.warning,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Slide 2: AR2025 80% gate ring + 40-mark analytic bar trajectory.
class _PerformanceAnalyticsStage extends StatelessWidget {
  const _PerformanceAnalyticsStage();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = math
            .min(constraints.maxWidth / 320, constraints.maxHeight / 250)
            .clamp(0.75, 1.25);

        return Center(
          child: Container(
            width: 304 * scale,
            padding: EdgeInsets.all(16 * scale),
            decoration: BoxDecoration(
              color: palette.cardSurface,
              borderRadius: BorderRadius.circular(24 * scale),
              border: Border.all(color: palette.border),
              boxShadow: AppSpacing.softCardShadow(palette.shadowColor),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    AnimatedProgressRing(
                      progress: 0.86,
                      label: '86%',
                      sublabel: 'AR2025',
                      size: 70 * scale,
                      strokeWidth: 7 * scale,
                      color: palette.success,
                    ),
                    SizedBox(width: 14 * scale),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StatusBadge(
                            label: '80% Gate Eligible',
                            tone: BadgeTone.success,
                            icon: Icons.check_circle_rounded,
                            compact: true,
                          ),
                          SizedBox(height: 8 * scale),
                          Text(
                            'Continuous Assessment',
                            style:
                                Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontSize: 13.5 * scale,
                                    ),
                          ),
                          Text(
                            '40-Mark Weighted Telemetry',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontSize: 11 * scale,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16 * scale),
                SizedBox(
                  height: 82 * scale,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: _MiniAnalyticsChartPainter(
                      primary: palette.primaryBlue,
                      cyan: palette.cyan,
                      success: palette.success,
                      trackColor: palette.elevatedSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Slide 3: Neural AI core radiating personalized academic actions.
class _AiPotentialStage extends StatelessWidget {
  const _AiPotentialStage();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = math
            .min(constraints.maxWidth / 320, constraints.maxHeight / 250)
            .clamp(0.75, 1.25);

        return Center(
          child: SizedBox(
            width: 306 * scale,
            height: 242 * scale,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _NeuralConnectionsPainter(
                      lineColor: palette.cyan.withValues(alpha: 0.42),
                      ringColor: palette.primaryBlue.withValues(alpha: 0.16),
                    ),
                  ),
                ),
                Container(
                  width: 84 * scale,
                  height: 84 * scale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.aiAccentGradient,
                    boxShadow: AppSpacing.subtleGlowShadow(AppColors.electricCyan),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.5),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 38 * scale,
                  ),
                ),
                Positioned(
                  top: 16 * scale,
                  left: 16 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.route_rounded,
                    label: 'Study Planner',
                    color: palette.primaryBlue,
                  ),
                ),
                Positioned(
                  top: 22 * scale,
                  right: 12 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.calculate_rounded,
                    label: 'What-If Lab',
                    color: palette.cyan,
                  ),
                ),
                Positioned(
                  bottom: 18 * scale,
                  left: 10 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.document_scanner_rounded,
                    label: 'Doc Assist',
                    color: palette.success,
                  ),
                ),
                Positioned(
                  bottom: 16 * scale,
                  right: 14 * scale,
                  child: _FloatingModuleChip(
                    scale: scale,
                    icon: Icons.insights_rounded,
                    label: 'Academic DNA',
                    color: AppColors.warning,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FloatingModuleChip extends StatelessWidget {
  const _FloatingModuleChip({
    required this.scale,
    required this.icon,
    required this.label,
    required this.color,
  });

  final double scale;
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 11 * scale,
        vertical: 8 * scale,
      ),
      decoration: BoxDecoration(
        color: palette.cardSurface,
        borderRadius: BorderRadius.circular(14 * scale),
        border: Border.all(color: palette.border),
        boxShadow: AppSpacing.softCardShadow(palette.shadowColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24 * scale,
            height: 24 * scale,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(8 * scale),
            ),
            child: Icon(icon, size: 14 * scale, color: color),
          ),
          SizedBox(width: 7 * scale),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontSize: 11.5 * scale,
                  color: palette.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _MiniAnalyticsChartPainter extends CustomPainter {
  const _MiniAnalyticsChartPainter({
    required this.primary,
    required this.cyan,
    required this.success,
    required this.trackColor,
  });

  final Color primary;
  final Color cyan;
  final Color success;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final barHeights = [0.56, 0.72, 0.65, 0.84, 0.92];
    final colors = [primary, primary, cyan, primary, success];
    final count = barHeights.length;
    final slotW = size.width / count;
    final barW = math.min(28.0, slotW * 0.48);

    final curvePoints = <Offset>[];
    for (var i = 0; i < count; i++) {
      final cx = slotW * i + slotW / 2;
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - barW / 2, 6, barW, size.height - 12),
        const Radius.circular(8),
      );
      canvas.drawRRect(trackRect, Paint()..color = trackColor);

      final fillH = (size.height - 12) * barHeights[i];
      final topY = size.height - 6 - fillH;
      final fillRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - barW / 2, topY, barW, fillH),
        const Radius.circular(8),
      );
      canvas.drawRRect(
        fillRect,
        Paint()..color = colors[i].withValues(alpha: 0.88),
      );
      curvePoints.add(Offset(cx, topY - 4));
    }

    // Trend curve overlay
    if (curvePoints.length >= 2) {
      final path = Path()..moveTo(curvePoints.first.dx, curvePoints.first.dy);
      for (var i = 1; i < curvePoints.length; i++) {
        final prev = curvePoints[i - 1];
        final curr = curvePoints[i];
        final midX = (prev.dx + curr.dx) / 2;
        path.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = cyan
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..strokeCap = StrokeCap.round,
      );
      for (final pt in curvePoints) {
        canvas.drawCircle(pt, 3.6, Paint()..color = Colors.white);
        canvas.drawCircle(pt, 2.2, Paint()..color = primary);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NeuralConnectionsPainter extends CustomPainter {
  const _NeuralConnectionsPainter({
    required this.lineColor,
    required this.ringColor,
  });

  final Color lineColor;
  final Color ringColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawCircle(
      center,
      math.min(size.width, size.height) * 0.42,
      Paint()
        ..color = ringColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.drawCircle(
      center,
      math.min(size.width, size.height) * 0.28,
      Paint()
        ..color = ringColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );

    final nodes = [
      Offset(size.width * 0.22, size.height * 0.18),
      Offset(size.width * 0.78, size.height * 0.20),
      Offset(size.width * 0.20, size.height * 0.80),
      Offset(size.width * 0.80, size.height * 0.80),
    ];

    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    for (final node in nodes) {
      canvas.drawLine(center, node, linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
