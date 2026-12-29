import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../app/theme/app_colors.dart';
import '../../domain/principal_models.dart';

/// Interactive department comparison bar chart (AR2025 internal marks / 40).
class DepartmentMarksBarChart extends StatelessWidget {
  const DepartmentMarksBarChart({
    super.key,
    required this.departments,
  });

  final List<DepartmentMetric> departments;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    if (departments.isEmpty) {
      return SizedBox(
        height: 180,
        child: Center(
          child: Text(
            'No department assessment records available yet.',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: palette.textSecondary),
          ),
        ),
      );
    }

    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          maxY: 40,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 10,
            getDrawingHorizontalLine: (value) => FlLine(
              color: palette.border,
              strokeWidth: 1,
            ),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => AppColors.deepBlue,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final dept = departments[group.x.toInt()];
                return BarTooltipItem(
                  '${dept.code}\n${rod.toY.toStringAsFixed(1)} / 40\nAtt: ${dept.avgAttendancePct.toStringAsFixed(1)}%',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                interval: 10,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: palette.textSecondary),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= departments.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      departments[idx].code,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: palette.textPrimary,
                          ),
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(departments.length, (i) {
            final dept = departments[i];
            final color = i.isEven
                ? AppColors.primaryBlue
                : AppColors.electricCyan;
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: dept.avgInternalMarks.clamp(0, 40),
                  width: 24,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      color.withValues(alpha: 0.78),
                      color,
                    ],
                  ),
                  backDrawRodData: BackgroundBarChartRodData(
                    show: true,
                    toY: 40,
                    color: palette.elevatedSurface,
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

/// AR2025 40-mark internal assessment component breakdown (each component / 8).
class Ar2025ComponentChart extends StatelessWidget {
  const Ar2025ComponentChart({
    super.key,
    required this.components,
  });

  final InternalAssessmentComponents components;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final items = <(String, double, Color)>[
      ('Assign', components.assignment, AppColors.primaryBlue),
      ('Quiz', components.quiz, AppColors.electricCyan),
      ('Case', components.caseStudy, AppColors.deepBlue),
      ('Lab', components.lab, AppColors.success),
      ('Attend', components.attendance, AppColors.warning),
    ];

    return SizedBox(
      height: 195,
      child: BarChart(
        BarChartData(
          maxY: 8,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 2,
            getDrawingHorizontalLine: (_) => FlLine(
              color: palette.border,
              strokeWidth: 1,
            ),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => AppColors.deepBlue,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final item = items[group.x.toInt()];
                return BarTooltipItem(
                  '${item.$1}: ${rod.toY.toStringAsFixed(1)} / 8',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                interval: 2,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: palette.textSecondary),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 26,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= items.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      items[idx].$1,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: palette.textPrimary,
                          ),
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(items.length, (i) {
            final (_, val, color) = items[i];
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: val.clamp(0, 8),
                  width: 22,
                  color: color,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(6),
                  ),
                  backDrawRodData: BackgroundBarChartRodData(
                    show: true,
                    toY: 8,
                    color: palette.elevatedSurface,
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
