import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cache_helper.dart';
import '../../../../core/utils/images.dart';
import '../../../../core/localizations/generated/l10n.dart';
import '../../data/models/onboarding_model.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState());

  final PageController pageController = PageController();

  List<OnboardingModel> getPages(BuildContext context) {
    final l = S.of(context);
    return [
      OnboardingModel(
        title: l.onboarding_title_1,
        subtitle: l.onboarding_subtitle_1,
        imagePath: AppImages.onboarding1,
      ),
      OnboardingModel(
        title: l.onboarding_title_2,
        subtitle: l.onboarding_subtitle_2,
        imagePath: AppImages.onboarding2,
      ),
      OnboardingModel(
        title: l.onboarding_title_3,
        subtitle: l.onboarding_subtitle_3,
        imagePath: AppImages.onboarding3,
      ),
    ];
  }

  void nextPage(int totalPages, VoidCallback onDone) {
    if (state.currentIndex < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      onDone();
    }
  }

  void onPageChanged(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> complete() async {
    await CacheHelper.setHasSeenOnboarding(true);
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
