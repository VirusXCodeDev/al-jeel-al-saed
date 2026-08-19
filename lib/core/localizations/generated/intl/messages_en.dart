// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(count) => "${count} lessons";

  static String m1(count) => "${count} reviews";

  static String m2(count) => "${count} students";

  static String m3(number) => "Bus No. ${number}";

  static String m4(done, remaining) =>
      "${done} picked up • ${remaining} remaining";

  static String m5(min) => "${min} min";

  static String m6(phoneNumber) => "Enter the code sent to ${phoneNumber}";

  static String m7(name, dist) => "${name} is ${dist}m away";

  static String m8(count) => "${count} Questions";

  static String m9(minutes) => "${minutes} min";

  static String m10(current, total) => "Question ${current} of ${total}";

  static String m11(count) => "${count} Correct";

  static String m12(count) => "${count} Wrong";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "account_default_name": MessageLookupByLibrary.simpleMessage("User"),
    "account_logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "account_picker_subtitle": MessageLookupByLibrary.simpleMessage(
      "Select the account you want to sign in to",
    ),
    "account_picker_title": MessageLookupByLibrary.simpleMessage(
      "Choose Account",
    ),
    "account_settings_biometric": MessageLookupByLibrary.simpleMessage(
      "Biometric Login",
    ),
    "account_settings_change_password": MessageLookupByLibrary.simpleMessage(
      "Change Password",
    ),
    "account_settings_delete": MessageLookupByLibrary.simpleMessage(
      "Delete Account",
    ),
    "account_settings_title": MessageLookupByLibrary.simpleMessage(
      "Account Settings",
    ),
    "account_stat_courses_completed": MessageLookupByLibrary.simpleMessage(
      "Completed Courses",
    ),
    "account_stat_driver_rating": MessageLookupByLibrary.simpleMessage(
      "Driver Rating",
    ),
    "account_stat_learning_hours": MessageLookupByLibrary.simpleMessage(
      "Learning Hours",
    ),
    "account_stat_trips": MessageLookupByLibrary.simpleMessage(
      "Completed Trips",
    ),
    "account_title": MessageLookupByLibrary.simpleMessage("Personal Account"),
    "account_type_driver": MessageLookupByLibrary.simpleMessage("Driver"),
    "account_type_driver_subtitle": MessageLookupByLibrary.simpleMessage(
      "Safe student transportation",
    ),
    "account_type_student": MessageLookupByLibrary.simpleMessage("Student"),
    "account_type_student_subtitle": MessageLookupByLibrary.simpleMessage(
      "Smart learning journey",
    ),
    "account_type_title": MessageLookupByLibrary.simpleMessage(
      "Choose Account Type",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("Al Jeel Al Sa\'ed"),
    "app_tagline": MessageLookupByLibrary.simpleMessage(
      "Learn, Compete, Excel",
    ),
    "auth_entry_choose_method": MessageLookupByLibrary.simpleMessage(
      "Choose a way to continue",
    ),
    "auth_entry_email_subtitle": MessageLookupByLibrary.simpleMessage(
      "Use email and password",
    ),
    "auth_entry_email_title": MessageLookupByLibrary.simpleMessage(
      "Sign in with Email",
    ),
    "auth_entry_phone_subtitle": MessageLookupByLibrary.simpleMessage(
      "Quick confirmation via SMS",
    ),
    "auth_entry_phone_title": MessageLookupByLibrary.simpleMessage(
      "Sign in with Phone",
    ),
    "auth_entry_register_subtitle": MessageLookupByLibrary.simpleMessage(
      "Join us and start your learning journey",
    ),
    "auth_entry_register_title": MessageLookupByLibrary.simpleMessage(
      "Create New Account",
    ),
    "auth_entry_welcome": MessageLookupByLibrary.simpleMessage("Welcome"),
    "auth_method_email_title": MessageLookupByLibrary.simpleMessage(
      "Register with Email",
    ),
    "auth_method_phone_title": MessageLookupByLibrary.simpleMessage(
      "Register with Phone",
    ),
    "auth_method_subtitle": MessageLookupByLibrary.simpleMessage(
      "Choose a registration method",
    ),
    "auth_method_title": MessageLookupByLibrary.simpleMessage("Create Account"),
    "biometric_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Confirm your identity to enable biometric login",
    ),
    "biometric_description": MessageLookupByLibrary.simpleMessage(
      "Enable fingerprint (or Face ID) login for quick access to your account without entering a password.",
    ),
    "biometric_enable_label": MessageLookupByLibrary.simpleMessage(
      "Enable Biometric Login",
    ),
    "biometric_password_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Enter Password",
    ),
    "biometric_not_enrolled_title": MessageLookupByLibrary.simpleMessage("No Biometrics Enrolled on Your Device"),
    "biometric_not_enrolled_body": MessageLookupByLibrary.simpleMessage("Please first add a fingerprint or Face ID in your phone settings, then come back to enable quick login in the app"),
    "biometric_open_phone_settings": MessageLookupByLibrary.simpleMessage("Open Phone Settings"),
    "biometric_subtitle": MessageLookupByLibrary.simpleMessage(
      "Quick and Secure Access",
    ),
    "biometric_title": MessageLookupByLibrary.simpleMessage("Biometric Login"),
    "biometric_unavailable": MessageLookupByLibrary.simpleMessage(
      "Your device does not support biometric login.",
    ),
    "change_password_confirm_label": MessageLookupByLibrary.simpleMessage(
      "Confirm New Password",
    ),
    "change_password_current_label": MessageLookupByLibrary.simpleMessage(
      "Current Password",
    ),
    "change_password_good": MessageLookupByLibrary.simpleMessage("Good"),
    "change_password_medium": MessageLookupByLibrary.simpleMessage("Medium"),
    "change_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "change_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "change_password_new_label": MessageLookupByLibrary.simpleMessage(
      "New Password",
    ),
    "change_password_strength": MessageLookupByLibrary.simpleMessage(
      "Password Strength",
    ),
    "change_password_strong": MessageLookupByLibrary.simpleMessage("Strong"),
    "change_password_title": MessageLookupByLibrary.simpleMessage(
      "Change Password",
    ),
    "change_password_weak": MessageLookupByLibrary.simpleMessage("Weak"),
    "chat_audio": MessageLookupByLibrary.simpleMessage("Audio"),
    "chat_closed_hint": MessageLookupByLibrary.simpleMessage(
      "This chat is closed",
    ),
    "chat_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this message?",
    ),
    "chat_delete_message": MessageLookupByLibrary.simpleMessage(
      "Delete Message",
    ),
    "chat_edit_message": MessageLookupByLibrary.simpleMessage("Edit Message"),
    "chat_image": MessageLookupByLibrary.simpleMessage("Image"),
    "chat_message_hint": MessageLookupByLibrary.simpleMessage(
      "Write a message...",
    ),
    "chat_no_rooms": MessageLookupByLibrary.simpleMessage("No chats available"),
    "chat_online": MessageLookupByLibrary.simpleMessage("Online"),
    "chat_pdf": MessageLookupByLibrary.simpleMessage("PDF File"),
    "chat_reconnect_failed": MessageLookupByLibrary.simpleMessage(
      "Connection failed",
    ),
    "chat_reconnecting": MessageLookupByLibrary.simpleMessage(
      "Reconnecting...",
    ),
    "chat_reply_to": MessageLookupByLibrary.simpleMessage("Replying to"),
    "chat_room_type_course": MessageLookupByLibrary.simpleMessage(
      "Course Room",
    ),
    "chat_room_type_personal": MessageLookupByLibrary.simpleMessage(
      "Personal Room",
    ),
    "chat_rooms_title": MessageLookupByLibrary.simpleMessage("Chats"),
    "chat_send": MessageLookupByLibrary.simpleMessage("Send"),
    "chat_typing": MessageLookupByLibrary.simpleMessage("typing..."),
    "common_add": MessageLookupByLibrary.simpleMessage("Add"),
    "common_back": MessageLookupByLibrary.simpleMessage("Back"),
    "common_cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "common_error_generic": MessageLookupByLibrary.simpleMessage(
      "An error occurred, please try again",
    ),
    "common_free": MessageLookupByLibrary.simpleMessage("Free"),
    "common_loading": MessageLookupByLibrary.simpleMessage("Loading..."),
    "common_no": MessageLookupByLibrary.simpleMessage("No"),
    "common_or": MessageLookupByLibrary.simpleMessage("Or"),
    "common_required": MessageLookupByLibrary.simpleMessage("Required"),
    "common_retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "common_save": MessageLookupByLibrary.simpleMessage("Save"),
    "common_user_default": MessageLookupByLibrary.simpleMessage("User"),
    "common_view_all": MessageLookupByLibrary.simpleMessage("View All"),
    "common_yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "course_details_about": MessageLookupByLibrary.simpleMessage(
      "About Course",
    ),
    "course_details_add_review": MessageLookupByLibrary.simpleMessage(
      "Add Review",
    ),
    "course_details_all_reviews": MessageLookupByLibrary.simpleMessage(
      "All Reviews",
    ),
    "course_details_buy": MessageLookupByLibrary.simpleMessage("Buy Course"),
    "course_details_continue_learning": MessageLookupByLibrary.simpleMessage(
      "Continue Learning",
    ),
    "course_details_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Delete your review?",
    ),
    "course_details_delete_review": MessageLookupByLibrary.simpleMessage(
      "Delete Review",
    ),
    "course_details_free_enroll": MessageLookupByLibrary.simpleMessage(
      "Enroll for Free",
    ),
    "course_details_includes": MessageLookupByLibrary.simpleMessage(
      "Course Includes",
    ),
    "course_details_lessons_stat": m0,
    "course_details_no_content": MessageLookupByLibrary.simpleMessage(
      "No content yet",
    ),
    "course_details_no_lessons": MessageLookupByLibrary.simpleMessage(
      "No lessons",
    ),
    "course_details_no_reviews": MessageLookupByLibrary.simpleMessage(
      "No reviews yet",
    ),
    "course_details_rating_required": MessageLookupByLibrary.simpleMessage(
      "Please select a star rating first",
    ),
    "course_details_review_deleted": MessageLookupByLibrary.simpleMessage(
      "Your review was deleted",
    ),
    "course_details_review_hint": MessageLookupByLibrary.simpleMessage(
      "Write here...",
    ),
    "course_details_review_sent": MessageLookupByLibrary.simpleMessage(
      "Your review was submitted",
    ),
    "course_details_review_updated": MessageLookupByLibrary.simpleMessage(
      "Your review was updated",
    ),
    "course_details_reviews_stat": m1,
    "course_details_students_stat": m2,
    "course_details_tab_curriculum": MessageLookupByLibrary.simpleMessage(
      "Curriculum",
    ),
    "course_details_tab_overview": MessageLookupByLibrary.simpleMessage(
      "Overview",
    ),
    "course_details_tab_reviews": MessageLookupByLibrary.simpleMessage(
      "Reviews",
    ),
    "course_details_update_review": MessageLookupByLibrary.simpleMessage(
      "Update Review",
    ),
    "course_details_view_all_curriculum": MessageLookupByLibrary.simpleMessage(
      "View Full Curriculum",
    ),
    "course_details_what_learn": MessageLookupByLibrary.simpleMessage(
      "What You\'ll Learn",
    ),
    "course_details_your_rating": MessageLookupByLibrary.simpleMessage(
      "Your Rating",
    ),
    "courses_category_empty": MessageLookupByLibrary.simpleMessage(
      "No courses in this category",
    ),
    "courses_title": MessageLookupByLibrary.simpleMessage("Courses"),
    "delete_account_cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "delete_account_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete your account?",
    ),
    "delete_account_final_cancel": MessageLookupByLibrary.simpleMessage(
      "Cancel Deletion",
    ),
    "delete_account_final_confirm": MessageLookupByLibrary.simpleMessage(
      "Yes, Delete",
    ),
    "delete_account_final_message": MessageLookupByLibrary.simpleMessage(
      "Your account will be permanently deleted. Are you sure?",
    ),
    "delete_account_final_title": MessageLookupByLibrary.simpleMessage(
      "Final Confirmation",
    ),
    "delete_account_item_courses": MessageLookupByLibrary.simpleMessage(
      "Enrolled courses",
    ),
    "delete_account_item_data": MessageLookupByLibrary.simpleMessage(
      "All account data",
    ),
    "delete_account_item_payments": MessageLookupByLibrary.simpleMessage(
      "Payment history and invoices",
    ),
    "delete_account_item_results": MessageLookupByLibrary.simpleMessage(
      "Results and academic progress",
    ),
    "delete_account_proceed": MessageLookupByLibrary.simpleMessage(
      "Proceed with Deletion",
    ),
    "delete_account_reason_1": MessageLookupByLibrary.simpleMessage(
      "I don\'t want to use the app",
    ),
    "delete_account_reason_2": MessageLookupByLibrary.simpleMessage(
      "I encountered a technical issue",
    ),
    "delete_account_reason_3": MessageLookupByLibrary.simpleMessage(
      "I have another reason",
    ),
    "delete_account_reason_title": MessageLookupByLibrary.simpleMessage(
      "Why do you want to leave?",
    ),
    "delete_account_title": MessageLookupByLibrary.simpleMessage(
      "Delete Account",
    ),
    "delete_account_warning": MessageLookupByLibrary.simpleMessage(
      "This action is permanent and cannot be undone. Deleting your account will remove all of the following data:",
    ),
    "driver_all_picked_up": MessageLookupByLibrary.simpleMessage(
      "All students picked up 🎉",
    ),
    "driver_bus_number": m3,
    "driver_can_finish": MessageLookupByLibrary.simpleMessage(
      "You can finish the trip now",
    ),
    "driver_choose_trip_type": MessageLookupByLibrary.simpleMessage(
      "Choose trip type",
    ),
    "driver_confirm_finish": MessageLookupByLibrary.simpleMessage("Finish"),
    "driver_radar_already_exists": MessageLookupByLibrary.simpleMessage(
      "A radar already exists nearby",
    ),
    "driver_radar_approaching": MessageLookupByLibrary.simpleMessage(
      "⚠️ Radar Ahead",
    ),
    "driver_radar_approaching_body": m7,
    "driver_radar_confirm_body": MessageLookupByLibrary.simpleMessage(
      "Your current location will be submitted for admin review",
    ),
    "driver_radar_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Report Radar?",
    ),
    "driver_radar_no_location": MessageLookupByLibrary.simpleMessage(
      "Current location unavailable",
    ),
    "driver_radar_rate_limited": MessageLookupByLibrary.simpleMessage(
      "Limit reached, try again later",
    ),
    "driver_radar_report": MessageLookupByLibrary.simpleMessage("Report Radar"),
    "driver_radar_speed_camera": MessageLookupByLibrary.simpleMessage(
      "Speed Camera",
    ),
    "driver_radar_submitted": MessageLookupByLibrary.simpleMessage(
      "Radar submitted for review",
    ),
    "driver_dropoff_list": MessageLookupByLibrary.simpleMessage(
      "Drop-off List",
    ),
    "driver_finish_dialog_body": MessageLookupByLibrary.simpleMessage(
      "The current trip will end and you won\'t be able to resume it",
    ),
    "driver_finish_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Finish Trip?",
    ),
    "driver_finish_trip": MessageLookupByLibrary.simpleMessage("Finish Trip"),
    "driver_finishing_trip": MessageLookupByLibrary.simpleMessage(
      "Finishing trip...",
    ),
    "driver_my_bus": MessageLookupByLibrary.simpleMessage("My Bus"),
    "driver_no_bus_subtitle": MessageLookupByLibrary.simpleMessage(
      "Contact the school administration to assign a bus to you",
    ),
    "driver_no_bus_title": MessageLookupByLibrary.simpleMessage(
      "No bus assigned",
    ),
    "driver_no_students": MessageLookupByLibrary.simpleMessage(
      "No students registered for this trip",
    ),
    "driver_picked_up": MessageLookupByLibrary.simpleMessage("Picked Up"),
    "driver_pickup_action": MessageLookupByLibrary.simpleMessage("Pick Up"),
    "driver_progress_summary": m4,
    "driver_status_ready": MessageLookupByLibrary.simpleMessage("Ready"),
    "driver_student_fallback": MessageLookupByLibrary.simpleMessage("Student"),
    "driver_students_list": MessageLookupByLibrary.simpleMessage(
      "Student List",
    ),
    "driver_trip_active_dropoff": MessageLookupByLibrary.simpleMessage(
      "Return Trip",
    ),
    "driver_trip_active_pickup": MessageLookupByLibrary.simpleMessage(
      "Outbound Trip",
    ),
    "driver_trip_dropoff_route": MessageLookupByLibrary.simpleMessage(
      "School ← Homes",
    ),
    "driver_trip_dropoff_subtitle": MessageLookupByLibrary.simpleMessage(
      "Drop off students at their homes",
    ),
    "driver_trip_evening": MessageLookupByLibrary.simpleMessage("Return Trip"),
    "driver_trip_morning": MessageLookupByLibrary.simpleMessage("Outbound Trip"),
    "driver_trip_pickup_route": MessageLookupByLibrary.simpleMessage(
      "Homes ← School",
    ),
    "driver_trip_pickup_subtitle": MessageLookupByLibrary.simpleMessage(
      "Pick up students from their homes",
    ),
    "driver_trip_progress": MessageLookupByLibrary.simpleMessage(
      "Trip Progress",
    ),
    "driver_ws_connecting": MessageLookupByLibrary.simpleMessage(
      "Connecting...",
    ),
    "edit_profile_email_hint": MessageLookupByLibrary.simpleMessage(
      "example@gmail.com",
    ),
    "edit_profile_email_label": MessageLookupByLibrary.simpleMessage("Email"),
    "edit_profile_full_name_hint": MessageLookupByLibrary.simpleMessage(
      "John Doe",
    ),
    "edit_profile_full_name_label": MessageLookupByLibrary.simpleMessage(
      "Full Name",
    ),
    "edit_profile_grade_10": MessageLookupByLibrary.simpleMessage("Grade 10"),
    "edit_profile_grade_11": MessageLookupByLibrary.simpleMessage("Grade 11"),
    "edit_profile_grade_12": MessageLookupByLibrary.simpleMessage("Grade 12"),
    "edit_profile_grade_7": MessageLookupByLibrary.simpleMessage("Grade 7"),
    "edit_profile_grade_8": MessageLookupByLibrary.simpleMessage("Grade 8"),
    "edit_profile_grade_9": MessageLookupByLibrary.simpleMessage("Grade 9"),
    "edit_profile_grade_label": MessageLookupByLibrary.simpleMessage("Grade"),
    "edit_profile_phone_label": MessageLookupByLibrary.simpleMessage(
      "Phone Number",
    ),
    "edit_profile_save": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "edit_profile_school_hint": MessageLookupByLibrary.simpleMessage(
      "Al Noor Model School",
    ),
    "edit_profile_school_label": MessageLookupByLibrary.simpleMessage("School"),
    "edit_profile_title": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "email_hint": MessageLookupByLibrary.simpleMessage("Email"),
    "faq_a1": MessageLookupByLibrary.simpleMessage(
      "You can log in using your email and password or your phone number.",
    ),
    "faq_a2": MessageLookupByLibrary.simpleMessage(
      "Go to the login page and tap \'Forgot Password\', then follow the instructions.",
    ),
    "faq_a3": MessageLookupByLibrary.simpleMessage(
      "Open the course details and tap \'Buy Course\' or \'Enroll for Free\' if the course is free.",
    ),
    "faq_a4": MessageLookupByLibrary.simpleMessage(
      "You can contact the teacher through the course chat room on the course details page.",
    ),
    "faq_a5": MessageLookupByLibrary.simpleMessage(
      "Mental Math is an interactive app that helps you develop your arithmetic and mental calculation skills.",
    ),
    "faq_a6": MessageLookupByLibrary.simpleMessage(
      "You can track your progress in the \'My Courses\' section, where each course shows your completion percentage and completed lessons.",
    ),
    "faq_answer_title": MessageLookupByLibrary.simpleMessage("Answer"),
    "faq_helpful": MessageLookupByLibrary.simpleMessage(
      "Was this answer helpful?",
    ),
    "faq_helpful_no_response": MessageLookupByLibrary.simpleMessage(
      "Thank you for your feedback. We\'ll work on improving the answer.",
    ),
    "faq_helpful_yes_response": MessageLookupByLibrary.simpleMessage(
      "Thank you! We\'re glad the answer was helpful.",
    ),
    "faq_q1": MessageLookupByLibrary.simpleMessage("How do I log in?"),
    "faq_q2": MessageLookupByLibrary.simpleMessage(
      "How do I reset my password?",
    ),
    "faq_q3": MessageLookupByLibrary.simpleMessage(
      "How do I enroll in a course?",
    ),
    "faq_q4": MessageLookupByLibrary.simpleMessage(
      "How do I contact the teacher?",
    ),
    "faq_q5": MessageLookupByLibrary.simpleMessage("What is Mental Math?"),
    "faq_q6": MessageLookupByLibrary.simpleMessage(
      "How do I track my course progress?",
    ),
    "faq_title": MessageLookupByLibrary.simpleMessage(
      "Frequently Asked Questions",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgot_password_send": MessageLookupByLibrary.simpleMessage("Send Link"),
    "forgot_password_sent": MessageLookupByLibrary.simpleMessage(
      "Password reset link sent",
    ),
    "forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Enter your email and we\'ll send you a password reset link",
    ),
    "get_started": MessageLookupByLibrary.simpleMessage("Get Started"),
    "have_account": MessageLookupByLibrary.simpleMessage(
      "Already have an account? ",
    ),
    "home_biometric_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Confirm your identity to enable biometric login",
    ),
    "home_biometric_description": MessageLookupByLibrary.simpleMessage(
      "Enable fingerprint or Face ID for quick access to your account without entering your password each time.",
    ),
    "home_biometric_enable": MessageLookupByLibrary.simpleMessage("Enable Now"),
    "home_biometric_faceid": MessageLookupByLibrary.simpleMessage("Face ID"),
    "home_biometric_fingerprint": MessageLookupByLibrary.simpleMessage(
      "Fingerprint",
    ),
    "home_biometric_later": MessageLookupByLibrary.simpleMessage("Not Now"),
    "home_biometric_title": MessageLookupByLibrary.simpleMessage(
      "Quick Biometric Login",
    ),
    "home_bus_arriving": MessageLookupByLibrary.simpleMessage(
      "Bus is arriving!",
    ),
    "home_bus_driver": MessageLookupByLibrary.simpleMessage("Driver"),
    "home_bus_eta_minutes": m5,
    "home_bus_eta_prefix": MessageLookupByLibrary.simpleMessage("Arriving in "),
    "home_bus_no_bus": MessageLookupByLibrary.simpleMessage(
      "No bus assigned to you",
    ),
    "home_bus_no_trip": MessageLookupByLibrary.simpleMessage(
      "No active trip right now",
    ),
    "home_bus_number": MessageLookupByLibrary.simpleMessage("Bus No."),
    "home_bus_picked_up": MessageLookupByLibrary.simpleMessage(
      "You have boarded the bus",
    ),
    "home_bus_reconnecting": MessageLookupByLibrary.simpleMessage(
      "Reconnecting...",
    ),
    "home_bus_title": MessageLookupByLibrary.simpleMessage(
      "The bus is on its way",
    ),
    "home_greeting": MessageLookupByLibrary.simpleMessage("Hello"),
    "home_learning_prompt": MessageLookupByLibrary.simpleMessage(
      "Let\'s start learning, exciting lessons await you today!",
    ),
    "home_nav_account": MessageLookupByLibrary.simpleMessage("Account"),
    "home_nav_home": MessageLookupByLibrary.simpleMessage("Home"),
    "home_nav_mental_math": MessageLookupByLibrary.simpleMessage("Mental Math"),
    "home_nav_my_courses": MessageLookupByLibrary.simpleMessage("My Courses"),
    "home_nav_trips": MessageLookupByLibrary.simpleMessage("Trips"),
    "home_search_placeholder": MessageLookupByLibrary.simpleMessage(
      "Search for your school...",
    ),
    "home_subjects_section": MessageLookupByLibrary.simpleMessage("Subjects"),
    "home_suggested_courses": MessageLookupByLibrary.simpleMessage(
      "Suggested Courses",
    ),
    "home_today_trip": MessageLookupByLibrary.simpleMessage("Today\'s Trip"),
    "home_track_trip": MessageLookupByLibrary.simpleMessage("Track Trip"),
    "language_picker_title": MessageLookupByLibrary.simpleMessage(
      "Choose Language",
    ),
    "login_biometric_prompt": MessageLookupByLibrary.simpleMessage(
      "Please sign in manually once to re-enable biometrics",
    ),
    "login_biometric_re_link": MessageLookupByLibrary.simpleMessage(
      "Please sign in manually once to re-link biometrics",
    ),
    "login_email_hint": MessageLookupByLibrary.simpleMessage(
      "example@gmail.com",
    ),
    "login_password_placeholder": MessageLookupByLibrary.simpleMessage(
      "••••••••",
    ),
    "login_subtitle": MessageLookupByLibrary.simpleMessage(
      "Sign in to continue",
    ),
    "login_welcome_back": MessageLookupByLibrary.simpleMessage("Welcome Back"),
    "login_with_phone": MessageLookupByLibrary.simpleMessage(
      "Sign in with Phone",
    ),
    "logout_confirm_action": MessageLookupByLibrary.simpleMessage("Log Out"),
    "logout_confirm_body": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to log out of your account?",
    ),
    "menu_about": MessageLookupByLibrary.simpleMessage("About App"),
    "menu_about_sub": MessageLookupByLibrary.simpleMessage(
      "Version and app information",
    ),
    "menu_account_settings": MessageLookupByLibrary.simpleMessage(
      "Account Settings",
    ),
    "menu_account_settings_sub": MessageLookupByLibrary.simpleMessage(
      "Manage password and privacy",
    ),
    "menu_cart": MessageLookupByLibrary.simpleMessage("Cart"),
    "menu_cart_sub": MessageLookupByLibrary.simpleMessage(
      "Courses added before payment",
    ),
    "menu_certificates": MessageLookupByLibrary.simpleMessage("Certificates"),
    "menu_certificates_sub": MessageLookupByLibrary.simpleMessage(
      "Certificates for completed courses",
    ),
    "menu_courses": MessageLookupByLibrary.simpleMessage("Courses"),
    "menu_courses_sub": MessageLookupByLibrary.simpleMessage(
      "View all enrolled courses",
    ),
    "menu_edit_profile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "menu_edit_profile_sub": MessageLookupByLibrary.simpleMessage(
      "Update your personal information",
    ),
    "menu_exams": MessageLookupByLibrary.simpleMessage("Exams"),
    "menu_exams_sub": MessageLookupByLibrary.simpleMessage(
      "Upcoming and completed exams",
    ),
    "menu_favorites": MessageLookupByLibrary.simpleMessage("Favorites"),
    "menu_favorites_sub": MessageLookupByLibrary.simpleMessage("Saved courses"),
    "menu_grades": MessageLookupByLibrary.simpleMessage("Grades & Results"),
    "menu_grades_sub": MessageLookupByLibrary.simpleMessage(
      "View exam results",
    ),
    "menu_help": MessageLookupByLibrary.simpleMessage("Help & Support"),
    "menu_help_sub": MessageLookupByLibrary.simpleMessage(
      "FAQs and contact methods",
    ),
    "menu_language": MessageLookupByLibrary.simpleMessage("Language"),
    "menu_notification_settings": MessageLookupByLibrary.simpleMessage(
      "Notification Settings",
    ),
    "menu_notification_settings_sub": MessageLookupByLibrary.simpleMessage(
      "Control notification types",
    ),
    "menu_notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "menu_notifications_sub": MessageLookupByLibrary.simpleMessage(
      "Latest updates and alerts",
    ),
    "menu_payment_methods": MessageLookupByLibrary.simpleMessage(
      "Payment Methods",
    ),
    "menu_payment_methods_sub": MessageLookupByLibrary.simpleMessage(
      "Saved cards and wallets",
    ),
    "menu_payments": MessageLookupByLibrary.simpleMessage("Payment History"),
    "menu_payments_sub": MessageLookupByLibrary.simpleMessage(
      "Previous transactions and invoices",
    ),
    "menu_privacy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "menu_privacy_sub": MessageLookupByLibrary.simpleMessage(
      "Data usage policy",
    ),
    "menu_section_account": MessageLookupByLibrary.simpleMessage("Account"),
    "menu_section_general": MessageLookupByLibrary.simpleMessage("General"),
    "menu_section_notifications": MessageLookupByLibrary.simpleMessage(
      "Notifications",
    ),
    "menu_section_payments": MessageLookupByLibrary.simpleMessage(
      "Payments & Subscriptions",
    ),
    "menu_section_study": MessageLookupByLibrary.simpleMessage("Study"),
    "menu_section_support": MessageLookupByLibrary.simpleMessage("Support"),
    "menu_section_transport": MessageLookupByLibrary.simpleMessage(
      "School Transport",
    ),
    "menu_terms": MessageLookupByLibrary.simpleMessage("Terms & Conditions"),
    "menu_transport": MessageLookupByLibrary.simpleMessage("School Transport"),
    "menu_transport_sub": MessageLookupByLibrary.simpleMessage(
      "Track today\'s trip",
    ),
    "menu_trips_history": MessageLookupByLibrary.simpleMessage("Trip History"),
    "menu_trips_history_sub": MessageLookupByLibrary.simpleMessage(
      "All previous trips",
    ),
    "my_courses_completed": MessageLookupByLibrary.simpleMessage("Completed"),
    "my_courses_empty_completed": MessageLookupByLibrary.simpleMessage(
      "No completed courses yet",
    ),
    "my_courses_empty_in_progress": MessageLookupByLibrary.simpleMessage(
      "No courses in progress",
    ),
    "my_courses_hours_suffix": MessageLookupByLibrary.simpleMessage(
      " learning hours",
    ),
    "my_courses_in_progress": MessageLookupByLibrary.simpleMessage(
      "In Progress",
    ),
    "my_courses_lessons_suffix": MessageLookupByLibrary.simpleMessage(
      " lessons",
    ),
    "my_courses_subtitle": MessageLookupByLibrary.simpleMessage(
      "Track your study progress in courses",
    ),
    "my_courses_title": MessageLookupByLibrary.simpleMessage("My Courses"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account? ",
    ),
    "notifications_empty_subtitle": MessageLookupByLibrary.simpleMessage(
      "Your notifications will appear here when they arrive",
    ),
    "notifications_empty_title": MessageLookupByLibrary.simpleMessage(
      "No Notifications",
    ),
    "notifications_mark_all": MessageLookupByLibrary.simpleMessage(
      "Mark All as Read",
    ),
    "notifications_title": MessageLookupByLibrary.simpleMessage(
      "Notifications",
    ),
    "onboarding_subtitle_1": MessageLookupByLibrary.simpleMessage(
      "Choose from hundreds of educational courses designed just for you",
    ),
    "onboarding_subtitle_2": MessageLookupByLibrary.simpleMessage(
      "Top teachers in all subjects, right at your fingertips",
    ),
    "onboarding_subtitle_3": MessageLookupByLibrary.simpleMessage(
      "Sharpen your mind and compete in global competitions from your phone",
    ),
    "onboarding_title_1": MessageLookupByLibrary.simpleMessage(
      "Learn Your Way",
    ),
    "onboarding_title_2": MessageLookupByLibrary.simpleMessage(
      "Expert Teachers",
    ),
    "onboarding_title_3": MessageLookupByLibrary.simpleMessage(
      "Mental Math Competitions",
    ),
    "otp_no_code": MessageLookupByLibrary.simpleMessage(
      "Didn\'t receive the code? ",
    ),
    "otp_resend": MessageLookupByLibrary.simpleMessage("Resend"),
    "otp_resent": MessageLookupByLibrary.simpleMessage(
      "Code resent successfully",
    ),
    "otp_subtitle": m6,
    "otp_title": MessageLookupByLibrary.simpleMessage("Verify Code"),
    "otp_verify": MessageLookupByLibrary.simpleMessage("Verify"),
    "password_hint": MessageLookupByLibrary.simpleMessage("Password"),
    "payment_amount_paid": MessageLookupByLibrary.simpleMessage("Amount Paid"),
    "payment_back_to_cart": MessageLookupByLibrary.simpleMessage(
      "Back to Cart",
    ),
    "payment_back_to_home": MessageLookupByLibrary.simpleMessage(
      "Back to Home",
    ),
    "payment_card_cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "payment_card_expiry": MessageLookupByLibrary.simpleMessage("Expiry Date"),
    "payment_card_hint_cvv": MessageLookupByLibrary.simpleMessage("XXX"),
    "payment_card_hint_expiry": MessageLookupByLibrary.simpleMessage("MM/YY"),
    "payment_card_hint_name": MessageLookupByLibrary.simpleMessage(
      "Name on card",
    ),
    "payment_card_hint_number": MessageLookupByLibrary.simpleMessage(
      "XXXX XXXX XXXX XXXX",
    ),
    "payment_card_holder_name": MessageLookupByLibrary.simpleMessage(
      "Cardholder Name",
    ),
    "payment_card_number": MessageLookupByLibrary.simpleMessage("Card Number"),
    "payment_choose_method_hint": MessageLookupByLibrary.simpleMessage(
      "Select a suitable payment method",
    ),
    "payment_complete_payment": MessageLookupByLibrary.simpleMessage(
      "Complete Payment",
    ),
    "payment_contact_support": MessageLookupByLibrary.simpleMessage(
      "Contact Support",
    ),
    "payment_continue": MessageLookupByLibrary.simpleMessage("Continue"),
    "payment_date": MessageLookupByLibrary.simpleMessage("Date"),
    "payment_failed_reason1": MessageLookupByLibrary.simpleMessage(
      "Insufficient balance",
    ),
    "payment_failed_reason2": MessageLookupByLibrary.simpleMessage(
      "Expired card",
    ),
    "payment_failed_reason3": MessageLookupByLibrary.simpleMessage(
      "Credit limit exceeded",
    ),
    "payment_failed_reason4": MessageLookupByLibrary.simpleMessage(
      "Session expired",
    ),
    "payment_failed_subtitle": MessageLookupByLibrary.simpleMessage(
      "Your payment could not be completed",
    ),
    "payment_failed_title": MessageLookupByLibrary.simpleMessage(
      "Payment Failed",
    ),
    "payment_method_apple_pay": MessageLookupByLibrary.simpleMessage(
      "Apple Pay",
    ),
    "payment_method_bank_transfer": MessageLookupByLibrary.simpleMessage(
      "Bank Transfer",
    ),
    "payment_method_credit_card": MessageLookupByLibrary.simpleMessage(
      "Credit Card",
    ),
    "payment_method_mada": MessageLookupByLibrary.simpleMessage("Mada"),
    "payment_possible_reasons": MessageLookupByLibrary.simpleMessage(
      "Possible reasons:",
    ),
    "payment_processing": MessageLookupByLibrary.simpleMessage("Processing..."),
    "payment_retry": MessageLookupByLibrary.simpleMessage("Try Again"),
    "payment_save_card": MessageLookupByLibrary.simpleMessage("Save Card"),
    "payment_start_learning": MessageLookupByLibrary.simpleMessage(
      "Start Learning Now",
    ),
    "payment_success_subtitle": MessageLookupByLibrary.simpleMessage(
      "Your payment was completed successfully",
    ),
    "payment_success_title": MessageLookupByLibrary.simpleMessage(
      "Payment Successful",
    ),
    "payment_title_add_card": MessageLookupByLibrary.simpleMessage("Add Card"),
    "payment_title_select_method": MessageLookupByLibrary.simpleMessage(
      "Choose Payment Method",
    ),
    "payment_total_amount": MessageLookupByLibrary.simpleMessage(
      "Total Amount",
    ),
    "payment_transaction_id": MessageLookupByLibrary.simpleMessage(
      "Transaction ID",
    ),
    "payment_validation_card_number": MessageLookupByLibrary.simpleMessage(
      "Invalid card number",
    ),
    "payment_validation_cvv": MessageLookupByLibrary.simpleMessage(
      "Invalid CVV",
    ),
    "payment_validation_expiry": MessageLookupByLibrary.simpleMessage(
      "Invalid expiry date",
    ),
    "payment_validation_required": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "phone_login_hint": MessageLookupByLibrary.simpleMessage("07*********"),
    "phone_login_label": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "phone_login_send_code": MessageLookupByLibrary.simpleMessage(
      "Send Verification Code",
    ),
    "phone_login_subtitle": MessageLookupByLibrary.simpleMessage(
      "Enter your phone number to receive a verification code",
    ),
    "phone_login_with_email": MessageLookupByLibrary.simpleMessage(
      "Sign in with Email",
    ),
    "privacy_s1_body": MessageLookupByLibrary.simpleMessage(
      "At Al Jeel Al Sa\'ed we respect your privacy and are committed to protecting your personal data. This policy explains how we collect, use, and share your information.",
    ),
    "privacy_s1_title": MessageLookupByLibrary.simpleMessage("Introduction"),
    "privacy_s2_body": MessageLookupByLibrary.simpleMessage(
      "• Personal information (name, email, phone number).\n• Academic progress and grades.\n• Device usage data and information.",
    ),
    "privacy_s2_title": MessageLookupByLibrary.simpleMessage("Data We Collect"),
    "privacy_s3_body": MessageLookupByLibrary.simpleMessage(
      "We use your data to improve your educational experience, provide support, and keep you informed about important updates.",
    ),
    "privacy_s3_title": MessageLookupByLibrary.simpleMessage(
      "How We Use Your Data",
    ),
    "reset_password_confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "reset_password_min_length": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters required",
    ),
    "reset_password_new_label": MessageLookupByLibrary.simpleMessage(
      "New Password",
    ),
    "reset_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Enter your new password",
    ),
    "reset_password_title": MessageLookupByLibrary.simpleMessage(
      "Reset Password",
    ),
    "role_loader_loading": MessageLookupByLibrary.simpleMessage(
      "Loading your account data...",
    ),
    "sign_in": MessageLookupByLibrary.simpleMessage("Sign In"),
    "sign_up": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "signup_and": MessageLookupByLibrary.simpleMessage(" and "),
    "signup_button": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "signup_confirm_password_label": MessageLookupByLibrary.simpleMessage(
      "Confirm Password",
    ),
    "signup_full_name_hint": MessageLookupByLibrary.simpleMessage("John Doe"),
    "signup_full_name_label": MessageLookupByLibrary.simpleMessage("Full Name"),
    "signup_have_account": MessageLookupByLibrary.simpleMessage(
      "Already have an account? ",
    ),
    "signup_login_link": MessageLookupByLibrary.simpleMessage("Sign In"),
    "signup_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Must be at least 8 characters",
    ),
    "signup_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "signup_phone_hint": MessageLookupByLibrary.simpleMessage("07*********"),
    "signup_privacy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "signup_subtitle": MessageLookupByLibrary.simpleMessage(
      "Join us and start your learning journey",
    ),
    "signup_success_title": MessageLookupByLibrary.simpleMessage("Success"),
    "signup_terms": MessageLookupByLibrary.simpleMessage(
      "Terms and Conditions",
    ),
    "signup_terms_agree": MessageLookupByLibrary.simpleMessage(
      "I agree to the ",
    ),
    "signup_title": MessageLookupByLibrary.simpleMessage("Create New Account"),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "subjects_arabic": MessageLookupByLibrary.simpleMessage("Arabic Language"),
    "subjects_chemistry": MessageLookupByLibrary.simpleMessage("Chemistry"),
    "subjects_english": MessageLookupByLibrary.simpleMessage(
      "English Language",
    ),
    "subjects_math": MessageLookupByLibrary.simpleMessage("Mathematics"),
    "subjects_physics": MessageLookupByLibrary.simpleMessage("Physics"),
    "subjects_science": MessageLookupByLibrary.simpleMessage("Science"),
    "subjects_title": MessageLookupByLibrary.simpleMessage("Subjects"),
    "support_banner_subtitle": MessageLookupByLibrary.simpleMessage(
      "Our support team is always available to answer your questions and solve any problem you face.",
    ),
    "support_banner_title": MessageLookupByLibrary.simpleMessage(
      "How can we\nhelp you?",
    ),
    "support_contact_subtitle": MessageLookupByLibrary.simpleMessage(
      "Live chat and contact numbers",
    ),
    "support_contact_title": MessageLookupByLibrary.simpleMessage("Contact Us"),
    "support_faq_subtitle": MessageLookupByLibrary.simpleMessage(
      "Quick answers to most questions",
    ),
    "support_faq_title": MessageLookupByLibrary.simpleMessage("FAQs"),
    "support_how_help": MessageLookupByLibrary.simpleMessage(
      "How can we help you?",
    ),
    "support_report_subtitle": MessageLookupByLibrary.simpleMessage(
      "Encountered a problem? Tell us about it",
    ),
    "support_report_title": MessageLookupByLibrary.simpleMessage(
      "Report a Problem",
    ),
    "support_title": MessageLookupByLibrary.simpleMessage("Help & Support"),
    "terms_s1_body": MessageLookupByLibrary.simpleMessage(
      "Welcome to Al Jeel Al Sa\'ed. By using this app, you agree to comply with these terms and conditions.",
    ),
    "terms_s1_title": MessageLookupByLibrary.simpleMessage("Introduction"),
    "terms_s2_body": MessageLookupByLibrary.simpleMessage(
      "• Users must be 13 years of age or older.\n• Sharing paid content with others is prohibited.\n• Your login credentials must be kept confidential.",
    ),
    "terms_s2_title": MessageLookupByLibrary.simpleMessage("Terms of Use"),
    "terms_s3_body": MessageLookupByLibrary.simpleMessage(
      "All educational content is protected by intellectual property rights. Downloading or copying any content without prior written permission is strictly prohibited.",
    ),
    "terms_s3_title": MessageLookupByLibrary.simpleMessage(
      "Educational Content",
    ),
    "trip_destination": MessageLookupByLibrary.simpleMessage("Destination"),
    "trip_next_stop": MessageLookupByLibrary.simpleMessage("Next Stop"),
    "quiz_type_lesson": MessageLookupByLibrary.simpleMessage("Lesson Quiz"),
    "quiz_type_chapter": MessageLookupByLibrary.simpleMessage("Chapter Quiz"),
    "quiz_start": MessageLookupByLibrary.simpleMessage("Start Quiz"),
    "quiz_questions_count": m8,
    "quiz_time_limit_minutes": m9,
    "quiz_no_time_limit": MessageLookupByLibrary.simpleMessage("No time limit"),
    "quiz_question_label": m10,
    "quiz_next": MessageLookupByLibrary.simpleMessage("Next"),
    "quiz_prev": MessageLookupByLibrary.simpleMessage("Previous"),
    "quiz_submit": MessageLookupByLibrary.simpleMessage("Submit Answers"),
    "quiz_confirm_submit_title": MessageLookupByLibrary.simpleMessage("Submit Quiz"),
    "quiz_confirm_submit_body": MessageLookupByLibrary.simpleMessage("Are you sure you want to submit your answers?"),
    "quiz_result_title": MessageLookupByLibrary.simpleMessage("Quiz Result"),
    "quiz_result_passed": MessageLookupByLibrary.simpleMessage("Great! You passed the quiz"),
    "quiz_result_failed": MessageLookupByLibrary.simpleMessage("Better luck next time"),
    "quiz_result_correct_count": m11,
    "quiz_result_wrong_count": m12,
    "quiz_review_title": MessageLookupByLibrary.simpleMessage("Review Answers"),
    "quiz_review_button": MessageLookupByLibrary.simpleMessage("Review Answers"),
    "quiz_back_to_course": MessageLookupByLibrary.simpleMessage("Back to Course"),
    "quiz_answer_placeholder": MessageLookupByLibrary.simpleMessage("Enter your answer"),
    "quiz_time_up": MessageLookupByLibrary.simpleMessage("Time\'s Up!"),
    "quiz_error_no_questions": MessageLookupByLibrary.simpleMessage("No questions found for this quiz"),
    "quiz_rules_title": MessageLookupByLibrary.simpleMessage("Quiz Rules & Instructions"),
    "quiz_rule_1": MessageLookupByLibrary.simpleMessage("Make sure you are in a quiet place with a stable internet connection before starting."),
    "quiz_rule_2": MessageLookupByLibrary.simpleMessage("The timer starts as soon as you tap \'Start Quiz\' and cannot be paused."),
    "quiz_rule_3": MessageLookupByLibrary.simpleMessage("You earn points for each correct answer, and points are deducted for incorrect answers."),
    "quiz_rule_4": MessageLookupByLibrary.simpleMessage("You can review your answers before the final submission if time remains."),
    "quiz_rules_disclaimer": MessageLookupByLibrary.simpleMessage("By tapping \'Start Quiz\', you agree to academic integrity terms."),
    "driver_tracking_pickup_title": MessageLookupByLibrary.simpleMessage("Pickup Tracking"),
    "driver_tracking_dropoff_title": MessageLookupByLibrary.simpleMessage("Drop-off Tracking"),
    "driver_tracking_all_done": MessageLookupByLibrary.simpleMessage("All picked up! 🎉"),
    "driver_tracking_section_pending": MessageLookupByLibrary.simpleMessage("Pending"),
    "driver_tracking_section_done": MessageLookupByLibrary.simpleMessage("Picked Up"),
    "driver_tracking_search_hint": MessageLookupByLibrary.simpleMessage("Search by student name..."),
    "driver_tracking_pickup_btn": MessageLookupByLibrary.simpleMessage("Pick Up"),
    "driver_tracking_badge_picked": MessageLookupByLibrary.simpleMessage("Picked"),
    "driver_tracking_badge_dropped": MessageLookupByLibrary.simpleMessage("Dropped"),
    "driver_tracking_picked_at_prefix": MessageLookupByLibrary.simpleMessage("Picked up at"),
    "driver_tracking_follow_pickup": MessageLookupByLibrary.simpleMessage("Track Student Pickup"),
    "driver_tracking_follow_dropoff": MessageLookupByLibrary.simpleMessage("Track Student Drop-off"),
    "perm_title": MessageLookupByLibrary.simpleMessage("We Ensure The Best Experience"),
    "perm_subtitle": MessageLookupByLibrary.simpleMessage("Enable these services for the finest quality and premium user experience"),
    "perm_location_title": MessageLookupByLibrary.simpleMessage("Location"),
    "perm_location_desc": MessageLookupByLibrary.simpleMessage("Enables bus tracking and accurate location services"),
    "perm_notification_title": MessageLookupByLibrary.simpleMessage("Notifications"),
    "perm_notification_desc": MessageLookupByLibrary.simpleMessage("Get trip alerts and important updates instantly"),
    "perm_enable": MessageLookupByLibrary.simpleMessage("Enable"),
    "perm_enabled": MessageLookupByLibrary.simpleMessage("Enabled"),
    "perm_continue": MessageLookupByLibrary.simpleMessage("Continue"),
  };
}
