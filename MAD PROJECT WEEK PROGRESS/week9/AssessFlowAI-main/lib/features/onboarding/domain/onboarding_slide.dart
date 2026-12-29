import 'package:material_ui/material_ui.dart';
import '../../../app/theme/app_colors.dart';

/// Immutable model representing a single onboarding screen.
class OnboardingSlide {
  const OnboardingSlide({
    required this.index,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.highlights,
    required this.accentColor,
  });

  final int index;
  final String eyebrow;
  final String title;
  final String description;
  final List<String> highlights;
  final Color accentColor;
}

const List<OnboardingSlide> assessFlowOnboardingSlides = [
  OnboardingSlide(
    index: 0,
    eyebrow: 'UNIFIED ACADEMIC WORKSPACE',
    title: 'Your Academic Journey, Simplified.',
    description:
        'Bring attendance, assignments, online quizzes, digital lab records, and verified certificates into one calm, role-aware mobile workspace.',
    highlights: [
      'AR2025 Course & Credit Structure',
      'Deadlines, Labs & Assessments Unified',
    ],
    accentColor: AppColors.primaryBlue,
  ),
  OnboardingSlide(
    index: 1,
    eyebrow: 'TRANSPARENT TELEMETRY',
    title: 'Understand Your Performance.',
    description:
        'Track the 80% AR2025 attendance eligibility gate, inspect 40-mark continuous assessment components, and spot subject trends early.',
    highlights: [
      '80% AR2025 Attendance Gate Tracking',
      '40-Mark Breakdown & Trend Analytics',
    ],
    accentColor: AppColors.success,
  ),
  OnboardingSlide(
    index: 2,
    eyebrow: 'ASK ASSESSFLOW INTELLIGENCE',
    title: 'Discover Your Potential with AI.',
    description:
        'Move from raw marks to actionable clarity with Ask AssessFlow—personalized study focus, rubric feedback, and explainable risk guidance.',
    highlights: [
      'Data-Grounded Study Recommendations',
      'Provisional AI Lab Evaluation Assist',
    ],
    accentColor: AppColors.electricCyan,
  ),
];
