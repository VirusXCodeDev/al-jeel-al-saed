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

  /// `Required`
  String get common_required {
    return Intl.message(
      'Required',
      name: 'common_required',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get common_cancel {
    return Intl.message('Cancel', name: 'common_cancel', desc: '', args: []);
  }

  /// `Confirm`
  String get common_confirm {
    return Intl.message('Confirm', name: 'common_confirm', desc: '', args: []);
  }

  /// `Save`
  String get common_save {
    return Intl.message('Save', name: 'common_save', desc: '', args: []);
  }

  /// `Retry`
  String get common_retry {
    return Intl.message('Retry', name: 'common_retry', desc: '', args: []);
  }

  /// `Or`
  String get common_or {
    return Intl.message('Or', name: 'common_or', desc: '', args: []);
  }

  /// `Free`
  String get common_free {
    return Intl.message('Free', name: 'common_free', desc: '', args: []);
  }

  /// `Yes`
  String get common_yes {
    return Intl.message('Yes', name: 'common_yes', desc: '', args: []);
  }

  /// `No`
  String get common_no {
    return Intl.message('No', name: 'common_no', desc: '', args: []);
  }

  /// `View All`
  String get common_view_all {
    return Intl.message(
      'View All',
      name: 'common_view_all',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get common_add {
    return Intl.message('Add', name: 'common_add', desc: '', args: []);
  }

  /// `Back`
  String get common_back {
    return Intl.message('Back', name: 'common_back', desc: '', args: []);
  }

  /// `Loading...`
  String get common_loading {
    return Intl.message(
      'Loading...',
      name: 'common_loading',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred, please try again`
  String get common_error_generic {
    return Intl.message(
      'An error occurred, please try again',
      name: 'common_error_generic',
      desc: '',
      args: [],
    );
  }

  /// `Welcome`
  String get auth_entry_welcome {
    return Intl.message(
      'Welcome',
      name: 'auth_entry_welcome',
      desc: '',
      args: [],
    );
  }

  /// `Choose a way to continue`
  String get auth_entry_choose_method {
    return Intl.message(
      'Choose a way to continue',
      name: 'auth_entry_choose_method',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Phone`
  String get auth_entry_phone_title {
    return Intl.message(
      'Sign in with Phone',
      name: 'auth_entry_phone_title',
      desc: '',
      args: [],
    );
  }

  /// `Quick confirmation via SMS`
  String get auth_entry_phone_subtitle {
    return Intl.message(
      'Quick confirmation via SMS',
      name: 'auth_entry_phone_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Email`
  String get auth_entry_email_title {
    return Intl.message(
      'Sign in with Email',
      name: 'auth_entry_email_title',
      desc: '',
      args: [],
    );
  }

  /// `Use email and password`
  String get auth_entry_email_subtitle {
    return Intl.message(
      'Use email and password',
      name: 'auth_entry_email_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Create New Account`
  String get auth_entry_register_title {
    return Intl.message(
      'Create New Account',
      name: 'auth_entry_register_title',
      desc: '',
      args: [],
    );
  }

  /// `Join us and start your learning journey`
  String get auth_entry_register_subtitle {
    return Intl.message(
      'Join us and start your learning journey',
      name: 'auth_entry_register_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get auth_method_title {
    return Intl.message(
      'Create Account',
      name: 'auth_method_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose a registration method`
  String get auth_method_subtitle {
    return Intl.message(
      'Choose a registration method',
      name: 'auth_method_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Register with Phone`
  String get auth_method_phone_title {
    return Intl.message(
      'Register with Phone',
      name: 'auth_method_phone_title',
      desc: '',
      args: [],
    );
  }

  /// `Register with Email`
  String get auth_method_email_title {
    return Intl.message(
      'Register with Email',
      name: 'auth_method_email_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose Account Type`
  String get account_type_title {
    return Intl.message(
      'Choose Account Type',
      name: 'account_type_title',
      desc: '',
      args: [],
    );
  }

  /// `Driver`
  String get account_type_driver {
    return Intl.message(
      'Driver',
      name: 'account_type_driver',
      desc: '',
      args: [],
    );
  }

  /// `Safe student transportation`
  String get account_type_driver_subtitle {
    return Intl.message(
      'Safe student transportation',
      name: 'account_type_driver_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Student`
  String get account_type_student {
    return Intl.message(
      'Student',
      name: 'account_type_student',
      desc: '',
      args: [],
    );
  }

  /// `Smart learning journey`
  String get account_type_student_subtitle {
    return Intl.message(
      'Smart learning journey',
      name: 'account_type_student_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get login_welcome_back {
    return Intl.message(
      'Welcome Back',
      name: 'login_welcome_back',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to continue`
  String get login_subtitle {
    return Intl.message(
      'Sign in to continue',
      name: 'login_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `example@gmail.com`
  String get login_email_hint {
    return Intl.message(
      'example@gmail.com',
      name: 'login_email_hint',
      desc: '',
      args: [],
    );
  }

  /// `••••••••`
  String get login_password_placeholder {
    return Intl.message(
      '••••••••',
      name: 'login_password_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Phone`
  String get login_with_phone {
    return Intl.message(
      'Sign in with Phone',
      name: 'login_with_phone',
      desc: '',
      args: [],
    );
  }

  /// `Please sign in manually once to re-enable biometrics`
  String get login_biometric_prompt {
    return Intl.message(
      'Please sign in manually once to re-enable biometrics',
      name: 'login_biometric_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Please sign in manually once to re-link biometrics`
  String get login_biometric_re_link {
    return Intl.message(
      'Please sign in manually once to re-link biometrics',
      name: 'login_biometric_re_link',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number to receive a verification code`
  String get phone_login_subtitle {
    return Intl.message(
      'Enter your phone number to receive a verification code',
      name: 'phone_login_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phone_login_label {
    return Intl.message(
      'Phone Number',
      name: 'phone_login_label',
      desc: '',
      args: [],
    );
  }

  /// `07*********`
  String get phone_login_hint {
    return Intl.message(
      '07*********',
      name: 'phone_login_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send Verification Code`
  String get phone_login_send_code {
    return Intl.message(
      'Send Verification Code',
      name: 'phone_login_send_code',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Email`
  String get phone_login_with_email {
    return Intl.message(
      'Sign in with Email',
      name: 'phone_login_with_email',
      desc: '',
      args: [],
    );
  }

  /// `Verify Code`
  String get otp_title {
    return Intl.message('Verify Code', name: 'otp_title', desc: '', args: []);
  }

  /// `Enter the code sent to {phoneNumber}`
  String otp_subtitle(String phoneNumber) {
    return Intl.message(
      'Enter the code sent to $phoneNumber',
      name: 'otp_subtitle',
      desc: '',
      args: [phoneNumber],
    );
  }

  /// `Didn't receive the code? `
  String get otp_no_code {
    return Intl.message(
      'Didn\'t receive the code? ',
      name: 'otp_no_code',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get otp_resend {
    return Intl.message('Resend', name: 'otp_resend', desc: '', args: []);
  }

  /// `Verify`
  String get otp_verify {
    return Intl.message('Verify', name: 'otp_verify', desc: '', args: []);
  }

  /// `Code resent successfully`
  String get otp_resent {
    return Intl.message(
      'Code resent successfully',
      name: 'otp_resent',
      desc: '',
      args: [],
    );
  }

  /// `Create New Account`
  String get signup_title {
    return Intl.message(
      'Create New Account',
      name: 'signup_title',
      desc: '',
      args: [],
    );
  }

  /// `Join us and start your learning journey`
  String get signup_subtitle {
    return Intl.message(
      'Join us and start your learning journey',
      name: 'signup_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get signup_full_name_label {
    return Intl.message(
      'Full Name',
      name: 'signup_full_name_label',
      desc: '',
      args: [],
    );
  }

  /// `John Doe`
  String get signup_full_name_hint {
    return Intl.message(
      'John Doe',
      name: 'signup_full_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `07*********`
  String get signup_phone_hint {
    return Intl.message(
      '07*********',
      name: 'signup_phone_hint',
      desc: '',
      args: [],
    );
  }

  /// `Must be at least 8 characters`
  String get signup_password_min_length {
    return Intl.message(
      'Must be at least 8 characters',
      name: 'signup_password_min_length',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get signup_confirm_password_label {
    return Intl.message(
      'Confirm Password',
      name: 'signup_confirm_password_label',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get signup_password_mismatch {
    return Intl.message(
      'Passwords do not match',
      name: 'signup_password_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the `
  String get signup_terms_agree {
    return Intl.message(
      'I agree to the ',
      name: 'signup_terms_agree',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions`
  String get signup_terms {
    return Intl.message(
      'Terms and Conditions',
      name: 'signup_terms',
      desc: '',
      args: [],
    );
  }

  /// ` and `
  String get signup_and {
    return Intl.message(' and ', name: 'signup_and', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get signup_privacy {
    return Intl.message(
      'Privacy Policy',
      name: 'signup_privacy',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signup_button {
    return Intl.message('Sign Up', name: 'signup_button', desc: '', args: []);
  }

  /// `Success`
  String get signup_success_title {
    return Intl.message(
      'Success',
      name: 'signup_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? `
  String get signup_have_account {
    return Intl.message(
      'Already have an account? ',
      name: 'signup_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signup_login_link {
    return Intl.message(
      'Sign In',
      name: 'signup_login_link',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email and we'll send you a password reset link`
  String get forgot_password_subtitle {
    return Intl.message(
      'Enter your email and we\'ll send you a password reset link',
      name: 'forgot_password_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Send Link`
  String get forgot_password_send {
    return Intl.message(
      'Send Link',
      name: 'forgot_password_send',
      desc: '',
      args: [],
    );
  }

  /// `Password reset link sent`
  String get forgot_password_sent {
    return Intl.message(
      'Password reset link sent',
      name: 'forgot_password_sent',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset_password_title {
    return Intl.message(
      'Reset Password',
      name: 'reset_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter your new password`
  String get reset_password_subtitle {
    return Intl.message(
      'Enter your new password',
      name: 'reset_password_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get reset_password_new_label {
    return Intl.message(
      'New Password',
      name: 'reset_password_new_label',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters required`
  String get reset_password_min_length {
    return Intl.message(
      'At least 8 characters required',
      name: 'reset_password_min_length',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get reset_password_confirm {
    return Intl.message(
      'Confirm',
      name: 'reset_password_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Hello`
  String get home_greeting {
    return Intl.message('Hello', name: 'home_greeting', desc: '', args: []);
  }

  /// `Let's start learning, exciting lessons await you today!`
  String get home_learning_prompt {
    return Intl.message(
      'Let\'s start learning, exciting lessons await you today!',
      name: 'home_learning_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Search for your school...`
  String get home_search_placeholder {
    return Intl.message(
      'Search for your school...',
      name: 'home_search_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Subjects`
  String get home_subjects_section {
    return Intl.message(
      'Subjects',
      name: 'home_subjects_section',
      desc: '',
      args: [],
    );
  }

  /// `Today's Trip`
  String get home_today_trip {
    return Intl.message(
      'Today\'s Trip',
      name: 'home_today_trip',
      desc: '',
      args: [],
    );
  }

  /// `Suggested Courses`
  String get home_suggested_courses {
    return Intl.message(
      'Suggested Courses',
      name: 'home_suggested_courses',
      desc: '',
      args: [],
    );
  }

  /// `The bus is on its way`
  String get home_bus_title {
    return Intl.message(
      'The bus is on its way',
      name: 'home_bus_title',
      desc: '',
      args: [],
    );
  }

  /// `Arriving in `
  String get home_bus_eta_prefix {
    return Intl.message(
      'Arriving in ',
      name: 'home_bus_eta_prefix',
      desc: '',
      args: [],
    );
  }

  /// `Track Trip`
  String get home_track_trip {
    return Intl.message(
      'Track Trip',
      name: 'home_track_trip',
      desc: '',
      args: [],
    );
  }

  /// `No bus assigned to you`
  String get home_bus_no_bus {
    return Intl.message(
      'No bus assigned to you',
      name: 'home_bus_no_bus',
      desc: '',
      args: [],
    );
  }

  /// `No active trip right now`
  String get home_bus_no_trip {
    return Intl.message(
      'No active trip right now',
      name: 'home_bus_no_trip',
      desc: '',
      args: [],
    );
  }

  /// `Bus is arriving!`
  String get home_bus_arriving {
    return Intl.message(
      'Bus is arriving!',
      name: 'home_bus_arriving',
      desc: '',
      args: [],
    );
  }

  /// `You have boarded the bus`
  String get home_bus_picked_up {
    return Intl.message(
      'You have boarded the bus',
      name: 'home_bus_picked_up',
      desc: '',
      args: [],
    );
  }

  /// `{min} min`
  String home_bus_eta_minutes(Object min) {
    return Intl.message(
      '$min min',
      name: 'home_bus_eta_minutes',
      desc: '',
      args: [min],
    );
  }

  /// `Driver`
  String get home_bus_driver {
    return Intl.message('Driver', name: 'home_bus_driver', desc: '', args: []);
  }

  /// `Bus No.`
  String get home_bus_number {
    return Intl.message('Bus No.', name: 'home_bus_number', desc: '', args: []);
  }

  /// `Reconnecting...`
  String get home_bus_reconnecting {
    return Intl.message(
      'Reconnecting...',
      name: 'home_bus_reconnecting',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home_nav_home {
    return Intl.message('Home', name: 'home_nav_home', desc: '', args: []);
  }

  /// `Trips`
  String get home_nav_trips {
    return Intl.message('Trips', name: 'home_nav_trips', desc: '', args: []);
  }

  /// `Account`
  String get home_nav_account {
    return Intl.message(
      'Account',
      name: 'home_nav_account',
      desc: '',
      args: [],
    );
  }

  /// `My Courses`
  String get home_nav_my_courses {
    return Intl.message(
      'My Courses',
      name: 'home_nav_my_courses',
      desc: '',
      args: [],
    );
  }

  /// `Mental Math`
  String get home_nav_mental_math {
    return Intl.message(
      'Mental Math',
      name: 'home_nav_mental_math',
      desc: '',
      args: [],
    );
  }

  /// `Quick Biometric Login`
  String get home_biometric_title {
    return Intl.message(
      'Quick Biometric Login',
      name: 'home_biometric_title',
      desc: '',
      args: [],
    );
  }

  /// `Enable fingerprint or Face ID for quick access to your account without entering your password each time.`
  String get home_biometric_description {
    return Intl.message(
      'Enable fingerprint or Face ID for quick access to your account without entering your password each time.',
      name: 'home_biometric_description',
      desc: '',
      args: [],
    );
  }

  /// `Enable Now`
  String get home_biometric_enable {
    return Intl.message(
      'Enable Now',
      name: 'home_biometric_enable',
      desc: '',
      args: [],
    );
  }

  /// `Not Now`
  String get home_biometric_later {
    return Intl.message(
      'Not Now',
      name: 'home_biometric_later',
      desc: '',
      args: [],
    );
  }

  /// `Fingerprint`
  String get home_biometric_fingerprint {
    return Intl.message(
      'Fingerprint',
      name: 'home_biometric_fingerprint',
      desc: '',
      args: [],
    );
  }

  /// `Face ID`
  String get home_biometric_faceid {
    return Intl.message(
      'Face ID',
      name: 'home_biometric_faceid',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your identity to enable biometric login`
  String get home_biometric_auth_reason {
    return Intl.message(
      'Confirm your identity to enable biometric login',
      name: 'home_biometric_auth_reason',
      desc: '',
      args: [],
    );
  }

  /// `Courses`
  String get courses_title {
    return Intl.message('Courses', name: 'courses_title', desc: '', args: []);
  }

  /// `Overview`
  String get course_details_tab_overview {
    return Intl.message(
      'Overview',
      name: 'course_details_tab_overview',
      desc: '',
      args: [],
    );
  }

  /// `Curriculum`
  String get course_details_tab_curriculum {
    return Intl.message(
      'Curriculum',
      name: 'course_details_tab_curriculum',
      desc: '',
      args: [],
    );
  }

  /// `Reviews`
  String get course_details_tab_reviews {
    return Intl.message(
      'Reviews',
      name: 'course_details_tab_reviews',
      desc: '',
      args: [],
    );
  }

  /// `About Course`
  String get course_details_about {
    return Intl.message(
      'About Course',
      name: 'course_details_about',
      desc: '',
      args: [],
    );
  }

  /// `What You'll Learn`
  String get course_details_what_learn {
    return Intl.message(
      'What You\'ll Learn',
      name: 'course_details_what_learn',
      desc: '',
      args: [],
    );
  }

  /// `Course Includes`
  String get course_details_includes {
    return Intl.message(
      'Course Includes',
      name: 'course_details_includes',
      desc: '',
      args: [],
    );
  }

  /// `{count} students`
  String course_details_students_stat(String count) {
    return Intl.message(
      '$count students',
      name: 'course_details_students_stat',
      desc: '',
      args: [count],
    );
  }

  /// `{count} lessons`
  String course_details_lessons_stat(String count) {
    return Intl.message(
      '$count lessons',
      name: 'course_details_lessons_stat',
      desc: '',
      args: [count],
    );
  }

  /// `No content yet`
  String get course_details_no_content {
    return Intl.message(
      'No content yet',
      name: 'course_details_no_content',
      desc: '',
      args: [],
    );
  }

  /// `View Full Curriculum`
  String get course_details_view_all_curriculum {
    return Intl.message(
      'View Full Curriculum',
      name: 'course_details_view_all_curriculum',
      desc: '',
      args: [],
    );
  }

  /// `No lessons`
  String get course_details_no_lessons {
    return Intl.message(
      'No lessons',
      name: 'course_details_no_lessons',
      desc: '',
      args: [],
    );
  }

  /// `No reviews yet`
  String get course_details_no_reviews {
    return Intl.message(
      'No reviews yet',
      name: 'course_details_no_reviews',
      desc: '',
      args: [],
    );
  }

  /// `Add Review`
  String get course_details_add_review {
    return Intl.message(
      'Add Review',
      name: 'course_details_add_review',
      desc: '',
      args: [],
    );
  }

  /// `Write here...`
  String get course_details_review_hint {
    return Intl.message(
      'Write here...',
      name: 'course_details_review_hint',
      desc: '',
      args: [],
    );
  }

  /// `Your review was submitted`
  String get course_details_review_sent {
    return Intl.message(
      'Your review was submitted',
      name: 'course_details_review_sent',
      desc: '',
      args: [],
    );
  }

  /// `{count} reviews`
  String course_details_reviews_stat(String count) {
    return Intl.message(
      '$count reviews',
      name: 'course_details_reviews_stat',
      desc: '',
      args: [count],
    );
  }

  /// `Enroll for Free`
  String get course_details_free_enroll {
    return Intl.message(
      'Enroll for Free',
      name: 'course_details_free_enroll',
      desc: '',
      args: [],
    );
  }

  /// `Continue Learning`
  String get course_details_continue_learning {
    return Intl.message(
      'Continue Learning',
      name: 'course_details_continue_learning',
      desc: '',
      args: [],
    );
  }

  /// `Buy Course`
  String get course_details_buy {
    return Intl.message(
      'Buy Course',
      name: 'course_details_buy',
      desc: '',
      args: [],
    );
  }

  /// `Your Rating`
  String get course_details_your_rating {
    return Intl.message(
      'Your Rating',
      name: 'course_details_your_rating',
      desc: '',
      args: [],
    );
  }

  /// `All Reviews`
  String get course_details_all_reviews {
    return Intl.message(
      'All Reviews',
      name: 'course_details_all_reviews',
      desc: '',
      args: [],
    );
  }

  /// `Update Review`
  String get course_details_update_review {
    return Intl.message(
      'Update Review',
      name: 'course_details_update_review',
      desc: '',
      args: [],
    );
  }

  /// `Delete Review`
  String get course_details_delete_review {
    return Intl.message(
      'Delete Review',
      name: 'course_details_delete_review',
      desc: '',
      args: [],
    );
  }

  /// `Please select a star rating first`
  String get course_details_rating_required {
    return Intl.message(
      'Please select a star rating first',
      name: 'course_details_rating_required',
      desc: '',
      args: [],
    );
  }

  /// `Delete your review?`
  String get course_details_delete_confirm {
    return Intl.message(
      'Delete your review?',
      name: 'course_details_delete_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Your review was deleted`
  String get course_details_review_deleted {
    return Intl.message(
      'Your review was deleted',
      name: 'course_details_review_deleted',
      desc: '',
      args: [],
    );
  }

  /// `Your review was updated`
  String get course_details_review_updated {
    return Intl.message(
      'Your review was updated',
      name: 'course_details_review_updated',
      desc: '',
      args: [],
    );
  }

  /// `My Courses`
  String get my_courses_title {
    return Intl.message(
      'My Courses',
      name: 'my_courses_title',
      desc: '',
      args: [],
    );
  }

  /// `Track your study progress in courses`
  String get my_courses_subtitle {
    return Intl.message(
      'Track your study progress in courses',
      name: 'my_courses_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get my_courses_in_progress {
    return Intl.message(
      'In Progress',
      name: 'my_courses_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get my_courses_completed {
    return Intl.message(
      'Completed',
      name: 'my_courses_completed',
      desc: '',
      args: [],
    );
  }

  /// `No courses in progress`
  String get my_courses_empty_in_progress {
    return Intl.message(
      'No courses in progress',
      name: 'my_courses_empty_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `No completed courses yet`
  String get my_courses_empty_completed {
    return Intl.message(
      'No completed courses yet',
      name: 'my_courses_empty_completed',
      desc: '',
      args: [],
    );
  }

  /// ` lessons`
  String get my_courses_lessons_suffix {
    return Intl.message(
      ' lessons',
      name: 'my_courses_lessons_suffix',
      desc: '',
      args: [],
    );
  }

  /// ` learning hours`
  String get my_courses_hours_suffix {
    return Intl.message(
      ' learning hours',
      name: 'my_courses_hours_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications_title {
    return Intl.message(
      'Notifications',
      name: 'notifications_title',
      desc: '',
      args: [],
    );
  }

  /// `Mark All as Read`
  String get notifications_mark_all {
    return Intl.message(
      'Mark All as Read',
      name: 'notifications_mark_all',
      desc: '',
      args: [],
    );
  }

  /// `No Notifications`
  String get notifications_empty_title {
    return Intl.message(
      'No Notifications',
      name: 'notifications_empty_title',
      desc: '',
      args: [],
    );
  }

  /// `Your notifications will appear here when they arrive`
  String get notifications_empty_subtitle {
    return Intl.message(
      'Your notifications will appear here when they arrive',
      name: 'notifications_empty_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Personal Account`
  String get account_title {
    return Intl.message(
      'Personal Account',
      name: 'account_title',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get account_default_name {
    return Intl.message(
      'User',
      name: 'account_default_name',
      desc: '',
      args: [],
    );
  }

  /// `Completed Trips`
  String get account_stat_trips {
    return Intl.message(
      'Completed Trips',
      name: 'account_stat_trips',
      desc: '',
      args: [],
    );
  }

  /// `Driver Rating`
  String get account_stat_driver_rating {
    return Intl.message(
      'Driver Rating',
      name: 'account_stat_driver_rating',
      desc: '',
      args: [],
    );
  }

  /// `Learning Hours`
  String get account_stat_learning_hours {
    return Intl.message(
      'Learning Hours',
      name: 'account_stat_learning_hours',
      desc: '',
      args: [],
    );
  }

  /// `Completed Courses`
  String get account_stat_courses_completed {
    return Intl.message(
      'Completed Courses',
      name: 'account_stat_courses_completed',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get account_logout {
    return Intl.message('Logout', name: 'account_logout', desc: '', args: []);
  }

  /// `Account`
  String get menu_section_account {
    return Intl.message(
      'Account',
      name: 'menu_section_account',
      desc: '',
      args: [],
    );
  }

  /// `Study`
  String get menu_section_study {
    return Intl.message(
      'Study',
      name: 'menu_section_study',
      desc: '',
      args: [],
    );
  }

  /// `Payments & Subscriptions`
  String get menu_section_payments {
    return Intl.message(
      'Payments & Subscriptions',
      name: 'menu_section_payments',
      desc: '',
      args: [],
    );
  }

  /// `School Transport`
  String get menu_section_transport {
    return Intl.message(
      'School Transport',
      name: 'menu_section_transport',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get menu_section_notifications {
    return Intl.message(
      'Notifications',
      name: 'menu_section_notifications',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get menu_section_support {
    return Intl.message(
      'Support',
      name: 'menu_section_support',
      desc: '',
      args: [],
    );
  }

  /// `General`
  String get menu_section_general {
    return Intl.message(
      'General',
      name: 'menu_section_general',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get menu_edit_profile {
    return Intl.message(
      'Edit Profile',
      name: 'menu_edit_profile',
      desc: '',
      args: [],
    );
  }

  /// `Update your personal information`
  String get menu_edit_profile_sub {
    return Intl.message(
      'Update your personal information',
      name: 'menu_edit_profile_sub',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get menu_account_settings {
    return Intl.message(
      'Account Settings',
      name: 'menu_account_settings',
      desc: '',
      args: [],
    );
  }

  /// `Manage password and privacy`
  String get menu_account_settings_sub {
    return Intl.message(
      'Manage password and privacy',
      name: 'menu_account_settings_sub',
      desc: '',
      args: [],
    );
  }

  /// `Courses`
  String get menu_courses {
    return Intl.message('Courses', name: 'menu_courses', desc: '', args: []);
  }

  /// `View all enrolled courses`
  String get menu_courses_sub {
    return Intl.message(
      'View all enrolled courses',
      name: 'menu_courses_sub',
      desc: '',
      args: [],
    );
  }

  /// `Grades & Results`
  String get menu_grades {
    return Intl.message(
      'Grades & Results',
      name: 'menu_grades',
      desc: '',
      args: [],
    );
  }

  /// `View exam results`
  String get menu_grades_sub {
    return Intl.message(
      'View exam results',
      name: 'menu_grades_sub',
      desc: '',
      args: [],
    );
  }

  /// `Exams`
  String get menu_exams {
    return Intl.message('Exams', name: 'menu_exams', desc: '', args: []);
  }

  /// `Upcoming and completed exams`
  String get menu_exams_sub {
    return Intl.message(
      'Upcoming and completed exams',
      name: 'menu_exams_sub',
      desc: '',
      args: [],
    );
  }

  /// `Certificates`
  String get menu_certificates {
    return Intl.message(
      'Certificates',
      name: 'menu_certificates',
      desc: '',
      args: [],
    );
  }

  /// `Certificates for completed courses`
  String get menu_certificates_sub {
    return Intl.message(
      'Certificates for completed courses',
      name: 'menu_certificates_sub',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get menu_favorites {
    return Intl.message(
      'Favorites',
      name: 'menu_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Saved courses`
  String get menu_favorites_sub {
    return Intl.message(
      'Saved courses',
      name: 'menu_favorites_sub',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get menu_cart {
    return Intl.message('Cart', name: 'menu_cart', desc: '', args: []);
  }

  /// `Courses added before payment`
  String get menu_cart_sub {
    return Intl.message(
      'Courses added before payment',
      name: 'menu_cart_sub',
      desc: '',
      args: [],
    );
  }

  /// `Payment History`
  String get menu_payments {
    return Intl.message(
      'Payment History',
      name: 'menu_payments',
      desc: '',
      args: [],
    );
  }

  /// `Previous transactions and invoices`
  String get menu_payments_sub {
    return Intl.message(
      'Previous transactions and invoices',
      name: 'menu_payments_sub',
      desc: '',
      args: [],
    );
  }

  /// `Payment Methods`
  String get menu_payment_methods {
    return Intl.message(
      'Payment Methods',
      name: 'menu_payment_methods',
      desc: '',
      args: [],
    );
  }

  /// `Saved cards and wallets`
  String get menu_payment_methods_sub {
    return Intl.message(
      'Saved cards and wallets',
      name: 'menu_payment_methods_sub',
      desc: '',
      args: [],
    );
  }

  /// `School Transport`
  String get menu_transport {
    return Intl.message(
      'School Transport',
      name: 'menu_transport',
      desc: '',
      args: [],
    );
  }

  /// `Track today's trip`
  String get menu_transport_sub {
    return Intl.message(
      'Track today\'s trip',
      name: 'menu_transport_sub',
      desc: '',
      args: [],
    );
  }

  /// `Trip History`
  String get menu_trips_history {
    return Intl.message(
      'Trip History',
      name: 'menu_trips_history',
      desc: '',
      args: [],
    );
  }

  /// `All previous trips`
  String get menu_trips_history_sub {
    return Intl.message(
      'All previous trips',
      name: 'menu_trips_history_sub',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get menu_notifications {
    return Intl.message(
      'Notifications',
      name: 'menu_notifications',
      desc: '',
      args: [],
    );
  }

  /// `Latest updates and alerts`
  String get menu_notifications_sub {
    return Intl.message(
      'Latest updates and alerts',
      name: 'menu_notifications_sub',
      desc: '',
      args: [],
    );
  }

  /// `Notification Settings`
  String get menu_notification_settings {
    return Intl.message(
      'Notification Settings',
      name: 'menu_notification_settings',
      desc: '',
      args: [],
    );
  }

  /// `Control notification types`
  String get menu_notification_settings_sub {
    return Intl.message(
      'Control notification types',
      name: 'menu_notification_settings_sub',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get menu_help {
    return Intl.message(
      'Help & Support',
      name: 'menu_help',
      desc: '',
      args: [],
    );
  }

  /// `FAQs and contact methods`
  String get menu_help_sub {
    return Intl.message(
      'FAQs and contact methods',
      name: 'menu_help_sub',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get menu_language {
    return Intl.message('Language', name: 'menu_language', desc: '', args: []);
  }

  /// `About App`
  String get menu_about {
    return Intl.message('About App', name: 'menu_about', desc: '', args: []);
  }

  /// `Version and app information`
  String get menu_about_sub {
    return Intl.message(
      'Version and app information',
      name: 'menu_about_sub',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get menu_privacy {
    return Intl.message(
      'Privacy Policy',
      name: 'menu_privacy',
      desc: '',
      args: [],
    );
  }

  /// `Data usage policy`
  String get menu_privacy_sub {
    return Intl.message(
      'Data usage policy',
      name: 'menu_privacy_sub',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get menu_terms {
    return Intl.message(
      'Terms & Conditions',
      name: 'menu_terms',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get account_settings_title {
    return Intl.message(
      'Account Settings',
      name: 'account_settings_title',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get account_settings_change_password {
    return Intl.message(
      'Change Password',
      name: 'account_settings_change_password',
      desc: '',
      args: [],
    );
  }

  /// `Biometric Login`
  String get account_settings_biometric {
    return Intl.message(
      'Biometric Login',
      name: 'account_settings_biometric',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get account_settings_delete {
    return Intl.message(
      'Delete Account',
      name: 'account_settings_delete',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get change_password_title {
    return Intl.message(
      'Change Password',
      name: 'change_password_title',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get change_password_current_label {
    return Intl.message(
      'Current Password',
      name: 'change_password_current_label',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get change_password_new_label {
    return Intl.message(
      'New Password',
      name: 'change_password_new_label',
      desc: '',
      args: [],
    );
  }

  /// `Password Strength`
  String get change_password_strength {
    return Intl.message(
      'Password Strength',
      name: 'change_password_strength',
      desc: '',
      args: [],
    );
  }

  /// `Weak`
  String get change_password_weak {
    return Intl.message(
      'Weak',
      name: 'change_password_weak',
      desc: '',
      args: [],
    );
  }

  /// `Medium`
  String get change_password_medium {
    return Intl.message(
      'Medium',
      name: 'change_password_medium',
      desc: '',
      args: [],
    );
  }

  /// `Good`
  String get change_password_good {
    return Intl.message(
      'Good',
      name: 'change_password_good',
      desc: '',
      args: [],
    );
  }

  /// `Strong`
  String get change_password_strong {
    return Intl.message(
      'Strong',
      name: 'change_password_strong',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get change_password_confirm_label {
    return Intl.message(
      'Confirm New Password',
      name: 'change_password_confirm_label',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get delete_account_title {
    return Intl.message(
      'Delete Account',
      name: 'delete_account_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get delete_account_confirm_title {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'delete_account_confirm_title',
      desc: '',
      args: [],
    );
  }

  /// `This action is permanent and cannot be undone. Deleting your account will remove all of the following data:`
  String get delete_account_warning {
    return Intl.message(
      'This action is permanent and cannot be undone. Deleting your account will remove all of the following data:',
      name: 'delete_account_warning',
      desc: '',
      args: [],
    );
  }

  /// `Enrolled courses`
  String get delete_account_item_courses {
    return Intl.message(
      'Enrolled courses',
      name: 'delete_account_item_courses',
      desc: '',
      args: [],
    );
  }

  /// `Payment history and invoices`
  String get delete_account_item_payments {
    return Intl.message(
      'Payment history and invoices',
      name: 'delete_account_item_payments',
      desc: '',
      args: [],
    );
  }

  /// `Results and academic progress`
  String get delete_account_item_results {
    return Intl.message(
      'Results and academic progress',
      name: 'delete_account_item_results',
      desc: '',
      args: [],
    );
  }

  /// `All account data`
  String get delete_account_item_data {
    return Intl.message(
      'All account data',
      name: 'delete_account_item_data',
      desc: '',
      args: [],
    );
  }

  /// `Proceed with Deletion`
  String get delete_account_proceed {
    return Intl.message(
      'Proceed with Deletion',
      name: 'delete_account_proceed',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get delete_account_cancel {
    return Intl.message(
      'Cancel',
      name: 'delete_account_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Why do you want to leave?`
  String get delete_account_reason_title {
    return Intl.message(
      'Why do you want to leave?',
      name: 'delete_account_reason_title',
      desc: '',
      args: [],
    );
  }

  /// `I don't want to use the app`
  String get delete_account_reason_1 {
    return Intl.message(
      'I don\'t want to use the app',
      name: 'delete_account_reason_1',
      desc: '',
      args: [],
    );
  }

  /// `I encountered a technical issue`
  String get delete_account_reason_2 {
    return Intl.message(
      'I encountered a technical issue',
      name: 'delete_account_reason_2',
      desc: '',
      args: [],
    );
  }

  /// `I have another reason`
  String get delete_account_reason_3 {
    return Intl.message(
      'I have another reason',
      name: 'delete_account_reason_3',
      desc: '',
      args: [],
    );
  }

  /// `Final Confirmation`
  String get delete_account_final_title {
    return Intl.message(
      'Final Confirmation',
      name: 'delete_account_final_title',
      desc: '',
      args: [],
    );
  }

  /// `Your account will be permanently deleted. Are you sure?`
  String get delete_account_final_message {
    return Intl.message(
      'Your account will be permanently deleted. Are you sure?',
      name: 'delete_account_final_message',
      desc: '',
      args: [],
    );
  }

  /// `Yes, Delete`
  String get delete_account_final_confirm {
    return Intl.message(
      'Yes, Delete',
      name: 'delete_account_final_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Deletion`
  String get delete_account_final_cancel {
    return Intl.message(
      'Cancel Deletion',
      name: 'delete_account_final_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get edit_profile_title {
    return Intl.message(
      'Edit Profile',
      name: 'edit_profile_title',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get edit_profile_full_name_label {
    return Intl.message(
      'Full Name',
      name: 'edit_profile_full_name_label',
      desc: '',
      args: [],
    );
  }

  /// `John Doe`
  String get edit_profile_full_name_hint {
    return Intl.message(
      'John Doe',
      name: 'edit_profile_full_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `example@gmail.com`
  String get edit_profile_email_hint {
    return Intl.message(
      'example@gmail.com',
      name: 'edit_profile_email_hint',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get edit_profile_phone_label {
    return Intl.message(
      'Phone Number',
      name: 'edit_profile_phone_label',
      desc: '',
      args: [],
    );
  }

  /// `Grade`
  String get edit_profile_grade_label {
    return Intl.message(
      'Grade',
      name: 'edit_profile_grade_label',
      desc: '',
      args: [],
    );
  }

  /// `Grade 10`
  String get edit_profile_grade_10 {
    return Intl.message(
      'Grade 10',
      name: 'edit_profile_grade_10',
      desc: '',
      args: [],
    );
  }

  /// `Grade 11`
  String get edit_profile_grade_11 {
    return Intl.message(
      'Grade 11',
      name: 'edit_profile_grade_11',
      desc: '',
      args: [],
    );
  }

  /// `Grade 12`
  String get edit_profile_grade_12 {
    return Intl.message(
      'Grade 12',
      name: 'edit_profile_grade_12',
      desc: '',
      args: [],
    );
  }

  /// `Grade 7`
  String get edit_profile_grade_7 {
    return Intl.message(
      'Grade 7',
      name: 'edit_profile_grade_7',
      desc: '',
      args: [],
    );
  }

  /// `Grade 8`
  String get edit_profile_grade_8 {
    return Intl.message(
      'Grade 8',
      name: 'edit_profile_grade_8',
      desc: '',
      args: [],
    );
  }

  /// `Grade 9`
  String get edit_profile_grade_9 {
    return Intl.message(
      'Grade 9',
      name: 'edit_profile_grade_9',
      desc: '',
      args: [],
    );
  }

  /// `School`
  String get edit_profile_school_label {
    return Intl.message(
      'School',
      name: 'edit_profile_school_label',
      desc: '',
      args: [],
    );
  }

  /// `Al Noor Model School`
  String get edit_profile_school_hint {
    return Intl.message(
      'Al Noor Model School',
      name: 'edit_profile_school_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get edit_profile_save {
    return Intl.message(
      'Save Changes',
      name: 'edit_profile_save',
      desc: '',
      args: [],
    );
  }

  /// `Biometric Login`
  String get biometric_title {
    return Intl.message(
      'Biometric Login',
      name: 'biometric_title',
      desc: '',
      args: [],
    );
  }

  /// `Quick and Secure Access`
  String get biometric_subtitle {
    return Intl.message(
      'Quick and Secure Access',
      name: 'biometric_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Enable fingerprint (or Face ID) login for quick access to your account without entering a password.`
  String get biometric_description {
    return Intl.message(
      'Enable fingerprint (or Face ID) login for quick access to your account without entering a password.',
      name: 'biometric_description',
      desc: '',
      args: [],
    );
  }

  /// `Your device does not support biometric login.`
  String get biometric_unavailable {
    return Intl.message(
      'Your device does not support biometric login.',
      name: 'biometric_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Enable Biometric Login`
  String get biometric_enable_label {
    return Intl.message(
      'Enable Biometric Login',
      name: 'biometric_enable_label',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your identity to enable biometric login`
  String get biometric_auth_reason {
    return Intl.message(
      'Confirm your identity to enable biometric login',
      name: 'biometric_auth_reason',
      desc: '',
      args: [],
    );
  }

  /// `Enter Password`
  String get biometric_password_dialog_title {
    return Intl.message(
      'Enter Password',
      name: 'biometric_password_dialog_title',
      desc: '',
      args: [],
    );
  }

  String get biometric_not_enrolled_title {
    return Intl.message('No Biometrics Enrolled on Your Device', name: 'biometric_not_enrolled_title', desc: '', args: []);
  }

  String get biometric_not_enrolled_body {
    return Intl.message('Please first add a fingerprint or Face ID in your phone settings, then come back to enable quick login in the app', name: 'biometric_not_enrolled_body', desc: '', args: []);
  }

  String get biometric_open_phone_settings {
    return Intl.message('Open Phone Settings', name: 'biometric_open_phone_settings', desc: '', args: []);
  }

  /// `Subjects`
  String get subjects_title {
    return Intl.message('Subjects', name: 'subjects_title', desc: '', args: []);
  }

  /// `Mathematics`
  String get subjects_math {
    return Intl.message(
      'Mathematics',
      name: 'subjects_math',
      desc: '',
      args: [],
    );
  }

  /// `Science`
  String get subjects_science {
    return Intl.message(
      'Science',
      name: 'subjects_science',
      desc: '',
      args: [],
    );
  }

  /// `English Language`
  String get subjects_english {
    return Intl.message(
      'English Language',
      name: 'subjects_english',
      desc: '',
      args: [],
    );
  }

  /// `Arabic Language`
  String get subjects_arabic {
    return Intl.message(
      'Arabic Language',
      name: 'subjects_arabic',
      desc: '',
      args: [],
    );
  }

  /// `Physics`
  String get subjects_physics {
    return Intl.message(
      'Physics',
      name: 'subjects_physics',
      desc: '',
      args: [],
    );
  }

  /// `Chemistry`
  String get subjects_chemistry {
    return Intl.message(
      'Chemistry',
      name: 'subjects_chemistry',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get support_title {
    return Intl.message(
      'Help & Support',
      name: 'support_title',
      desc: '',
      args: [],
    );
  }

  /// `How can we\nhelp you?`
  String get support_banner_title {
    return Intl.message(
      'How can we\nhelp you?',
      name: 'support_banner_title',
      desc: '',
      args: [],
    );
  }

  /// `Our support team is always available to answer your questions and solve any problem you face.`
  String get support_banner_subtitle {
    return Intl.message(
      'Our support team is always available to answer your questions and solve any problem you face.',
      name: 'support_banner_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `How can we help you?`
  String get support_how_help {
    return Intl.message(
      'How can we help you?',
      name: 'support_how_help',
      desc: '',
      args: [],
    );
  }

  /// `FAQs`
  String get support_faq_title {
    return Intl.message('FAQs', name: 'support_faq_title', desc: '', args: []);
  }

  /// `Quick answers to most questions`
  String get support_faq_subtitle {
    return Intl.message(
      'Quick answers to most questions',
      name: 'support_faq_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Report a Problem`
  String get support_report_title {
    return Intl.message(
      'Report a Problem',
      name: 'support_report_title',
      desc: '',
      args: [],
    );
  }

  /// `Encountered a problem? Tell us about it`
  String get support_report_subtitle {
    return Intl.message(
      'Encountered a problem? Tell us about it',
      name: 'support_report_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get support_contact_title {
    return Intl.message(
      'Contact Us',
      name: 'support_contact_title',
      desc: '',
      args: [],
    );
  }

  /// `Live chat and contact numbers`
  String get support_contact_subtitle {
    return Intl.message(
      'Live chat and contact numbers',
      name: 'support_contact_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Frequently Asked Questions`
  String get faq_title {
    return Intl.message(
      'Frequently Asked Questions',
      name: 'faq_title',
      desc: '',
      args: [],
    );
  }

  /// `Answer`
  String get faq_answer_title {
    return Intl.message('Answer', name: 'faq_answer_title', desc: '', args: []);
  }

  /// `Was this answer helpful?`
  String get faq_helpful {
    return Intl.message(
      'Was this answer helpful?',
      name: 'faq_helpful',
      desc: '',
      args: [],
    );
  }

  /// `Thank you! We're glad the answer was helpful.`
  String get faq_helpful_yes_response {
    return Intl.message(
      'Thank you! We\'re glad the answer was helpful.',
      name: 'faq_helpful_yes_response',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your feedback. We'll work on improving the answer.`
  String get faq_helpful_no_response {
    return Intl.message(
      'Thank you for your feedback. We\'ll work on improving the answer.',
      name: 'faq_helpful_no_response',
      desc: '',
      args: [],
    );
  }

  /// `Choose Language`
  String get language_picker_title {
    return Intl.message(
      'Choose Language',
      name: 'language_picker_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose Account`
  String get account_picker_title {
    return Intl.message(
      'Choose Account',
      name: 'account_picker_title',
      desc: '',
      args: [],
    );
  }

  /// `Select the account you want to sign in to`
  String get account_picker_subtitle {
    return Intl.message(
      'Select the account you want to sign in to',
      name: 'account_picker_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get common_user_default {
    return Intl.message(
      'User',
      name: 'common_user_default',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get change_password_min_length {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'change_password_min_length',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get change_password_mismatch {
    return Intl.message(
      'Passwords do not match',
      name: 'change_password_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get edit_profile_email_label {
    return Intl.message(
      'Email',
      name: 'edit_profile_email_label',
      desc: '',
      args: [],
    );
  }

  /// `Chats`
  String get chat_rooms_title {
    return Intl.message('Chats', name: 'chat_rooms_title', desc: '', args: []);
  }

  /// `Course Room`
  String get chat_room_type_course {
    return Intl.message(
      'Course Room',
      name: 'chat_room_type_course',
      desc: '',
      args: [],
    );
  }

  /// `Personal Room`
  String get chat_room_type_personal {
    return Intl.message(
      'Personal Room',
      name: 'chat_room_type_personal',
      desc: '',
      args: [],
    );
  }

  /// `No chats available`
  String get chat_no_rooms {
    return Intl.message(
      'No chats available',
      name: 'chat_no_rooms',
      desc: '',
      args: [],
    );
  }

  /// `Online`
  String get chat_online {
    return Intl.message('Online', name: 'chat_online', desc: '', args: []);
  }

  /// `typing...`
  String get chat_typing {
    return Intl.message('typing...', name: 'chat_typing', desc: '', args: []);
  }

  /// `Write a message...`
  String get chat_message_hint {
    return Intl.message(
      'Write a message...',
      name: 'chat_message_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get chat_send {
    return Intl.message('Send', name: 'chat_send', desc: '', args: []);
  }

  /// `Edit Message`
  String get chat_edit_message {
    return Intl.message(
      'Edit Message',
      name: 'chat_edit_message',
      desc: '',
      args: [],
    );
  }

  /// `Delete Message`
  String get chat_delete_message {
    return Intl.message(
      'Delete Message',
      name: 'chat_delete_message',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this message?`
  String get chat_delete_confirm {
    return Intl.message(
      'Are you sure you want to delete this message?',
      name: 'chat_delete_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Replying to`
  String get chat_reply_to {
    return Intl.message(
      'Replying to',
      name: 'chat_reply_to',
      desc: '',
      args: [],
    );
  }

  /// `Image`
  String get chat_image {
    return Intl.message('Image', name: 'chat_image', desc: '', args: []);
  }

  /// `PDF File`
  String get chat_pdf {
    return Intl.message('PDF File', name: 'chat_pdf', desc: '', args: []);
  }

  /// `Audio`
  String get chat_audio {
    return Intl.message('Audio', name: 'chat_audio', desc: '', args: []);
  }

  /// `This chat is closed`
  String get chat_closed_hint {
    return Intl.message(
      'This chat is closed',
      name: 'chat_closed_hint',
      desc: '',
      args: [],
    );
  }

  /// `Reconnecting...`
  String get chat_reconnecting {
    return Intl.message(
      'Reconnecting...',
      name: 'chat_reconnecting',
      desc: '',
      args: [],
    );
  }

  /// `Connection failed`
  String get chat_reconnect_failed {
    return Intl.message(
      'Connection failed',
      name: 'chat_reconnect_failed',
      desc: '',
      args: [],
    );
  }

  /// `How do I log in?`
  String get faq_q1 {
    return Intl.message('How do I log in?', name: 'faq_q1', desc: '', args: []);
  }

  /// `You can log in using your email and password or your phone number.`
  String get faq_a1 {
    return Intl.message(
      'You can log in using your email and password or your phone number.',
      name: 'faq_a1',
      desc: '',
      args: [],
    );
  }

  /// `How do I reset my password?`
  String get faq_q2 {
    return Intl.message(
      'How do I reset my password?',
      name: 'faq_q2',
      desc: '',
      args: [],
    );
  }

  /// `Go to the login page and tap 'Forgot Password', then follow the instructions.`
  String get faq_a2 {
    return Intl.message(
      'Go to the login page and tap \'Forgot Password\', then follow the instructions.',
      name: 'faq_a2',
      desc: '',
      args: [],
    );
  }

  /// `How do I enroll in a course?`
  String get faq_q3 {
    return Intl.message(
      'How do I enroll in a course?',
      name: 'faq_q3',
      desc: '',
      args: [],
    );
  }

  /// `Open the course details and tap 'Buy Course' or 'Enroll for Free' if the course is free.`
  String get faq_a3 {
    return Intl.message(
      'Open the course details and tap \'Buy Course\' or \'Enroll for Free\' if the course is free.',
      name: 'faq_a3',
      desc: '',
      args: [],
    );
  }

  /// `How do I contact the teacher?`
  String get faq_q4 {
    return Intl.message(
      'How do I contact the teacher?',
      name: 'faq_q4',
      desc: '',
      args: [],
    );
  }

  /// `You can contact the teacher through the course chat room on the course details page.`
  String get faq_a4 {
    return Intl.message(
      'You can contact the teacher through the course chat room on the course details page.',
      name: 'faq_a4',
      desc: '',
      args: [],
    );
  }

  /// `What is Mental Math?`
  String get faq_q5 {
    return Intl.message(
      'What is Mental Math?',
      name: 'faq_q5',
      desc: '',
      args: [],
    );
  }

  /// `Mental Math is an interactive app that helps you develop your arithmetic and mental calculation skills.`
  String get faq_a5 {
    return Intl.message(
      'Mental Math is an interactive app that helps you develop your arithmetic and mental calculation skills.',
      name: 'faq_a5',
      desc: '',
      args: [],
    );
  }

  /// `How do I track my course progress?`
  String get faq_q6 {
    return Intl.message(
      'How do I track my course progress?',
      name: 'faq_q6',
      desc: '',
      args: [],
    );
  }

  /// `You can track your progress in the 'My Courses' section, where each course shows your completion percentage and completed lessons.`
  String get faq_a6 {
    return Intl.message(
      'You can track your progress in the \'My Courses\' section, where each course shows your completion percentage and completed lessons.',
      name: 'faq_a6',
      desc: '',
      args: [],
    );
  }

  /// `Choose Payment Method`
  String get payment_title_select_method {
    return Intl.message(
      'Choose Payment Method',
      name: 'payment_title_select_method',
      desc: '',
      args: [],
    );
  }

  /// `Add Card`
  String get payment_title_add_card {
    return Intl.message(
      'Add Card',
      name: 'payment_title_add_card',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount`
  String get payment_total_amount {
    return Intl.message(
      'Total Amount',
      name: 'payment_total_amount',
      desc: '',
      args: [],
    );
  }

  /// `Select a suitable payment method`
  String get payment_choose_method_hint {
    return Intl.message(
      'Select a suitable payment method',
      name: 'payment_choose_method_hint',
      desc: '',
      args: [],
    );
  }

  /// `Credit Card`
  String get payment_method_credit_card {
    return Intl.message(
      'Credit Card',
      name: 'payment_method_credit_card',
      desc: '',
      args: [],
    );
  }

  /// `Mada`
  String get payment_method_mada {
    return Intl.message(
      'Mada',
      name: 'payment_method_mada',
      desc: '',
      args: [],
    );
  }

  /// `Apple Pay`
  String get payment_method_apple_pay {
    return Intl.message(
      'Apple Pay',
      name: 'payment_method_apple_pay',
      desc: '',
      args: [],
    );
  }

  /// `Bank Transfer`
  String get payment_method_bank_transfer {
    return Intl.message(
      'Bank Transfer',
      name: 'payment_method_bank_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get payment_continue {
    return Intl.message(
      'Continue',
      name: 'payment_continue',
      desc: '',
      args: [],
    );
  }

  /// `Cardholder Name`
  String get payment_card_holder_name {
    return Intl.message(
      'Cardholder Name',
      name: 'payment_card_holder_name',
      desc: '',
      args: [],
    );
  }

  /// `Name on card`
  String get payment_card_hint_name {
    return Intl.message(
      'Name on card',
      name: 'payment_card_hint_name',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get payment_card_number {
    return Intl.message(
      'Card Number',
      name: 'payment_card_number',
      desc: '',
      args: [],
    );
  }

  /// `XXXX XXXX XXXX XXXX`
  String get payment_card_hint_number {
    return Intl.message(
      'XXXX XXXX XXXX XXXX',
      name: 'payment_card_hint_number',
      desc: '',
      args: [],
    );
  }

  /// `Expiry Date`
  String get payment_card_expiry {
    return Intl.message(
      'Expiry Date',
      name: 'payment_card_expiry',
      desc: '',
      args: [],
    );
  }

  /// `MM/YY`
  String get payment_card_hint_expiry {
    return Intl.message(
      'MM/YY',
      name: 'payment_card_hint_expiry',
      desc: '',
      args: [],
    );
  }

  /// `CVV`
  String get payment_card_cvv {
    return Intl.message('CVV', name: 'payment_card_cvv', desc: '', args: []);
  }

  /// `XXX`
  String get payment_card_hint_cvv {
    return Intl.message(
      'XXX',
      name: 'payment_card_hint_cvv',
      desc: '',
      args: [],
    );
  }

  /// `Save Card`
  String get payment_save_card {
    return Intl.message(
      'Save Card',
      name: 'payment_save_card',
      desc: '',
      args: [],
    );
  }

  /// `Complete Payment`
  String get payment_complete_payment {
    return Intl.message(
      'Complete Payment',
      name: 'payment_complete_payment',
      desc: '',
      args: [],
    );
  }

  /// `Processing...`
  String get payment_processing {
    return Intl.message(
      'Processing...',
      name: 'payment_processing',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get payment_validation_required {
    return Intl.message(
      'This field is required',
      name: 'payment_validation_required',
      desc: '',
      args: [],
    );
  }

  /// `Invalid card number`
  String get payment_validation_card_number {
    return Intl.message(
      'Invalid card number',
      name: 'payment_validation_card_number',
      desc: '',
      args: [],
    );
  }

  /// `Invalid expiry date`
  String get payment_validation_expiry {
    return Intl.message(
      'Invalid expiry date',
      name: 'payment_validation_expiry',
      desc: '',
      args: [],
    );
  }

  /// `Invalid CVV`
  String get payment_validation_cvv {
    return Intl.message(
      'Invalid CVV',
      name: 'payment_validation_cvv',
      desc: '',
      args: [],
    );
  }

  /// `Payment Successful`
  String get payment_success_title {
    return Intl.message(
      'Payment Successful',
      name: 'payment_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Your payment was completed successfully`
  String get payment_success_subtitle {
    return Intl.message(
      'Your payment was completed successfully',
      name: 'payment_success_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Transaction ID`
  String get payment_transaction_id {
    return Intl.message(
      'Transaction ID',
      name: 'payment_transaction_id',
      desc: '',
      args: [],
    );
  }

  /// `Amount Paid`
  String get payment_amount_paid {
    return Intl.message(
      'Amount Paid',
      name: 'payment_amount_paid',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get payment_date {
    return Intl.message('Date', name: 'payment_date', desc: '', args: []);
  }

  /// `Start Learning Now`
  String get payment_start_learning {
    return Intl.message(
      'Start Learning Now',
      name: 'payment_start_learning',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get payment_back_to_home {
    return Intl.message(
      'Back to Home',
      name: 'payment_back_to_home',
      desc: '',
      args: [],
    );
  }

  /// `Payment Failed`
  String get payment_failed_title {
    return Intl.message(
      'Payment Failed',
      name: 'payment_failed_title',
      desc: '',
      args: [],
    );
  }

  /// `Your payment could not be completed`
  String get payment_failed_subtitle {
    return Intl.message(
      'Your payment could not be completed',
      name: 'payment_failed_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Possible reasons:`
  String get payment_possible_reasons {
    return Intl.message(
      'Possible reasons:',
      name: 'payment_possible_reasons',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient balance`
  String get payment_failed_reason1 {
    return Intl.message(
      'Insufficient balance',
      name: 'payment_failed_reason1',
      desc: '',
      args: [],
    );
  }

  /// `Expired card`
  String get payment_failed_reason2 {
    return Intl.message(
      'Expired card',
      name: 'payment_failed_reason2',
      desc: '',
      args: [],
    );
  }

  /// `Credit limit exceeded`
  String get payment_failed_reason3 {
    return Intl.message(
      'Credit limit exceeded',
      name: 'payment_failed_reason3',
      desc: '',
      args: [],
    );
  }

  /// `Session expired`
  String get payment_failed_reason4 {
    return Intl.message(
      'Session expired',
      name: 'payment_failed_reason4',
      desc: '',
      args: [],
    );
  }

  /// `Try Again`
  String get payment_retry {
    return Intl.message('Try Again', name: 'payment_retry', desc: '', args: []);
  }

  /// `Back to Cart`
  String get payment_back_to_cart {
    return Intl.message(
      'Back to Cart',
      name: 'payment_back_to_cart',
      desc: '',
      args: [],
    );
  }

  /// `Contact Support`
  String get payment_contact_support {
    return Intl.message(
      'Contact Support',
      name: 'payment_contact_support',
      desc: '',
      args: [],
    );
  }

  /// `Loading your account data...`
  String get role_loader_loading {
    return Intl.message(
      'Loading your account data...',
      name: 'role_loader_loading',
      desc: '',
      args: [],
    );
  }

  /// `Destination`
  String get trip_destination {
    return Intl.message(
      'Destination',
      name: 'trip_destination',
      desc: '',
      args: [],
    );
  }

  /// `Next Stop`
  String get trip_next_stop {
    return Intl.message(
      'Next Stop',
      name: 'trip_next_stop',
      desc: '',
      args: [],
    );
  }

  /// `No courses in this category`
  String get courses_category_empty {
    return Intl.message(
      'No courses in this category',
      name: 'courses_category_empty',
      desc: '',
      args: [],
    );
  }

  /// `No bus assigned`
  String get driver_no_bus_title {
    return Intl.message(
      'No bus assigned',
      name: 'driver_no_bus_title',
      desc: '',
      args: [],
    );
  }

  /// `Contact the school administration to assign a bus to you`
  String get driver_no_bus_subtitle {
    return Intl.message(
      'Contact the school administration to assign a bus to you',
      name: 'driver_no_bus_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose trip type`
  String get driver_choose_trip_type {
    return Intl.message(
      'Choose trip type',
      name: 'driver_choose_trip_type',
      desc: '',
      args: [],
    );
  }

  /// `Morning Trip`
  String get driver_trip_morning {
    return Intl.message(
      'Morning Trip',
      name: 'driver_trip_morning',
      desc: '',
      args: [],
    );
  }

  /// `Pick up students from their homes`
  String get driver_trip_pickup_subtitle {
    return Intl.message(
      'Pick up students from their homes',
      name: 'driver_trip_pickup_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Homes ← School`
  String get driver_trip_pickup_route {
    return Intl.message(
      'Homes ← School',
      name: 'driver_trip_pickup_route',
      desc: '',
      args: [],
    );
  }

  /// `Evening Trip`
  String get driver_trip_evening {
    return Intl.message(
      'Evening Trip',
      name: 'driver_trip_evening',
      desc: '',
      args: [],
    );
  }

  /// `Drop off students at their homes`
  String get driver_trip_dropoff_subtitle {
    return Intl.message(
      'Drop off students at their homes',
      name: 'driver_trip_dropoff_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `School ← Homes`
  String get driver_trip_dropoff_route {
    return Intl.message(
      'School ← Homes',
      name: 'driver_trip_dropoff_route',
      desc: '',
      args: [],
    );
  }

  /// `My Bus`
  String get driver_my_bus {
    return Intl.message('My Bus', name: 'driver_my_bus', desc: '', args: []);
  }

  /// `Bus No. {number}`
  String driver_bus_number(String number) {
    return Intl.message(
      'Bus No. $number',
      name: 'driver_bus_number',
      desc: '',
      args: [number],
    );
  }

  /// `Ready`
  String get driver_status_ready {
    return Intl.message(
      'Ready',
      name: 'driver_status_ready',
      desc: '',
      args: [],
    );
  }

  /// `Student Pickup Trip`
  String get driver_trip_active_pickup {
    return Intl.message(
      'Student Pickup Trip',
      name: 'driver_trip_active_pickup',
      desc: '',
      args: [],
    );
  }

  /// `Student Drop-off Trip`
  String get driver_trip_active_dropoff {
    return Intl.message(
      'Student Drop-off Trip',
      name: 'driver_trip_active_dropoff',
      desc: '',
      args: [],
    );
  }

  /// `Connecting...`
  String get driver_ws_connecting {
    return Intl.message(
      'Connecting...',
      name: 'driver_ws_connecting',
      desc: '',
      args: [],
    );
  }

  /// `Student List`
  String get driver_students_list {
    return Intl.message(
      'Student List',
      name: 'driver_students_list',
      desc: '',
      args: [],
    );
  }

  /// `Drop-off List`
  String get driver_dropoff_list {
    return Intl.message(
      'Drop-off List',
      name: 'driver_dropoff_list',
      desc: '',
      args: [],
    );
  }

  /// `No students registered for this trip`
  String get driver_no_students {
    return Intl.message(
      'No students registered for this trip',
      name: 'driver_no_students',
      desc: '',
      args: [],
    );
  }

  /// `All students picked up 🎉`
  String get driver_all_picked_up {
    return Intl.message(
      'All students picked up 🎉',
      name: 'driver_all_picked_up',
      desc: '',
      args: [],
    );
  }

  /// `Trip Progress`
  String get driver_trip_progress {
    return Intl.message(
      'Trip Progress',
      name: 'driver_trip_progress',
      desc: '',
      args: [],
    );
  }

  /// `You can finish the trip now`
  String get driver_can_finish {
    return Intl.message(
      'You can finish the trip now',
      name: 'driver_can_finish',
      desc: '',
      args: [],
    );
  }

  /// `{done} picked up • {remaining} remaining`
  String driver_progress_summary(String done, String remaining) {
    return Intl.message(
      '$done picked up • $remaining remaining',
      name: 'driver_progress_summary',
      desc: '',
      args: [done, remaining],
    );
  }

  /// `Student`
  String get driver_student_fallback {
    return Intl.message(
      'Student',
      name: 'driver_student_fallback',
      desc: '',
      args: [],
    );
  }

  /// `Picked Up`
  String get driver_picked_up {
    return Intl.message(
      'Picked Up',
      name: 'driver_picked_up',
      desc: '',
      args: [],
    );
  }

  /// `Pick Up`
  String get driver_pickup_action {
    return Intl.message(
      'Pick Up',
      name: 'driver_pickup_action',
      desc: '',
      args: [],
    );
  }

  /// `Finishing trip...`
  String get driver_finishing_trip {
    return Intl.message(
      'Finishing trip...',
      name: 'driver_finishing_trip',
      desc: '',
      args: [],
    );
  }

  /// `Finish Trip`
  String get driver_finish_trip {
    return Intl.message(
      'Finish Trip',
      name: 'driver_finish_trip',
      desc: '',
      args: [],
    );
  }

  /// `Finish Trip?`
  String get driver_finish_dialog_title {
    return Intl.message(
      'Finish Trip?',
      name: 'driver_finish_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `The current trip will end and you won't be able to resume it`
  String get driver_finish_dialog_body {
    return Intl.message(
      'The current trip will end and you won\'t be able to resume it',
      name: 'driver_finish_dialog_body',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get driver_confirm_finish {
    return Intl.message(
      'Finish',
      name: 'driver_confirm_finish',
      desc: '',
      args: [],
    );
  }

  /// `⚠️ Radar Ahead`
  String get driver_radar_approaching {
    return Intl.message(
      '⚠️ Radar Ahead',
      name: 'driver_radar_approaching',
      desc: '',
      args: [],
    );
  }

  /// `{name} is {dist}m away`
  String driver_radar_approaching_body(String name, String dist) {
    return Intl.message(
      '$name is ${dist}m away',
      name: 'driver_radar_approaching_body',
      desc: '',
      args: [name, dist],
    );
  }

  /// `Speed Camera`
  String get driver_radar_speed_camera {
    return Intl.message(
      'Speed Camera',
      name: 'driver_radar_speed_camera',
      desc: '',
      args: [],
    );
  }

  /// `Report Radar`
  String get driver_radar_report {
    return Intl.message(
      'Report Radar',
      name: 'driver_radar_report',
      desc: '',
      args: [],
    );
  }

  /// `Report Radar?`
  String get driver_radar_confirm_title {
    return Intl.message(
      'Report Radar?',
      name: 'driver_radar_confirm_title',
      desc: '',
      args: [],
    );
  }

  /// `Your current location will be submitted for admin review`
  String get driver_radar_confirm_body {
    return Intl.message(
      'Your current location will be submitted for admin review',
      name: 'driver_radar_confirm_body',
      desc: '',
      args: [],
    );
  }

  /// `Radar submitted for review`
  String get driver_radar_submitted {
    return Intl.message(
      'Radar submitted for review',
      name: 'driver_radar_submitted',
      desc: '',
      args: [],
    );
  }

  /// `A radar already exists nearby`
  String get driver_radar_already_exists {
    return Intl.message(
      'A radar already exists nearby',
      name: 'driver_radar_already_exists',
      desc: '',
      args: [],
    );
  }

  /// `Limit reached, try again later`
  String get driver_radar_rate_limited {
    return Intl.message(
      'Limit reached, try again later',
      name: 'driver_radar_rate_limited',
      desc: '',
      args: [],
    );
  }

  /// `Current location unavailable`
  String get driver_radar_no_location {
    return Intl.message(
      'Current location unavailable',
      name: 'driver_radar_no_location',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out of your account?`
  String get logout_confirm_body {
    return Intl.message(
      'Are you sure you want to log out of your account?',
      name: 'logout_confirm_body',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logout_confirm_action {
    return Intl.message(
      'Log Out',
      name: 'logout_confirm_action',
      desc: '',
      args: [],
    );
  }

  /// `Introduction`
  String get privacy_s1_title {
    return Intl.message(
      'Introduction',
      name: 'privacy_s1_title',
      desc: '',
      args: [],
    );
  }

  /// `At Al Jeel Al Sa'ed we respect your privacy and are committed to protecting your personal data. This policy explains how we collect, use, and share your information.`
  String get privacy_s1_body {
    return Intl.message(
      'At Al Jeel Al Sa\'ed we respect your privacy and are committed to protecting your personal data. This policy explains how we collect, use, and share your information.',
      name: 'privacy_s1_body',
      desc: '',
      args: [],
    );
  }

  /// `Data We Collect`
  String get privacy_s2_title {
    return Intl.message(
      'Data We Collect',
      name: 'privacy_s2_title',
      desc: '',
      args: [],
    );
  }

  /// `• Personal information (name, email, phone number).\n• Academic progress and grades.\n• Device usage data and information.`
  String get privacy_s2_body {
    return Intl.message(
      '• Personal information (name, email, phone number).\n• Academic progress and grades.\n• Device usage data and information.',
      name: 'privacy_s2_body',
      desc: '',
      args: [],
    );
  }

  /// `How We Use Your Data`
  String get privacy_s3_title {
    return Intl.message(
      'How We Use Your Data',
      name: 'privacy_s3_title',
      desc: '',
      args: [],
    );
  }

  /// `We use your data to improve your educational experience, provide support, and keep you informed about important updates.`
  String get privacy_s3_body {
    return Intl.message(
      'We use your data to improve your educational experience, provide support, and keep you informed about important updates.',
      name: 'privacy_s3_body',
      desc: '',
      args: [],
    );
  }

  /// `Introduction`
  String get terms_s1_title {
    return Intl.message(
      'Introduction',
      name: 'terms_s1_title',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Al Jeel Al Sa'ed. By using this app, you agree to comply with these terms and conditions.`
  String get terms_s1_body {
    return Intl.message(
      'Welcome to Al Jeel Al Sa\'ed. By using this app, you agree to comply with these terms and conditions.',
      name: 'terms_s1_body',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get terms_s2_title {
    return Intl.message(
      'Terms of Use',
      name: 'terms_s2_title',
      desc: '',
      args: [],
    );
  }

  /// `• Users must be 13 years of age or older.\n• Sharing paid content with others is prohibited.\n• Your login credentials must be kept confidential.`
  String get terms_s2_body {
    return Intl.message(
      '• Users must be 13 years of age or older.\n• Sharing paid content with others is prohibited.\n• Your login credentials must be kept confidential.',
      name: 'terms_s2_body',
      desc: '',
      args: [],
    );
  }

  /// `Educational Content`
  String get terms_s3_title {
    return Intl.message(
      'Educational Content',
      name: 'terms_s3_title',
      desc: '',
      args: [],
    );
  }

  /// `All educational content is protected by intellectual property rights. Downloading or copying any content without prior written permission is strictly prohibited.`
  String get terms_s3_body {
    return Intl.message(
      'All educational content is protected by intellectual property rights. Downloading or copying any content without prior written permission is strictly prohibited.',
      name: 'terms_s3_body',
      desc: '',
      args: [],
    );
  }

  String get quiz_type_lesson {
    return Intl.message('Lesson Quiz', name: 'quiz_type_lesson', desc: '', args: []);
  }

  String get quiz_type_chapter {
    return Intl.message('Chapter Quiz', name: 'quiz_type_chapter', desc: '', args: []);
  }

  String get quiz_start {
    return Intl.message('Start Quiz', name: 'quiz_start', desc: '', args: []);
  }

  String quiz_questions_count(Object count) {
    return Intl.message('$count Questions', name: 'quiz_questions_count', desc: '', args: [count]);
  }

  String quiz_time_limit_minutes(Object minutes) {
    return Intl.message('$minutes min', name: 'quiz_time_limit_minutes', desc: '', args: [minutes]);
  }

  String get quiz_no_time_limit {
    return Intl.message('No time limit', name: 'quiz_no_time_limit', desc: '', args: []);
  }

  String quiz_question_label(Object current, Object total) {
    return Intl.message('Question $current of $total', name: 'quiz_question_label', desc: '', args: [current, total]);
  }

  String get quiz_next {
    return Intl.message('Next', name: 'quiz_next', desc: '', args: []);
  }

  String get quiz_prev {
    return Intl.message('Previous', name: 'quiz_prev', desc: '', args: []);
  }

  String get quiz_submit {
    return Intl.message('Submit Answers', name: 'quiz_submit', desc: '', args: []);
  }

  String get quiz_confirm_submit_title {
    return Intl.message('Submit Quiz', name: 'quiz_confirm_submit_title', desc: '', args: []);
  }

  String get quiz_confirm_submit_body {
    return Intl.message('Are you sure you want to submit your answers?', name: 'quiz_confirm_submit_body', desc: '', args: []);
  }

  String get quiz_result_title {
    return Intl.message('Quiz Result', name: 'quiz_result_title', desc: '', args: []);
  }

  String get quiz_result_passed {
    return Intl.message('Great! You passed the quiz', name: 'quiz_result_passed', desc: '', args: []);
  }

  String get quiz_result_failed {
    return Intl.message('Better luck next time', name: 'quiz_result_failed', desc: '', args: []);
  }

  String quiz_result_correct_count(Object count) {
    return Intl.message('$count Correct', name: 'quiz_result_correct_count', desc: '', args: [count]);
  }

  String quiz_result_wrong_count(Object count) {
    return Intl.message('$count Wrong', name: 'quiz_result_wrong_count', desc: '', args: [count]);
  }

  String get quiz_review_title {
    return Intl.message('Review Answers', name: 'quiz_review_title', desc: '', args: []);
  }

  String get quiz_review_button {
    return Intl.message('Review Answers', name: 'quiz_review_button', desc: '', args: []);
  }

  String get quiz_back_to_course {
    return Intl.message('Back to Course', name: 'quiz_back_to_course', desc: '', args: []);
  }

  String get quiz_answer_placeholder {
    return Intl.message('Enter your answer', name: 'quiz_answer_placeholder', desc: '', args: []);
  }

  String get quiz_time_up {
    return Intl.message("Time's Up!", name: 'quiz_time_up', desc: '', args: []);
  }

  String get quiz_error_no_questions {
    return Intl.message('No questions found for this quiz', name: 'quiz_error_no_questions', desc: '', args: []);
  }

  String get quiz_rules_title {
    return Intl.message('Quiz Rules & Instructions', name: 'quiz_rules_title', desc: '', args: []);
  }

  String get quiz_rule_1 {
    return Intl.message('Make sure you are in a quiet place with a stable internet connection before starting.', name: 'quiz_rule_1', desc: '', args: []);
  }

  String get quiz_rule_2 {
    return Intl.message("The timer starts as soon as you tap 'Start Quiz' and cannot be paused.", name: 'quiz_rule_2', desc: '', args: []);
  }

  String get quiz_rule_3 {
    return Intl.message('You earn points for each correct answer, and points are deducted for incorrect answers.', name: 'quiz_rule_3', desc: '', args: []);
  }

  String get quiz_rule_4 {
    return Intl.message('You can review your answers before the final submission if time remains.', name: 'quiz_rule_4', desc: '', args: []);
  }

  String get quiz_rules_disclaimer {
    return Intl.message("By tapping 'Start Quiz', you agree to academic integrity terms.", name: 'quiz_rules_disclaimer', desc: '', args: []);
  }

  String get driver_tracking_pickup_title {
    return Intl.message('Pickup Tracking', name: 'driver_tracking_pickup_title', desc: '', args: []);
  }

  String get driver_tracking_dropoff_title {
    return Intl.message('Drop-off Tracking', name: 'driver_tracking_dropoff_title', desc: '', args: []);
  }

  String get driver_tracking_all_done {
    return Intl.message('All picked up! 🎉', name: 'driver_tracking_all_done', desc: '', args: []);
  }

  String get driver_tracking_section_pending {
    return Intl.message('Pending', name: 'driver_tracking_section_pending', desc: '', args: []);
  }

  String get driver_tracking_section_done {
    return Intl.message('Picked Up', name: 'driver_tracking_section_done', desc: '', args: []);
  }

  String get driver_tracking_search_hint {
    return Intl.message('Search by student name...', name: 'driver_tracking_search_hint', desc: '', args: []);
  }

  String get driver_tracking_pickup_btn {
    return Intl.message('Pick Up', name: 'driver_tracking_pickup_btn', desc: '', args: []);
  }

  String get driver_tracking_badge_picked {
    return Intl.message('Picked', name: 'driver_tracking_badge_picked', desc: '', args: []);
  }

  String get driver_tracking_badge_dropped {
    return Intl.message('Dropped', name: 'driver_tracking_badge_dropped', desc: '', args: []);
  }

  String get driver_tracking_picked_at_prefix {
    return Intl.message('Picked up at', name: 'driver_tracking_picked_at_prefix', desc: '', args: []);
  }

  String get driver_tracking_follow_pickup {
    return Intl.message('Track Student Pickup', name: 'driver_tracking_follow_pickup', desc: '', args: []);
  }

  String get driver_tracking_follow_dropoff {
    return Intl.message('Track Student Drop-off', name: 'driver_tracking_follow_dropoff', desc: '', args: []);
  }

  String get perm_title {
    return Intl.message('We Ensure The Best Experience', name: 'perm_title', desc: '', args: []);
  }

  String get perm_subtitle {
    return Intl.message('Enable these services for the finest quality and premium user experience', name: 'perm_subtitle', desc: '', args: []);
  }

  String get perm_location_title {
    return Intl.message('Location', name: 'perm_location_title', desc: '', args: []);
  }

  String get perm_location_desc {
    return Intl.message('Enables bus tracking and accurate location services', name: 'perm_location_desc', desc: '', args: []);
  }

  String get perm_notification_title {
    return Intl.message('Notifications', name: 'perm_notification_title', desc: '', args: []);
  }

  String get perm_notification_desc {
    return Intl.message('Get trip alerts and important updates instantly', name: 'perm_notification_desc', desc: '', args: []);
  }

  String get perm_enable {
    return Intl.message('Enable', name: 'perm_enable', desc: '', args: []);
  }

  String get perm_enabled {
    return Intl.message('Enabled', name: 'perm_enabled', desc: '', args: []);
  }

  String get perm_continue {
    return Intl.message('Continue', name: 'perm_continue', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'fr'),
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
