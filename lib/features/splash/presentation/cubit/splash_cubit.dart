import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cache_helper.dart';
import '../../../../core/services/secure_storage_service.dart';
import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  Future<void> init() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!CacheHelper.hasSeenOnboarding()) {
      emit(SplashNavigateToOnboarding());
      return;
    }

    if (!CacheHelper.hasSeenPermissionsScreen()) {
      emit(SplashNavigateToPermissions());
      return;
    }

    final hasToken = await SecureStorageService.hasToken();
    if (hasToken) {
      emit(SplashNavigateToHome());
    } else {
      emit(SplashNavigateToAuth());
    }
  }
}
