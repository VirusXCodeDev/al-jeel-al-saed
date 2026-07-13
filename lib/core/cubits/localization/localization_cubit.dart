import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/localization_service.dart';

class AppLanguage {
  final String code;
  final String name;
  final String nativeName;
  final String flag;
  final TextDirection textDirection;

  const AppLanguage({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
    required this.textDirection,
  });
}

class LocalizationCubit extends Cubit<Locale> {
  final LocalizationService _service;

  LocalizationCubit(this._service) : super(const Locale('ar')) {
    _load();
  }

  static const supportedLanguages = <AppLanguage>[
    AppLanguage(
      code: 'ar',
      name: 'عربي أردني',
      nativeName: 'العربية',
      flag: '🇯🇴',
      textDirection: TextDirection.rtl,
    ),
    AppLanguage(
      code: 'en',
      name: 'English',
      nativeName: 'English',
      flag: '🇬🇧',
      textDirection: TextDirection.ltr,
    ),
    AppLanguage(
      code: 'de',
      name: 'Deutsch',
      nativeName: 'Deutsch',
      flag: '🇩🇪',
      textDirection: TextDirection.ltr,
    ),
    AppLanguage(
      code: 'fr',
      name: 'Français',
      nativeName: 'Français',
      flag: '🇫🇷',
      textDirection: TextDirection.ltr,
    ),
  ];

  AppLanguage get currentLanguage => supportedLanguages.firstWhere(
        (l) => l.code == state.languageCode,
        orElse: () => supportedLanguages.first,
      );

  Future<void> _load() async {
    final code = await _service.getLanguage();
    emit(Locale(code));
  }

  Future<void> changeLanguage(String languageCode) async {
    if (state.languageCode != languageCode) {
      emit(Locale(languageCode));
      await _service.setLanguage(languageCode);
    }
  }

  bool get isArabic => state.languageCode == 'ar';
}
