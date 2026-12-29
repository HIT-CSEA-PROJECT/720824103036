import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/theme_provider.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/application/auth_controller.dart';
import '../application/principal_controller.dart';
import '../domain/principal_models.dart';
import 'principal_ai_tab.dart';
import 'widgets/principal_charts.dart';

/// Phase 3 Principal Dashboard (Read-only institutional intelligence + AI).
///
/// Enforces AR2025 40-mark internal assessment structure and 80% attendance
/// threshold. Does NOT grant unrestricted Admin write permissions.
class PrincipalDashboardScreen extends ConsumerStatefulWidget {
  const PrincipalDashboardScreen({super.key});

  @override
  ConsumerState<PrincipalDashboardScreen> createState() =>
      _PrincipalDashboardScreenState();
}

class _PrincipalDashboardScreenState
    extends ConsumerState<PrincipalDashboardScreen> {
  int _selectedIndex = 0;
  String _riskFilter = 'ALL';

  static const _destinations = <NavDestinationSpec>[
    NavDestinationSpec(
      label: 'Overview',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard_rounded,
    ),
    NavDestinationSpec(
      label: 'Depts',
      icon: Icons.account_balance_outlined,
      selectedIcon: Icons.account_balance_rounded,
    ),
    NavDestinationSpec(
      label: 'Faculty',
      icon: Icons.shield_outlined,
      selectedIcon: Icons.shield_rounded,
    ),
    NavDestinationSpec(
      label: 'Ask AI',
      icon: Icons.auto_awesome_outlined,
      selectedIcon: Icons.auto_awesome_rounded,
    ),
    NavDestinationSpec(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final overviewAsync = ref.watch(principalOverviewProvider);
    final authUser = ref.watch(authControllerProvider).user;

    return AdaptiveAppScaffold(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
      destinations: _destinations,
      titleWidget: Row(
        children: [
          const AssessFlowLogoMark(size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Principal Portal',
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  overviewAsync.value?.institution.regulationCode ?? 'AR2025',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: context.palette.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Refresh analytics',
          icon: const Icon(Icons.refresh_rounded),
          onPressed: () => ref.invalidate(principalOverviewProvider),
        ),
        const ThemeToggleButton(),
      ],
      body: switch (_selectedIndex) {
        0 => _buildOverviewTab(context, overviewAsync, authUser?.name),
        1 => _buildDepartmentsTab(context, overviewAsync),
        2 => _buildFacultyAndRiskTab(context, overviewAsync),
        3 => PrincipalAiTab(
            aiProviderConfigured: overviewAsync.value?.aiProviderConfigured,
          ),
        _ => _buildProfileTab(context, overviewAsync),
      },
    );
  }

  Widget _buildAsyncBody(
    BuildContext context,
    AsyncValue<PrincipalOverviewData> asyncData,
    Widget Function(PrincipalOverviewData data) builder,
  ) {
    return asyncData.when(
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: CircularProgressIndicator(),
        ),
      ),
      error: (err, _) => Center(
        child: Padding(
          padding: EdgeInsets.all(Responsive.horizontalPadding(context)),
          child: AssessFlowCard(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  color: AppColors.danger,
                  size: 40,
                ),
                const SizedBox(height: 12),
                Text(
                  'Unable to Load Institutional Analytics',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  err.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: context.palette.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AssessFlowPrimaryButton(
                  label: 'Retry',
                  icon: Icons.refresh_rounded,
                  onPressed: () => ref.invalidate(principalOverviewProvider),
                ),
              ],
            ),
          ),
        ),
      ),
      data: (data) => RefreshIndicator(
        onRefresh: () async => ref.refresh(principalOverviewProvider.future),
        child: builder(data),
      ),
    );
  }

  Widget _buildOverviewTab(
    BuildContext context,
    AsyncValue<PrincipalOverviewData> asyncData,
    String? userName,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final stats = data.stats;
      final pad = Responsive.horizontalPadding(context);

      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          // Welcome Hero Card
          AssessFlowHeroCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    StatusBadge(
                      label:
                          '${data.institution.regulationCode} • ${data.institution.academicYear}',
                      tone: BadgeTone.cyan,
                      compact: true,
                    ),
                    StatusBadge(
                      label: '${data.institution.activeSemesterType} Semester',
                      tone: BadgeTone.primary,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Welcome, ${userName ?? 'Principal'}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.institution.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.88),
                      ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _HeroMiniStat(
                        label: 'Attendance',
                        value:
                            '${stats.overallAttendancePct.toStringAsFixed(1)}%',
                      ),
                    ),
                    Expanded(
                      child: _HeroMiniStat(
                        label: 'Internal Avg',
                        value:
                            '${stats.avgInternalMarks.toStringAsFixed(1)}/${stats.internalMaxMarks.toInt()}',
                      ),
                    ),
                    Expanded(
                      child: _HeroMiniStat(
                        label: 'Pass Rate',
                        value: '${stats.passPercentage.toStringAsFixed(1)}%',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Core Institution KPIs
          const SectionHeader(title: 'Institution Overview'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: Responsive.isTabletOrLarger(context) ? 4 : 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: Responsive.isTabletOrLarger(context) ? 1.35 : 1.15,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              StatMetricCard(
                title: 'Total Students',
                value: stats.totalStudents.toString(),
                icon: Icons.school_rounded,
                accentColor: AppColors.primaryBlue,
              ),
              StatMetricCard(
                title: 'Faculty Members',
                value: stats.totalTeachers.toString(),
                icon: Icons.groups_rounded,
                accentColor: AppColors.electricCyan,
              ),
              StatMetricCard(
                title: 'Departments',
                value: stats.totalDepartments.toString(),
                icon: Icons.account_balance_rounded,
                accentColor: AppColors.deepBlue,
              ),
              StatMetricCard(
                title: 'High-Risk Flags',
                value: stats.highRiskCount.toString(),
                icon: Icons.warning_amber_rounded,
                accentColor: stats.highRiskCount > 0
                    ? AppColors.danger
                    : AppColors.success,
              ),
            ],
          ),
          const SizedBox(height: 18),

          // AR2025 40-Mark Internal Assessment Analytics
          const SectionHeader(
            title: 'AR2025 Internal Assessment',
            subtitle: 'Average breakdown across the 40-mark internal scale',
          ),
          const SizedBox(height: 10),
          AssessFlowCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AnimatedProgressRing(
                      progress: (data.components.total / 40).clamp(0.0, 1.0),
                      size: 64,
                      strokeWidth: 7,
                      label: data.components.total.toStringAsFixed(1),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Institution Avg: ${data.components.total.toStringAsFixed(1)} / 40',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${data.totalEvaluatedRecords} evaluated records • Min attendance ${data.institution.minAttendancePct.toInt()}%',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: context.palette.textSecondary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Ar2025ComponentChart(components: data.components),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    StatusBadge(
                      label: 'Distinction: ${data.scoreBands.distinction}',
                      tone: BadgeTone.success,
                      compact: true,
                    ),
                    StatusBadge(
                      label: 'First Class: ${data.scoreBands.firstClass}',
                      tone: BadgeTone.primary,
                      compact: true,
                    ),
                    StatusBadge(
                      label: 'Pass: ${data.scoreBands.pass}',
                      tone: BadgeTone.warning,
                      compact: true,
                    ),
                    StatusBadge(
                      label: 'Support: ${data.scoreBands.needsSupport}',
                      tone: BadgeTone.danger,
                      compact: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Institutional AI Insights (data-grounded)
          if (data.insights.isNotEmpty) ...[
            const SectionHeader(
              title: 'Institutional Insights',
              subtitle: 'Derived from live database metrics',
            ),
            const SizedBox(height: 10),
            ...data.insights.map(
              (insight) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AssessFlowCard(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        insight.tone == 'danger'
                            ? Icons.warning_amber_rounded
                            : insight.tone == 'warning'
                                ? Icons.trending_down_rounded
                                : Icons.auto_awesome_rounded,
                        color: insight.tone == 'danger'
                            ? AppColors.danger
                            : insight.tone == 'warning'
                                ? AppColors.warning
                                : AppColors.success,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              insight.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              insight.detail,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: context.palette.textSecondary,
                                    height: 1.35,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],

          // Recent Announcements
          const SectionHeader(title: 'Recent Announcements'),
          const SizedBox(height: 10),
          if (data.announcements.isEmpty)
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No institutional announcements posted yet.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: context.palette.textSecondary),
              ),
            )
          else
            ...data.announcements.take(5).map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AssessFlowCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  a.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              StatusBadge(
                                label: a.departmentCode ?? a.scope,
                                tone: a.isPinned
                                    ? BadgeTone.cyan
                                    : BadgeTone.neutral,
                                compact: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            a.content,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: context.palette.textSecondary,
                                  height: 1.35,
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'By ${a.authorName} (${a.authorRole})',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: context.palette.textSecondary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      );
    });
  }

  Widget _buildDepartmentsTab(
    BuildContext context,
    AsyncValue<PrincipalOverviewData> asyncData,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final pad = Responsive.horizontalPadding(context);
      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          const SectionHeader(
            title: 'Department Performance',
            subtitle: 'Average internal marks out of 40 (AR2025)',
          ),
          const SizedBox(height: 10),
          AssessFlowCard(
            padding: const EdgeInsets.all(16),
            child: DepartmentMarksBarChart(departments: data.departments),
          ),
          const SizedBox(height: 16),
          ...data.departments.map(
            (dept) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AssessFlowCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                          child: Text(
                            dept.code,
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  color: AppColors.primaryBlue,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dept.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                'HOD: ${dept.hodName}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: context.palette.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        if (dept.highRiskCount > 0)
                          StatusBadge(
                            label: '${dept.highRiskCount} Risk',
                            tone: BadgeTone.danger,
                            compact: true,
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        _InlineMetric(
                          label: 'Avg Marks',
                          value: '${dept.avgInternalMarks.toStringAsFixed(1)}/40',
                        ),
                        _InlineMetric(
                          label: 'Attendance',
                          value: '${dept.avgAttendancePct.toStringAsFixed(1)}%',
                        ),
                        _InlineMetric(
                          label: 'Pass Rate',
                          value: '${dept.passPercentage.toStringAsFixed(1)}%',
                        ),
                        _InlineMetric(
                          label: 'Students',
                          value: '${dept.students}',
                        ),
                        _InlineMetric(
                          label: 'Faculty',
                          value: '${dept.teachers}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildFacultyAndRiskTab(
    BuildContext context,
    AsyncValue<PrincipalOverviewData> asyncData,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final pad = Responsive.horizontalPadding(context);
      final filteredRisks = _riskFilter == 'ALL'
          ? data.riskIndicators
          : data.riskIndicators
              .where((r) => r.riskLevel == _riskFilter)
              .toList();

      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          const SectionHeader(
            title: 'Academic Risk Monitoring',
            subtitle: 'Read-only advisory oversight across departments',
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: ['ALL', 'HIGH', 'MEDIUM', 'LOW'].map((level) {
              final selected = _riskFilter == level;
              return ChoiceChip(
                label: Text(level),
                selected: selected,
                onSelected: (_) => setState(() => _riskFilter = level),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          if (filteredRisks.isEmpty)
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No $_riskFilter risk records found.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: context.palette.textSecondary),
              ),
            )
          else
            ...filteredRisks.take(20).map(
                  (risk) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AssessFlowCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${risk.studentName} (${risk.registerNumber})',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              StatusBadge(
                                label: risk.riskLevel,
                                tone: risk.riskLevel == 'HIGH'
                                    ? BadgeTone.danger
                                    : risk.riskLevel == 'MEDIUM'
                                        ? BadgeTone.warning
                                        : BadgeTone.success,
                                compact: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${risk.departmentCode} • ${risk.subjectCode} - ${risk.subjectName}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: context.palette.textSecondary,
                                ),
                          ),
                          if (risk.advisoryNote.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              risk.advisoryNote,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(height: 1.35),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 18),
          const SectionHeader(
            title: 'Faculty Performance Overview',
            subtitle: 'Subject averages and attendance metrics',
          ),
          const SizedBox(height: 10),
          ...data.faculty.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AssessFlowCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                f.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                '${f.designation} • ${f.departmentCode}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: context.palette.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: '${f.assignedSubjectsCount} Subjects',
                          tone: BadgeTone.primary,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 14,
                      children: [
                        _InlineMetric(
                          label: 'Avg Marks',
                          value: '${f.avgStudentMarks.toStringAsFixed(1)}/40',
                        ),
                        _InlineMetric(
                          label: 'Attendance',
                          value: '${f.avgAttendancePct.toStringAsFixed(1)}%',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildProfileTab(
    BuildContext context,
    AsyncValue<PrincipalOverviewData> asyncData,
  ) {
    final user = ref.watch(authControllerProvider).user;
    final themeMode = ref.watch(themeModeProvider);
    final pad = Responsive.horizontalPadding(context);

    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
      children: [
        AssessFlowHeroCard(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                child: Text(
                  user?.initials ?? 'P',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.name ?? 'Principal',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(
                      user?.email ?? '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                    ),
                    const SizedBox(height: 6),
                    const StatusBadge(
                      label: 'Principal • Read-Only Oversight',
                      tone: BadgeTone.cyan,
                      compact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Permissions Card
        AssessFlowCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Principal Access Scope',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Authorized to view institution-wide analytics, department performance, faculty and student progress, academic risk flags, institutional announcements, and Ask AssessFlow AI insights. Unrestricted Admin user/schema management is disabled for this role.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: context.palette.textSecondary,
                      height: 1.4,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Appearance Switcher
        AssessFlowCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Appearance Mode',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: Icon(Icons.settings_brightness_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (selection) => ref
                    .read(themeModeProvider.notifier)
                    .setThemeMode(selection.first),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Notifications summary
        AssessFlowCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(
                Icons.notifications_outlined,
                color: AppColors.primaryBlue,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Unread Notifications',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              StatusBadge(
                label: '${asyncData.value?.stats.unreadNotifications ?? 0}',
                tone: BadgeTone.primary,
                compact: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        AssessFlowSecondaryButton(
          label: 'View Phase 1 Foundation Hub',
          icon: Icons.layers_outlined,
          onPressed: () => context.go(AppRoutes.foundation),
        ),
        const SizedBox(height: 10),
        AssessFlowPrimaryButton(
          label: 'Sign Out Securely',
          icon: Icons.logout_rounded,
          onPressed: () async {
            await ref.read(authControllerProvider.notifier).signOut();
            if (context.mounted) context.go(AppRoutes.login);
          },
        ),
      ],
    );
  }
}

class _HeroMiniStat extends StatelessWidget {
  const _HeroMiniStat({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.78),
              ),
        ),
      ],
    );
  }
}

class _InlineMetric extends StatelessWidget {
  const _InlineMetric({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.bodySmall,
        children: [
          TextSpan(
            text: '$label: ',
            style: TextStyle(color: context.palette.textSecondary),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              color: context.palette.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
