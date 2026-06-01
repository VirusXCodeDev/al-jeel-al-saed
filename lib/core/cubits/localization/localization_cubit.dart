import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/localization_service.dart';

class LocalizationCubit extends Cubit<Locale> {
  final LocalizationService _service;

  LocalizationCubit(this._service) : super(const Locale('ar')) {
    _load();
  }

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
