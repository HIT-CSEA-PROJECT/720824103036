import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';

/// Custom vector brand mark combining an academic 'A' crest, an ascending
/// growth trajectory ("From Performance to Potential"), and an AI neural spark.
class AssessFlowLogoMark extends StatelessWidget {
  const AssessFlowLogoMark({
    super.key,
    this.size = 64,
    this.progress = 1.0,
    this.showBadgeBackground = true,
    this.elevated = true,
  });

  final double size;
  final double progress;
  final bool showBadgeBackground;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.26;
    return Container(
      width: size,
      height: size,
      decoration: showBadgeBackground
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.deepBlue,
                  Color(0xFF1A529B),
                  AppColors.primaryBlue,
                ],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.22),
                width: math.max(1.0, size * 0.022),
              ),
              boxShadow: elevated
                  ? [
                      BoxShadow(
                        color: AppColors.primaryBlue.withValues(alpha: 0.28),
                        blurRadius: size * 0.34,
                        offset: Offset(0, size * 0.14),
                      ),
                    ]
                  : null,
            )
          : null,
      child: CustomPaint(
        size: Size.square(size),
        painter: _AssessFlowMarkPainter(
          progress: progress.clamp(0.0, 1.0),
          onDarkCanvas: showBadgeBackground,
        ),
      ),
    );
  }
}

class _AssessFlowMarkPainter extends CustomPainter {
  const _AssessFlowMarkPainter({
    required this.progress,
    required this.onDarkCanvas,
  });

  final double progress;
  final bool onDarkCanvas;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final s = math.min(size.width, size.height) * 0.78;

    // 1. Subtle orbital telemetry arcs
    final arcProgress = ((progress - 0.10) / 0.55).clamp(0.0, 1.0);
    if (arcProgress > 0) {
      final ringRect = Rect.fromCircle(center: Offset(cx, cy), radius: s * 0.42);
      final topArcPaint = Paint()
        ..color = AppColors.electricCyan.withValues(alpha: 0.55 * arcProgress)
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.4, s * 0.026)
        ..strokeCap = StrokeCap.round;

      final bottomArcPaint = Paint()
        ..color = (onDarkCanvas ? Colors.white : AppColors.primaryBlue)
            .withValues(alpha: 0.35 * arcProgress)
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.2, s * 0.022)
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        ringRect,
        math.pi * 1.12,
        math.pi * 0.58 * arcProgress,
        false,
        topArcPaint,
      );
      canvas.drawArc(
        ringRect,
        math.pi * 0.14,
        math.pi * 0.56 * arcProgress,
        false,
        bottomArcPaint,
      );
    }

    // 2. Stylized academic 'A' pillars
    final pillarProgress = (progress / 0.45).clamp(0.0, 1.0);
    if (pillarProgress > 0) {
      final apex = Offset(cx - s * 0.02, cy - s * 0.25);
      final leftFoot = Offset(cx - s * 0.24, cy + s * 0.25);
      final rightFoot = Offset(cx + s * 0.20, cy + s * 0.25);
      final strokeW = math.max(2.6, s * 0.095);

      final rightPillarEnd = Offset.lerp(apex, rightFoot, pillarProgress)!;
      final leftPillarEnd = Offset.lerp(leftFoot, apex, pillarProgress)!;

      final rightPaint = Paint()
        ..color = (onDarkCanvas
                ? const Color(0xFFD6EAFF)
                : AppColors.primaryBlue.withValues(alpha: 0.78))
            .withValues(alpha: 0.94)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW
        ..strokeCap = StrokeCap.round;

      final leftPaint = Paint()
        ..color = onDarkCanvas ? Colors.white : AppColors.deepBlue
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(apex, rightPillarEnd, rightPaint);
      canvas.drawLine(leftFoot, leftPillarEnd, leftPaint);
    }

    // 3. Ascending electric cyan trajectory curve
    final curveProgress = ((progress - 0.22) / 0.52).clamp(0.0, 1.0);
    final p0 = Offset(cx - s * 0.29, cy + s * 0.11);
    final p1 = Offset(cx - s * 0.04, cy + s * 0.19);
    final p2 = Offset(cx + s * 0.09, cy - s * 0.02);
    final p3 = Offset(cx + s * 0.26, cy - s * 0.21);

    final fullCurvePath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..cubicTo(p1.dx, p1.dy, p2.dx, p2.dy, p3.dx, p3.dy);

    if (curveProgress > 0) {
      final metrics = fullCurvePath.computeMetrics().toList();
      if (metrics.isNotEmpty) {
        final metric = metrics.first;
        final partialPath = metric.extractPath(0, metric.length * curveProgress);

        final glowPaint = Paint()
          ..color = AppColors.electricCyan.withValues(alpha: 0.35)
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(4.0, s * 0.12)
          ..strokeCap = StrokeCap.round
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

        final curvePaint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              AppColors.electricCyan,
              onDarkCanvas ? Colors.white : AppColors.primaryBlue,
            ],
          ).createShader(Rect.fromPoints(p0, p3))
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(2.2, s * 0.072)
          ..strokeCap = StrokeCap.round;

        canvas.drawPath(partialPath, glowPaint);
        canvas.drawPath(partialPath, curvePaint);

        // Inflection milestone node on the curve
        if (curveProgress > 0.45) {
          final tangent = metric.getTangentForOffset(metric.length * 0.44);
          if (tangent != null) {
            final nodeRadius = math.max(2.0, s * 0.052);
            canvas.drawCircle(
              tangent.position,
              nodeRadius,
              Paint()..color = onDarkCanvas ? Colors.white : AppColors.deepBlue,
            );
            canvas.drawCircle(
              tangent.position,
              nodeRadius * 0.56,
              Paint()..color = onDarkCanvas ? AppColors.deepBlue : AppColors.electricCyan,
            );
          }
        }
      }
    }

    // 4. 4-point AI neural spark at trajectory peak
    final sparkProgress = ((progress - 0.56) / 0.44).clamp(0.0, 1.0);
    if (sparkProgress > 0) {
      final sparkCenter = Offset(cx + s * 0.28, cy - s * 0.24);
      final outerR = s * 0.115 * Curves.easeOutBack.transform(sparkProgress);
      final innerR = outerR * 0.27;

      canvas.drawCircle(
        sparkCenter,
        outerR * 1.25,
        Paint()
          ..color = AppColors.electricCyan.withValues(alpha: 0.28 * sparkProgress)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );

      final star = Path()
        ..moveTo(sparkCenter.dx, sparkCenter.dy - outerR)
        ..lineTo(sparkCenter.dx + innerR, sparkCenter.dy - innerR)
        ..lineTo(sparkCenter.dx + outerR, sparkCenter.dy)
        ..lineTo(sparkCenter.dx + innerR, sparkCenter.dy + innerR)
        ..lineTo(sparkCenter.dx, sparkCenter.dy + outerR)
        ..lineTo(sparkCenter.dx - innerR, sparkCenter.dy + innerR)
        ..lineTo(sparkCenter.dx - outerR, sparkCenter.dy)
        ..lineTo(sparkCenter.dx - innerR, sparkCenter.dy - innerR)
        ..close();

      canvas.drawPath(star, Paint()..color = AppColors.electricCyan);
      canvas.drawCircle(
        sparkCenter,
        innerR * 0.95,
        Paint()..color = onDarkCanvas ? Colors.white : AppColors.deepBlue,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AssessFlowMarkPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.onDarkCanvas != onDarkCanvas;
}

/// Brand lockup combining [AssessFlowLogoMark], AssessFlowAI wordmark, and tagline.
class AssessFlowBrandLockup extends StatelessWidget {
  const AssessFlowBrandLockup({
    super.key,
    this.logoSize = 44,
    this.showTagline = true,
    this.lightText = false,
  });

  final double logoSize;
  final bool showTagline;
  final bool lightText;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final titleColor = lightText ? AppColors.white : palette.textPrimary;
    final subtitleColor =
        lightText ? AppColors.electricCyan : palette.primaryBlue;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AssessFlowLogoMark(size: logoSize, elevated: !lightText),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'AssessFlow',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: titleColor,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                    ),
                    TextSpan(
                      text: 'AI',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: subtitleColor,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                    ),
                  ],
                ),
                overflow: TextOverflow.ellipsis,
              ),
              if (showTagline)
                Text(
                  'From Performance to Potential',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: lightText
                            ? Colors.white.withValues(alpha: 0.78)
                            : palette.textSecondary,
                        letterSpacing: 0.15,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
