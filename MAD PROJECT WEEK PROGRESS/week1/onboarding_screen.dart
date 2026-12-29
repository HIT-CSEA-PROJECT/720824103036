import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/storage/preferences_service.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/onboarding_slide.dart';
import 'widgets/onboarding_illustrations.dart';

/// Three-screen interactive onboarding introducing AssessFlowAI's core pillars.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    await ref.read(preferencesServiceProvider).setOnboardingCompleted(true);
    if (!mounted) return;
    context.go(AppRoutes.login);
  }

  void _nextPage() {
    if (_currentPage < assessFlowOnboardingSlides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 340),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final total = assessFlowOnboardingSlides.length;
    final isLast = _currentPage == total - 1;
    final isWide = Responsive.isTabletOrLarger(context) ||
        Responsive.isLandscape(context);

    final isDark = context.isDarkMode;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
        child: Column(
          children: [
            // Top bar: Brand + Step Pill + Skip
            Padding(
              padding: EdgeInsets.fromLTRB(
                Responsive.horizontalPadding(context),
                12,
                Responsive.horizontalPadding(context),
                8,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: AssessFlowBrandLockup(
                      logoSize: 38,
                      showTagline: false,
                    ),
                  ),
                  StatusBadge(
                    label: '${_currentPage + 1} of $total',
                    tone: BadgeTone.primary,
                    compact: true,
                  ),
                  const SizedBox(width: 8),
                  if (!isLast)
                    TextButton(
                      onPressed: _completeOnboarding,
                      child: const Text('Skip'),
                    ),
                ],
              ),
            ),

            // Pager Area
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: total,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final slide = assessFlowOnboardingSlides[index];
                  return isWide
                      ? _WideSlideLayout(slide: slide)
                      : _PortraitSlideLayout(slide: slide);
                },
              ),
            ),

            // Bottom Controls: Indicators + Back/Next or Get Started
            Container(
              padding: EdgeInsets.fromLTRB(
                Responsive.horizontalPadding(context),
                12,
                Responsive.horizontalPadding(context),
                20,
              ),
              decoration: BoxDecoration(
                color: palette.background,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(total, (index) {
                        final active = index == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: active
                                ? palette.primaryBlue
                                : palette.border,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        if (_currentPage > 0) ...[
                          AssessFlowSecondaryButton(
                            label: 'Back',
                            icon: Icons.arrow_back_rounded,
                            outlined: true,
                            onPressed: _previousPage,
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: AssessFlowPrimaryButton(
                            label: isLast ? 'Get Started' : 'Next',
                            trailingIcon: isLast
                                ? Icons.rocket_launch_rounded
                                : Icons.arrow_forward_rounded,
                            onPressed: _nextPage,
                          ),
                        ),
                      ],
                    ),
                  ],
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

class _PortraitSlideLayout extends StatelessWidget {
  const _PortraitSlideLayout({required this.slide});

  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 5,
            child: OnboardingIllustration(slideIndex: slide.index),
          ),
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: _SlideCopyBlock(slide: slide, palette: palette),
            ),
          ),
        ],
      ),
    );
  }
}

class _WideSlideLayout extends StatelessWidget {
  const _WideSlideLayout({required this.slide});

  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return ResponsiveContainer(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 5,
            child: OnboardingIllustration(slideIndex: slide.index),
          ),
          const SizedBox(width: 28),
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: _SlideCopyBlock(slide: slide, palette: palette),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlideCopyBlock extends StatelessWidget {
  const _SlideCopyBlock({
    required this.slide,
    required this.palette,
  });

  final OnboardingSlide slide;
  final AssessFlowPalette palette;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusBadge(
          label: slide.eyebrow,
          tone: slide.index == 1
              ? BadgeTone.success
              : slide.index == 2
                  ? BadgeTone.cyan
                  : BadgeTone.primary,
          compact: true,
        ),
        const SizedBox(height: 14),
        Text(
          slide.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: palette.textPrimary,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          slide.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: palette.textSecondary,
                height: 1.5,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: slide.highlights
              .map(
                (point) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: palette.cardSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: palette.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 15,
                        color: slide.accentColor,
                      ),
                      const SizedBox(width: 7),
                      Flexible(
                        child: Text(
                          point,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: palette.textPrimary,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
