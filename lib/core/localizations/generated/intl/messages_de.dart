// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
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
  String get localeName => 'de';

  static String m0(count) => "${count} Lektionen";

  static String m1(count) => "${count} Bewertungen";

  static String m2(count) => "${count} Schüler";

  static String m3(number) => "Bus Nr. ${number}";

  static String m4(done, remaining) => "${done} abgeholt • ${remaining} übrig";

  static String m5(min) => "${min} Min.";

  static String m6(phoneNumber) =>
      "Gib den Code ein, der an ${phoneNumber} gesendet wurde";

  static String m7(name, dist) => "${name} ist ${dist}m entfernt";

  static String m8(count) => "${count} Fragen";

  static String m9(minutes) => "${minutes} Min.";

  static String m10(current, total) => "Frage ${current} von ${total}";

  static String m11(count) => "${count} Richtig";

  static String m12(count) => "${count} Falsch";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "account_default_name": MessageLookupByLibrary.simpleMessage("Benutzer"),
    "account_logout": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "account_picker_subtitle": MessageLookupByLibrary.simpleMessage(
      "Wähle das Konto aus, bei dem du dich anmelden möchtest",
    ),
    "account_picker_title": MessageLookupByLibrary.simpleMessage(
      "Konto wählen",
    ),
    "account_settings_biometric": MessageLookupByLibrary.simpleMessage(
      "Biometrie-Anmeldung",
    ),
    "account_settings_change_password": MessageLookupByLibrary.simpleMessage(
      "Passwort ändern",
    ),
    "account_settings_delete": MessageLookupByLibrary.simpleMessage(
      "Konto löschen",
    ),
    "account_settings_title": MessageLookupByLibrary.simpleMessage(
      "Kontoeinstellungen",
    ),
    "account_stat_courses_completed": MessageLookupByLibrary.simpleMessage(
      "Abgeschlossene Kurse",
    ),
    "account_stat_driver_rating": MessageLookupByLibrary.simpleMessage(
      "Fahrerbewertung",
    ),
    "account_stat_learning_hours": MessageLookupByLibrary.simpleMessage(
      "Lernstunden",
    ),
    "account_stat_trips": MessageLookupByLibrary.simpleMessage(
      "Abgeschlossene Fahrten",
    ),
    "account_title": MessageLookupByLibrary.simpleMessage("Persönliches Konto"),
    "account_type_driver": MessageLookupByLibrary.simpleMessage("Fahrer"),
    "account_type_driver_subtitle": MessageLookupByLibrary.simpleMessage(
      "Sichere Schülerbeförderung",
    ),
    "account_type_student": MessageLookupByLibrary.simpleMessage("Schüler"),
    "account_type_student_subtitle": MessageLookupByLibrary.simpleMessage(
      "Intelligente Lernreise",
    ),
    "account_type_title": MessageLookupByLibrary.simpleMessage(
      "Kontotyp wählen",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("Al Jeel Al Sa\'ed"),
    "app_tagline": MessageLookupByLibrary.simpleMessage(
      "Lernen, Wettbewerben, Übertreffen",
    ),
    "auth_entry_choose_method": MessageLookupByLibrary.simpleMessage(
      "Wähle eine Fortsetzungsmethode",
    ),
    "auth_entry_email_subtitle": MessageLookupByLibrary.simpleMessage(
      "E-Mail und Passwort verwenden",
    ),
    "auth_entry_email_title": MessageLookupByLibrary.simpleMessage(
      "Mit E-Mail anmelden",
    ),
    "auth_entry_phone_subtitle": MessageLookupByLibrary.simpleMessage(
      "Schnelle Bestätigung per SMS",
    ),
    "auth_entry_phone_title": MessageLookupByLibrary.simpleMessage(
      "Mit Telefon anmelden",
    ),
    "auth_entry_register_subtitle": MessageLookupByLibrary.simpleMessage(
      "Tritt uns bei und beginne deine Lernreise",
    ),
    "auth_entry_register_title": MessageLookupByLibrary.simpleMessage(
      "Neues Konto erstellen",
    ),
    "auth_entry_welcome": MessageLookupByLibrary.simpleMessage("Willkommen"),
    "auth_method_email_title": MessageLookupByLibrary.simpleMessage(
      "Mit E-Mail registrieren",
    ),
    "auth_method_phone_title": MessageLookupByLibrary.simpleMessage(
      "Mit Telefon registrieren",
    ),
    "auth_method_subtitle": MessageLookupByLibrary.simpleMessage(
      "Wähle eine Registrierungsmethode",
    ),
    "auth_method_title": MessageLookupByLibrary.simpleMessage(
      "Konto erstellen",
    ),
    "biometric_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Bestätige deine Identität, um die Biometrie-Anmeldung zu aktivieren",
    ),
    "biometric_description": MessageLookupByLibrary.simpleMessage(
      "Aktiviere Fingerabdruck (oder Face ID) zur schnellen Anmeldung ohne Passwort.",
    ),
    "biometric_enable_label": MessageLookupByLibrary.simpleMessage(
      "Biometrie-Anmeldung aktivieren",
    ),
    "biometric_password_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Passwort eingeben",
    ),
    "biometric_not_enrolled_title": MessageLookupByLibrary.simpleMessage("Keine Biometrie auf Ihrem Gerät registriert"),
    "biometric_not_enrolled_body": MessageLookupByLibrary.simpleMessage("Bitte fügen Sie zuerst einen Fingerabdruck oder Face ID in den Einstellungen Ihres Telefons hinzu, dann kommen Sie zurück"),
    "biometric_open_phone_settings": MessageLookupByLibrary.simpleMessage("Telefoneinstellungen öffnen"),
    "biometric_subtitle": MessageLookupByLibrary.simpleMessage(
      "Schneller und sicherer Zugang",
    ),
    "biometric_title": MessageLookupByLibrary.simpleMessage(
      "Biometrie-Anmeldung",
    ),
    "biometric_unavailable": MessageLookupByLibrary.simpleMessage(
      "Dein Gerät unterstützt keine biometrische Anmeldung.",
    ),
    "change_password_confirm_label": MessageLookupByLibrary.simpleMessage(
      "Neues Passwort bestätigen",
    ),
    "change_password_current_label": MessageLookupByLibrary.simpleMessage(
      "Aktuelles Passwort",
    ),
    "change_password_good": MessageLookupByLibrary.simpleMessage("Gut"),
    "change_password_medium": MessageLookupByLibrary.simpleMessage("Mittel"),
    "change_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Das Passwort muss mindestens 8 Zeichen lang sein",
    ),
    "change_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Die Passwörter stimmen nicht überein",
    ),
    "change_password_new_label": MessageLookupByLibrary.simpleMessage(
      "Neues Passwort",
    ),
    "change_password_strength": MessageLookupByLibrary.simpleMessage(
      "Passwortstärke",
    ),
    "change_password_strong": MessageLookupByLibrary.simpleMessage("Stark"),
    "change_password_title": MessageLookupByLibrary.simpleMessage(
      "Passwort ändern",
    ),
    "change_password_weak": MessageLookupByLibrary.simpleMessage("Schwach"),
    "chat_audio": MessageLookupByLibrary.simpleMessage("Audio"),
    "chat_closed_hint": MessageLookupByLibrary.simpleMessage(
      "Dieser Chat ist geschlossen",
    ),
    "chat_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Möchtest du diese Nachricht löschen?",
    ),
    "chat_delete_message": MessageLookupByLibrary.simpleMessage(
      "Nachricht löschen",
    ),
    "chat_edit_message": MessageLookupByLibrary.simpleMessage(
      "Nachricht bearbeiten",
    ),
    "chat_image": MessageLookupByLibrary.simpleMessage("Bild"),
    "chat_message_hint": MessageLookupByLibrary.simpleMessage(
      "Nachricht schreiben...",
    ),
    "chat_no_rooms": MessageLookupByLibrary.simpleMessage(
      "Keine Chats verfügbar",
    ),
    "chat_online": MessageLookupByLibrary.simpleMessage("Online"),
    "chat_pdf": MessageLookupByLibrary.simpleMessage("PDF-Datei"),
    "chat_reconnect_failed": MessageLookupByLibrary.simpleMessage(
      "Verbindung fehlgeschlagen",
    ),
    "chat_reconnecting": MessageLookupByLibrary.simpleMessage(
      "Verbindung wird wiederhergestellt...",
    ),
    "chat_reply_to": MessageLookupByLibrary.simpleMessage("Antwort auf"),
    "chat_room_type_course": MessageLookupByLibrary.simpleMessage("Kursraum"),
    "chat_room_type_personal": MessageLookupByLibrary.simpleMessage(
      "Persönlicher Raum",
    ),
    "chat_rooms_title": MessageLookupByLibrary.simpleMessage("Chats"),
    "chat_send": MessageLookupByLibrary.simpleMessage("Senden"),
    "chat_typing": MessageLookupByLibrary.simpleMessage("tippt..."),
    "common_add": MessageLookupByLibrary.simpleMessage("Hinzufügen"),
    "common_back": MessageLookupByLibrary.simpleMessage("Zurück"),
    "common_cancel": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("Bestätigen"),
    "common_error_generic": MessageLookupByLibrary.simpleMessage(
      "Ein Fehler ist aufgetreten, bitte versuche es erneut",
    ),
    "common_free": MessageLookupByLibrary.simpleMessage("Kostenlos"),
    "common_loading": MessageLookupByLibrary.simpleMessage("Lädt..."),
    "common_no": MessageLookupByLibrary.simpleMessage("Nein"),
    "common_or": MessageLookupByLibrary.simpleMessage("Oder"),
    "common_required": MessageLookupByLibrary.simpleMessage("Erforderlich"),
    "common_retry": MessageLookupByLibrary.simpleMessage("Erneut versuchen"),
    "common_save": MessageLookupByLibrary.simpleMessage("Speichern"),
    "common_user_default": MessageLookupByLibrary.simpleMessage("Benutzer"),
    "common_view_all": MessageLookupByLibrary.simpleMessage("Alle anzeigen"),
    "common_yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "course_details_about": MessageLookupByLibrary.simpleMessage(
      "Über den Kurs",
    ),
    "course_details_add_review": MessageLookupByLibrary.simpleMessage(
      "Bewertung hinzufügen",
    ),
    "course_details_all_reviews": MessageLookupByLibrary.simpleMessage(
      "Alle Bewertungen",
    ),
    "course_details_buy": MessageLookupByLibrary.simpleMessage("Kurs kaufen"),
    "course_details_continue_learning": MessageLookupByLibrary.simpleMessage(
      "Weiterlernen",
    ),
    "course_details_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Ihre Bewertung löschen?",
    ),
    "course_details_delete_review": MessageLookupByLibrary.simpleMessage(
      "Bewertung löschen",
    ),
    "course_details_free_enroll": MessageLookupByLibrary.simpleMessage(
      "Kostenlos einschreiben",
    ),
    "course_details_includes": MessageLookupByLibrary.simpleMessage(
      "Kurs beinhaltet",
    ),
    "course_details_lessons_stat": m0,
    "course_details_no_content": MessageLookupByLibrary.simpleMessage(
      "Noch kein Inhalt",
    ),
    "course_details_no_lessons": MessageLookupByLibrary.simpleMessage(
      "Keine Lektionen",
    ),
    "course_details_no_reviews": MessageLookupByLibrary.simpleMessage(
      "Noch keine Bewertungen",
    ),
    "course_details_rating_required": MessageLookupByLibrary.simpleMessage(
      "Bitte wählen Sie zuerst eine Sternebewertung",
    ),
    "course_details_review_deleted": MessageLookupByLibrary.simpleMessage(
      "Ihre Bewertung wurde gelöscht",
    ),
    "course_details_review_hint": MessageLookupByLibrary.simpleMessage(
      "Hier schreiben...",
    ),
    "course_details_review_sent": MessageLookupByLibrary.simpleMessage(
      "Deine Bewertung wurde eingereicht",
    ),
    "course_details_review_updated": MessageLookupByLibrary.simpleMessage(
      "Ihre Bewertung wurde aktualisiert",
    ),
    "course_details_reviews_stat": m1,
    "course_details_students_stat": m2,
    "course_details_tab_curriculum": MessageLookupByLibrary.simpleMessage(
      "Lehrplan",
    ),
    "course_details_tab_overview": MessageLookupByLibrary.simpleMessage(
      "Übersicht",
    ),
    "course_details_tab_reviews": MessageLookupByLibrary.simpleMessage(
      "Bewertungen",
    ),
    "course_details_update_review": MessageLookupByLibrary.simpleMessage(
      "Bewertung aktualisieren",
    ),
    "course_details_view_all_curriculum": MessageLookupByLibrary.simpleMessage(
      "Vollständigen Lehrplan anzeigen",
    ),
    "course_details_what_learn": MessageLookupByLibrary.simpleMessage(
      "Was du lernen wirst",
    ),
    "course_details_your_rating": MessageLookupByLibrary.simpleMessage(
      "Ihre Bewertung",
    ),
    "courses_category_empty": MessageLookupByLibrary.simpleMessage(
      "Keine Kurse in dieser Kategorie",
    ),
    "courses_title": MessageLookupByLibrary.simpleMessage("Kurse"),
    "delete_account_cancel": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "delete_account_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Bist du sicher, dass du dein Konto löschen möchtest?",
    ),
    "delete_account_final_cancel": MessageLookupByLibrary.simpleMessage(
      "Löschung abbrechen",
    ),
    "delete_account_final_confirm": MessageLookupByLibrary.simpleMessage(
      "Ja, löschen",
    ),
    "delete_account_final_message": MessageLookupByLibrary.simpleMessage(
      "Dein Konto wird dauerhaft gelöscht. Bist du sicher?",
    ),
    "delete_account_final_title": MessageLookupByLibrary.simpleMessage(
      "Letzte Bestätigung",
    ),
    "delete_account_item_courses": MessageLookupByLibrary.simpleMessage(
      "Angemeldete Kurse",
    ),
    "delete_account_item_data": MessageLookupByLibrary.simpleMessage(
      "Alle Kontodaten",
    ),
    "delete_account_item_payments": MessageLookupByLibrary.simpleMessage(
      "Zahlungsverlauf und Rechnungen",
    ),
    "delete_account_item_results": MessageLookupByLibrary.simpleMessage(
      "Ergebnisse und Lernfortschritt",
    ),
    "delete_account_proceed": MessageLookupByLibrary.simpleMessage(
      "Mit der Löschung fortfahren",
    ),
    "delete_account_reason_1": MessageLookupByLibrary.simpleMessage(
      "Ich möchte die App nicht nutzen",
    ),
    "delete_account_reason_2": MessageLookupByLibrary.simpleMessage(
      "Ich hatte ein technisches Problem",
    ),
    "delete_account_reason_3": MessageLookupByLibrary.simpleMessage(
      "Ich habe einen anderen Grund",
    ),
    "delete_account_reason_title": MessageLookupByLibrary.simpleMessage(
      "Warum möchtest du uns verlassen?",
    ),
    "delete_account_title": MessageLookupByLibrary.simpleMessage(
      "Konto löschen",
    ),
    "delete_account_warning": MessageLookupByLibrary.simpleMessage(
      "Diese Aktion ist endgültig und kann nicht rückgängig gemacht werden. Beim Löschen deines Kontos werden alle folgenden Daten entfernt:",
    ),
    "driver_all_picked_up": MessageLookupByLibrary.simpleMessage(
      "Alle Schüler abgeholt 🎉",
    ),
    "driver_bus_number": m3,
    "driver_can_finish": MessageLookupByLibrary.simpleMessage(
      "Du kannst die Fahrt jetzt beenden",
    ),
    "driver_choose_trip_type": MessageLookupByLibrary.simpleMessage(
      "Fahrttyp wählen",
    ),
    "driver_confirm_finish": MessageLookupByLibrary.simpleMessage("Beenden"),
    "driver_radar_already_exists": MessageLookupByLibrary.simpleMessage(
      "In der Nähe existiert bereits ein Radar",
    ),
    "driver_radar_approaching": MessageLookupByLibrary.simpleMessage(
      "⚠️ Radar voraus",
    ),
    "driver_radar_approaching_body": m7,
    "driver_radar_confirm_body": MessageLookupByLibrary.simpleMessage(
      "Ihr aktueller Standort wird zur Überprüfung eingereicht",
    ),
    "driver_radar_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Radar melden?",
    ),
    "driver_radar_no_location": MessageLookupByLibrary.simpleMessage(
      "Aktueller Standort nicht verfügbar",
    ),
    "driver_radar_rate_limited": MessageLookupByLibrary.simpleMessage(
      "Limit erreicht, später erneut versuchen",
    ),
    "driver_radar_report": MessageLookupByLibrary.simpleMessage("Radar melden"),
    "driver_radar_speed_camera": MessageLookupByLibrary.simpleMessage(
      "Geschwindigkeitskamera",
    ),
    "driver_radar_submitted": MessageLookupByLibrary.simpleMessage(
      "Radar zur Überprüfung eingereicht",
    ),
    "driver_dropoff_list": MessageLookupByLibrary.simpleMessage("Abgabeliste"),
    "driver_finish_dialog_body": MessageLookupByLibrary.simpleMessage(
      "Die aktuelle Fahrt wird beendet und kann nicht fortgesetzt werden",
    ),
    "driver_finish_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Fahrt beenden?",
    ),
    "driver_finish_trip": MessageLookupByLibrary.simpleMessage("Fahrt beenden"),
    "driver_finishing_trip": MessageLookupByLibrary.simpleMessage(
      "Fahrt beenden...",
    ),
    "driver_my_bus": MessageLookupByLibrary.simpleMessage("Mein Bus"),
    "driver_no_bus_subtitle": MessageLookupByLibrary.simpleMessage(
      "Kontaktiere die Schulverwaltung, um dir einen Bus zuzuweisen",
    ),
    "driver_no_bus_title": MessageLookupByLibrary.simpleMessage(
      "Kein Bus zugewiesen",
    ),
    "driver_no_students": MessageLookupByLibrary.simpleMessage(
      "Keine Schüler für diese Fahrt angemeldet",
    ),
    "driver_picked_up": MessageLookupByLibrary.simpleMessage("Abgeholt"),
    "driver_pickup_action": MessageLookupByLibrary.simpleMessage("Abholen"),
    "driver_progress_summary": m4,
    "driver_status_ready": MessageLookupByLibrary.simpleMessage("Bereit"),
    "driver_student_fallback": MessageLookupByLibrary.simpleMessage("Schüler"),
    "driver_students_list": MessageLookupByLibrary.simpleMessage(
      "Schülerliste",
    ),
    "driver_trip_active_dropoff": MessageLookupByLibrary.simpleMessage(
      "Rückfahrt",
    ),
    "driver_trip_active_pickup": MessageLookupByLibrary.simpleMessage(
      "Hinfahrt",
    ),
    "driver_trip_dropoff_route": MessageLookupByLibrary.simpleMessage(
      "Schule ← Zuhause",
    ),
    "driver_trip_dropoff_subtitle": MessageLookupByLibrary.simpleMessage(
      "Schüler nach Hause bringen",
    ),
    "driver_trip_evening": MessageLookupByLibrary.simpleMessage("Rückfahrt"),
    "driver_trip_morning": MessageLookupByLibrary.simpleMessage("Hinfahrt"),
    "driver_trip_pickup_route": MessageLookupByLibrary.simpleMessage(
      "Zuhause ← Schule",
    ),
    "driver_trip_pickup_subtitle": MessageLookupByLibrary.simpleMessage(
      "Schüler von zu Hause abholen",
    ),
    "driver_trip_progress": MessageLookupByLibrary.simpleMessage(
      "Fahrtfortschritt",
    ),
    "driver_ws_connecting": MessageLookupByLibrary.simpleMessage("Verbinde..."),
    "edit_profile_email_hint": MessageLookupByLibrary.simpleMessage(
      "beispiel@gmail.com",
    ),
    "edit_profile_email_label": MessageLookupByLibrary.simpleMessage("E-Mail"),
    "edit_profile_full_name_hint": MessageLookupByLibrary.simpleMessage(
      "Max Mustermann",
    ),
    "edit_profile_full_name_label": MessageLookupByLibrary.simpleMessage(
      "Vollständiger Name",
    ),
    "edit_profile_grade_10": MessageLookupByLibrary.simpleMessage("Klasse 10"),
    "edit_profile_grade_11": MessageLookupByLibrary.simpleMessage("Klasse 11"),
    "edit_profile_grade_12": MessageLookupByLibrary.simpleMessage("Klasse 12"),
    "edit_profile_grade_7": MessageLookupByLibrary.simpleMessage("Klasse 7"),
    "edit_profile_grade_8": MessageLookupByLibrary.simpleMessage("Klasse 8"),
    "edit_profile_grade_9": MessageLookupByLibrary.simpleMessage("Klasse 9"),
    "edit_profile_grade_label": MessageLookupByLibrary.simpleMessage("Klasse"),
    "edit_profile_phone_label": MessageLookupByLibrary.simpleMessage(
      "Telefonnummer",
    ),
    "edit_profile_save": MessageLookupByLibrary.simpleMessage(
      "Änderungen speichern",
    ),
    "edit_profile_school_hint": MessageLookupByLibrary.simpleMessage(
      "Al Noor Musterschule",
    ),
    "edit_profile_school_label": MessageLookupByLibrary.simpleMessage("Schule"),
    "edit_profile_title": MessageLookupByLibrary.simpleMessage(
      "Profil bearbeiten",
    ),
    "email_hint": MessageLookupByLibrary.simpleMessage("E-Mail"),
    "faq_a1": MessageLookupByLibrary.simpleMessage(
      "Du kannst dich mit deiner E-Mail-Adresse und deinem Passwort oder deiner Telefonnummer anmelden.",
    ),
    "faq_a2": MessageLookupByLibrary.simpleMessage(
      "Gehe zur Anmeldeseite und tippe auf \'Passwort vergessen\', dann folge den Anweisungen.",
    ),
    "faq_a3": MessageLookupByLibrary.simpleMessage(
      "Öffne die Kursdetails und tippe auf \'Kurs kaufen\' oder \'Kostenlos einschreiben\'.",
    ),
    "faq_a4": MessageLookupByLibrary.simpleMessage(
      "Du kannst den Lehrer über den Kurs-Chatroom auf der Kursdetailseite kontaktieren.",
    ),
    "faq_a5": MessageLookupByLibrary.simpleMessage(
      "Kopfrechnen ist eine interaktive App, die dir hilft, deine Rechenfähigkeiten und mentalen Fähigkeiten zu entwickeln.",
    ),
    "faq_a6": MessageLookupByLibrary.simpleMessage(
      "Du kannst deinen Fortschritt im Bereich \'Meine Kurse\' verfolgen, wo für jeden Kurs der Abschlussprozentwert angezeigt wird.",
    ),
    "faq_answer_title": MessageLookupByLibrary.simpleMessage("Antwort"),
    "faq_helpful": MessageLookupByLibrary.simpleMessage(
      "War diese Antwort hilfreich?",
    ),
    "faq_helpful_no_response": MessageLookupByLibrary.simpleMessage(
      "Danke für dein Feedback. Wir werden die Antwort verbessern.",
    ),
    "faq_helpful_yes_response": MessageLookupByLibrary.simpleMessage(
      "Danke! Wir freuen uns, dass die Antwort hilfreich war.",
    ),
    "faq_q1": MessageLookupByLibrary.simpleMessage("Wie melde ich mich an?"),
    "faq_q2": MessageLookupByLibrary.simpleMessage(
      "Wie setze ich mein Passwort zurück?",
    ),
    "faq_q3": MessageLookupByLibrary.simpleMessage(
      "Wie schreibe ich mich in einen Kurs ein?",
    ),
    "faq_q4": MessageLookupByLibrary.simpleMessage(
      "Wie kontaktiere ich den Lehrer?",
    ),
    "faq_q5": MessageLookupByLibrary.simpleMessage("Was ist Kopfrechnen?"),
    "faq_q6": MessageLookupByLibrary.simpleMessage(
      "Wie verfolge ich meinen Kursfortschritt?",
    ),
    "faq_title": MessageLookupByLibrary.simpleMessage(
      "Häufig gestellte Fragen",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "Passwort vergessen?",
    ),
    "forgot_password_send": MessageLookupByLibrary.simpleMessage("Link senden"),
    "forgot_password_sent": MessageLookupByLibrary.simpleMessage(
      "Link zum Zurücksetzen des Passworts gesendet",
    ),
    "forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Gib deine E-Mail ein und wir senden dir einen Link zum Zurücksetzen des Passworts",
    ),
    "get_started": MessageLookupByLibrary.simpleMessage("Jetzt starten"),
    "have_account": MessageLookupByLibrary.simpleMessage("Bereits ein Konto? "),
    "home_biometric_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Bestätige deine Identität, um die Biometrie-Anmeldung zu aktivieren",
    ),
    "home_biometric_description": MessageLookupByLibrary.simpleMessage(
      "Aktiviere Fingerabdruck oder Face ID für schnellen Zugriff auf dein Konto ohne Passworteingabe.",
    ),
    "home_biometric_enable": MessageLookupByLibrary.simpleMessage(
      "Jetzt aktivieren",
    ),
    "home_biometric_faceid": MessageLookupByLibrary.simpleMessage("Face ID"),
    "home_biometric_fingerprint": MessageLookupByLibrary.simpleMessage(
      "Fingerabdruck",
    ),
    "home_biometric_later": MessageLookupByLibrary.simpleMessage("Nicht jetzt"),
    "home_biometric_title": MessageLookupByLibrary.simpleMessage(
      "Schnelle Biometrie-Anmeldung",
    ),
    "home_bus_arriving": MessageLookupByLibrary.simpleMessage("Bus kommt an!"),
    "home_bus_driver": MessageLookupByLibrary.simpleMessage("Fahrer"),
    "home_bus_eta_minutes": m5,
    "home_bus_eta_prefix": MessageLookupByLibrary.simpleMessage("Ankunft in "),
    "home_bus_no_bus": MessageLookupByLibrary.simpleMessage(
      "Kein Bus zugewiesen",
    ),
    "home_bus_no_trip": MessageLookupByLibrary.simpleMessage(
      "Keine aktive Fahrt",
    ),
    "home_bus_number": MessageLookupByLibrary.simpleMessage("Bus-Nr."),
    "home_bus_picked_up": MessageLookupByLibrary.simpleMessage(
      "Du bist in den Bus eingestiegen",
    ),
    "home_bus_reconnecting": MessageLookupByLibrary.simpleMessage(
      "Verbinde...",
    ),
    "home_bus_title": MessageLookupByLibrary.simpleMessage(
      "Der Bus ist unterwegs",
    ),
    "home_greeting": MessageLookupByLibrary.simpleMessage("Hallo"),
    "home_learning_prompt": MessageLookupByLibrary.simpleMessage(
      "Lass uns lernen, spannende Lektionen erwarten dich heute!",
    ),
    "home_nav_account": MessageLookupByLibrary.simpleMessage("Konto"),
    "home_nav_home": MessageLookupByLibrary.simpleMessage("Startseite"),
    "home_nav_mental_math": MessageLookupByLibrary.simpleMessage("Kopfrechnen"),
    "home_nav_my_courses": MessageLookupByLibrary.simpleMessage("Meine Kurse"),
    "home_nav_trips": MessageLookupByLibrary.simpleMessage("Fahrten"),
    "home_search_placeholder": MessageLookupByLibrary.simpleMessage(
      "Suche nach deiner Schule...",
    ),
    "home_subjects_section": MessageLookupByLibrary.simpleMessage("Fächer"),
    "home_suggested_courses": MessageLookupByLibrary.simpleMessage(
      "Empfohlene Kurse",
    ),
    "home_today_trip": MessageLookupByLibrary.simpleMessage("Heutige Fahrt"),
    "home_track_trip": MessageLookupByLibrary.simpleMessage("Fahrt verfolgen"),
    "language_picker_title": MessageLookupByLibrary.simpleMessage(
      "Sprache wählen",
    ),
    "login_biometric_prompt": MessageLookupByLibrary.simpleMessage(
      "Bitte melde dich einmal manuell an, um die Biometrie erneut zu aktivieren",
    ),
    "login_biometric_re_link": MessageLookupByLibrary.simpleMessage(
      "Bitte melde dich einmal manuell an, um die Biometrie neu zu verknüpfen",
    ),
    "login_email_hint": MessageLookupByLibrary.simpleMessage(
      "beispiel@gmail.com",
    ),
    "login_password_placeholder": MessageLookupByLibrary.simpleMessage(
      "••••••••",
    ),
    "login_subtitle": MessageLookupByLibrary.simpleMessage(
      "Melde dich an, um fortzufahren",
    ),
    "login_welcome_back": MessageLookupByLibrary.simpleMessage(
      "Willkommen zurück",
    ),
    "login_with_phone": MessageLookupByLibrary.simpleMessage(
      "Mit Telefon anmelden",
    ),
    "logout_confirm_action": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "logout_confirm_body": MessageLookupByLibrary.simpleMessage(
      "Bist du sicher, dass du dich von deinem Konto abmelden möchtest?",
    ),
    "menu_about": MessageLookupByLibrary.simpleMessage("Über die App"),
    "menu_about_sub": MessageLookupByLibrary.simpleMessage(
      "Version und App-Informationen",
    ),
    "menu_account_settings": MessageLookupByLibrary.simpleMessage(
      "Kontoeinstellungen",
    ),
    "menu_account_settings_sub": MessageLookupByLibrary.simpleMessage(
      "Passwort und Datenschutz verwalten",
    ),
    "menu_cart": MessageLookupByLibrary.simpleMessage("Warenkorb"),
    "menu_cart_sub": MessageLookupByLibrary.simpleMessage(
      "Kurse, die vor der Zahlung hinzugefügt wurden",
    ),
    "menu_certificates": MessageLookupByLibrary.simpleMessage("Zertifikate"),
    "menu_certificates_sub": MessageLookupByLibrary.simpleMessage(
      "Zertifikate für abgeschlossene Kurse",
    ),
    "menu_courses": MessageLookupByLibrary.simpleMessage("Kurse"),
    "menu_courses_sub": MessageLookupByLibrary.simpleMessage(
      "Alle angemeldeten Kurse anzeigen",
    ),
    "menu_edit_profile": MessageLookupByLibrary.simpleMessage(
      "Profil bearbeiten",
    ),
    "menu_edit_profile_sub": MessageLookupByLibrary.simpleMessage(
      "Persönliche Informationen aktualisieren",
    ),
    "menu_exams": MessageLookupByLibrary.simpleMessage("Prüfungen"),
    "menu_exams_sub": MessageLookupByLibrary.simpleMessage(
      "Bevorstehende und abgeschlossene Prüfungen",
    ),
    "menu_favorites": MessageLookupByLibrary.simpleMessage("Favoriten"),
    "menu_favorites_sub": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Kurse",
    ),
    "menu_grades": MessageLookupByLibrary.simpleMessage("Noten & Ergebnisse"),
    "menu_grades_sub": MessageLookupByLibrary.simpleMessage(
      "Prüfungsergebnisse anzeigen",
    ),
    "menu_help": MessageLookupByLibrary.simpleMessage("Hilfe & Support"),
    "menu_help_sub": MessageLookupByLibrary.simpleMessage(
      "FAQs und Kontaktmethoden",
    ),
    "menu_language": MessageLookupByLibrary.simpleMessage("Sprache"),
    "menu_notification_settings": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungseinstellungen",
    ),
    "menu_notification_settings_sub": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungstypen steuern",
    ),
    "menu_notifications": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungen",
    ),
    "menu_notifications_sub": MessageLookupByLibrary.simpleMessage(
      "Neueste Updates und Benachrichtigungen",
    ),
    "menu_payment_methods": MessageLookupByLibrary.simpleMessage(
      "Zahlungsmethoden",
    ),
    "menu_payment_methods_sub": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Karten und Geldbörsen",
    ),
    "menu_payments": MessageLookupByLibrary.simpleMessage("Zahlungsverlauf"),
    "menu_payments_sub": MessageLookupByLibrary.simpleMessage(
      "Frühere Transaktionen und Rechnungen",
    ),
    "menu_privacy": MessageLookupByLibrary.simpleMessage(
      "Datenschutzrichtlinie",
    ),
    "menu_privacy_sub": MessageLookupByLibrary.simpleMessage(
      "Datennutzungsrichtlinie",
    ),
    "menu_section_account": MessageLookupByLibrary.simpleMessage("Konto"),
    "menu_section_general": MessageLookupByLibrary.simpleMessage("Allgemein"),
    "menu_section_notifications": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungen",
    ),
    "menu_section_payments": MessageLookupByLibrary.simpleMessage(
      "Zahlungen & Abonnements",
    ),
    "menu_section_study": MessageLookupByLibrary.simpleMessage("Studium"),
    "menu_section_support": MessageLookupByLibrary.simpleMessage("Support"),
    "menu_section_transport": MessageLookupByLibrary.simpleMessage(
      "Schulbusservice",
    ),
    "menu_terms": MessageLookupByLibrary.simpleMessage("Nutzungsbedingungen"),
    "menu_transport": MessageLookupByLibrary.simpleMessage("Schulbusservice"),
    "menu_transport_sub": MessageLookupByLibrary.simpleMessage(
      "Heutige Fahrt verfolgen",
    ),
    "menu_trips_history": MessageLookupByLibrary.simpleMessage(
      "Fahrtenverlauf",
    ),
    "menu_trips_history_sub": MessageLookupByLibrary.simpleMessage(
      "Alle früheren Fahrten",
    ),
    "my_courses_completed": MessageLookupByLibrary.simpleMessage(
      "Abgeschlossen",
    ),
    "my_courses_empty_completed": MessageLookupByLibrary.simpleMessage(
      "Noch keine abgeschlossenen Kurse",
    ),
    "my_courses_empty_in_progress": MessageLookupByLibrary.simpleMessage(
      "Keine Kurse in Bearbeitung",
    ),
    "my_courses_hours_suffix": MessageLookupByLibrary.simpleMessage(
      " Lernstunden",
    ),
    "my_courses_in_progress": MessageLookupByLibrary.simpleMessage(
      "In Bearbeitung",
    ),
    "my_courses_lessons_suffix": MessageLookupByLibrary.simpleMessage(
      " Lektionen",
    ),
    "my_courses_subtitle": MessageLookupByLibrary.simpleMessage(
      "Verfolge deinen Lernfortschritt in den Kursen",
    ),
    "my_courses_title": MessageLookupByLibrary.simpleMessage("Meine Kurse"),
    "next": MessageLookupByLibrary.simpleMessage("Weiter"),
    "no_account": MessageLookupByLibrary.simpleMessage("Kein Konto? "),
    "notifications_empty_subtitle": MessageLookupByLibrary.simpleMessage(
      "Deine Benachrichtigungen erscheinen hier, wenn sie eintreffen",
    ),
    "notifications_empty_title": MessageLookupByLibrary.simpleMessage(
      "Keine Benachrichtigungen",
    ),
    "notifications_mark_all": MessageLookupByLibrary.simpleMessage(
      "Alle als gelesen markieren",
    ),
    "notifications_title": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungen",
    ),
    "onboarding_subtitle_1": MessageLookupByLibrary.simpleMessage(
      "Wähle aus Hunderten von Bildungskursen, die speziell für dich entwickelt wurden",
    ),
    "onboarding_subtitle_2": MessageLookupByLibrary.simpleMessage(
      "Top-Lehrer in allen Fächern, direkt auf deinen Fingerspitzen",
    ),
    "onboarding_subtitle_3": MessageLookupByLibrary.simpleMessage(
      "Schärfe deinen Geist und nimm an globalen Wettbewerben von deinem Telefon aus teil",
    ),
    "onboarding_title_1": MessageLookupByLibrary.simpleMessage(
      "Lerne auf deine Art",
    ),
    "onboarding_title_2": MessageLookupByLibrary.simpleMessage(
      "Experten-Lehrer",
    ),
    "onboarding_title_3": MessageLookupByLibrary.simpleMessage(
      "Kopfrechnen-Wettbewerbe",
    ),
    "otp_no_code": MessageLookupByLibrary.simpleMessage(
      "Keinen Code erhalten? ",
    ),
    "otp_resend": MessageLookupByLibrary.simpleMessage("Erneut senden"),
    "otp_resent": MessageLookupByLibrary.simpleMessage(
      "Code erfolgreich erneut gesendet",
    ),
    "otp_subtitle": m6,
    "otp_title": MessageLookupByLibrary.simpleMessage("Code bestätigen"),
    "otp_verify": MessageLookupByLibrary.simpleMessage("Bestätigen"),
    "password_hint": MessageLookupByLibrary.simpleMessage("Passwort"),
    "payment_amount_paid": MessageLookupByLibrary.simpleMessage(
      "Gezahlter Betrag",
    ),
    "payment_back_to_cart": MessageLookupByLibrary.simpleMessage(
      "Zurück zum Warenkorb",
    ),
    "payment_back_to_home": MessageLookupByLibrary.simpleMessage(
      "Zurück zur Startseite",
    ),
    "payment_card_cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "payment_card_expiry": MessageLookupByLibrary.simpleMessage("Ablaufdatum"),
    "payment_card_hint_cvv": MessageLookupByLibrary.simpleMessage("XXX"),
    "payment_card_hint_expiry": MessageLookupByLibrary.simpleMessage("MM/JJ"),
    "payment_card_hint_name": MessageLookupByLibrary.simpleMessage(
      "Name auf der Karte",
    ),
    "payment_card_hint_number": MessageLookupByLibrary.simpleMessage(
      "XXXX XXXX XXXX XXXX",
    ),
    "payment_card_holder_name": MessageLookupByLibrary.simpleMessage(
      "Karteninhaber",
    ),
    "payment_card_number": MessageLookupByLibrary.simpleMessage("Kartennummer"),
    "payment_choose_method_hint": MessageLookupByLibrary.simpleMessage(
      "Wähle eine Zahlungsmethode",
    ),
    "payment_complete_payment": MessageLookupByLibrary.simpleMessage(
      "Zahlung abschließen",
    ),
    "payment_contact_support": MessageLookupByLibrary.simpleMessage(
      "Support kontaktieren",
    ),
    "payment_continue": MessageLookupByLibrary.simpleMessage("Weiter"),
    "payment_date": MessageLookupByLibrary.simpleMessage("Datum"),
    "payment_failed_reason1": MessageLookupByLibrary.simpleMessage(
      "Unzureichendes Guthaben",
    ),
    "payment_failed_reason2": MessageLookupByLibrary.simpleMessage(
      "Abgelaufene Karte",
    ),
    "payment_failed_reason3": MessageLookupByLibrary.simpleMessage(
      "Kreditlimit überschritten",
    ),
    "payment_failed_reason4": MessageLookupByLibrary.simpleMessage(
      "Sitzung abgelaufen",
    ),
    "payment_failed_subtitle": MessageLookupByLibrary.simpleMessage(
      "Ihre Zahlung konnte nicht abgeschlossen werden",
    ),
    "payment_failed_title": MessageLookupByLibrary.simpleMessage(
      "Zahlung fehlgeschlagen",
    ),
    "payment_method_apple_pay": MessageLookupByLibrary.simpleMessage(
      "Apple Pay",
    ),
    "payment_method_bank_transfer": MessageLookupByLibrary.simpleMessage(
      "Banküberweisung",
    ),
    "payment_method_credit_card": MessageLookupByLibrary.simpleMessage(
      "Kreditkarte",
    ),
    "payment_method_mada": MessageLookupByLibrary.simpleMessage("Mada"),
    "payment_possible_reasons": MessageLookupByLibrary.simpleMessage(
      "Mögliche Gründe:",
    ),
    "payment_processing": MessageLookupByLibrary.simpleMessage(
      "Wird verarbeitet...",
    ),
    "payment_retry": MessageLookupByLibrary.simpleMessage("Erneut versuchen"),
    "payment_save_card": MessageLookupByLibrary.simpleMessage(
      "Karte speichern",
    ),
    "payment_start_learning": MessageLookupByLibrary.simpleMessage(
      "Jetzt lernen",
    ),
    "payment_success_subtitle": MessageLookupByLibrary.simpleMessage(
      "Ihre Zahlung wurde erfolgreich abgeschlossen",
    ),
    "payment_success_title": MessageLookupByLibrary.simpleMessage(
      "Zahlung erfolgreich",
    ),
    "payment_title_add_card": MessageLookupByLibrary.simpleMessage(
      "Karte hinzufügen",
    ),
    "payment_title_select_method": MessageLookupByLibrary.simpleMessage(
      "Zahlungsmethode wählen",
    ),
    "payment_total_amount": MessageLookupByLibrary.simpleMessage(
      "Gesamtbetrag",
    ),
    "payment_transaction_id": MessageLookupByLibrary.simpleMessage(
      "Transaktions-ID",
    ),
    "payment_validation_card_number": MessageLookupByLibrary.simpleMessage(
      "Ungültige Kartennummer",
    ),
    "payment_validation_cvv": MessageLookupByLibrary.simpleMessage(
      "Ungültiger CVV",
    ),
    "payment_validation_expiry": MessageLookupByLibrary.simpleMessage(
      "Ungültiges Ablaufdatum",
    ),
    "payment_validation_required": MessageLookupByLibrary.simpleMessage(
      "Dieses Feld ist erforderlich",
    ),
    "phone_login_hint": MessageLookupByLibrary.simpleMessage("07*********"),
    "phone_login_label": MessageLookupByLibrary.simpleMessage("Telefonnummer"),
    "phone_login_send_code": MessageLookupByLibrary.simpleMessage(
      "Bestätigungscode senden",
    ),
    "phone_login_subtitle": MessageLookupByLibrary.simpleMessage(
      "Gib deine Telefonnummer ein, um einen Bestätigungscode zu erhalten",
    ),
    "phone_login_with_email": MessageLookupByLibrary.simpleMessage(
      "Mit E-Mail anmelden",
    ),
    "privacy_s1_body": MessageLookupByLibrary.simpleMessage(
      "Bei Al Jeel Al Sa\'ed respektieren wir deine Privatsphäre und verpflichten uns, deine persönlichen Daten zu schützen. Diese Richtlinie erklärt, wie wir deine Daten erfassen, verwenden und teilen.",
    ),
    "privacy_s1_title": MessageLookupByLibrary.simpleMessage("Einführung"),
    "privacy_s2_body": MessageLookupByLibrary.simpleMessage(
      "• Persönliche Informationen (Name, E-Mail, Telefonnummer).\n• Akademischer Fortschritt und Noten.\n• Nutzungsdaten und Geräteinformationen.",
    ),
    "privacy_s2_title": MessageLookupByLibrary.simpleMessage(
      "Daten, die wir erfassen",
    ),
    "privacy_s3_body": MessageLookupByLibrary.simpleMessage(
      "Wir verwenden deine Daten, um deine Lernerfahrung zu verbessern, Support bereitzustellen und dich über wichtige Updates zu informieren.",
    ),
    "privacy_s3_title": MessageLookupByLibrary.simpleMessage(
      "Wie wir deine Daten verwenden",
    ),
    "reset_password_confirm": MessageLookupByLibrary.simpleMessage(
      "Bestätigen",
    ),
    "reset_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Mindestens 8 Zeichen erforderlich",
    ),
    "reset_password_new_label": MessageLookupByLibrary.simpleMessage(
      "Neues Passwort",
    ),
    "reset_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Gib dein neues Passwort ein",
    ),
    "reset_password_title": MessageLookupByLibrary.simpleMessage(
      "Passwort zurücksetzen",
    ),
    "role_loader_loading": MessageLookupByLibrary.simpleMessage(
      "Kontodaten werden geladen...",
    ),
    "sign_in": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "sign_up": MessageLookupByLibrary.simpleMessage("Registrieren"),
    "signup_and": MessageLookupByLibrary.simpleMessage(" und der "),
    "signup_button": MessageLookupByLibrary.simpleMessage("Registrieren"),
    "signup_confirm_password_label": MessageLookupByLibrary.simpleMessage(
      "Passwort bestätigen",
    ),
    "signup_full_name_hint": MessageLookupByLibrary.simpleMessage(
      "Max Mustermann",
    ),
    "signup_full_name_label": MessageLookupByLibrary.simpleMessage(
      "Vollständiger Name",
    ),
    "signup_have_account": MessageLookupByLibrary.simpleMessage(
      "Bereits ein Konto? ",
    ),
    "signup_login_link": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "signup_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Mindestens 8 Zeichen erforderlich",
    ),
    "signup_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Passwörter stimmen nicht überein",
    ),
    "signup_phone_hint": MessageLookupByLibrary.simpleMessage("07*********"),
    "signup_privacy": MessageLookupByLibrary.simpleMessage(
      "Datenschutzrichtlinie",
    ),
    "signup_subtitle": MessageLookupByLibrary.simpleMessage(
      "Tritt uns bei und beginne deine Lernreise",
    ),
    "signup_success_title": MessageLookupByLibrary.simpleMessage("Erfolgreich"),
    "signup_terms": MessageLookupByLibrary.simpleMessage("Nutzungsbedingungen"),
    "signup_terms_agree": MessageLookupByLibrary.simpleMessage(
      "Ich stimme den ",
    ),
    "signup_title": MessageLookupByLibrary.simpleMessage(
      "Neues Konto erstellen",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("Überspringen"),
    "subjects_arabic": MessageLookupByLibrary.simpleMessage("Arabisch"),
    "subjects_chemistry": MessageLookupByLibrary.simpleMessage("Chemie"),
    "subjects_english": MessageLookupByLibrary.simpleMessage("Englisch"),
    "subjects_math": MessageLookupByLibrary.simpleMessage("Mathematik"),
    "subjects_physics": MessageLookupByLibrary.simpleMessage("Physik"),
    "subjects_science": MessageLookupByLibrary.simpleMessage(
      "Naturwissenschaften",
    ),
    "subjects_title": MessageLookupByLibrary.simpleMessage("Fächer"),
    "support_banner_subtitle": MessageLookupByLibrary.simpleMessage(
      "Unser Support-Team steht dir immer zur Verfügung, um deine Fragen zu beantworten und jedes Problem zu lösen.",
    ),
    "support_banner_title": MessageLookupByLibrary.simpleMessage(
      "Wie können wir\ndir helfen?",
    ),
    "support_contact_subtitle": MessageLookupByLibrary.simpleMessage(
      "Live-Chat und Kontaktnummern",
    ),
    "support_contact_title": MessageLookupByLibrary.simpleMessage(
      "Kontaktiere uns",
    ),
    "support_faq_subtitle": MessageLookupByLibrary.simpleMessage(
      "Schnelle Antworten auf die meisten Fragen",
    ),
    "support_faq_title": MessageLookupByLibrary.simpleMessage(
      "Häufig gestellte Fragen",
    ),
    "support_how_help": MessageLookupByLibrary.simpleMessage(
      "Wie können wir dir helfen?",
    ),
    "support_report_subtitle": MessageLookupByLibrary.simpleMessage(
      "Ein Problem gefunden? Erzähl uns davon",
    ),
    "support_report_title": MessageLookupByLibrary.simpleMessage(
      "Problem melden",
    ),
    "support_title": MessageLookupByLibrary.simpleMessage("Hilfe & Support"),
    "terms_s1_body": MessageLookupByLibrary.simpleMessage(
      "Willkommen bei Al Jeel Al Sa\'ed. Durch die Nutzung dieser App stimmst du zu, diese Nutzungsbedingungen einzuhalten.",
    ),
    "terms_s1_title": MessageLookupByLibrary.simpleMessage("Einführung"),
    "terms_s2_body": MessageLookupByLibrary.simpleMessage(
      "• Nutzer müssen 13 Jahre oder älter sein.\n• Das Teilen von kostenpflichtigen Inhalten mit anderen ist verboten.\n• Deine Anmeldedaten müssen vertraulich behandelt werden.",
    ),
    "terms_s2_title": MessageLookupByLibrary.simpleMessage(
      "Nutzungsbedingungen",
    ),
    "terms_s3_body": MessageLookupByLibrary.simpleMessage(
      "Alle Lerninhalte sind durch geistige Eigentumsrechte geschützt. Das Herunterladen oder Kopieren von Inhalten ohne vorherige schriftliche Genehmigung ist strengstens untersagt.",
    ),
    "terms_s3_title": MessageLookupByLibrary.simpleMessage("Lerninhalt"),
    "trip_destination": MessageLookupByLibrary.simpleMessage("Ziel"),
    "trip_next_stop": MessageLookupByLibrary.simpleMessage(
      "Nächste Haltestelle",
    ),
    "quiz_type_lesson": MessageLookupByLibrary.simpleMessage("Lektionsquiz"),
    "quiz_type_chapter": MessageLookupByLibrary.simpleMessage("Kapitelquiz"),
    "quiz_start": MessageLookupByLibrary.simpleMessage("Quiz starten"),
    "quiz_questions_count": m8,
    "quiz_time_limit_minutes": m9,
    "quiz_no_time_limit": MessageLookupByLibrary.simpleMessage("Kein Zeitlimit"),
    "quiz_question_label": m10,
    "quiz_next": MessageLookupByLibrary.simpleMessage("Weiter"),
    "quiz_prev": MessageLookupByLibrary.simpleMessage("Zurück"),
    "quiz_submit": MessageLookupByLibrary.simpleMessage("Antworten einreichen"),
    "quiz_confirm_submit_title": MessageLookupByLibrary.simpleMessage("Quiz einreichen"),
    "quiz_confirm_submit_body": MessageLookupByLibrary.simpleMessage("Möchtest du deine Antworten wirklich einreichen?"),
    "quiz_result_title": MessageLookupByLibrary.simpleMessage("Quizergebnis"),
    "quiz_result_passed": MessageLookupByLibrary.simpleMessage("Sehr gut! Du hast das Quiz bestanden"),
    "quiz_result_failed": MessageLookupByLibrary.simpleMessage("Beim nächsten Mal viel Erfolg"),
    "quiz_result_correct_count": m11,
    "quiz_result_wrong_count": m12,
    "quiz_review_title": MessageLookupByLibrary.simpleMessage("Antworten überprüfen"),
    "quiz_review_button": MessageLookupByLibrary.simpleMessage("Antworten überprüfen"),
    "quiz_back_to_course": MessageLookupByLibrary.simpleMessage("Zurück zum Kurs"),
    "quiz_answer_placeholder": MessageLookupByLibrary.simpleMessage("Antwort eingeben"),
    "quiz_time_up": MessageLookupByLibrary.simpleMessage("Zeit abgelaufen!"),
    "quiz_error_no_questions": MessageLookupByLibrary.simpleMessage("Keine Fragen für dieses Quiz gefunden"),
    "quiz_rules_title": MessageLookupByLibrary.simpleMessage("Quiz-Regeln & Anweisungen"),
    "quiz_rule_1": MessageLookupByLibrary.simpleMessage("Stellen Sie sicher, dass Sie sich an einem ruhigen Ort mit stabiler Internetverbindung befinden."),
    "quiz_rule_2": MessageLookupByLibrary.simpleMessage("Der Timer startet, sobald Sie auf \'Quiz starten\' tippen, und kann nicht pausiert werden."),
    "quiz_rule_3": MessageLookupByLibrary.simpleMessage("Sie erhalten Punkte für jede richtige Antwort und Punkte werden für falsche Antworten abgezogen."),
    "quiz_rule_4": MessageLookupByLibrary.simpleMessage("Sie können Ihre Antworten vor der endgültigen Abgabe überprüfen, wenn noch Zeit verbleibt."),
    "quiz_rules_disclaimer": MessageLookupByLibrary.simpleMessage("Durch Tippen auf \'Quiz starten\' stimmen Sie den akademischen Integritätsbedingungen zu."),
    "driver_tracking_pickup_title": MessageLookupByLibrary.simpleMessage("Abholungsverfolgung"),
    "driver_tracking_dropoff_title": MessageLookupByLibrary.simpleMessage("Absetzungsverfolgung"),
    "driver_tracking_all_done": MessageLookupByLibrary.simpleMessage("Alle abgeholt! 🎉"),
    "driver_tracking_section_pending": MessageLookupByLibrary.simpleMessage("Ausstehend"),
    "driver_tracking_section_done": MessageLookupByLibrary.simpleMessage("Abgeholt"),
    "driver_tracking_search_hint": MessageLookupByLibrary.simpleMessage("Nach Schülername suchen..."),
    "driver_tracking_pickup_btn": MessageLookupByLibrary.simpleMessage("Abholen"),
    "driver_tracking_badge_picked": MessageLookupByLibrary.simpleMessage("Abgeholt"),
    "driver_tracking_badge_dropped": MessageLookupByLibrary.simpleMessage("Abgesetzt"),
    "driver_tracking_picked_at_prefix": MessageLookupByLibrary.simpleMessage("Abgeholt um"),
    "driver_tracking_follow_pickup": MessageLookupByLibrary.simpleMessage("Abholung verfolgen"),
    "driver_tracking_follow_dropoff": MessageLookupByLibrary.simpleMessage("Absetzung verfolgen"),
    "perm_title": MessageLookupByLibrary.simpleMessage("Wir garantieren das beste Erlebnis"),
    "perm_subtitle": MessageLookupByLibrary.simpleMessage("Aktivieren Sie diese Dienste für höchste Qualität und bestes Nutzererlebnis"),
    "perm_location_title": MessageLookupByLibrary.simpleMessage("Standort"),
    "perm_location_desc": MessageLookupByLibrary.simpleMessage("Ermöglicht Bus-Tracking und genaue Standortdienste"),
    "perm_notification_title": MessageLookupByLibrary.simpleMessage("Benachrichtigungen"),
    "perm_notification_desc": MessageLookupByLibrary.simpleMessage("Erhalten Sie sofortige Reisewarnungen und wichtige Updates"),
    "perm_enable": MessageLookupByLibrary.simpleMessage("Aktivieren"),
    "perm_enabled": MessageLookupByLibrary.simpleMessage("Aktiviert"),
    "perm_continue": MessageLookupByLibrary.simpleMessage("Weiter"),
  };
}
