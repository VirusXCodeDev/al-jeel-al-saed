class OnboardingState {
  final int currentIndex;
  const OnboardingState({this.currentIndex = 0});

  OnboardingState copyWith({int? currentIndex}) =>
      OnboardingState(currentIndex: currentIndex ?? this.currentIndex);
}
