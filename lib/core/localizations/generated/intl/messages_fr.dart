// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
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
  String get localeName => 'fr';

  static String m0(count) => "${count} leçons";

  static String m1(count) => "${count} avis";

  static String m2(count) => "${count} étudiants";

  static String m3(number) => "Bus N° ${number}";

  static String m4(done, remaining) =>
      "${done} récupérés • ${remaining} restants";

  static String m5(min) => "${min} min";

  static String m6(phoneNumber) => "Entrez le code envoyé à ${phoneNumber}";

  static String m7(name, dist) => "${name} est à ${dist}m";

  static String m8(count) => "${count} Questions";

  static String m9(minutes) => "${minutes} min";

  static String m10(current, total) => "Question ${current} sur ${total}";

  static String m11(count) => "${count} Correct";

  static String m12(count) => "${count} Incorrect";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "account_default_name": MessageLookupByLibrary.simpleMessage("Utilisateur"),
    "account_logout": MessageLookupByLibrary.simpleMessage("Se déconnecter"),
    "account_picker_subtitle": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez le compte auquel vous souhaitez vous connecter",
    ),
    "account_picker_title": MessageLookupByLibrary.simpleMessage(
      "Choisir le compte",
    ),
    "account_settings_biometric": MessageLookupByLibrary.simpleMessage(
      "Connexion biométrique",
    ),
    "account_settings_change_password": MessageLookupByLibrary.simpleMessage(
      "Changer le mot de passe",
    ),
    "account_settings_delete": MessageLookupByLibrary.simpleMessage(
      "Supprimer le compte",
    ),
    "account_settings_title": MessageLookupByLibrary.simpleMessage(
      "Paramètres du compte",
    ),
    "account_stat_courses_completed": MessageLookupByLibrary.simpleMessage(
      "Cours terminés",
    ),
    "account_stat_driver_rating": MessageLookupByLibrary.simpleMessage(
      "Évaluation conducteur",
    ),
    "account_stat_learning_hours": MessageLookupByLibrary.simpleMessage(
      "Heures d\'apprentissage",
    ),
    "account_stat_trips": MessageLookupByLibrary.simpleMessage(
      "Trajets effectués",
    ),
    "account_title": MessageLookupByLibrary.simpleMessage("Compte personnel"),
    "account_type_driver": MessageLookupByLibrary.simpleMessage("Conducteur"),
    "account_type_driver_subtitle": MessageLookupByLibrary.simpleMessage(
      "Transport sécurisé des élèves",
    ),
    "account_type_student": MessageLookupByLibrary.simpleMessage("Étudiant"),
    "account_type_student_subtitle": MessageLookupByLibrary.simpleMessage(
      "Parcours d\'apprentissage intelligent",
    ),
    "account_type_title": MessageLookupByLibrary.simpleMessage(
      "Choisir le type de compte",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("Al Jeel Al Sa\'ed"),
    "app_tagline": MessageLookupByLibrary.simpleMessage(
      "Apprendre, Concourir, Exceller",
    ),
    "auth_entry_choose_method": MessageLookupByLibrary.simpleMessage(
      "Choisissez une méthode pour continuer",
    ),
    "auth_entry_email_subtitle": MessageLookupByLibrary.simpleMessage(
      "Utiliser l\'email et le mot de passe",
    ),
    "auth_entry_email_title": MessageLookupByLibrary.simpleMessage(
      "Se connecter avec l\'email",
    ),
    "auth_entry_phone_subtitle": MessageLookupByLibrary.simpleMessage(
      "Confirmation rapide par SMS",
    ),
    "auth_entry_phone_title": MessageLookupByLibrary.simpleMessage(
      "Se connecter avec le téléphone",
    ),
    "auth_entry_register_subtitle": MessageLookupByLibrary.simpleMessage(
      "Rejoignez-nous et commencez votre parcours d\'apprentissage",
    ),
    "auth_entry_register_title": MessageLookupByLibrary.simpleMessage(
      "Créer un nouveau compte",
    ),
    "auth_entry_welcome": MessageLookupByLibrary.simpleMessage("Bienvenue"),
    "auth_method_email_title": MessageLookupByLibrary.simpleMessage(
      "S\'inscrire avec l\'email",
    ),
    "auth_method_phone_title": MessageLookupByLibrary.simpleMessage(
      "S\'inscrire avec le téléphone",
    ),
    "auth_method_subtitle": MessageLookupByLibrary.simpleMessage(
      "Choisissez une méthode d\'inscription",
    ),
    "auth_method_title": MessageLookupByLibrary.simpleMessage(
      "Créer un compte",
    ),
    "biometric_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Confirmez votre identité pour activer la connexion biométrique",
    ),
    "biometric_description": MessageLookupByLibrary.simpleMessage(
      "Activez l\'empreinte digitale (ou Face ID) pour vous connecter rapidement sans mot de passe.",
    ),
    "biometric_enable_label": MessageLookupByLibrary.simpleMessage(
      "Activer la connexion biométrique",
    ),
    "biometric_password_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Entrer le mot de passe",
    ),
    "biometric_not_enrolled_title": MessageLookupByLibrary.simpleMessage("Aucune biométrie enregistrée sur votre appareil"),
    "biometric_not_enrolled_body": MessageLookupByLibrary.simpleMessage("Veuillez d'abord ajouter une empreinte digitale ou Face ID dans les paramètres de votre téléphone, puis revenez pour activer la connexion rapide"),
    "biometric_open_phone_settings": MessageLookupByLibrary.simpleMessage("Ouvrir les paramètres du téléphone"),
    "biometric_subtitle": MessageLookupByLibrary.simpleMessage(
      "Accès rapide et sécurisé",
    ),
    "biometric_title": MessageLookupByLibrary.simpleMessage(
      "Connexion biométrique",
    ),
    "biometric_unavailable": MessageLookupByLibrary.simpleMessage(
      "Votre appareil ne prend pas en charge la connexion biométrique.",
    ),
    "change_password_confirm_label": MessageLookupByLibrary.simpleMessage(
      "Confirmer le nouveau mot de passe",
    ),
    "change_password_current_label": MessageLookupByLibrary.simpleMessage(
      "Mot de passe actuel",
    ),
    "change_password_good": MessageLookupByLibrary.simpleMessage("Bon"),
    "change_password_medium": MessageLookupByLibrary.simpleMessage("Moyen"),
    "change_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Le mot de passe doit contenir au moins 8 caractères",
    ),
    "change_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Les mots de passe ne correspondent pas",
    ),
    "change_password_new_label": MessageLookupByLibrary.simpleMessage(
      "Nouveau mot de passe",
    ),
    "change_password_strength": MessageLookupByLibrary.simpleMessage(
      "Force du mot de passe",
    ),
    "change_password_strong": MessageLookupByLibrary.simpleMessage("Fort"),
    "change_password_title": MessageLookupByLibrary.simpleMessage(
      "Changer le mot de passe",
    ),
    "change_password_weak": MessageLookupByLibrary.simpleMessage("Faible"),
    "chat_audio": MessageLookupByLibrary.simpleMessage("Audio"),
    "chat_closed_hint": MessageLookupByLibrary.simpleMessage(
      "Cette discussion est fermée",
    ),
    "chat_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous supprimer ce message ?",
    ),
    "chat_delete_message": MessageLookupByLibrary.simpleMessage(
      "Supprimer le message",
    ),
    "chat_edit_message": MessageLookupByLibrary.simpleMessage(
      "Modifier le message",
    ),
    "chat_image": MessageLookupByLibrary.simpleMessage("Image"),
    "chat_message_hint": MessageLookupByLibrary.simpleMessage(
      "Écrire un message...",
    ),
    "chat_no_rooms": MessageLookupByLibrary.simpleMessage(
      "Aucune discussion disponible",
    ),
    "chat_online": MessageLookupByLibrary.simpleMessage("En ligne"),
    "chat_pdf": MessageLookupByLibrary.simpleMessage("Fichier PDF"),
    "chat_reconnect_failed": MessageLookupByLibrary.simpleMessage(
      "Échec de la connexion",
    ),
    "chat_reconnecting": MessageLookupByLibrary.simpleMessage(
      "Reconnexion en cours...",
    ),
    "chat_reply_to": MessageLookupByLibrary.simpleMessage("En réponse à"),
    "chat_room_type_course": MessageLookupByLibrary.simpleMessage(
      "Salle de cours",
    ),
    "chat_room_type_personal": MessageLookupByLibrary.simpleMessage(
      "Salle personnelle",
    ),
    "chat_rooms_title": MessageLookupByLibrary.simpleMessage("Discussions"),
    "chat_send": MessageLookupByLibrary.simpleMessage("Envoyer"),
    "chat_typing": MessageLookupByLibrary.simpleMessage(
      "en train d\'écrire...",
    ),
    "common_add": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "common_back": MessageLookupByLibrary.simpleMessage("Retour"),
    "common_cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("Confirmer"),
    "common_error_generic": MessageLookupByLibrary.simpleMessage(
      "Une erreur s\'est produite, veuillez réessayer",
    ),
    "common_free": MessageLookupByLibrary.simpleMessage("Gratuit"),
    "common_loading": MessageLookupByLibrary.simpleMessage("Chargement..."),
    "common_no": MessageLookupByLibrary.simpleMessage("Non"),
    "common_or": MessageLookupByLibrary.simpleMessage("Ou"),
    "common_required": MessageLookupByLibrary.simpleMessage("Obligatoire"),
    "common_retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "common_save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "common_user_default": MessageLookupByLibrary.simpleMessage("Utilisateur"),
    "common_view_all": MessageLookupByLibrary.simpleMessage("Voir tout"),
    "common_yes": MessageLookupByLibrary.simpleMessage("Oui"),
    "course_details_about": MessageLookupByLibrary.simpleMessage(
      "À propos du cours",
    ),
    "course_details_add_review": MessageLookupByLibrary.simpleMessage(
      "Ajouter un avis",
    ),
    "course_details_all_reviews": MessageLookupByLibrary.simpleMessage(
      "Tous les avis",
    ),
    "course_details_buy": MessageLookupByLibrary.simpleMessage(
      "Acheter le cours",
    ),
    "course_details_continue_learning": MessageLookupByLibrary.simpleMessage(
      "Continuer à apprendre",
    ),
    "course_details_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Supprimer votre avis ?",
    ),
    "course_details_delete_review": MessageLookupByLibrary.simpleMessage(
      "Supprimer l\'avis",
    ),
    "course_details_free_enroll": MessageLookupByLibrary.simpleMessage(
      "S\'inscrire gratuitement",
    ),
    "course_details_includes": MessageLookupByLibrary.simpleMessage(
      "Le cours comprend",
    ),
    "course_details_lessons_stat": m0,
    "course_details_no_content": MessageLookupByLibrary.simpleMessage(
      "Aucun contenu pour l\'instant",
    ),
    "course_details_no_lessons": MessageLookupByLibrary.simpleMessage(
      "Aucune leçon",
    ),
    "course_details_no_reviews": MessageLookupByLibrary.simpleMessage(
      "Aucun avis pour l\'instant",
    ),
    "course_details_rating_required": MessageLookupByLibrary.simpleMessage(
      "Veuillez d\'abord sélectionner une note",
    ),
    "course_details_review_deleted": MessageLookupByLibrary.simpleMessage(
      "Votre avis a été supprimé",
    ),
    "course_details_review_hint": MessageLookupByLibrary.simpleMessage(
      "Écrire ici...",
    ),
    "course_details_review_sent": MessageLookupByLibrary.simpleMessage(
      "Votre avis a été soumis",
    ),
    "course_details_review_updated": MessageLookupByLibrary.simpleMessage(
      "Votre avis a été mis à jour",
    ),
    "course_details_reviews_stat": m1,
    "course_details_students_stat": m2,
    "course_details_tab_curriculum": MessageLookupByLibrary.simpleMessage(
      "Programme",
    ),
    "course_details_tab_overview": MessageLookupByLibrary.simpleMessage(
      "Aperçu",
    ),
    "course_details_tab_reviews": MessageLookupByLibrary.simpleMessage("Avis"),
    "course_details_update_review": MessageLookupByLibrary.simpleMessage(
      "Modifier l\'avis",
    ),
    "course_details_view_all_curriculum": MessageLookupByLibrary.simpleMessage(
      "Voir le programme complet",
    ),
    "course_details_what_learn": MessageLookupByLibrary.simpleMessage(
      "Ce que vous apprendrez",
    ),
    "course_details_your_rating": MessageLookupByLibrary.simpleMessage(
      "Votre avis",
    ),
    "courses_category_empty": MessageLookupByLibrary.simpleMessage(
      "Aucun cours dans cette catégorie",
    ),
    "courses_title": MessageLookupByLibrary.simpleMessage("Cours"),
    "delete_account_cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "delete_account_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Êtes-vous sûr de vouloir supprimer votre compte?",
    ),
    "delete_account_final_cancel": MessageLookupByLibrary.simpleMessage(
      "Annuler la suppression",
    ),
    "delete_account_final_confirm": MessageLookupByLibrary.simpleMessage(
      "Oui, supprimer",
    ),
    "delete_account_final_message": MessageLookupByLibrary.simpleMessage(
      "Votre compte sera définitivement supprimé. Êtes-vous sûr?",
    ),
    "delete_account_final_title": MessageLookupByLibrary.simpleMessage(
      "Confirmation finale",
    ),
    "delete_account_item_courses": MessageLookupByLibrary.simpleMessage(
      "Cours inscrits",
    ),
    "delete_account_item_data": MessageLookupByLibrary.simpleMessage(
      "Toutes les données du compte",
    ),
    "delete_account_item_payments": MessageLookupByLibrary.simpleMessage(
      "Historique des paiements et factures",
    ),
    "delete_account_item_results": MessageLookupByLibrary.simpleMessage(
      "Résultats et progression académique",
    ),
    "delete_account_proceed": MessageLookupByLibrary.simpleMessage(
      "Procéder à la suppression",
    ),
    "delete_account_reason_1": MessageLookupByLibrary.simpleMessage(
      "Je ne veux pas utiliser l\'application",
    ),
    "delete_account_reason_2": MessageLookupByLibrary.simpleMessage(
      "J\'ai rencontré un problème technique",
    ),
    "delete_account_reason_3": MessageLookupByLibrary.simpleMessage(
      "J\'ai une autre raison",
    ),
    "delete_account_reason_title": MessageLookupByLibrary.simpleMessage(
      "Pourquoi voulez-vous partir?",
    ),
    "delete_account_title": MessageLookupByLibrary.simpleMessage(
      "Supprimer le compte",
    ),
    "delete_account_warning": MessageLookupByLibrary.simpleMessage(
      "Cette action est permanente et ne peut pas être annulée. La suppression de votre compte supprimera toutes les données suivantes:",
    ),
    "driver_all_picked_up": MessageLookupByLibrary.simpleMessage(
      "Tous les élèves récupérés 🎉",
    ),
    "driver_bus_number": m3,
    "driver_can_finish": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez terminer le trajet maintenant",
    ),
    "driver_choose_trip_type": MessageLookupByLibrary.simpleMessage(
      "Choisir le type de trajet",
    ),
    "driver_confirm_finish": MessageLookupByLibrary.simpleMessage("Terminer"),
    "driver_radar_already_exists": MessageLookupByLibrary.simpleMessage(
      "Un radar existe déjà à proximité",
    ),
    "driver_radar_approaching": MessageLookupByLibrary.simpleMessage(
      "⚠️ Radar devant vous",
    ),
    "driver_radar_approaching_body": m7,
    "driver_radar_confirm_body": MessageLookupByLibrary.simpleMessage(
      "Votre position actuelle sera soumise pour examen",
    ),
    "driver_radar_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Signaler un radar ?",
    ),
    "driver_radar_no_location": MessageLookupByLibrary.simpleMessage(
      "Position actuelle indisponible",
    ),
    "driver_radar_rate_limited": MessageLookupByLibrary.simpleMessage(
      "Limite atteinte, réessayez plus tard",
    ),
    "driver_radar_report": MessageLookupByLibrary.simpleMessage(
      "Signaler un radar",
    ),
    "driver_radar_speed_camera": MessageLookupByLibrary.simpleMessage(
      "Caméra de vitesse",
    ),
    "driver_radar_submitted": MessageLookupByLibrary.simpleMessage(
      "Radar soumis pour examen",
    ),
    "driver_dropoff_list": MessageLookupByLibrary.simpleMessage(
      "Liste de dépose",
    ),
    "driver_finish_dialog_body": MessageLookupByLibrary.simpleMessage(
      "Le trajet en cours se terminera et vous ne pourrez pas le reprendre",
    ),
    "driver_finish_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Terminer le trajet ?",
    ),
    "driver_finish_trip": MessageLookupByLibrary.simpleMessage(
      "Terminer le trajet",
    ),
    "driver_finishing_trip": MessageLookupByLibrary.simpleMessage(
      "Fin du trajet...",
    ),
    "driver_my_bus": MessageLookupByLibrary.simpleMessage("Mon bus"),
    "driver_no_bus_subtitle": MessageLookupByLibrary.simpleMessage(
      "Contactez l\'administration scolaire pour vous attribuer un bus",
    ),
    "driver_no_bus_title": MessageLookupByLibrary.simpleMessage(
      "Aucun bus attribué",
    ),
    "driver_no_students": MessageLookupByLibrary.simpleMessage(
      "Aucun élève inscrit pour ce trajet",
    ),
    "driver_picked_up": MessageLookupByLibrary.simpleMessage("Récupéré"),
    "driver_pickup_action": MessageLookupByLibrary.simpleMessage("Récupérer"),
    "driver_progress_summary": m4,
    "driver_status_ready": MessageLookupByLibrary.simpleMessage("Prêt"),
    "driver_student_fallback": MessageLookupByLibrary.simpleMessage("Élève"),
    "driver_students_list": MessageLookupByLibrary.simpleMessage(
      "Liste des élèves",
    ),
    "driver_trip_active_dropoff": MessageLookupByLibrary.simpleMessage(
      "Trajet retour",
    ),
    "driver_trip_active_pickup": MessageLookupByLibrary.simpleMessage(
      "Trajet aller",
    ),
    "driver_trip_dropoff_route": MessageLookupByLibrary.simpleMessage(
      "École ← Domiciles",
    ),
    "driver_trip_dropoff_subtitle": MessageLookupByLibrary.simpleMessage(
      "Déposer les élèves à leur domicile",
    ),
    "driver_trip_evening": MessageLookupByLibrary.simpleMessage(
      "Trajet retour",
    ),
    "driver_trip_morning": MessageLookupByLibrary.simpleMessage(
      "Trajet aller",
    ),
    "driver_trip_pickup_route": MessageLookupByLibrary.simpleMessage(
      "Domiciles ← École",
    ),
    "driver_trip_pickup_subtitle": MessageLookupByLibrary.simpleMessage(
      "Récupérer les élèves à leur domicile",
    ),
    "driver_trip_progress": MessageLookupByLibrary.simpleMessage(
      "Progression du trajet",
    ),
    "driver_ws_connecting": MessageLookupByLibrary.simpleMessage(
      "Connexion...",
    ),
    "edit_profile_email_hint": MessageLookupByLibrary.simpleMessage(
      "exemple@gmail.com",
    ),
    "edit_profile_email_label": MessageLookupByLibrary.simpleMessage("E-mail"),
    "edit_profile_full_name_hint": MessageLookupByLibrary.simpleMessage(
      "Jean Dupont",
    ),
    "edit_profile_full_name_label": MessageLookupByLibrary.simpleMessage(
      "Nom complet",
    ),
    "edit_profile_grade_10": MessageLookupByLibrary.simpleMessage("Classe 10"),
    "edit_profile_grade_11": MessageLookupByLibrary.simpleMessage("Classe 11"),
    "edit_profile_grade_12": MessageLookupByLibrary.simpleMessage("Classe 12"),
    "edit_profile_grade_7": MessageLookupByLibrary.simpleMessage("Classe 7"),
    "edit_profile_grade_8": MessageLookupByLibrary.simpleMessage("Classe 8"),
    "edit_profile_grade_9": MessageLookupByLibrary.simpleMessage("Classe 9"),
    "edit_profile_grade_label": MessageLookupByLibrary.simpleMessage("Classe"),
    "edit_profile_phone_label": MessageLookupByLibrary.simpleMessage(
      "Numéro de téléphone",
    ),
    "edit_profile_save": MessageLookupByLibrary.simpleMessage(
      "Enregistrer les modifications",
    ),
    "edit_profile_school_hint": MessageLookupByLibrary.simpleMessage(
      "École Al Noor modèle",
    ),
    "edit_profile_school_label": MessageLookupByLibrary.simpleMessage("École"),
    "edit_profile_title": MessageLookupByLibrary.simpleMessage(
      "Modifier le profil",
    ),
    "email_hint": MessageLookupByLibrary.simpleMessage("Email"),
    "faq_a1": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez vous connecter avec votre e-mail et mot de passe ou votre numéro de téléphone.",
    ),
    "faq_a2": MessageLookupByLibrary.simpleMessage(
      "Allez sur la page de connexion et appuyez sur \'Mot de passe oublié\', puis suivez les instructions.",
    ),
    "faq_a3": MessageLookupByLibrary.simpleMessage(
      "Ouvrez les détails du cours et appuyez sur \'Acheter le cours\' ou \'S\'inscrire gratuitement\'.",
    ),
    "faq_a4": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez contacter l\'enseignant via la salle de chat du cours sur la page de détails.",
    ),
    "faq_a5": MessageLookupByLibrary.simpleMessage(
      "Le Calcul Mental est une application interactive qui vous aide à développer vos compétences en calcul mental.",
    ),
    "faq_a6": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez suivre votre progression dans la section \'Mes cours\', où chaque cours affiche votre pourcentage d\'achèvement.",
    ),
    "faq_answer_title": MessageLookupByLibrary.simpleMessage("Réponse"),
    "faq_helpful": MessageLookupByLibrary.simpleMessage(
      "Cette réponse était-elle utile?",
    ),
    "faq_helpful_no_response": MessageLookupByLibrary.simpleMessage(
      "Merci pour votre commentaire. Nous améliorerons la réponse.",
    ),
    "faq_helpful_yes_response": MessageLookupByLibrary.simpleMessage(
      "Merci! Nous sommes heureux que la réponse ait été utile.",
    ),
    "faq_q1": MessageLookupByLibrary.simpleMessage("Comment me connecter ?"),
    "faq_q2": MessageLookupByLibrary.simpleMessage(
      "Comment réinitialiser mon mot de passe ?",
    ),
    "faq_q3": MessageLookupByLibrary.simpleMessage(
      "Comment m\'inscrire à un cours ?",
    ),
    "faq_q4": MessageLookupByLibrary.simpleMessage(
      "Comment contacter l\'enseignant ?",
    ),
    "faq_q5": MessageLookupByLibrary.simpleMessage(
      "Qu\'est-ce que le Calcul Mental ?",
    ),
    "faq_q6": MessageLookupByLibrary.simpleMessage(
      "Comment suivre ma progression ?",
    ),
    "faq_title": MessageLookupByLibrary.simpleMessage("Foire aux questions"),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "Mot de passe oublié?",
    ),
    "forgot_password_send": MessageLookupByLibrary.simpleMessage(
      "Envoyer le lien",
    ),
    "forgot_password_sent": MessageLookupByLibrary.simpleMessage(
      "Lien de réinitialisation envoyé",
    ),
    "forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Entrez votre email et nous vous enverrons un lien de réinitialisation du mot de passe",
    ),
    "get_started": MessageLookupByLibrary.simpleMessage("Commencer"),
    "have_account": MessageLookupByLibrary.simpleMessage("Déjà un compte? "),
    "home_biometric_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Confirmez votre identité pour activer la connexion biométrique",
    ),
    "home_biometric_description": MessageLookupByLibrary.simpleMessage(
      "Activez l\'empreinte digitale ou Face ID pour accéder rapidement à votre compte sans saisir votre mot de passe.",
    ),
    "home_biometric_enable": MessageLookupByLibrary.simpleMessage(
      "Activer maintenant",
    ),
    "home_biometric_faceid": MessageLookupByLibrary.simpleMessage("Face ID"),
    "home_biometric_fingerprint": MessageLookupByLibrary.simpleMessage(
      "Empreinte digitale",
    ),
    "home_biometric_later": MessageLookupByLibrary.simpleMessage(
      "Pas maintenant",
    ),
    "home_biometric_title": MessageLookupByLibrary.simpleMessage(
      "Connexion biométrique rapide",
    ),
    "home_bus_arriving": MessageLookupByLibrary.simpleMessage(
      "Le bus arrive !",
    ),
    "home_bus_driver": MessageLookupByLibrary.simpleMessage("Chauffeur"),
    "home_bus_eta_minutes": m5,
    "home_bus_eta_prefix": MessageLookupByLibrary.simpleMessage(
      "Arrivée dans ",
    ),
    "home_bus_no_bus": MessageLookupByLibrary.simpleMessage(
      "Aucun bus attribué",
    ),
    "home_bus_no_trip": MessageLookupByLibrary.simpleMessage(
      "Aucun trajet actif",
    ),
    "home_bus_number": MessageLookupByLibrary.simpleMessage("Bus N°"),
    "home_bus_picked_up": MessageLookupByLibrary.simpleMessage(
      "Vous êtes monté dans le bus",
    ),
    "home_bus_reconnecting": MessageLookupByLibrary.simpleMessage(
      "Reconnexion...",
    ),
    "home_bus_title": MessageLookupByLibrary.simpleMessage(
      "Le bus est en route",
    ),
    "home_greeting": MessageLookupByLibrary.simpleMessage("Bonjour"),
    "home_learning_prompt": MessageLookupByLibrary.simpleMessage(
      "Commençons à apprendre, des leçons passionnantes vous attendent aujourd\'hui!",
    ),
    "home_nav_account": MessageLookupByLibrary.simpleMessage("Compte"),
    "home_nav_home": MessageLookupByLibrary.simpleMessage("Accueil"),
    "home_nav_mental_math": MessageLookupByLibrary.simpleMessage(
      "Calcul Mental",
    ),
    "home_nav_my_courses": MessageLookupByLibrary.simpleMessage("Mes cours"),
    "home_nav_trips": MessageLookupByLibrary.simpleMessage("Trajets"),
    "home_search_placeholder": MessageLookupByLibrary.simpleMessage(
      "Rechercher votre école...",
    ),
    "home_subjects_section": MessageLookupByLibrary.simpleMessage("Matières"),
    "home_suggested_courses": MessageLookupByLibrary.simpleMessage(
      "Cours suggérés",
    ),
    "home_today_trip": MessageLookupByLibrary.simpleMessage("Trajet du jour"),
    "home_track_trip": MessageLookupByLibrary.simpleMessage("Suivre le trajet"),
    "language_picker_title": MessageLookupByLibrary.simpleMessage(
      "Choisir la langue",
    ),
    "login_biometric_prompt": MessageLookupByLibrary.simpleMessage(
      "Veuillez vous connecter manuellement une fois pour réactiver la biométrie",
    ),
    "login_biometric_re_link": MessageLookupByLibrary.simpleMessage(
      "Veuillez vous connecter manuellement une fois pour relier à nouveau la biométrie",
    ),
    "login_email_hint": MessageLookupByLibrary.simpleMessage(
      "exemple@gmail.com",
    ),
    "login_password_placeholder": MessageLookupByLibrary.simpleMessage(
      "••••••••",
    ),
    "login_subtitle": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous pour continuer",
    ),
    "login_welcome_back": MessageLookupByLibrary.simpleMessage("Bon retour"),
    "login_with_phone": MessageLookupByLibrary.simpleMessage(
      "Se connecter avec le téléphone",
    ),
    "logout_confirm_action": MessageLookupByLibrary.simpleMessage(
      "Déconnexion",
    ),
    "logout_confirm_body": MessageLookupByLibrary.simpleMessage(
      "Êtes-vous sûr de vouloir vous déconnecter de votre compte ?",
    ),
    "menu_about": MessageLookupByLibrary.simpleMessage(
      "À propos de l\'application",
    ),
    "menu_about_sub": MessageLookupByLibrary.simpleMessage(
      "Informations sur la version et l\'application",
    ),
    "menu_account_settings": MessageLookupByLibrary.simpleMessage(
      "Paramètres du compte",
    ),
    "menu_account_settings_sub": MessageLookupByLibrary.simpleMessage(
      "Gérer le mot de passe et la confidentialité",
    ),
    "menu_cart": MessageLookupByLibrary.simpleMessage("Panier"),
    "menu_cart_sub": MessageLookupByLibrary.simpleMessage(
      "Cours ajoutés avant le paiement",
    ),
    "menu_certificates": MessageLookupByLibrary.simpleMessage("Certificats"),
    "menu_certificates_sub": MessageLookupByLibrary.simpleMessage(
      "Certificats pour les cours terminés",
    ),
    "menu_courses": MessageLookupByLibrary.simpleMessage("Cours"),
    "menu_courses_sub": MessageLookupByLibrary.simpleMessage(
      "Voir tous les cours inscrits",
    ),
    "menu_edit_profile": MessageLookupByLibrary.simpleMessage(
      "Modifier le profil",
    ),
    "menu_edit_profile_sub": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour vos informations personnelles",
    ),
    "menu_exams": MessageLookupByLibrary.simpleMessage("Examens"),
    "menu_exams_sub": MessageLookupByLibrary.simpleMessage(
      "Examens à venir et terminés",
    ),
    "menu_favorites": MessageLookupByLibrary.simpleMessage("Favoris"),
    "menu_favorites_sub": MessageLookupByLibrary.simpleMessage(
      "Cours enregistrés",
    ),
    "menu_grades": MessageLookupByLibrary.simpleMessage("Notes & Résultats"),
    "menu_grades_sub": MessageLookupByLibrary.simpleMessage(
      "Voir les résultats des examens",
    ),
    "menu_help": MessageLookupByLibrary.simpleMessage("Aide & Support"),
    "menu_help_sub": MessageLookupByLibrary.simpleMessage(
      "FAQ et méthodes de contact",
    ),
    "menu_language": MessageLookupByLibrary.simpleMessage("Langue"),
    "menu_notification_settings": MessageLookupByLibrary.simpleMessage(
      "Paramètres de notification",
    ),
    "menu_notification_settings_sub": MessageLookupByLibrary.simpleMessage(
      "Contrôler les types de notifications",
    ),
    "menu_notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "menu_notifications_sub": MessageLookupByLibrary.simpleMessage(
      "Dernières mises à jour et alertes",
    ),
    "menu_payment_methods": MessageLookupByLibrary.simpleMessage(
      "Méthodes de paiement",
    ),
    "menu_payment_methods_sub": MessageLookupByLibrary.simpleMessage(
      "Cartes et portefeuilles enregistrés",
    ),
    "menu_payments": MessageLookupByLibrary.simpleMessage(
      "Historique des paiements",
    ),
    "menu_payments_sub": MessageLookupByLibrary.simpleMessage(
      "Transactions précédentes et factures",
    ),
    "menu_privacy": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "menu_privacy_sub": MessageLookupByLibrary.simpleMessage(
      "Politique d\'utilisation des données",
    ),
    "menu_section_account": MessageLookupByLibrary.simpleMessage("Compte"),
    "menu_section_general": MessageLookupByLibrary.simpleMessage("Général"),
    "menu_section_notifications": MessageLookupByLibrary.simpleMessage(
      "Notifications",
    ),
    "menu_section_payments": MessageLookupByLibrary.simpleMessage(
      "Paiements & Abonnements",
    ),
    "menu_section_study": MessageLookupByLibrary.simpleMessage("Études"),
    "menu_section_support": MessageLookupByLibrary.simpleMessage("Support"),
    "menu_section_transport": MessageLookupByLibrary.simpleMessage(
      "Transport scolaire",
    ),
    "menu_terms": MessageLookupByLibrary.simpleMessage(
      "Conditions d\'utilisation",
    ),
    "menu_transport": MessageLookupByLibrary.simpleMessage(
      "Transport scolaire",
    ),
    "menu_transport_sub": MessageLookupByLibrary.simpleMessage(
      "Suivre le trajet du jour",
    ),
    "menu_trips_history": MessageLookupByLibrary.simpleMessage(
      "Historique des trajets",
    ),
    "menu_trips_history_sub": MessageLookupByLibrary.simpleMessage(
      "Tous les trajets précédents",
    ),
    "my_courses_completed": MessageLookupByLibrary.simpleMessage("Terminés"),
    "my_courses_empty_completed": MessageLookupByLibrary.simpleMessage(
      "Aucun cours terminé pour l\'instant",
    ),
    "my_courses_empty_in_progress": MessageLookupByLibrary.simpleMessage(
      "Aucun cours en cours",
    ),
    "my_courses_hours_suffix": MessageLookupByLibrary.simpleMessage(
      " heures d\'apprentissage",
    ),
    "my_courses_in_progress": MessageLookupByLibrary.simpleMessage("En cours"),
    "my_courses_lessons_suffix": MessageLookupByLibrary.simpleMessage(
      " leçons",
    ),
    "my_courses_subtitle": MessageLookupByLibrary.simpleMessage(
      "Suivez votre progression dans les cours",
    ),
    "my_courses_title": MessageLookupByLibrary.simpleMessage("Mes cours"),
    "next": MessageLookupByLibrary.simpleMessage("Suivant"),
    "no_account": MessageLookupByLibrary.simpleMessage("Pas de compte? "),
    "notifications_empty_subtitle": MessageLookupByLibrary.simpleMessage(
      "Vos notifications apparaîtront ici à leur arrivée",
    ),
    "notifications_empty_title": MessageLookupByLibrary.simpleMessage(
      "Aucune notification",
    ),
    "notifications_mark_all": MessageLookupByLibrary.simpleMessage(
      "Tout marquer comme lu",
    ),
    "notifications_title": MessageLookupByLibrary.simpleMessage(
      "Notifications",
    ),
    "onboarding_subtitle_1": MessageLookupByLibrary.simpleMessage(
      "Choisissez parmi des centaines de cours éducatifs conçus spécialement pour vous",
    ),
    "onboarding_subtitle_2": MessageLookupByLibrary.simpleMessage(
      "Les meilleurs enseignants dans toutes les matières, à portée de main",
    ),
    "onboarding_subtitle_3": MessageLookupByLibrary.simpleMessage(
      "Affûtez votre esprit et participez à des concours mondiaux depuis votre téléphone",
    ),
    "onboarding_title_1": MessageLookupByLibrary.simpleMessage(
      "Apprends à ta façon",
    ),
    "onboarding_title_2": MessageLookupByLibrary.simpleMessage(
      "Enseignants experts",
    ),
    "onboarding_title_3": MessageLookupByLibrary.simpleMessage(
      "Concours de calcul mental",
    ),
    "otp_no_code": MessageLookupByLibrary.simpleMessage(
      "Vous n\'avez pas reçu le code? ",
    ),
    "otp_resend": MessageLookupByLibrary.simpleMessage("Renvoyer"),
    "otp_resent": MessageLookupByLibrary.simpleMessage(
      "Code renvoyé avec succès",
    ),
    "otp_subtitle": m6,
    "otp_title": MessageLookupByLibrary.simpleMessage("Vérifier le code"),
    "otp_verify": MessageLookupByLibrary.simpleMessage("Vérifier"),
    "password_hint": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "payment_amount_paid": MessageLookupByLibrary.simpleMessage("Montant payé"),
    "payment_back_to_cart": MessageLookupByLibrary.simpleMessage(
      "Retour au panier",
    ),
    "payment_back_to_home": MessageLookupByLibrary.simpleMessage(
      "Retour à l\'accueil",
    ),
    "payment_card_cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "payment_card_expiry": MessageLookupByLibrary.simpleMessage(
      "Date d\'expiration",
    ),
    "payment_card_hint_cvv": MessageLookupByLibrary.simpleMessage("XXX"),
    "payment_card_hint_expiry": MessageLookupByLibrary.simpleMessage("MM/AA"),
    "payment_card_hint_name": MessageLookupByLibrary.simpleMessage(
      "Nom sur la carte",
    ),
    "payment_card_hint_number": MessageLookupByLibrary.simpleMessage(
      "XXXX XXXX XXXX XXXX",
    ),
    "payment_card_holder_name": MessageLookupByLibrary.simpleMessage(
      "Nom du titulaire",
    ),
    "payment_card_number": MessageLookupByLibrary.simpleMessage(
      "Numéro de carte",
    ),
    "payment_choose_method_hint": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez un mode de paiement",
    ),
    "payment_complete_payment": MessageLookupByLibrary.simpleMessage(
      "Finaliser le paiement",
    ),
    "payment_contact_support": MessageLookupByLibrary.simpleMessage(
      "Contacter le support",
    ),
    "payment_continue": MessageLookupByLibrary.simpleMessage("Continuer"),
    "payment_date": MessageLookupByLibrary.simpleMessage("Date"),
    "payment_failed_reason1": MessageLookupByLibrary.simpleMessage(
      "Solde insuffisant",
    ),
    "payment_failed_reason2": MessageLookupByLibrary.simpleMessage(
      "Carte expirée",
    ),
    "payment_failed_reason3": MessageLookupByLibrary.simpleMessage(
      "Limite de crédit dépassée",
    ),
    "payment_failed_reason4": MessageLookupByLibrary.simpleMessage(
      "Session expirée",
    ),
    "payment_failed_subtitle": MessageLookupByLibrary.simpleMessage(
      "Votre paiement n\'a pas pu être complété",
    ),
    "payment_failed_title": MessageLookupByLibrary.simpleMessage(
      "Échec du paiement",
    ),
    "payment_method_apple_pay": MessageLookupByLibrary.simpleMessage(
      "Apple Pay",
    ),
    "payment_method_bank_transfer": MessageLookupByLibrary.simpleMessage(
      "Virement bancaire",
    ),
    "payment_method_credit_card": MessageLookupByLibrary.simpleMessage(
      "Carte de crédit",
    ),
    "payment_method_mada": MessageLookupByLibrary.simpleMessage("Mada"),
    "payment_possible_reasons": MessageLookupByLibrary.simpleMessage(
      "Raisons possibles :",
    ),
    "payment_processing": MessageLookupByLibrary.simpleMessage(
      "Traitement en cours...",
    ),
    "payment_retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "payment_save_card": MessageLookupByLibrary.simpleMessage(
      "Enregistrer la carte",
    ),
    "payment_start_learning": MessageLookupByLibrary.simpleMessage(
      "Commencer à apprendre",
    ),
    "payment_success_subtitle": MessageLookupByLibrary.simpleMessage(
      "Votre paiement a été effectué avec succès",
    ),
    "payment_success_title": MessageLookupByLibrary.simpleMessage(
      "Paiement réussi",
    ),
    "payment_title_add_card": MessageLookupByLibrary.simpleMessage(
      "Ajouter une carte",
    ),
    "payment_title_select_method": MessageLookupByLibrary.simpleMessage(
      "Choisir le mode de paiement",
    ),
    "payment_total_amount": MessageLookupByLibrary.simpleMessage(
      "Montant total",
    ),
    "payment_transaction_id": MessageLookupByLibrary.simpleMessage(
      "ID de transaction",
    ),
    "payment_validation_card_number": MessageLookupByLibrary.simpleMessage(
      "Numéro de carte invalide",
    ),
    "payment_validation_cvv": MessageLookupByLibrary.simpleMessage(
      "CVV invalide",
    ),
    "payment_validation_expiry": MessageLookupByLibrary.simpleMessage(
      "Date d\'expiration invalide",
    ),
    "payment_validation_required": MessageLookupByLibrary.simpleMessage(
      "Ce champ est obligatoire",
    ),
    "phone_login_hint": MessageLookupByLibrary.simpleMessage("07*********"),
    "phone_login_label": MessageLookupByLibrary.simpleMessage(
      "Numéro de téléphone",
    ),
    "phone_login_send_code": MessageLookupByLibrary.simpleMessage(
      "Envoyer le code de vérification",
    ),
    "phone_login_subtitle": MessageLookupByLibrary.simpleMessage(
      "Entrez votre numéro de téléphone pour recevoir un code de vérification",
    ),
    "phone_login_with_email": MessageLookupByLibrary.simpleMessage(
      "Se connecter avec l\'email",
    ),
    "privacy_s1_body": MessageLookupByLibrary.simpleMessage(
      "Chez Al Jeel Al Sa\'ed, nous respectons votre vie privée et nous nous engageons à protéger vos données personnelles. Cette politique explique comment nous collectons, utilisons et partageons vos informations.",
    ),
    "privacy_s1_title": MessageLookupByLibrary.simpleMessage("Introduction"),
    "privacy_s2_body": MessageLookupByLibrary.simpleMessage(
      "• Informations personnelles (nom, e-mail, numéro de téléphone).\n• Progrès académiques et notes.\n• Données d\'utilisation et informations sur l\'appareil.",
    ),
    "privacy_s2_title": MessageLookupByLibrary.simpleMessage(
      "Données que nous collectons",
    ),
    "privacy_s3_body": MessageLookupByLibrary.simpleMessage(
      "Nous utilisons vos données pour améliorer votre expérience éducative, fournir un support, et vous informer des mises à jour importantes.",
    ),
    "privacy_s3_title": MessageLookupByLibrary.simpleMessage(
      "Comment nous utilisons vos données",
    ),
    "reset_password_confirm": MessageLookupByLibrary.simpleMessage("Confirmer"),
    "reset_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Au moins 8 caractères requis",
    ),
    "reset_password_new_label": MessageLookupByLibrary.simpleMessage(
      "Nouveau mot de passe",
    ),
    "reset_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Entrez votre nouveau mot de passe",
    ),
    "reset_password_title": MessageLookupByLibrary.simpleMessage(
      "Réinitialiser le mot de passe",
    ),
    "role_loader_loading": MessageLookupByLibrary.simpleMessage(
      "Chargement de votre compte...",
    ),
    "sign_in": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "sign_up": MessageLookupByLibrary.simpleMessage("S\'inscrire"),
    "signup_and": MessageLookupByLibrary.simpleMessage(" et la "),
    "signup_button": MessageLookupByLibrary.simpleMessage("S\'inscrire"),
    "signup_confirm_password_label": MessageLookupByLibrary.simpleMessage(
      "Confirmer le mot de passe",
    ),
    "signup_full_name_hint": MessageLookupByLibrary.simpleMessage(
      "Jean Dupont",
    ),
    "signup_full_name_label": MessageLookupByLibrary.simpleMessage(
      "Nom complet",
    ),
    "signup_have_account": MessageLookupByLibrary.simpleMessage(
      "Déjà un compte? ",
    ),
    "signup_login_link": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "signup_password_min_length": MessageLookupByLibrary.simpleMessage(
      "Doit comporter au moins 8 caractères",
    ),
    "signup_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Les mots de passe ne correspondent pas",
    ),
    "signup_phone_hint": MessageLookupByLibrary.simpleMessage("07*********"),
    "signup_privacy": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "signup_subtitle": MessageLookupByLibrary.simpleMessage(
      "Rejoignez-nous et commencez votre parcours d\'apprentissage",
    ),
    "signup_success_title": MessageLookupByLibrary.simpleMessage("Succès"),
    "signup_terms": MessageLookupByLibrary.simpleMessage(
      "Conditions d\'utilisation",
    ),
    "signup_terms_agree": MessageLookupByLibrary.simpleMessage(
      "J\'accepte les ",
    ),
    "signup_title": MessageLookupByLibrary.simpleMessage(
      "Créer un nouveau compte",
    ),
    "skip": MessageLookupByLibrary.simpleMessage("Passer"),
    "subjects_arabic": MessageLookupByLibrary.simpleMessage("Arabe"),
    "subjects_chemistry": MessageLookupByLibrary.simpleMessage("Chimie"),
    "subjects_english": MessageLookupByLibrary.simpleMessage("Anglais"),
    "subjects_math": MessageLookupByLibrary.simpleMessage("Mathématiques"),
    "subjects_physics": MessageLookupByLibrary.simpleMessage("Physique"),
    "subjects_science": MessageLookupByLibrary.simpleMessage("Sciences"),
    "subjects_title": MessageLookupByLibrary.simpleMessage("Matières"),
    "support_banner_subtitle": MessageLookupByLibrary.simpleMessage(
      "Notre équipe de support est toujours disponible pour répondre à vos questions et résoudre tout problème.",
    ),
    "support_banner_title": MessageLookupByLibrary.simpleMessage(
      "Comment pouvons-nous\nvous aider?",
    ),
    "support_contact_subtitle": MessageLookupByLibrary.simpleMessage(
      "Chat en direct et numéros de contact",
    ),
    "support_contact_title": MessageLookupByLibrary.simpleMessage(
      "Nous contacter",
    ),
    "support_faq_subtitle": MessageLookupByLibrary.simpleMessage(
      "Réponses rapides aux questions les plus courantes",
    ),
    "support_faq_title": MessageLookupByLibrary.simpleMessage("FAQ"),
    "support_how_help": MessageLookupByLibrary.simpleMessage(
      "Comment pouvons-nous vous aider?",
    ),
    "support_report_subtitle": MessageLookupByLibrary.simpleMessage(
      "Vous avez un problème? Dites-nous-en plus",
    ),
    "support_report_title": MessageLookupByLibrary.simpleMessage(
      "Signaler un problème",
    ),
    "support_title": MessageLookupByLibrary.simpleMessage("Aide & Support"),
    "terms_s1_body": MessageLookupByLibrary.simpleMessage(
      "Bienvenue sur Al Jeel Al Sa\'ed. En utilisant cette application, vous acceptez de vous conformer à ces termes et conditions.",
    ),
    "terms_s1_title": MessageLookupByLibrary.simpleMessage("Introduction"),
    "terms_s2_body": MessageLookupByLibrary.simpleMessage(
      "• Les utilisateurs doivent avoir 13 ans ou plus.\n• Le partage de contenu payant avec d\'autres est interdit.\n• Vos identifiants de connexion doivent rester confidentiels.",
    ),
    "terms_s2_title": MessageLookupByLibrary.simpleMessage(
      "Conditions d\'utilisation",
    ),
    "terms_s3_body": MessageLookupByLibrary.simpleMessage(
      "Tout le contenu éducatif est protégé par des droits de propriété intellectuelle. Le téléchargement ou la copie de tout contenu sans autorisation écrite préalable est strictement interdit.",
    ),
    "terms_s3_title": MessageLookupByLibrary.simpleMessage("Contenu éducatif"),
    "trip_destination": MessageLookupByLibrary.simpleMessage("Destination"),
    "trip_next_stop": MessageLookupByLibrary.simpleMessage("Prochain arrêt"),
    "quiz_type_lesson": MessageLookupByLibrary.simpleMessage("Quiz de leçon"),
    "quiz_type_chapter": MessageLookupByLibrary.simpleMessage("Quiz de chapitre"),
    "quiz_start": MessageLookupByLibrary.simpleMessage("Commencer le quiz"),
    "quiz_questions_count": m8,
    "quiz_time_limit_minutes": m9,
    "quiz_no_time_limit": MessageLookupByLibrary.simpleMessage("Sans limite de temps"),
    "quiz_question_label": m10,
    "quiz_next": MessageLookupByLibrary.simpleMessage("Suivant"),
    "quiz_prev": MessageLookupByLibrary.simpleMessage("Précédent"),
    "quiz_submit": MessageLookupByLibrary.simpleMessage("Soumettre les réponses"),
    "quiz_confirm_submit_title": MessageLookupByLibrary.simpleMessage("Soumettre le quiz"),
    "quiz_confirm_submit_body": MessageLookupByLibrary.simpleMessage("Êtes-vous sûr de vouloir soumettre vos réponses?"),
    "quiz_result_title": MessageLookupByLibrary.simpleMessage("Résultat du quiz"),
    "quiz_result_passed": MessageLookupByLibrary.simpleMessage("Bravo! Vous avez réussi le quiz"),
    "quiz_result_failed": MessageLookupByLibrary.simpleMessage("Meilleure chance la prochaine fois"),
    "quiz_result_correct_count": m11,
    "quiz_result_wrong_count": m12,
    "quiz_review_title": MessageLookupByLibrary.simpleMessage("Réviser les réponses"),
    "quiz_review_button": MessageLookupByLibrary.simpleMessage("Réviser les réponses"),
    "quiz_back_to_course": MessageLookupByLibrary.simpleMessage("Retour au cours"),
    "quiz_answer_placeholder": MessageLookupByLibrary.simpleMessage("Entrez votre réponse"),
    "quiz_time_up": MessageLookupByLibrary.simpleMessage("Temps écoulé!"),
    "quiz_error_no_questions": MessageLookupByLibrary.simpleMessage("Aucune question trouvée pour ce quiz"),
    "quiz_rules_title": MessageLookupByLibrary.simpleMessage("Règles et instructions du quiz"),
    "quiz_rule_1": MessageLookupByLibrary.simpleMessage("Assurez-vous d\'être dans un endroit calme avec une connexion Internet stable avant de commencer."),
    "quiz_rule_2": MessageLookupByLibrary.simpleMessage("Le chronomètre démarre dès que vous appuyez sur \'Commencer le quiz\' et ne peut pas être mis en pause."),
    "quiz_rule_3": MessageLookupByLibrary.simpleMessage("Vous gagnez des points pour chaque bonne réponse, et des points sont déduits pour les mauvaises réponses."),
    "quiz_rule_4": MessageLookupByLibrary.simpleMessage("Vous pouvez revoir vos réponses avant la soumission finale s\'il reste du temps."),
    "quiz_rules_disclaimer": MessageLookupByLibrary.simpleMessage("En appuyant sur \'Commencer le quiz\', vous acceptez les conditions d\'intégrité académique."),
    "driver_tracking_pickup_title": MessageLookupByLibrary.simpleMessage("Suivi de ramassage"),
    "driver_tracking_dropoff_title": MessageLookupByLibrary.simpleMessage("Suivi de dépose"),
    "driver_tracking_all_done": MessageLookupByLibrary.simpleMessage("Tous récupérés! 🎉"),
    "driver_tracking_section_pending": MessageLookupByLibrary.simpleMessage("En attente"),
    "driver_tracking_section_done": MessageLookupByLibrary.simpleMessage("Récupéré"),
    "driver_tracking_search_hint": MessageLookupByLibrary.simpleMessage("Rechercher par nom d\'élève..."),
    "driver_tracking_pickup_btn": MessageLookupByLibrary.simpleMessage("Récupérer"),
    "driver_tracking_badge_picked": MessageLookupByLibrary.simpleMessage("Récupéré"),
    "driver_tracking_badge_dropped": MessageLookupByLibrary.simpleMessage("Déposé"),
    "driver_tracking_picked_at_prefix": MessageLookupByLibrary.simpleMessage("Récupéré à"),
    "driver_tracking_follow_pickup": MessageLookupByLibrary.simpleMessage("Suivi de collecte"),
    "driver_tracking_follow_dropoff": MessageLookupByLibrary.simpleMessage("Suivi de dépose"),
    "perm_title": MessageLookupByLibrary.simpleMessage("Nous garantissons la meilleure expérience"),
    "perm_subtitle": MessageLookupByLibrary.simpleMessage("Activez ces services pour une qualité et une expérience utilisateur optimales"),
    "perm_location_title": MessageLookupByLibrary.simpleMessage("Localisation"),
    "perm_location_desc": MessageLookupByLibrary.simpleMessage("Permet le suivi du bus et les services de localisation précis"),
    "perm_notification_title": MessageLookupByLibrary.simpleMessage("Notifications"),
    "perm_notification_desc": MessageLookupByLibrary.simpleMessage("Recevez des alertes de voyage et des mises à jour importantes instantanément"),
    "perm_enable": MessageLookupByLibrary.simpleMessage("Activer"),
    "perm_enabled": MessageLookupByLibrary.simpleMessage("Activé"),
    "perm_continue": MessageLookupByLibrary.simpleMessage("Continuer"),
  };
}
