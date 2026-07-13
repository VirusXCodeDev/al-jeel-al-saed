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

  String get common_required => Intl.message('Required', name: 'common_required', args: []);
  String get common_cancel => Intl.message('Cancel', name: 'common_cancel', args: []);
  String get common_confirm => Intl.message('Confirm', name: 'common_confirm', args: []);
  String get common_save => Intl.message('Save', name: 'common_save', args: []);
  String get common_retry => Intl.message('Retry', name: 'common_retry', args: []);
  String get common_or => Intl.message('Or', name: 'common_or', args: []);
  String get common_free => Intl.message('Free', name: 'common_free', args: []);
  String get common_yes => Intl.message('Yes', name: 'common_yes', args: []);
  String get common_no => Intl.message('No', name: 'common_no', args: []);
  String get common_view_all => Intl.message('View All', name: 'common_view_all', args: []);
  String get common_add => Intl.message('Add', name: 'common_add', args: []);
  String get common_back => Intl.message('Back', name: 'common_back', args: []);
  String get common_loading => Intl.message('Loading...', name: 'common_loading', args: []);
  String get common_error_generic => Intl.message('An error occurred, please try again', name: 'common_error_generic', args: []);

  String get auth_entry_welcome => Intl.message('Welcome', name: 'auth_entry_welcome', args: []);
  String get auth_entry_choose_method => Intl.message('Choose a way to continue', name: 'auth_entry_choose_method', args: []);
  String get auth_entry_phone_title => Intl.message('Sign in with Phone', name: 'auth_entry_phone_title', args: []);
  String get auth_entry_phone_subtitle => Intl.message('Quick confirmation via SMS', name: 'auth_entry_phone_subtitle', args: []);
  String get auth_entry_email_title => Intl.message('Sign in with Email', name: 'auth_entry_email_title', args: []);
  String get auth_entry_email_subtitle => Intl.message('Use email and password', name: 'auth_entry_email_subtitle', args: []);
  String get auth_entry_register_title => Intl.message('Create New Account', name: 'auth_entry_register_title', args: []);
  String get auth_entry_register_subtitle => Intl.message('Join us and start your learning journey', name: 'auth_entry_register_subtitle', args: []);

  String get auth_method_title => Intl.message('Create Account', name: 'auth_method_title', args: []);
  String get auth_method_subtitle => Intl.message('Choose a registration method', name: 'auth_method_subtitle', args: []);
  String get auth_method_phone_title => Intl.message('Register with Phone', name: 'auth_method_phone_title', args: []);
  String get auth_method_email_title => Intl.message('Register with Email', name: 'auth_method_email_title', args: []);

  String get account_type_title => Intl.message('Choose Account Type', name: 'account_type_title', args: []);
  String get account_type_driver => Intl.message('Driver', name: 'account_type_driver', args: []);
  String get account_type_driver_subtitle => Intl.message('Safe student transportation', name: 'account_type_driver_subtitle', args: []);
  String get account_type_student => Intl.message('Student', name: 'account_type_student', args: []);
  String get account_type_student_subtitle => Intl.message('Smart learning journey', name: 'account_type_student_subtitle', args: []);

  String get login_welcome_back => Intl.message('Welcome Back', name: 'login_welcome_back', args: []);
  String get login_subtitle => Intl.message('Sign in to continue', name: 'login_subtitle', args: []);
  String get login_email_hint => Intl.message('example@gmail.com', name: 'login_email_hint', args: []);
  String get login_password_placeholder => Intl.message('••••••••', name: 'login_password_placeholder', args: []);
  String get login_with_phone => Intl.message('Sign in with Phone', name: 'login_with_phone', args: []);
  String get login_biometric_prompt => Intl.message('Please sign in manually once to re-enable biometrics', name: 'login_biometric_prompt', args: []);
  String get login_biometric_re_link => Intl.message('Please sign in manually once to re-link biometrics', name: 'login_biometric_re_link', args: []);

  String get phone_login_subtitle => Intl.message('Enter your phone number to receive a verification code', name: 'phone_login_subtitle', args: []);
  String get phone_login_label => Intl.message('Phone Number', name: 'phone_login_label', args: []);
  String get phone_login_hint => Intl.message('07*********', name: 'phone_login_hint', args: []);
  String get phone_login_send_code => Intl.message('Send Verification Code', name: 'phone_login_send_code', args: []);
  String get phone_login_with_email => Intl.message('Sign in with Email', name: 'phone_login_with_email', args: []);

  String get otp_title => Intl.message('Verify Code', name: 'otp_title', args: []);
  String otp_subtitle(String phoneNumber) => Intl.message('Enter the code sent to $phoneNumber', name: 'otp_subtitle', args: [phoneNumber]);
  String get otp_no_code => Intl.message("Didn't receive the code? ", name: 'otp_no_code', args: []);
  String get otp_resend => Intl.message('Resend', name: 'otp_resend', args: []);
  String get otp_verify => Intl.message('Verify', name: 'otp_verify', args: []);
  String get otp_resent => Intl.message('Code resent successfully', name: 'otp_resent', args: []);

  String get signup_title => Intl.message('Create New Account', name: 'signup_title', args: []);
  String get signup_subtitle => Intl.message('Join us and start your learning journey', name: 'signup_subtitle', args: []);
  String get signup_full_name_label => Intl.message('Full Name', name: 'signup_full_name_label', args: []);
  String get signup_full_name_hint => Intl.message('John Doe', name: 'signup_full_name_hint', args: []);
  String get signup_phone_hint => Intl.message('07*********', name: 'signup_phone_hint', args: []);
  String get signup_password_min_length => Intl.message('Must be at least 8 characters', name: 'signup_password_min_length', args: []);
  String get signup_confirm_password_label => Intl.message('Confirm Password', name: 'signup_confirm_password_label', args: []);
  String get signup_password_mismatch => Intl.message('Passwords do not match', name: 'signup_password_mismatch', args: []);
  String get signup_terms_agree => Intl.message('I agree to the ', name: 'signup_terms_agree', args: []);
  String get signup_terms => Intl.message('Terms and Conditions', name: 'signup_terms', args: []);
  String get signup_and => Intl.message(' and ', name: 'signup_and', args: []);
  String get signup_privacy => Intl.message('Privacy Policy', name: 'signup_privacy', args: []);
  String get signup_button => Intl.message('Sign Up', name: 'signup_button', args: []);
  String get signup_success_title => Intl.message('Success', name: 'signup_success_title', args: []);
  String get signup_have_account => Intl.message('Already have an account? ', name: 'signup_have_account', args: []);
  String get signup_login_link => Intl.message('Sign In', name: 'signup_login_link', args: []);

  String get forgot_password_subtitle => Intl.message("Enter your email and we'll send you a password reset link", name: 'forgot_password_subtitle', args: []);
  String get forgot_password_send => Intl.message('Send Link', name: 'forgot_password_send', args: []);
  String get forgot_password_sent => Intl.message('Password reset link sent', name: 'forgot_password_sent', args: []);

  String get reset_password_title => Intl.message('Reset Password', name: 'reset_password_title', args: []);
  String get reset_password_subtitle => Intl.message('Enter your new password', name: 'reset_password_subtitle', args: []);
  String get reset_password_new_label => Intl.message('New Password', name: 'reset_password_new_label', args: []);
  String get reset_password_min_length => Intl.message('At least 8 characters required', name: 'reset_password_min_length', args: []);
  String get reset_password_confirm => Intl.message('Confirm', name: 'reset_password_confirm', args: []);

  String get home_greeting => Intl.message('Hello', name: 'home_greeting', args: []);
  String get home_learning_prompt => Intl.message("Let's start learning, exciting lessons await you today!", name: 'home_learning_prompt', args: []);
  String get home_search_placeholder => Intl.message('Search for your school...', name: 'home_search_placeholder', args: []);
  String get home_subjects_section => Intl.message('Subjects', name: 'home_subjects_section', args: []);
  String get home_today_trip => Intl.message("Today's Trip", name: 'home_today_trip', args: []);
  String get home_suggested_courses => Intl.message('Suggested Courses', name: 'home_suggested_courses', args: []);
  String get home_bus_title => Intl.message('The bus is on its way', name: 'home_bus_title', args: []);
  String get home_bus_eta_prefix => Intl.message('Arriving in ', name: 'home_bus_eta_prefix', args: []);
  String get home_track_trip => Intl.message('Track Trip', name: 'home_track_trip', args: []);
  String get home_nav_home => Intl.message('Home', name: 'home_nav_home', args: []);
  String get home_nav_trips => Intl.message('Trips', name: 'home_nav_trips', args: []);
  String get home_nav_account => Intl.message('Account', name: 'home_nav_account', args: []);
  String get home_nav_my_courses => Intl.message('My Courses', name: 'home_nav_my_courses', args: []);
  String get home_nav_explore => Intl.message('Explore', name: 'home_nav_explore', args: []);
  String get home_biometric_title => Intl.message('Quick Biometric Login', name: 'home_biometric_title', args: []);
  String get home_biometric_description => Intl.message('Enable fingerprint or Face ID for quick access to your account without entering your password each time.', name: 'home_biometric_description', args: []);
  String get home_biometric_enable => Intl.message('Enable Now', name: 'home_biometric_enable', args: []);
  String get home_biometric_later => Intl.message('Not Now', name: 'home_biometric_later', args: []);
  String get home_biometric_fingerprint => Intl.message('Fingerprint', name: 'home_biometric_fingerprint', args: []);
  String get home_biometric_faceid => Intl.message('Face ID', name: 'home_biometric_faceid', args: []);
  String get home_biometric_auth_reason => Intl.message('Confirm your identity to enable biometric login', name: 'home_biometric_auth_reason', args: []);

  String get courses_title => Intl.message('Courses', name: 'courses_title', args: []);
  String get course_details_tab_overview => Intl.message('Overview', name: 'course_details_tab_overview', args: []);
  String get course_details_tab_curriculum => Intl.message('Curriculum', name: 'course_details_tab_curriculum', args: []);
  String get course_details_tab_reviews => Intl.message('Reviews', name: 'course_details_tab_reviews', args: []);
  String get course_details_about => Intl.message('About Course', name: 'course_details_about', args: []);
  String get course_details_what_learn => Intl.message("What You'll Learn", name: 'course_details_what_learn', args: []);
  String get course_details_includes => Intl.message('Course Includes', name: 'course_details_includes', args: []);
  String course_details_students_stat(String count) => Intl.message('$count students', name: 'course_details_students_stat', args: [count]);
  String course_details_lessons_stat(String count) => Intl.message('$count lessons', name: 'course_details_lessons_stat', args: [count]);
  String get course_details_no_content => Intl.message('No content yet', name: 'course_details_no_content', args: []);
  String get course_details_view_all_curriculum => Intl.message('View Full Curriculum', name: 'course_details_view_all_curriculum', args: []);
  String get course_details_no_lessons => Intl.message('No lessons', name: 'course_details_no_lessons', args: []);
  String get course_details_no_reviews => Intl.message('No reviews yet', name: 'course_details_no_reviews', args: []);
  String get course_details_add_review => Intl.message('Add Review', name: 'course_details_add_review', args: []);
  String get course_details_review_hint => Intl.message('Write here...', name: 'course_details_review_hint', args: []);
  String get course_details_review_sent => Intl.message('Your review was submitted', name: 'course_details_review_sent', args: []);
  String course_details_reviews_stat(String count) => Intl.message('$count reviews', name: 'course_details_reviews_stat', args: [count]);
  String get course_details_free_enroll => Intl.message('Enroll for Free', name: 'course_details_free_enroll', args: []);
  String get course_details_continue_learning => Intl.message('Continue Learning', name: 'course_details_continue_learning', args: []);
  String get course_details_buy => Intl.message('Buy Course', name: 'course_details_buy', args: []);

  String get my_courses_title => Intl.message('My Courses', name: 'my_courses_title', args: []);
  String get my_courses_subtitle => Intl.message('Track your study progress in courses', name: 'my_courses_subtitle', args: []);
  String get my_courses_in_progress => Intl.message('In Progress', name: 'my_courses_in_progress', args: []);
  String get my_courses_completed => Intl.message('Completed', name: 'my_courses_completed', args: []);
  String get my_courses_empty_in_progress => Intl.message('No courses in progress', name: 'my_courses_empty_in_progress', args: []);
  String get my_courses_empty_completed => Intl.message('No completed courses yet', name: 'my_courses_empty_completed', args: []);
  String get my_courses_lessons_suffix => Intl.message(' lessons', name: 'my_courses_lessons_suffix', args: []);
  String get my_courses_hours_suffix => Intl.message(' learning hours', name: 'my_courses_hours_suffix', args: []);

  String get notifications_title => Intl.message('Notifications', name: 'notifications_title', args: []);
  String get notifications_mark_all => Intl.message('Mark All as Read', name: 'notifications_mark_all', args: []);
  String get notifications_empty_title => Intl.message('No Notifications', name: 'notifications_empty_title', args: []);
  String get notifications_empty_subtitle => Intl.message('Your notifications will appear here when they arrive', name: 'notifications_empty_subtitle', args: []);

  String get account_title => Intl.message('Personal Account', name: 'account_title', args: []);
  String get account_default_name => Intl.message('User', name: 'account_default_name', args: []);
  String get account_stat_trips => Intl.message('Completed Trips', name: 'account_stat_trips', args: []);
  String get account_stat_driver_rating => Intl.message('Driver Rating', name: 'account_stat_driver_rating', args: []);
  String get account_stat_learning_hours => Intl.message('Learning Hours', name: 'account_stat_learning_hours', args: []);
  String get account_stat_courses_completed => Intl.message('Completed Courses', name: 'account_stat_courses_completed', args: []);
  String get account_logout => Intl.message('Logout', name: 'account_logout', args: []);

  String get menu_section_account => Intl.message('Account', name: 'menu_section_account', args: []);
  String get menu_section_study => Intl.message('Study', name: 'menu_section_study', args: []);
  String get menu_section_payments => Intl.message('Payments & Subscriptions', name: 'menu_section_payments', args: []);
  String get menu_section_transport => Intl.message('School Transport', name: 'menu_section_transport', args: []);
  String get menu_section_notifications => Intl.message('Notifications', name: 'menu_section_notifications', args: []);
  String get menu_section_support => Intl.message('Support', name: 'menu_section_support', args: []);
  String get menu_section_general => Intl.message('General', name: 'menu_section_general', args: []);
  String get menu_edit_profile => Intl.message('Edit Profile', name: 'menu_edit_profile', args: []);
  String get menu_edit_profile_sub => Intl.message('Update your personal information', name: 'menu_edit_profile_sub', args: []);
  String get menu_account_settings => Intl.message('Account Settings', name: 'menu_account_settings', args: []);
  String get menu_account_settings_sub => Intl.message('Manage password and privacy', name: 'menu_account_settings_sub', args: []);
  String get menu_courses => Intl.message('Courses', name: 'menu_courses', args: []);
  String get menu_courses_sub => Intl.message('View all enrolled courses', name: 'menu_courses_sub', args: []);
  String get menu_grades => Intl.message('Grades & Results', name: 'menu_grades', args: []);
  String get menu_grades_sub => Intl.message('View exam results', name: 'menu_grades_sub', args: []);
  String get menu_exams => Intl.message('Exams', name: 'menu_exams', args: []);
  String get menu_exams_sub => Intl.message('Upcoming and completed exams', name: 'menu_exams_sub', args: []);
  String get menu_certificates => Intl.message('Certificates', name: 'menu_certificates', args: []);
  String get menu_certificates_sub => Intl.message('Certificates for completed courses', name: 'menu_certificates_sub', args: []);
  String get menu_favorites => Intl.message('Favorites', name: 'menu_favorites', args: []);
  String get menu_favorites_sub => Intl.message('Saved courses', name: 'menu_favorites_sub', args: []);
  String get menu_cart => Intl.message('Cart', name: 'menu_cart', args: []);
  String get menu_cart_sub => Intl.message('Courses added before payment', name: 'menu_cart_sub', args: []);
  String get menu_payments => Intl.message('Payment History', name: 'menu_payments', args: []);
  String get menu_payments_sub => Intl.message('Previous transactions and invoices', name: 'menu_payments_sub', args: []);
  String get menu_payment_methods => Intl.message('Payment Methods', name: 'menu_payment_methods', args: []);
  String get menu_payment_methods_sub => Intl.message('Saved cards and wallets', name: 'menu_payment_methods_sub', args: []);
  String get menu_transport => Intl.message('School Transport', name: 'menu_transport', args: []);
  String get menu_transport_sub => Intl.message("Track today's trip", name: 'menu_transport_sub', args: []);
  String get menu_trips_history => Intl.message('Trip History', name: 'menu_trips_history', args: []);
  String get menu_trips_history_sub => Intl.message('All previous trips', name: 'menu_trips_history_sub', args: []);
  String get menu_notifications => Intl.message('Notifications', name: 'menu_notifications', args: []);
  String get menu_notifications_sub => Intl.message('Latest updates and alerts', name: 'menu_notifications_sub', args: []);
  String get menu_notification_settings => Intl.message('Notification Settings', name: 'menu_notification_settings', args: []);
  String get menu_notification_settings_sub => Intl.message('Control notification types', name: 'menu_notification_settings_sub', args: []);
  String get menu_help => Intl.message('Help & Support', name: 'menu_help', args: []);
  String get menu_help_sub => Intl.message('FAQs and contact methods', name: 'menu_help_sub', args: []);
  String get menu_language => Intl.message('Language', name: 'menu_language', args: []);
  String get menu_about => Intl.message('About App', name: 'menu_about', args: []);
  String get menu_about_sub => Intl.message('Version and app information', name: 'menu_about_sub', args: []);
  String get menu_privacy => Intl.message('Privacy Policy', name: 'menu_privacy', args: []);
  String get menu_privacy_sub => Intl.message('Data usage policy', name: 'menu_privacy_sub', args: []);
  String get menu_terms => Intl.message('Terms & Conditions', name: 'menu_terms', args: []);

  String get account_settings_title => Intl.message('Account Settings', name: 'account_settings_title', args: []);
  String get account_settings_change_password => Intl.message('Change Password', name: 'account_settings_change_password', args: []);
  String get account_settings_biometric => Intl.message('Biometric Login', name: 'account_settings_biometric', args: []);
  String get account_settings_delete => Intl.message('Delete Account', name: 'account_settings_delete', args: []);

  String get change_password_title => Intl.message('Change Password', name: 'change_password_title', args: []);
  String get change_password_current_label => Intl.message('Current Password', name: 'change_password_current_label', args: []);
  String get change_password_new_label => Intl.message('New Password', name: 'change_password_new_label', args: []);
  String get change_password_strength => Intl.message('Password Strength', name: 'change_password_strength', args: []);
  String get change_password_weak => Intl.message('Weak', name: 'change_password_weak', args: []);
  String get change_password_medium => Intl.message('Medium', name: 'change_password_medium', args: []);
  String get change_password_good => Intl.message('Good', name: 'change_password_good', args: []);
  String get change_password_strong => Intl.message('Strong', name: 'change_password_strong', args: []);
  String get change_password_confirm_label => Intl.message('Confirm New Password', name: 'change_password_confirm_label', args: []);
  String get change_password_min_length => Intl.message('Must be at least 8 characters', name: 'change_password_min_length', args: []);
  String get change_password_mismatch => Intl.message("Passwords don't match", name: 'change_password_mismatch', args: []);

  String get delete_account_title => Intl.message('Delete Account', name: 'delete_account_title', args: []);
  String get delete_account_confirm_title => Intl.message('Are you sure you want to delete your account?', name: 'delete_account_confirm_title', args: []);
  String get delete_account_warning => Intl.message('This action is permanent and cannot be undone. Deleting your account will remove all of the following data:', name: 'delete_account_warning', args: []);
  String get delete_account_item_courses => Intl.message('Enrolled courses', name: 'delete_account_item_courses', args: []);
  String get delete_account_item_payments => Intl.message('Payment history and invoices', name: 'delete_account_item_payments', args: []);
  String get delete_account_item_results => Intl.message('Results and academic progress', name: 'delete_account_item_results', args: []);
  String get delete_account_item_data => Intl.message('All account data', name: 'delete_account_item_data', args: []);
  String get delete_account_proceed => Intl.message('Proceed with Deletion', name: 'delete_account_proceed', args: []);
  String get delete_account_cancel => Intl.message('Cancel', name: 'delete_account_cancel', args: []);
  String get delete_account_reason_title => Intl.message('Why do you want to leave?', name: 'delete_account_reason_title', args: []);
  String get delete_account_reason_1 => Intl.message("I don't want to use the app", name: 'delete_account_reason_1', args: []);
  String get delete_account_reason_2 => Intl.message('I encountered a technical issue', name: 'delete_account_reason_2', args: []);
  String get delete_account_reason_3 => Intl.message('I have another reason', name: 'delete_account_reason_3', args: []);
  String get delete_account_final_title => Intl.message('Final Confirmation', name: 'delete_account_final_title', args: []);
  String get delete_account_final_message => Intl.message('Your account will be permanently deleted. Are you sure?', name: 'delete_account_final_message', args: []);
  String get delete_account_final_confirm => Intl.message('Yes, Delete', name: 'delete_account_final_confirm', args: []);
  String get delete_account_final_cancel => Intl.message('Cancel Deletion', name: 'delete_account_final_cancel', args: []);

  String get edit_profile_title => Intl.message('Edit Profile', name: 'edit_profile_title', args: []);
  String get edit_profile_full_name_label => Intl.message('Full Name', name: 'edit_profile_full_name_label', args: []);
  String get edit_profile_full_name_hint => Intl.message('John Doe', name: 'edit_profile_full_name_hint', args: []);
  String get edit_profile_email_label => Intl.message('Email', name: 'edit_profile_email_label', args: []);
  String get edit_profile_email_hint => Intl.message('example@gmail.com', name: 'edit_profile_email_hint', args: []);
  String get edit_profile_phone_label => Intl.message('Phone Number', name: 'edit_profile_phone_label', args: []);
  String get edit_profile_grade_label => Intl.message('Grade', name: 'edit_profile_grade_label', args: []);
  String get edit_profile_grade_10 => Intl.message('Grade 10', name: 'edit_profile_grade_10', args: []);
  String get edit_profile_grade_11 => Intl.message('Grade 11', name: 'edit_profile_grade_11', args: []);
  String get edit_profile_grade_12 => Intl.message('Grade 12', name: 'edit_profile_grade_12', args: []);
  String get edit_profile_grade_7 => Intl.message('Grade 7', name: 'edit_profile_grade_7', args: []);
  String get edit_profile_grade_8 => Intl.message('Grade 8', name: 'edit_profile_grade_8', args: []);
  String get edit_profile_grade_9 => Intl.message('Grade 9', name: 'edit_profile_grade_9', args: []);
  String get edit_profile_school_label => Intl.message('School', name: 'edit_profile_school_label', args: []);
  String get edit_profile_school_hint => Intl.message('Al Noor Model School', name: 'edit_profile_school_hint', args: []);
  String get edit_profile_save => Intl.message('Save Changes', name: 'edit_profile_save', args: []);

  String get biometric_title => Intl.message('Biometric Login', name: 'biometric_title', args: []);
  String get biometric_subtitle => Intl.message('Quick and Secure Access', name: 'biometric_subtitle', args: []);
  String get biometric_description => Intl.message('Enable fingerprint (or Face ID) login for quick access to your account without entering a password.', name: 'biometric_description', args: []);
  String get biometric_unavailable => Intl.message('Your device does not support biometric login.', name: 'biometric_unavailable', args: []);
  String get biometric_enable_label => Intl.message('Enable Biometric Login', name: 'biometric_enable_label', args: []);
  String get biometric_auth_reason => Intl.message('Confirm your identity to enable biometric login', name: 'biometric_auth_reason', args: []);
  String get biometric_password_dialog_title => Intl.message('Enter Password', name: 'biometric_password_dialog_title', args: []);

  String get subjects_title => Intl.message('Subjects', name: 'subjects_title', args: []);
  String get subjects_math => Intl.message('Mathematics', name: 'subjects_math', args: []);
  String get subjects_science => Intl.message('Science', name: 'subjects_science', args: []);
  String get subjects_english => Intl.message('English Language', name: 'subjects_english', args: []);
  String get subjects_arabic => Intl.message('Arabic Language', name: 'subjects_arabic', args: []);
  String get subjects_physics => Intl.message('Physics', name: 'subjects_physics', args: []);
  String get subjects_chemistry => Intl.message('Chemistry', name: 'subjects_chemistry', args: []);

  String get support_title => Intl.message('Help & Support', name: 'support_title', args: []);
  String get support_banner_title => Intl.message('How can we\nhelp you?', name: 'support_banner_title', args: []);
  String get support_banner_subtitle => Intl.message('Our support team is always available to answer your questions and solve any problem you face.', name: 'support_banner_subtitle', args: []);
  String get support_how_help => Intl.message('How can we help you?', name: 'support_how_help', args: []);
  String get support_faq_title => Intl.message('FAQs', name: 'support_faq_title', args: []);
  String get support_faq_subtitle => Intl.message('Quick answers to most questions', name: 'support_faq_subtitle', args: []);
  String get support_report_title => Intl.message('Report a Problem', name: 'support_report_title', args: []);
  String get support_report_subtitle => Intl.message('Encountered a problem? Tell us about it', name: 'support_report_subtitle', args: []);
  String get support_contact_title => Intl.message('Contact Us', name: 'support_contact_title', args: []);
  String get support_contact_subtitle => Intl.message('Live chat and contact numbers', name: 'support_contact_subtitle', args: []);

  String get faq_title => Intl.message('Frequently Asked Questions', name: 'faq_title', args: []);
  String get faq_answer_title => Intl.message('Answer', name: 'faq_answer_title', args: []);
  String get faq_helpful => Intl.message('Was this answer helpful?', name: 'faq_helpful', args: []);
  String get faq_helpful_yes_response => Intl.message("Thank you! We're glad the answer was helpful.", name: 'faq_helpful_yes_response', args: []);
  String get faq_helpful_no_response => Intl.message("Thank you for your feedback. We'll work on improving the answer.", name: 'faq_helpful_no_response', args: []);

  String get language_picker_title => Intl.message('Choose Language', name: 'language_picker_title', args: []);
  String get account_picker_title => Intl.message('Choose Account', name: 'account_picker_title', args: []);
  String get account_picker_subtitle => Intl.message('Select the account you want to sign in to', name: 'account_picker_subtitle', args: []);

  String get common_user_default => Intl.message('User', name: 'common_user_default', args: []);

  String get faq_q1 => Intl.message('How can I enroll in a course?', name: 'faq_q1', args: []);
  String get faq_a1 => Intl.message('You can enroll in any course by following these steps:\n\n1. Search for the desired course in the Courses section.\n2. Tap the course to view its details.\n3. Tap "Enroll Now" or "Start Free" if the course is free.\n4. Complete the payment if required.\n5. You\'ll find the course in "My Courses" immediately after enrolling.', name: 'faq_a1', args: []);
  String get faq_q2 => Intl.message('How do I reset my password?', name: 'faq_q2', args: []);
  String get faq_a2 => Intl.message('To reset your password, follow these steps:\n\n1. Tap "Forgot Password" on the login screen.\n2. Enter your registered email address.\n3. You\'ll receive a message with a verification code.\n4. Enter the code and set a new password.', name: 'faq_a2', args: []);
  String get faq_q3 => Intl.message('Can I watch lessons without an internet connection?', name: 'faq_q3', args: []);
  String get faq_a3 => Intl.message('Currently, watching lessons requires an internet connection.\n\nWe are working on adding an offline download feature in upcoming updates. Please stay tuned.', name: 'faq_a3', args: []);
  String get faq_q4 => Intl.message('How do I get a course completion certificate?', name: 'faq_q4', args: []);
  String get faq_a4 => Intl.message('To get a course completion certificate:\n\n1. Complete all lessons in the course.\n2. Pass the final exam successfully.\n3. The certificate will appear automatically in the "Certificates" section of your profile.', name: 'faq_a4', args: []);
  String get faq_q5 => Intl.message('How can I contact the teacher?', name: 'faq_q5', args: []);
  String get faq_a5 => Intl.message('You can contact the teacher through:\n\n1. The comments and questions section inside each lesson.\n2. The direct messaging feature available on the course page.\n\nOur teachers strive to respond as soon as possible.', name: 'faq_a5', args: []);
  String get faq_q6 => Intl.message('What payment methods are available?', name: 'faq_q6', args: []);
  String get faq_a6 => Intl.message('We accept the following payment methods:\n\n1. Credit and debit cards (Visa, Mastercard).\n2. Digital wallets.\n3. Cash on delivery (in select areas).\n\nAll payment transactions are secured and encrypted.', name: 'faq_a6', args: []);
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'en'),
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
