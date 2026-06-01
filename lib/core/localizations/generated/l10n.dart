// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Al Jeel Al Sa'ed`
  String get app_name {
    return Intl.message(
      'Al Jeel Al Sa\'ed',
      name: 'app_name',
      desc: '',
      args: [],
    );
  }

  /// `Learn, Compete, Excel`
  String get app_tagline {
    return Intl.message(
      'Learn, Compete, Excel',
      name: 'app_tagline',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Get Started`
  String get get_started {
    return Intl.message('Get Started', name: 'get_started', desc: '', args: []);
  }

  /// `Learn Your Way`
  String get onboarding_title_1 {
    return Intl.message(
      'Learn Your Way',
      name: 'onboarding_title_1',
      desc: '',
      args: [],
    );
  }

  /// `Choose from hundreds of educational courses designed just for you`
  String get onboarding_subtitle_1 {
    return Intl.message(
      'Choose from hundreds of educational courses designed just for you',
      name: 'onboarding_subtitle_1',
      desc: '',
      args: [],
    );
  }

  /// `Expert Teachers`
  String get onboarding_title_2 {
    return Intl.message(
      'Expert Teachers',
      name: 'onboarding_title_2',
      desc: '',
      args: [],
    );
  }

  /// `Top teachers in all subjects, right at your fingertips`
  String get onboarding_subtitle_2 {
    return Intl.message(
      'Top teachers in all subjects, right at your fingertips',
      name: 'onboarding_subtitle_2',
      desc: '',
      args: [],
    );
  }

  /// `Mental Math Competitions`
  String get onboarding_title_3 {
    return Intl.message(
      'Mental Math Competitions',
      name: 'onboarding_title_3',
      desc: '',
      args: [],
    );
  }

  /// `Sharpen your mind and compete in global competitions from your phone`
  String get onboarding_subtitle_3 {
    return Intl.message(
      'Sharpen your mind and compete in global competitions from your phone',
      name: 'onboarding_subtitle_3',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get sign_in {
    return Intl.message('Sign In', name: 'sign_in', desc: '', args: []);
  }

  /// `Sign Up`
  String get sign_up {
    return Intl.message('Sign Up', name: 'sign_up', desc: '', args: []);
  }

  /// `Email`
  String get email_hint {
    return Intl.message('Email', name: 'email_hint', desc: '', args: []);
  }

  /// `Password`
  String get password_hint {
    return Intl.message('Password', name: 'password_hint', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? `
  String get no_account {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'no_account',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get have_account {
    return Intl.message(
      'Already have an account? ',
      name: 'have_account',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
