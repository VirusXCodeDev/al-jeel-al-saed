import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/theme_service.dart';

class ThemeState {
  final bool isDarkMode;
  const ThemeState(this.isDarkMode);
}

class ThemeCubit extends Cubit<ThemeState> {
  final ThemeService _service;

  ThemeCubit(this._service) : super(const ThemeState(false)) {
    _load();
  }

  Future<void> _load() async {
    final isDark = await _service.isDarkMode();
    emit(ThemeState(isDark));
  }

  Future<void> toggle() async {
    final newMode = !state.isDarkMode;
    emit(ThemeState(newMode));
    await _service.setThemeMode(newMode);
  }

  Future<void> setDark(bool isDark) async {
    if (state.isDarkMode != isDark) {
      emit(ThemeState(isDark));
      await _service.setThemeMode(isDark);
    }
  }
}
