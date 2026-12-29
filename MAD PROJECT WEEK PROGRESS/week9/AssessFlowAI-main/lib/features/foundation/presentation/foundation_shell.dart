import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/theme_provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/preferences_service.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/widgets.dart';

/// Phase 1 mobile foundation shell demonstrating AssessFlowAI's responsive
/// navigation, Material 3 design system, reusable components, and theme modes.
class FoundationShellScreen extends ConsumerStatefulWidget {
  const FoundationShellScreen({super.key});

  @override
  ConsumerState<FoundationShellScreen> createState() =>
      _FoundationShellScreenState();
}

class _FoundationShellScreenState extends ConsumerState<FoundationShellScreen> {
  int _selectedIndex = 0;

  static const _destinations = [
    NavDestinationSpec(
      label: 'Overview',
      icon: Icons.space_dashboard_outlined,
      selectedIcon: Icons.space_dashboard_rounded,
    ),
    NavDestinationSpec(
      label: 'UI Kit',
      icon: Icons.palette_outlined,
      selectedIcon: Icons.palette_rounded,
    ),
    NavDestinationSpec(
      label: 'Auth Ready',
      icon: Icons.verified_user_outlined,
      selectedIcon: Icons.verified_user_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      _OverviewTab(
        onReplaySplash: () => context.go(AppRoutes.splash),
        onReplayOnboarding: () async {
          await ref
              .read(preferencesServiceProvider)
              .setOnboardingCompleted(false);
          if (!context.mounted) return;
          context.go(AppRoutes.onboarding);
        },
        onOpenUiKit: () => setState(() => _selectedIndex = 1),
      ),
      const _UiKitShowcaseTab(),
      const _AuthReadinessTab(),
    ];

    return AdaptiveAppScaffold(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      destinations: _destinations,
      actions: [
        const ThemeToggleButton(),
        const SizedBox(width: 8),
        AssessFlowIconButton(
          icon: Icons.slideshow_rounded,
          tooltip: 'Replay Onboarding',
          onPressed: () => context.go(AppRoutes.onboarding),
        ),
      ],
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        child: KeyedSubtree(
          key: ValueKey(_selectedIndex),
          child: pages[_selectedIndex],
        ),
      ),
    );
  }
}

class _OverviewTab extends ConsumerWidget {
  const _OverviewTab({
    required this.onReplaySplash,
    required this.onReplayOnboarding,
    required this.onOpenUiKit,
  });

  final VoidCallback onReplaySplash;
  final VoidCallback onReplayOnboarding;
  final VoidCallback onOpenUiKit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    final columns = Responsive.gridColumns(context, phone: 1, tablet: 2, large: 2);
    final themeMode = ref.watch(themeModeProvider);

    final roleModules = [
      (
        icon: Icons.school_rounded,
        title: 'Student Intelligence',
        desc:
            '80% AR2025 attendance gate, 40-mark continuous breakdown, labs, quizzes, and certificates.',
        badge: 'Phase 2+',
        color: palette.primaryBlue,
      ),
      (
        icon: Icons.co_present_rounded,
        title: 'Faculty Workspace',
        desc:
            'Period-wise attendance entry, rubric grading, explainable risk review, and AI lab PDF review.',
        badge: 'Phase 2+',
        color: palette.cyan,
      ),
      (
        icon: Icons.account_balance_rounded,
        title: 'HOD Analytics',
        desc:
            'Department subject progress, faculty coverage, risk triage watchlists, and audit reports.',
        badge: 'Phase 2+',
        color: palette.success,
      ),
      (
        icon: Icons.admin_panel_settings_rounded,
        title: 'Institution Admin',
        desc:
            'Role governance, AR2025 credit rules, assessment weightages, and system configuration.',
        badge: 'Phase 2+',
        color: AppColors.warning,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AssessFlowHeroCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.electricCyan.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: AppColors.electricCyan.withValues(alpha: 0.35),
                            ),
                          ),
                          child: const Text(
                            AppConstants.foundationPhaseBadge,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                              color: AppColors.electricCyan,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.auto_awesome_rounded,
                        color: AppColors.electricCyan,
                        size: 22,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    AppConstants.appName,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '${AppConstants.tagline} • ${AppConstants.productIdentity}',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFD9EAFF),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _HeroActionPill(
                        icon: Icons.play_circle_outline_rounded,
                        label: 'Replay Splash',
                        onTap: onReplaySplash,
                      ),
                      _HeroActionPill(
                        icon: Icons.view_carousel_rounded,
                        label: 'Replay Onboarding',
                        onTap: onReplayOnboarding,
                      ),
                      _HeroActionPill(
                        icon: Icons.widgets_rounded,
                        label: 'Explore UI Kit',
                        onTap: onOpenUiKit,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Theme selector card
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.contrast_rounded,
                        size: 20,
                        color: palette.primaryBlue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Appearance Mode',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      StatusBadge(
                        label: context.isDarkMode ? 'Dark Active' : 'Light Active',
                        tone: context.isDarkMode
                            ? BadgeTone.cyan
                            : BadgeTone.primary,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                          icon: Icon(Icons.light_mode_rounded, size: 17),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                          icon: Icon(Icons.dark_mode_rounded, size: 17),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                          icon: Icon(Icons.brightness_auto_rounded, size: 17),
                        ),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (selection) {
                        ref
                            .read(themeModeProvider.notifier)
                            .setThemeMode(selection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const SectionHeader(
              title: 'Platform Architecture',
              subtitle:
                  'Upcoming role workspaces ready for Phase 2 authentication & backend integration',
            ),
            const SizedBox(height: 14),

            LayoutBuilder(
              builder: (context, constraints) {
                final itemWidth = columns == 1
                    ? constraints.maxWidth
                    : (constraints.maxWidth - 14) / 2;
                return Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: roleModules
                      .map(
                        (item) => SizedBox(
                          width: itemWidth,
                          child: AssessFlowCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 42,
                                      height: 42,
                                      decoration: BoxDecoration(
                                        color: item.color.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(13),
                                      ),
                                      child: Icon(
                                        item.icon,
                                        color: item.color,
                                        size: 22,
                                      ),
                                    ),
                                    const Spacer(),
                                    StatusBadge(
                                      label: item.badge,
                                      tone: BadgeTone.neutral,
                                      compact: true,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  item.title,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.desc,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroActionPill extends StatelessWidget {
  const _HeroActionPill({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.13),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.22),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: AppColors.electricCyan),
              const SizedBox(width: 7),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UiKitShowcaseTab extends StatefulWidget {
  const _UiKitShowcaseTab();

  @override
  State<_UiKitShowcaseTab> createState() => _UiKitShowcaseTabState();
}

class _UiKitShowcaseTabState extends State<_UiKitShowcaseTab> {
  bool _simulatingButtonLoad = false;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final swatches = [
      ('Deep Blue', '#123B70', AppColors.deepBlue, true),
      ('Primary Blue', '#2878E5', AppColors.primaryBlue, true),
      ('Cyan', '#22C7D6', AppColors.electricCyan, false),
      ('Background', '#F5F8FD', AppColors.lightBackground, false),
      ('Surface', '#FFFFFF', AppColors.white, false),
      ('Dark Text', '#14243A', AppColors.darkText, true),
      ('Success', '#18A979', AppColors.success, true),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              title: 'Brand Color System',
              subtitle: 'Material 3 adaptive palette tokens for light and dark UI',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: swatches.map((s) {
                return Container(
                  width: 146,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: palette.cardSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: palette.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: s.$3,
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(color: palette.border),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.$1,
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                    color: palette.textPrimary,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              s.$2,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),
            const SectionHeader(
              title: 'Reusable Buttons & Badges',
              subtitle: 'Interactive button states, semantic badges, and telemetry rings',
            ),
            const SizedBox(height: 12),
            AssessFlowCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AssessFlowPrimaryButton(
                    label: _simulatingButtonLoad
                        ? 'Testing Loading State...'
                        : 'Primary Gradient Action',
                    icon: Icons.auto_awesome_rounded,
                    isLoading: _simulatingButtonLoad,
                    onPressed: () {
                      setState(() => _simulatingButtonLoad = true);
                      Future.delayed(const Duration(milliseconds: 900), () {
                        if (mounted) {
                          setState(() => _simulatingButtonLoad = false);
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AssessFlowSecondaryButton(
                          label: 'Soft Action',
                          icon: Icons.tune_rounded,
                          expanded: true,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('AssessFlowSecondaryButton tapped'),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AssessFlowSecondaryButton(
                          label: 'Outlined',
                          icon: Icons.layers_outlined,
                          outlined: true,
                          expanded: true,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      StatusBadge(
                        label: 'Eligible >= 80%',
                        tone: BadgeTone.success,
                        icon: Icons.check_circle_rounded,
                      ),
                      StatusBadge(
                        label: 'AR2025 Active',
                        tone: BadgeTone.primary,
                        icon: Icons.verified_rounded,
                      ),
                      StatusBadge(
                        label: 'Ask AI Ready',
                        tone: BadgeTone.cyan,
                        icon: Icons.auto_awesome_rounded,
                      ),
                      StatusBadge(
                        label: 'Pending Review',
                        tone: BadgeTone.warning,
                        icon: Icons.schedule_rounded,
                      ),
                      StatusBadge(
                        label: 'Attention',
                        tone: BadgeTone.danger,
                        icon: Icons.warning_amber_rounded,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const SectionHeader(
              title: 'Component Cards & Progress Rings',
              subtitle: 'Responsive metric tiles with animated circular indicators',
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final twoCol = constraints.maxWidth >= 340;
                final w = twoCol
                    ? (constraints.maxWidth - 12) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: w,
                      child: StatMetricCard(
                        title: 'Ring Component',
                        value: 'AR2025',
                        subtitle: 'Animated progress indicator widget',
                        icon: Icons.donut_large_rounded,
                        accentColor: palette.success,
                        badge: AnimatedProgressRing(
                          progress: 0.80,
                          label: '80%',
                          size: 46,
                          strokeWidth: 4.5,
                          color: palette.success,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: w,
                      child: StatMetricCard(
                        title: 'Brand Logo Mark',
                        value: 'Vector UI',
                        subtitle: 'Scalable CustomPainter crest',
                        icon: Icons.token_rounded,
                        accentColor: palette.cyan,
                        badge: const AssessFlowLogoMark(
                          size: 44,
                          elevated: false,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),
            const SectionHeader(
              title: 'Search & Input Fields',
              subtitle: 'Rounded search field and Material 3 form inputs',
            ),
            const SizedBox(height: 12),
            AssessFlowCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AssessFlowSearchField(
                    onChanged: (value) => setState(() => _searchQuery = value),
                  ),
                  if (_searchQuery.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Filter query: "$_searchQuery"',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthReadinessTab extends StatefulWidget {
  const _AuthReadinessTab();

  @override
  State<_AuthReadinessTab> createState() => _AuthReadinessTabState();
}

class _AuthReadinessTabState extends State<_AuthReadinessTab> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateOnly() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Input format verified. Backend login & JWT session sync start in Phase 2.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: ResponsiveContainer(
        maxWidth: 560,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AssessFlowCard(
              backgroundColor: palette.primaryBlue.withValues(
                alpha: context.isDarkMode ? 0.16 : 0.08,
              ),
              borderColor: palette.primaryBlue.withValues(alpha: 0.25),
              showShadow: false,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: palette.primaryBlue,
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Authentication Connects in Phase 2',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: palette.textPrimary,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Per Phase 1 requirements, no fake login or hardcoded credentials are enabled. This screen verifies our mobile form inputs and validation rules.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            AssessFlowCard(
              padding: const EdgeInsets.all(22),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AssessFlowBrandLockup(logoSize: 42),
                    const SizedBox(height: 20),
                    Text(
                      'Institutional Sign-In Form',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Server-verified Admin, HOD, Teacher & Student access',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    AssessFlowTextField(
                      controller: _emailController,
                      label: 'Institutional Email',
                      hintText: 'name@assessflow.edu',
                      prefixIcon: Icons.alternate_email_rounded,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (v) {
                        final value = (v ?? '').trim();
                        if (value.isEmpty) {
                          return 'Please enter your institutional email';
                        }
                        if (!value.contains('@') || !value.contains('.')) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    AssessFlowTextField(
                      controller: _passwordController,
                      label: 'Password',
                      hintText: 'Enter your password',
                      prefixIcon: Icons.lock_outline_rounded,
                      obscureText: true,
                      enablePasswordToggle: true,
                      textInputAction: TextInputAction.done,
                      validator: (v) {
                        if ((v ?? '').length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 22),
                    AssessFlowPrimaryButton(
                      label: 'Validate Inputs (Phase 1 Preview)',
                      icon: Icons.check_rounded,
                      onPressed: _validateOnly,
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
