import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../core/localizations/generated/l10n.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import '../widgets/onboarding_page_widget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bgCtrl;
  late final Animation<double> _headerFade;

  // Gradient colors per page index
  static const _gradients = [
    [Color(0xFFEEF0FF), Color(0xFFF8F9FF)],
    [Color(0xFFEAF4FF), Color(0xFFF5FBFF)],
    [Color(0xFFEDF5F0), Color(0xFFF6FDFB)],
  ];

  @override
  void initState() {
    super.initState();
    _bgCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _headerFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bgCtrl, curve: Curves.easeOut),
    );
    _bgCtrl.forward();
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final l = S.of(context);
    final pages = cubit.getPages(context);

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final idx = state.currentIndex.clamp(0, _gradients.length - 1);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: _gradients[idx],
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Column(
                children: [
                  // Header row — skip button
                  FadeTransition(
                    opacity: _headerFade,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      child: Align(
                        alignment: AlignmentDirectional.topEnd,
                        child: _SkipButton(
                          onTap: () => _done(context, cubit),
                          label: l.skip,
                        ),
                      ),
                    ),
                  ),
                  // Pages
                  Expanded(
                    child: PageView.builder(
                      controller: cubit.pageController,
                      itemCount: pages.length,
                      onPageChanged: cubit.onPageChanged,
                      itemBuilder: (_, i) =>
                          OnboardingPageWidget(page: pages[i]),
                    ),
                  ),
                  // Bottom controls
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 36),
                    child: Column(
                      children: [
                        SmoothPageIndicator(
                          controller: cubit.pageController,
                          count: pages.length,
                          effect: const ExpandingDotsEffect(
                            activeDotColor: AppColors.primary,
                            dotColor: AppColors.strokeColor,
                            dotHeight: 8,
                            dotWidth: 8,
                            expansionFactor: 3.5,
                            spacing: 5,
                          ),
                        ),
                        const SizedBox(height: 28),
                        _NextButton(
                          isLast: state.currentIndex == pages.length - 1,
                          onTap: () => cubit.nextPage(
                            pages.length,
                            () => _done(context, cubit),
                          ),
                          labelNext: l.next,
                          labelStart: l.get_started,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _done(BuildContext context, OnboardingCubit cubit) async {
    await cubit.complete();
    if (context.mounted) context.go(AppRoutes.permissions);
  }
}

class _SkipButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  const _SkipButton({required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.strokeColor.withValues(alpha: 0.4)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            color: AppColors.descriptionColor,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _NextButton extends StatefulWidget {
  final bool isLast;
  final VoidCallback onTap;
  final String labelNext;
  final String labelStart;
  const _NextButton({
    required this.isLast,
    required this.onTap,
    required this.labelNext,
    required this.labelStart,
  });

  @override
  State<_NextButton> createState() => _NextButtonState();
}

class _NextButtonState extends State<_NextButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _scale = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: widget.onTap,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              widget.isLast ? widget.labelStart : widget.labelNext,
              key: ValueKey(widget.isLast),
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
