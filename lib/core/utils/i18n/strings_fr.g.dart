///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsFr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override String get appName => 'Easy Plate';
	@override late final _Translations$common$fr common = _Translations$common$fr._(_root);
	@override late final _Translations$auth$fr auth = _Translations$auth$fr._(_root);
	@override late final _Translations$profile$fr profile = _Translations$profile$fr._(_root);
	@override late final _Translations$onboarding$fr onboarding = _Translations$onboarding$fr._(_root);
	@override late final _Translations$dietary$fr dietary = _Translations$dietary$fr._(_root);
	@override late final _Translations$allergens$fr allergens = _Translations$allergens$fr._(_root);
	@override late final _Translations$weekday$fr weekday = _Translations$weekday$fr._(_root);
	@override late final _Translations$settings$fr settings = _Translations$settings$fr._(_root);
	@override late final _Translations$notificationSettings$fr notificationSettings = _Translations$notificationSettings$fr._(_root);
	@override late final _Translations$shoppingReminder$fr shoppingReminder = _Translations$shoppingReminder$fr._(_root);
	@override late final _Translations$preferences$fr preferences = _Translations$preferences$fr._(_root);
	@override late final _Translations$more$fr more = _Translations$more$fr._(_root);
	@override late final _Translations$language$fr language = _Translations$language$fr._(_root);
	@override late final _Translations$books$fr books = _Translations$books$fr._(_root);
	@override late final _Translations$recipe$fr recipe = _Translations$recipe$fr._(_root);
	@override late final _Translations$cookMode$fr cookMode = _Translations$cookMode$fr._(_root);
	@override late final _Translations$nutrition$fr nutrition = _Translations$nutrition$fr._(_root);
	@override late final _Translations$community$fr community = _Translations$community$fr._(_root);
	@override late final _Translations$sharing$fr sharing = _Translations$sharing$fr._(_root);
	@override late final _Translations$notifications$fr notifications = _Translations$notifications$fr._(_root);
	@override late final _Translations$editor$fr editor = _Translations$editor$fr._(_root);
	@override late final _Translations$bulkImport$fr bulkImport = _Translations$bulkImport$fr._(_root);
	@override late final _Translations$clipboardPrompt$fr clipboardPrompt = _Translations$clipboardPrompt$fr._(_root);
	@override late final _Translations$ingestion$fr ingestion = _Translations$ingestion$fr._(_root);
	@override late final _Translations$mealPlanner$fr mealPlanner = _Translations$mealPlanner$fr._(_root);
	@override late final _Translations$groceryList$fr groceryList = _Translations$groceryList$fr._(_root);
	@override late final _Translations$receipt$fr receipt = _Translations$receipt$fr._(_root);
	@override late final _Translations$unit$fr unit = _Translations$unit$fr._(_root);
	@override late final _Translations$image$fr image = _Translations$image$fr._(_root);
	@override late final _Translations$nav$fr nav = _Translations$nav$fr._(_root);
	@override late final _Translations$update$fr update = _Translations$update$fr._(_root);
	@override late final _Translations$ads$fr ads = _Translations$ads$fr._(_root);
	@override late final _Translations$premium$fr premium = _Translations$premium$fr._(_root);
	@override late final _Translations$upsell$fr upsell = _Translations$upsell$fr._(_root);
	@override late final _Translations$walkthrough$fr walkthrough = _Translations$walkthrough$fr._(_root);
	@override late final _Translations$whatsNew$fr whatsNew = _Translations$whatsNew$fr._(_root);
	@override late final _Translations$feedback$fr feedback = _Translations$feedback$fr._(_root);
	@override late final _Translations$adminBilling$fr adminBilling = _Translations$adminBilling$fr._(_root);
	@override late final _Translations$adminDashboard$fr adminDashboard = _Translations$adminDashboard$fr._(_root);
	@override late final _Translations$assistant$fr assistant = _Translations$assistant$fr._(_root);
	@override late final _Translations$shareCode$fr shareCode = _Translations$shareCode$fr._(_root);
	@override late final _Translations$household$fr household = _Translations$household$fr._(_root);
	@override late final _Translations$homeWidgets$fr homeWidgets = _Translations$homeWidgets$fr._(_root);
	@override late final _Translations$feature$fr feature = _Translations$feature$fr._(_root);
	@override late final _Translations$featureName$fr featureName = _Translations$featureName$fr._(_root);
	@override late final _Translations$wakeWord$fr wakeWord = _Translations$wakeWord$fr._(_root);
	@override late final _Translations$voiceAssistants$fr voiceAssistants = _Translations$voiceAssistants$fr._(_root);
	@override late final _Translations$adminConfig$fr adminConfig = _Translations$adminConfig$fr._(_root);
	@override late final _Translations$quickActions$fr quickActions = _Translations$quickActions$fr._(_root);
	@override late final _Translations$countries$fr countries = _Translations$countries$fr._(_root);
	@override late final _Translations$whatsappBot$fr whatsappBot = _Translations$whatsappBot$fr._(_root);
}

// Path: common
class _Translations$common$fr extends Translations$common$he {
	_Translations$common$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Enregistrer';
	@override String get cancel => 'Annuler';
	@override String get ok => 'OK';
	@override String get next => 'Suivant';
	@override String get back => 'Retour';
	@override String get like => 'J’aime';
	@override String get increase => 'Augmenter';
	@override String get decrease => 'Diminuer';
	@override String get filters => 'Filtres';
	@override String get done => 'Terminé';
	@override String get add => 'Ajouter';
	@override String get edit => 'Modifier';
	@override String get delete => 'Supprimer';
	@override String get search => 'Rechercher';
	@override String get retry => 'Réessayer';
	@override String get loading => 'Chargement...';
	@override String get error => 'Une erreur est survenue';
	@override String get or => 'ou';
	@override String get missingInfo => '[information manquante]';
	@override String get networkError => 'Pas de connexion Internet';
	@override String get loadFailed => 'Le chargement a échoué. Vérifiez la connexion et réessayez';
	@override String get landscapeHint => 'Plus pratique en mode paysage';
	@override String get rotateLandscape => 'Pivoter';
	@override String get rotatePortrait => 'Retour en portrait';
}

// Path: auth
class _Translations$auth$fr extends Translations$auth$he {
	_Translations$auth$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'Bienvenue sur EasyPlate';
	@override String get subtitle => 'Connectez-vous pour garder vos recettes';
	@override String get signIn => 'Se connecter';
	@override String get signUp => 'S\'inscrire';
	@override String get signOut => 'Se déconnecter';
	@override String get email => 'E-mail';
	@override String get emailHint => 'nom@exemple.com';
	@override String get password => 'Mot de passe';
	@override String get passwordHint => 'Au moins 6 caractères';
	@override String get continueWithGoogle => 'Se connecter avec Google';
	@override String get continueWithPhone => 'Se connecter avec le téléphone';
	@override String get continueWithEmail => 'Se connecter avec l\'e-mail';
	@override String get phoneNumber => 'Numéro de téléphone';
	@override String get phoneHint => '0501234567';
	@override String get countryCode => 'Indicatif';
	@override String get countrySearch => 'Rechercher un pays ou un indicatif';
	@override String get countryNotFound => 'Aucun pays trouvé';
	@override String get sendCode => 'Envoyer le code';
	@override String get smsCode => 'Code SMS';
	@override String codeSentTo({required Object phone}) => 'Nous avons envoyé un code à ${phone}';
	@override String get verify => 'Vérifier';
	@override String get resendCode => 'Renvoyer';
	@override String resendIn({required Object seconds}) => 'Renvoyer dans ${seconds}s';
	@override String get forgotPassword => 'Mot de passe oublié';
	@override String get resetSent => 'E-mail de réinitialisation envoyé';
	@override String get noAccount => 'Pas de compte ? Inscrivez-vous';
	@override String get haveAccount => 'Déjà un compte ? Connectez-vous';
	@override String get invalidEmail => 'Adresse e-mail invalide';
	@override String get passwordTooShort => 'Le mot de passe doit faire au moins 6 caractères';
	@override String get invalidPhone => 'Numéro de téléphone invalide';
	@override String get phoneNeedsCountryCode => 'Ajoutez l’indicatif du pays, par ex. +33 6 12 34 56 78';
	@override String get codeRequired => 'Saisissez le code reçu';
	@override String get errorUnauthorized => 'Ces informations sont incorrectes';
	@override String get errorNetwork => 'Pas de connexion Internet';
	@override String get errorUnknown => 'Échec de la connexion, réessayez';
	@override String get signOutTitle => 'Se déconnecter ?';
	@override String get signOutBody => 'Vous devrez vous reconnecter pour accéder à vos recettes.';
	@override String get errorOperationNotAllowed => 'Cette méthode de connexion n\'est pas disponible';
	@override String get errorTooManyRequests => 'Trop de tentatives. Réessayez dans quelques minutes';
	@override String get errorInvalidPhone => 'Ce numéro de téléphone n\'est pas valide';
	@override String get errorEmailInUse => 'Cet e-mail est déjà enregistré';
	@override String get verifyEmailTitle => 'Vérifiez votre e-mail';
	@override String verifyEmailBody({required Object email}) => 'Nous avons envoyé un lien à ${email}. Ouvrez-le puis revenez ici.';
	@override String get resendEmail => 'Renvoyer le lien';
	@override String get emailResent => 'Lien renvoyé';
	@override String get checkVerification => 'J\'ai vérifié';
	@override String get stillNotVerified => 'Pas encore vérifié';
	@override String get linkPhone => 'Vérifier le téléphone';
	@override String get phoneLinked => 'Téléphone vérifié';
	@override String get phoneAlreadyUsed => 'Ce numéro appartient déjà à un autre compte';
	@override String get emailAlreadyLinked => 'Ce compte a déjà un e-mail';
	@override String get addEmailPassword => 'Ajouter e-mail et mot de passe';
	@override String get verified => 'Vérifié';
	@override String get linkGoogle => 'Lier un compte Google';
	@override String get googleLinked => 'Lié';
	@override String get googleAlreadyUsed => 'Ce compte Google appartient déjà à un autre utilisateur';
	@override String get googleAlreadyLinked => 'Un compte Google est déjà lié';
	@override String get phoneGateTitle => 'Vérifiez votre téléphone';
	@override String get phoneGateBody => 'Chaque compte est vérifié par téléphone. Nous vous enverrons un code par SMS.';
	@override String get changeNumber => 'Changer de numéro';
	@override String get signInTitle => 'Connexion';
	@override String get phoneFirstHint => 'Nouveau ici ? Continuez avec le téléphone ou Google.';
	@override String get errorAccountExistsDifferentCredential => 'Cet e-mail appartient déjà à un autre compte. Connectez-vous comme lors de votre inscription.';
	@override String get errorCredentialInUse => 'Ces informations appartiennent déjà à un autre compte';
	@override String get continueWithApple => 'Se connecter avec Apple';
	@override String get linkApple => 'Lier un compte Apple';
	@override String get appleLinked => 'Lié';
	@override String get appleAlreadyUsed => 'Ce compte Apple appartient déjà à un autre utilisateur';
	@override String get appleAlreadyLinked => 'Un compte Apple est déjà lié';
	@override String get blockedTitle => 'Compte bloqué';
	@override String get blockedBody => 'Ce compte a été bloqué par l\'administrateur de l\'application. Contactez-nous depuis l\'écran d\'assistance.';
	@override String get phoneClaimedTitle => 'Ce numéro appartient à un compte existant';
	@override String phoneClaimedBody({required Object phone}) => 'Le numéro ${phone} est déjà lié à un autre compte EasyPlate. Pour retrouver ce compte et ses recettes, connectez-vous comme avant (Google, Apple ou e-mail) et vérifiez-y à nouveau le numéro.';
	@override String get phoneClaimedSignIn => 'Me connecter à mon compte existant';
	@override String get phoneClaimedCreateNew => 'Créer quand même un nouveau compte';
	@override String get phoneClaimedCreateNewConfirm => 'Un nouveau compte vide sera ouvert pour ce numéro. Le compte existant reste tel quel, mais ne sera plus accessible avec ce numéro.';
	@override String get sessionOtherDeviceTitle => 'Connecté sur un autre appareil';
	@override String sessionOtherDeviceBody({required Object platform, required Object since}) => 'Ce compte est ouvert sur ${platform}${since}. Il ne peut servir que sur un appareil à la fois : déconnectez-vous là-bas, puis touchez « Réessayer ».';
	@override String sessionSince({required Object date}) => ' depuis le ${date}';
	@override String get sessionExpiredTitle => 'Votre session a expiré';
	@override String get sessionExpiredBody => 'Une connexion dure au plus un mois. Reconnectez-vous pour continuer.';
	@override String get sessionRetry => 'Réessayer';
	@override String get platformIos => 'un iPhone';
	@override String get platformAndroid => 'un téléphone Android';
	@override String get platformOther => 'un autre appareil';
	@override String get sessionRequestRelease => 'Demander la déconnexion';
	@override String get sessionRequestSent => 'Nous avons prévenu l\'appareil connecté. Dès qu\'il se déconnecte, vous entrez ici automatiquement.';
	@override String get sessionRequestQueued => 'Impossible d\'envoyer une notification à l\'autre appareil. Il verra la demande à la prochaine ouverture de l\'app.';
	@override String get sessionRequestFailed => 'La demande n\'a pas pu être envoyée. Réessayez dans un instant.';
	@override String get sessionRequestDeclined => 'L\'autre appareil a choisi de rester connecté.';
	@override String sessionRequestTakeover({required Object when}) => 'Si l’autre appareil ne répond pas, vous serez connecté ici le ${when} et il sera déconnecté.';
	@override String get sessionTakeover => 'Pas d’accès à l’autre appareil – se connecter ici';
	@override String get sessionTakeoverTitle => 'Se connecter sur cet appareil';
	@override String sessionTakeoverBody({required Object phone}) => 'Nous enverrons un nouveau code au ${phone}. Une fois confirmé, le compte passe sur cet appareil et l’autre est déconnecté.';
	@override String get sessionTakeoverNoPhone => 'Ce compte n’a pas de numéro de téléphone, il ne peut donc pas être confirmé ici. Demandez la déconnexion ou contactez le support.';
	@override String get sessionTakeoverFailed => 'Impossible de transférer le compte sur cet appareil. Réessayez.';
	@override String get reverifyTitle => 'Vérifiez à nouveau votre téléphone';
	@override String reverifyBody({required Object phone}) => 'Pour votre sécurité, vérifiez à nouveau votre téléphone avant de supprimer le compte. Nous enverrons un nouveau code au ${phone}.';
	@override String get reverifyNoPhone => 'Ce compte n\'a pas de numéro de téléphone, il ne peut donc pas être vérifié ici. Contactez l\'assistance pour supprimer le compte.';
	@override String socialTakeoverBody({required Object provider}) => 'Nous allons confirmer à nouveau le compte avec ${provider}. Une fois confirmé, le compte passe sur cet appareil et l’autre est déconnecté.';
	@override String socialReverifyBody({required Object provider}) => 'Pour votre sécurité, confirmez à nouveau le compte avec ${provider} avant de le supprimer.';
	@override String socialReverifyButton({required Object provider}) => 'Confirmer avec ${provider}';
	@override String get sessionReleaseTitle => 'Un autre appareil veut se connecter';
	@override String sessionReleaseBody({required Object platform}) => 'Un appareil (${platform}) veut se connecter à votre compte. Se déconnecter sur cet appareil ?';
	@override String get sessionReleaseConfirm => 'Me déconnecter ici';
	@override String get sessionReleaseStay => 'Rester connecté';
	@override String get sessionReleasePushTitle => 'Demande de déconnexion';
	@override String get sessionReleasePushBody => 'Un autre appareil veut se connecter à votre compte. Touchez pour décider.';
}

// Path: profile
class _Translations$profile$fr extends Translations$profile$he {
	_Translations$profile$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get setupTitle => 'Encore quelques détails';
	@override String get setupSubtitle => 'Pour savoir comment vous appeler';
	@override String get fullName => 'Nom complet';
	@override String get fullNameHint => 'Jean Dupont';
	@override String get fullNameRequired => 'Le nom complet est requis';
	@override String get photo => 'Photo de profil';
	@override String get addPhoto => 'Ajouter une photo';
	@override String get phoneOptional => 'Téléphone (facultatif)';
	@override String get emailOptional => 'E-mail (facultatif)';
	@override String get save => 'Terminer l\'inscription';
	@override String get saving => 'Enregistrement...';
	@override String get saveFailed => 'Impossible d\'enregistrer le profil';
	@override String get myProfile => 'Mon profil';
}

// Path: onboarding
class _Translations$onboarding$fr extends Translations$onboarding$he {
	_Translations$onboarding$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get lookAndLanguage => 'Apparence et langue';
	@override String get welcomeTitle => 'Bienvenue sur EasyPlate';
	@override String get welcomeSubtitle => 'Planifiez vos repas, cuisinez et faites vos courses — tout au même endroit';
	@override String get shoppingDayTitle => 'Quel est votre jour de courses hebdomadaire ?';
	@override String get dietaryTitle => 'Quelles sont vos préférences alimentaires ?';
	@override String get dietarySubtitle => 'Vous pouvez en choisir plusieurs';
	@override String get finish => 'C\'est parti';
	@override String get saveFailed => 'Impossible d\'enregistrer vos choix. Vérifiez votre connexion et réessayez.';
}

// Path: dietary
class _Translations$dietary$fr extends Translations$dietary$he {
	_Translations$dietary$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get meat => 'Viande';
	@override String get dairy => 'Produits laitiers';
	@override String get vegetarian => 'Végétarien';
	@override String get vegan => 'Végétalien';
	@override String get kosher => 'Casher';
	@override String get glutenFree => 'Sans gluten';
	@override String get allergy => 'Allergie';
}

// Path: allergens
class _Translations$allergens$fr extends Translations$allergens$he {
	_Translations$allergens$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Allergènes';
	@override String get avoid => 'J’évite :';
	@override String get pick => 'Indiquer les allergènes';
	@override String get contains => 'Contient';
	@override String get mayContain => 'Peut contenir';
	@override String get gluten => 'Gluten';
	@override String get milk => 'Lait';
	@override String get eggs => 'Œufs';
	@override String get fish => 'Poisson';
	@override String get shellfish => 'Fruits de mer';
	@override String get peanuts => 'Arachides';
	@override String get treeNuts => 'Fruits à coque';
	@override String get sesame => 'Sésame';
	@override String get soy => 'Soja';
}

// Path: weekday
class _Translations$weekday$fr extends Translations$weekday$he {
	_Translations$weekday$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get sunday => 'Dimanche';
	@override String get monday => 'Lundi';
	@override String get tuesday => 'Mardi';
	@override String get wednesday => 'Mercredi';
	@override String get thursday => 'Jeudi';
	@override String get friday => 'Vendredi';
	@override String get saturday => 'Samedi';
}

// Path: settings
class _Translations$settings$fr extends Translations$settings$he {
	_Translations$settings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres';
	@override String get dietaryPreferences => 'Préférences alimentaires';
	@override String get shoppingDay => 'Jour de courses';
	@override String get shoppingDays => 'Jours de courses';
	@override String get shoppingDaysHint => 'Choisissez un ou plusieurs jours par semaine. Les rappels arrivent avant chacun d\'eux.';
	@override String get language => 'Langue';
	@override String get appearance => 'Apparence';
	@override String get themeSystem => 'Système';
	@override String get themeLight => 'Clair';
	@override String get themeDark => 'Sombre';
	@override String get textSize => 'Taille du texte';
	@override String get textSizeNormal => 'Normale';
	@override String get textSizeLarge => 'Grande';
	@override String get textSizeExtraLarge => 'Très grande';
	@override String get textSizePreview => 'Voici à quoi ressemblera le texte dans l’app';
	@override String get soundEffects => 'Effets sonores (tourner les pages)';
	@override String get fastPageTurn => 'Feuilletage rapide';
	@override String get fastPageTurnHint => 'Sauter depuis la table des matières ou la navigation rapide ne tourne qu’une page jusqu’à la destination. Désactivez pour feuilleter toutes les pages du chemin.';
	@override String get sharedAccess => 'Gérer le partage';
	@override String get noSharedAccess => 'Vous n\'avez encore partagé aucun livre ni aucune liste';
	@override String get communityPrices => 'Prix moyens de la communauté';
	@override String get communityPricesHint => 'Quand vous n’avez pas votre propre prix pour un produit, afficher le prix médian partagé par les autres';
	@override String get shoppingReminders => 'Rappels du jour des courses';
	@override String get shoppingRemindersHint => 'Envoyés par l’appareil, selon le jour des courses choisi';
	@override String get reminderTwoDaysBefore => 'Deux jours avant (soir)';
	@override String get reminderDayBefore => 'La veille (soir)';
	@override String get reminderSameDayMorning => 'Le jour même (matin)';
	@override String get reminderSameDayAfternoon => 'Le jour même (après-midi)';
	@override String get translatingContent => 'Traduction de vos recettes et menus…';
	@override String translatedContent({required Object count}) => '${count} éléments traduits';
	@override String get translationPartialTitle => 'Traduction incomplète';
	@override String translationPartial({required Object count}) => '${count} éléments sont restés dans leur langue. Réessayez plus tard.';
	@override String get translationFailed => 'La traduction a échoué. Votre contenu est resté dans sa langue.';
	@override String get saveFailed => 'Impossible d\'enregistrer ce changement. Vérifiez votre connexion et réessayez.';
	@override String get account => 'Compte';
	@override String get notifications => 'Notifications';
	@override String get notificationsHint => 'Quelles alertes vous parviennent, et comment';
	@override String get settingsHint => 'Compte, notifications, langue et apparence';
	@override String get dangerZone => 'Zone sensible';
	@override String get deleteAccount => 'Supprimer le compte';
	@override String get deleteAccountHint => 'Supprimer définitivement le compte et tout son contenu';
	@override String get rateApp => 'Notez-nous dans le store';
	@override String get rateAppHint => 'Quelques étoiles et un mot gentil aident les autres à nous trouver';
	@override String get rateAppFailed => 'Impossible d’ouvrir le store. Réessayez plus tard.';
	@override String get deleteAccountTitle => 'Supprimer définitivement le compte ?';
	@override String get deleteAccountBody => 'Votre compte, vos recettes, livres, plans de repas, listes de courses, tickets, photos, publications et réponses seront définitivement supprimés de nos serveurs et de cet appareil, sans possibilité de récupération. Ce que vous avez partagé est retiré chez les personnes concernées. Un abonnement actif n’est pas annulé automatiquement : annulez-le dans l’App Store ou Google Play.';
	@override String get deleteAccountConfirm => 'Supprimer définitivement';
	@override String get deletingAccount => 'Suppression du compte…';
	@override String get deleteAccountFailed => 'La suppression du compte a échoué. Réessayez ou écrivez à support@aieasyplate.app.';
	@override String get deleteAccountHousehold => 'Vous êtes propriétaire d’un foyer partagé. Fermez-le d’abord depuis l’écran Foyer, puis réessayez.';
}

// Path: notificationSettings
class _Translations$notificationSettings$fr extends Translations$notificationSettings$he {
	_Translations$notificationSettings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres des notifications';
	@override String get push => 'Notifications push';
	@override String get pushHint => 'Alertes sur cet appareil. Désactivé, rien n’est envoyé au téléphone ; la boîte de réception continue de se remplir.';
	@override String get pushDenied => 'Les notifications d’EasyPlate sont bloquées dans les réglages de l’appareil. Autorisez-les pour recevoir les alertes.';
	@override String get community => 'Communauté';
	@override String get repliesOnMyPosts => 'Réponses à mes publications';
	@override String get repliesOnMyPostsHint => 'Quelqu’un a répondu dans une discussion que vous avez ouverte';
	@override String get repliesOnThreads => 'Réponses dans les discussions où je participe';
	@override String get repliesOnThreadsHint => 'Une nouvelle réponse dans une discussion où vous avez répondu';
	@override String get sharing => 'Partage';
	@override String get shareInvites => 'Invitations de partage';
	@override String get shareInvitesHint => 'Quelqu’un a partagé une recette, un livre ou un menu avec vous. L’invitation arrive toujours dans la boîte ; ceci ne concerne que l’alerte.';
	@override String get sharedRecipeUpdates => 'Mises à jour des recettes enregistrées';
	@override String get sharedRecipeUpdatesHint => 'L’auteur a modifié une recette de la communauté que vous avez enregistrée';
	@override String get easyPlate => 'De la part d’EasyPlate';
	@override String get adminReplies => 'Réponses à mes messages au support';
	@override String get announcements => 'Annonces';
	@override String get announcementsHint => 'Nouvelles et mises à jour de l’équipe EasyPlate';
	@override String get inApp => 'Quand l’application est ouverte';
	@override String get foregroundPopups => 'Afficher les alertes en fenêtre';
	@override String get foregroundPopupsHint => 'Une notification reçue pendant que vous êtes dans l’application ouvre une petite carte. Désactivé, elle va seulement dans la boîte.';
	@override String get reminders => 'Rappels de courses';
}

// Path: shoppingReminder
class _Translations$shoppingReminder$fr extends Translations$shoppingReminder$he {
	_Translations$shoppingReminder$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get twoDaysBefore => 'Le jour des courses approche — c’est le moment de planifier le menu';
	@override String get dayBefore => 'Demain, c’est le jour des courses — vérifiez que votre menu est à jour';
	@override String get sameDayMorning => 'Aujourd’hui, c’est le jour des courses — terminez le menu pour une liste précise';
	@override String get sameDayAfternoon => 'Dernier rappel avant les courses — votre liste vous attend';
}

// Path: preferences
class _Translations$preferences$fr extends Translations$preferences$he {
	_Translations$preferences$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Préférences';
	@override String get hint => 'Courses, régime alimentaire et comportement des livres';
	@override String get shopping => 'Courses';
	@override String get books => 'Livres de recettes';
}

// Path: more
class _Translations$more$fr extends Translations$more$he {
	_Translations$more$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Plus';
	@override String get settings => 'Paramètres';
	@override String get profile => 'Mon profil';
	@override String get support => 'Assistance';
	@override String get supportTitle => 'Comment pouvons-nous aider ?';
	@override String get supportBody => 'Écrivez-nous et nous reviendrons vers vous.';
	@override String get whatsapp => 'Nous écrire sur WhatsApp';
	@override String get email => 'Envoyer un e-mail';
	@override String get supportUnavailable => 'Impossible d\'ouvrir cette application';
	@override String appVersion({required Object version}) => 'Version ${version}';
	@override String get signatureTitle => 'Informations pour l’équipe d’assistance';
	@override String get signatureName => 'Nom';
	@override String get signatureEmail => 'E-mail';
	@override String get signaturePhone => 'Téléphone';
	@override String get signatureId => 'ID du compte';
	@override String get signatureVersion => 'Version';
	@override String get preferences => 'Préférences';
	@override String get help => 'Support et mentions légales';
	@override String get helpHint => 'Support, politique de confidentialité et conditions';
	@override String get legal => 'Mentions légales';
}

// Path: language
class _Translations$language$fr extends Translations$language$he {
	_Translations$language$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get hebrew => 'עברית';
	@override String get english => 'English';
	@override String get arabic => 'العربية';
	@override String get french => 'Français';
	@override String get russian => 'Русский';
}

// Path: books
class _Translations$books$fr extends Translations$books$he {
	_Translations$books$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get myLibrary => 'Ma bibliothèque';
	@override String get myRecipes => 'Mes recettes';
	@override String get librarySubtitle => 'Tous vos livres de recettes au même endroit';
	@override String get recipesSubtitle => 'Recherchez et filtrez toutes les recettes que vous avez collectées';
	@override String get collection => 'Collection';
	@override String recipesCount({required Object count}) => '${count} recettes';
	@override String get newBook => 'Nouveau livre';
	@override String get newBookTitle => 'Nom du livre';
	@override String get tableOfContents => 'Table des matières';
	@override String get emptyLibrary => 'Vous n\'avez encore aucun livre. Créez votre premier !';
	@override String get emptyBook => 'Ce livre est vide. Ajoutez votre première recette';
	@override String get quickNav => 'Navigation rapide';
	@override String get share => 'Partager le livre';
	@override String get viewer => 'Lecteur';
	@override String get editor => 'Éditeur';
	@override String get reorderHint => 'Faites glisser pour réorganiser les recettes';
	@override String get coverImage => 'Photo de couverture';
	@override String get bookOptions => 'Options du livre';
	@override String get renameBook => 'Renommer le livre';
	@override String get spineColor => 'Couleur de la tranche';
	@override String deleteConfirm({required Object title}) => 'Supprimer « ${title} » ? Les recettes qu\'il contient restent dans votre bibliothèque.';
	@override String deleteSharedConfirm({required Object title}) => 'Supprimer « ${title} » ? Il disparaîtra aussi pour toutes les personnes avec qui vous l\'avez partagé. Les recettes restent dans votre bibliothèque.';
	@override String leaveConfirm({required Object title}) => 'Quitter « ${title} » ? Il n\'apparaîtra plus sur votre étagère.';
}

// Path: recipe
class _Translations$recipe$fr extends Translations$recipe$he {
	_Translations$recipe$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get prepTime => 'Temps de préparation';
	@override String get cookTime => 'Temps de cuisson';
	@override String get ingredients => 'Ingrédients';
	@override String ingredientsCount({required Object count}) => '${count} ingrédients';
	@override String minutes({required Object count}) => '${count} min';
	@override String hours({required Object count}) => '${count} h';
	@override String hoursAndMinutes({required Object hours, required Object minutes}) => '${hours} h ${minutes} min';
	@override String get instructions => 'Préparation';
	@override String get addToBook => 'Ajouter au livre';
	@override String get removeFromBook => 'Retirer du livre';
	@override String get deleteRecipe => 'Supprimer la recette';
	@override String get photo => 'Photo de la recette';
	@override String get mine => 'Mes recettes';
	@override String get saved => 'Recettes enregistrées';
	@override String get noneMine => 'Vous n\'avez pas encore créé de recette';
	@override String get noneSaved => 'Vous n\'avez encore rien enregistré';
	@override String get pendingAnalysis => 'En attente d\'analyse';
	@override String get pendingAnalysisHint => 'Enregistrée en texte brut. Analysez-la maintenant ou modifiez-la à la main.';
	@override String get analyzeNow => 'Analyser avec l\'IA maintenant';
	@override String get analyzing => 'Analyse de la recette...';
	@override String get analyzeFailed => 'L\'analyse a échoué — réessayez plus tard';
	@override String get communityUpdateTitle => 'Cette recette est partagée';
	@override String get communityUpdateBody => 'Mettre à jour aussi la copie de la communauté, ou seulement la vôtre ?';
	@override String get communityUpdateBoth => 'La communauté aussi';
	@override String get communityUpdateLocal => 'Seulement la mienne';
	@override String get communityUpdated => 'La copie de la communauté a été mise à jour';
	@override String get communityGone => 'La recette n’est plus dans la communauté ; enregistrée pour vous seulement';
	@override String get communityUpdateFailed => 'Enregistré pour vous. La publication dans la communauté n\'a pas été mise à jour ; réessayez plus tard.';
	@override String get sourceLink => 'Recette originale';
	@override String get sourceLinkHint => 'Ouvrir la source d’où la recette a été importée';
	@override String get sourceOpenFailed => 'Impossible d’ouvrir le lien';
	@override String get delete => 'Supprimer la recette';
	@override String get deleteConfirm => 'La recette sera supprimée définitivement. Cette action est irréversible.';
	@override String get deleteSharedConfirm => 'La recette est retirée seulement pour vous. Les autres participants la gardent.';
	@override String get deleted => 'Recette supprimée';
	@override String get undo => 'Annuler';
	@override String get savedRemoved => 'Retirée de vos recettes enregistrées';
	@override String bookDeleted({required Object title}) => 'Livre « ${title} » supprimé';
	@override String get removedFromBook => 'Retirée du livre';
	@override String get noBookToAdd => 'Aucun livre où l’ajouter — elle est déjà dans tous, ou vous n’avez pas encore de livre';
	@override String get lastUsedBook => 'Utilisé la dernière fois';
	@override String get alreadyInBook => 'Déjà dans ce livre';
	@override String get viewOnlyBook => 'Lecture seule';
	@override String get addToPlan => 'Ajouter au menu';
	@override String get planLabel => 'Menu';
	@override String get dayLabel => 'Jour';
	@override String get mealLabel => 'Repas';
	@override String get noPlanToAdd => 'Pas encore de menu où l’ajouter. Créez-en un dans l’onglet menu';
	@override String addedToPlan({required Object day, required Object meal}) => 'Ajoutée au menu : ${day} · ${meal}';
	@override String get recentlyCooked => 'Cuisinées récemment';
	@override String get mostCooked => 'Vos plats les plus cuisinés';
	@override String cookedTimes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Cuisiné une fois',
		other: 'Cuisiné ${n} fois',
	);
	@override String get allCooked => 'Tout ce que vous avez cuisiné';
	@override String get prepShort => 'Préparation';
	@override late final _Translations$recipe$viewModes$fr viewModes = _Translations$recipe$viewModes$fr._(_root);
	@override String get shareWithUsers => 'Partager avec des personnes';
	@override String get shareToCommunity => 'Partager dans la communauté';
	@override String get sharedToCommunity => 'Recette partagée dans la communauté';
	@override String get alreadyInCommunity => 'Cette recette est déjà dans la communauté';
	@override String get cookedHint => 'Faites défiler vers le haut pour vos derniers plats';
	@override String get cookedLockedTitle => 'Vos plats les plus cuisinés et récents';
	@override String get cookedLockedBody => 'Les recettes que vous refaites, au même endroit — une fonction Premium.';
	@override String get cookedHintLocked => 'Faites défiler vers le haut · Premium';
	@override String get cookedRelease => 'Relâchez pour afficher';
}

// Path: cookMode
class _Translations$cookMode$fr extends Translations$cookMode$he {
	_Translations$cookMode$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mode cuisine';
	@override String get start => 'Commencer à cuisiner';
	@override String stepOf({required Object n, required Object total}) => 'Étape ${n} sur ${total}';
	@override String get ingredients => 'Ingrédients';
	@override String get inThisStep => 'Dans cette étape';
	@override String get timer => 'Minuteur';
	@override String get startTimer => 'Lancer le minuteur';
	@override String get pause => 'Pause';
	@override String get resume => 'Reprendre';
	@override String get reset => 'Réinitialiser';
	@override String get timeUp => 'C’est prêt !';
	@override String get next => 'Étape suivante';
	@override String get previous => 'Précédente';
	@override String get finish => 'J’ai fini';
	@override String get finishedTitle => 'Bon appétit !';
	@override String get finishedBody => 'Toutes les étapes sont faites. L’écran peut se rendormir.';
	@override String get screenOn => 'L’écran reste allumé pendant la cuisine';
	@override String get noSteps => 'Cette recette n’a pas encore d’étapes';
	@override String runningOnStep({required Object n}) => 'Minuteur en cours à l’étape ${n}';
	@override String get inProgress => 'Cuisine en cours';
	@override String inProgressBody({required Object recipe, required Object n, required Object total}) => '« ${recipe} » · étape ${n} sur ${total}';
	@override String get resumeCooking => 'Continuer';
	@override String get endCooking => 'Terminer';
	@override String stepLabel({required Object n}) => 'Étape ${n}';
	@override String ongoingBody({required Object time, required Object total, required Object n}) => 'Fin à ${time} · ${total} · étape ${n}';
	@override String timeUpBody({required Object n}) => 'Étape ${n} : c’est prêt';
	@override String get runningTimers => 'Minuteurs en cours';
	@override String get premiumOnly => 'Le mode cuisine fait partie d’EasyPlate Premium';
	@override String get voiceOn => 'Activer les commandes vocales';
	@override String get voiceOff => 'Désactiver les commandes vocales';
	@override String get voiceListening => 'J’écoute… dites « suivant », « précédent », « encore » ou « minuteur »';
	@override String voiceHeard({required Object command}) => 'Entendu : ${command}';
	@override String get voiceMicDenied => 'Les commandes vocales ont besoin du micro';
	@override String get voiceUnavailable => 'La reconnaissance vocale n’est pas disponible sur cet appareil';
	@override String get repeat => 'Encore';
	@override String get chooseLength => 'Choisissez la durée';
	@override String minutesShort({required Object n}) => '${n} min';
}

// Path: nutrition
class _Translations$nutrition$fr extends Translations$nutrition$he {
	_Translations$nutrition$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Valeurs nutritionnelles';
	@override String get perServing => 'par portion';
	@override String get perServingHint => 'Toutes les valeurs sont pour une portion. Laissez vide pour retirer l’estimation.';
	@override String get servings => 'portions';
	@override String servingsCount({required Object count}) => '${count} portions';
	@override String get calories => 'Calories';
	@override String get kcal => 'kcal';
	@override String get protein => 'Protéines';
	@override String get carbs => 'Glucides';
	@override String get fat => 'Lipides';
	@override String get gramsShort => 'g';
	@override String get estimate => 'Estimer avec l’IA';
	@override String get estimating => 'Estimation en cours…';
	@override String get estimateFailed => 'L’estimation a échoué, réessayez';
	@override String get none => 'Pas encore de valeurs nutritionnelles pour cette recette';
	@override String get noneHint => 'L’IA peut estimer calories, protéines, glucides et lipides à partir des ingrédients';
	@override String get estimated => 'Valeurs nutritionnelles mises à jour';
	@override String get editorServings => 'Nombre de portions';
	@override String get editorCalories => 'Calories par portion';
	@override String get editorProtein => 'Protéines (g)';
	@override String get editorCarbs => 'Glucides (g)';
	@override String get editorFat => 'Lipides (g)';
	@override String get dashboard => 'Tableau nutrition';
	@override String get weekly => 'Cette semaine';
	@override String get today => 'Aujourd’hui';
	@override String get dayTotal => 'Total du jour';
	@override String get weekTotal => 'Total de la semaine';
	@override String get dailyAverage => 'Moyenne par jour planifié';
	@override String get perMeal => 'Par repas';
	@override String get perDay => 'Par jour';
	@override String get noPlanned => 'Aucun repas avec recette planifié pour l’instant';
	@override String missingCount({required Object count}) => '${count} éléments sans valeurs nutritionnelles';
	@override String get macroSplit => 'Répartition des calories';
	@override String get kcalPerDay => 'kcal par jour';
	@override String get openDashboard => 'Tableau hebdomadaire';
	@override String get perRecipe => 'Toute la recette';
	@override String perRecipeServings({required Object count}) => '${count} portions';
}

// Path: community
class _Translations$community$fr extends Translations$community$he {
	_Translations$community$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Communauté';
	@override String get forum => 'Forum';
	@override String get sharedRecipes => 'Recettes partagées';
	@override String get newPost => 'Nouveau message';
	@override String get postTitle => 'Titre';
	@override String get postBody => 'Que voulez-vous demander ou partager ?';
	@override String get postTitleRequired => 'Un titre est requis';
	@override String get postBodyRequired => 'Un contenu est requis';
	@override String get publish => 'Publier';
	@override String replies({required Object count}) => '${count} réponses';
	@override String get noReplies => 'Aucune réponse pour l\'instant';
	@override String get oneReply => 'Une réponse';
	@override String get writeReply => 'Écrire une réponse...';
	@override String get send => 'Envoyer';
	@override String get noPosts => 'Aucun message. Soyez le premier !';
	@override String get noSharedRecipes => 'Aucune recette partagée. Partagez la première !';
	@override String get shareRecipe => 'Partager une recette';
	@override String get pickRecipeToShare => 'Quelle recette partager ?';
	@override String get saveToMyRecipes => 'Enregistrer dans mes recettes';
	@override String get savedToMyRecipes => 'Recette enregistrée';
	@override String get deletePost => 'Supprimer le message';
	@override String get deletePostConfirm => 'Le message et ses réponses seront supprimés définitivement.';
	@override String get unshare => 'Retirer du fil';
	@override String get unshareConfirm => 'La recette sera retirée du fil partagé.';
	@override String byAuthor({required Object name}) => 'par ${name}';
	@override String get loadFailed => 'Impossible de charger le contenu';
	@override String get allRecipes => 'Toutes les recettes';
	@override String get myRecipes => 'Mes recettes';
	@override String get editShared => 'Modifier la recette partagée';
	@override String get sharedUpdated => 'Recette mise à jour';
	@override String get noneOfMine => 'Vous n\'avez encore rien partagé';
	@override String get search => 'Recherche';
	@override String get searchHint => 'Nom de recette ou d\'auteur';
	@override String get savedOnly => 'Enregistrées';
	@override String get noResults => 'Aucun résultat';
	@override String get attachRecipe => 'Joindre une recette';
	@override String get openRecipe => 'Ouvrir la recette';
	@override String get recipeUnavailable => 'Cette recette n\'est plus disponible';
	@override String get sortAndFilter => 'Trier et filtrer';
	@override String get sort => 'Tri';
	@override String get sortNewest => 'Plus récentes';
	@override String get sortOldest => 'Plus anciennes';
	@override String get sortMostLiked => 'Plus aimées';
	@override String get topics => 'Thèmes';
	@override String get likes => 'J\'aime';
	@override String get anyLikes => 'Peu importe';
	@override String atLeastLikes({required Object count}) => '${count} et plus';
	@override String get totalTime => 'Temps total';
	@override String get anyTime => 'Toute durée';
	@override String upTo({required Object duration}) => 'Jusqu\'à ${duration}';
	@override String get clearFilters => 'Effacer les filtres';
	@override String get applyFilters => 'Voir les résultats';
	@override String likesPlus({required Object count}) => '${count}+';
	@override String durationPlus({required Object duration}) => '${duration}+';
	@override String get splitTimes => 'Séparer préparation et cuisson';
	@override String get alreadySaved => 'Vous avez déjà cette recette';
	@override String get savedTag => 'Enregistrée';
	@override String get removeSaved => 'Retirer des recettes enregistrées';
	@override String get removeSavedConfirm => 'La recette sera retirée de vos recettes enregistrées. Vous pourrez la réenregistrer depuis la communauté.';
	@override String get oneNewPost => '1 nouvelle publication';
	@override String newPosts({required Object count}) => '${count} nouvelles publications';
	@override String get replyFailed => 'Votre réponse n’a pas pu être envoyée';
	@override String get postFailed => 'Votre publication n’a pas pu être envoyée';
	@override String get deletePostFailed => 'La publication n’a pas pu être supprimée';
	@override String get shareFailed => 'La recette n’a pas pu être partagée';
	@override String get updateFailed => 'La recette partagée n’a pas pu être mise à jour';
	@override String get unshareFailed => 'La recette n’a pas pu être retirée du fil';
	@override String get importFailed => 'La recette n’a pas pu être enregistrée';
	@override String ageMinutes({required Object n}) => '${n} min';
	@override String ageHours({required Object n}) => '${n} h';
	@override String ageDays({required Object n}) => '${n} j';
	@override String get offensiveText => 'Les grossièretés et propos offensants ne peuvent pas être publiés. Merci de reformuler.';
}

// Path: sharing
class _Translations$sharing$fr extends Translations$sharing$he {
	_Translations$sharing$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partager la recette';
	@override String get contactLabel => 'E-mail ou téléphone de la personne';
	@override String get contactHint => 'nom@exemple.com ou 05…';
	@override String get roleTitle => 'Autorisation';
	@override String get roleViewer => 'Lecture seule';
	@override String get roleViewerHint => 'Voit la recette sans pouvoir la modifier';
	@override String get roleEditor => 'Modification';
	@override String get roleEditorHint => 'Ses modifications apparaissent aussi chez vous';
	@override String get send => 'Envoyer l\'invitation';
	@override String get sent => 'Invitation envoyée';
	@override String get invalidContact => 'Saisissez un e-mail valide, ou un téléphone avec son indicatif pays (+…)';
	@override String get notFound => 'Aucun compte ne correspond. Vérifiez que l\'e-mail ou le téléphone est lié à son compte et qu\'il/elle a ouvert l\'application récemment.';
	@override String get self => 'Impossible de partager avec vous-même';
	@override String get failed => 'Le partage a échoué, réessayez';
	@override String get pendingInvites => 'Invitations en attente';
	@override String get noPendingInvites => 'Aucune invitation en attente';
	@override String get sharedByMe => 'Partagé par moi';
	@override String get sharedWithMe => 'Partagé avec moi';
	@override String get nothingSharedByMe => 'Vous n\'avez encore rien partagé';
	@override String get nothingSharedWithMe => 'Rien n\'a encore été partagé avec vous';
	@override String get accept => 'Accepter';
	@override String get decline => 'Refuser';
	@override String get accepted => 'La recette a été ajoutée à vos recettes';
	@override String get declined => 'Invitation refusée';
	@override String get acceptFailed => 'L\'acceptation a échoué, réessayez';
	@override String get acceptQueued => 'Pas de connexion pour le moment. Vous avez rejoint le partage ; la copie sera ajoutée à la prochaine ouverture de l\'app en ligne.';
	@override String get collabMissing => 'Ce partage n’est plus disponible : son propriétaire l’a retiré';
	@override String get members => 'Membres';
	@override String get noMembersYet => 'Personne n\'a encore accepté';
	@override String get remove => 'Retirer';
	@override String get leave => 'Quitter';
	@override String get removed => 'Membre retiré';
	@override String get left => 'Vous avez quitté le partage';
	@override String invitedBy({required Object name}) => 'de ${name}';
	@override String get sharedTag => 'Partagée';
	@override String get viewerTag => 'Lecture seule';
	@override String get editorTag => 'Éditeur';
	@override String get ownerTag => 'Propriétaire';
	@override String get syncFailed => 'Impossible d\'actualiser la recette partagée, version enregistrée affichée';
	@override String get viewerCannotEdit => 'Cette recette vous est partagée en lecture seule';
	@override String get shareAction => 'Partager';
	@override String get directoryUnavailable => 'Le partage n\'est pas encore configuré côté serveur. Déconnectez-vous puis reconnectez-vous ; si cela persiste, les règles Firestore doivent être déployées.';
	@override String get shareBook => 'Partager le livre';
	@override String get sharePlan => 'Partager le menu';
	@override String get acceptedBook => 'Le livre a été ajouté à votre bibliothèque';
	@override String get acceptedPlan => 'Le menu a été ajouté à vos menus';
	@override String get viewerCannotEditBook => 'Ce livre est partagé avec vous en lecture seule';
	@override String get viewerCannotEditPlan => 'Ce menu est partagé avec vous en lecture seule';
	@override String get kindRecipe => 'Recette';
	@override String get kindBook => 'Livre';
	@override String get kindPlan => 'Menu';
	@override String get recipesTravel => 'Les recettes qu’il contient sont partagées avec lui';
	@override String get shareList => 'Partager la liste de courses';
	@override String get acceptedList => 'La liste a été ajoutée à vos listes de courses';
	@override String get viewerCannotEditList => 'Cette liste est partagée avec vous en lecture seule';
	@override String get kindList => 'liste de courses';
	@override String sharedBooksCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '1 livre partagé',
		other: '${n} livres partagés',
	);
	@override String sharedListsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: '1 liste de courses partagée',
		other: '${n} listes de courses partagées',
	);
}

// Path: notifications
class _Translations$notifications$fr extends Translations$notifications$he {
	_Translations$notifications$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Notifications';
	@override String get empty => 'Aucune notification';
	@override String sharedRecipe({required Object name, required Object recipe}) => '${name} a partagé « ${recipe} » avec vous';
	@override String get asViewer => 'en lecture seule';
	@override String get asEditor => 'en modification';
	@override String get markAllRead => 'Tout marquer comme lu';
	@override String get openRecipe => 'Ouvrir la recette';
	@override String get alreadyHandled => 'Cette invitation a déjà été traitée';
	@override String recipeUpdated({required Object name, required Object recipe}) => '${name} a mis à jour « ${recipe} »';
	@override String get recipeUpdatedHint => 'Une nouvelle version d’une recette enregistrée est disponible';
	@override String get refreshCopy => 'Passer à la nouvelle version';
	@override String get keepCopy => 'Garder ma copie';
	@override String get refreshed => 'Votre copie a été mise à jour';
	@override String get keptCopy => 'Votre copie reste telle quelle';
	@override String get recipeGone => 'La recette n’est plus dans la communauté';
	@override String get deleteAll => 'Supprimer toutes les notifications';
	@override String get deleteAllBody => 'Toutes les notifications seront supprimées.';
	@override String get openInbox => 'Ouvrir les notifications';
	@override String sharedBook({required Object name, required Object recipe}) => '${name} a partagé le livre « ${recipe} » avec vous';
	@override String sharedPlan({required Object name, required Object recipe}) => '${name} a partagé le menu « ${recipe} » avec vous';
	@override String get adminReply => 'Réponse de l\'équipe EasyPlate à votre message';
	@override String adminTicketNew({required Object name}) => 'Nouvelle demande de ${name}';
	@override String adminTicketFollowUp({required Object name}) => '${name} a écrit dans une demande';
	@override String adminReplyQuote({required Object excerpt}) => 'Votre message : "${excerpt}"';
	@override String get adminMessage => 'Un message d\'EasyPlate';
	@override String forumReplyOnMyPost({required Object name, required Object post}) => '${name} a répondu à votre publication « ${post} »';
	@override String forumReplyOnThread({required Object name, required Object post}) => '${name} a répondu dans « ${post} »';
	@override String get openThread => 'Ouvrir la discussion';
	@override String get threadGone => 'Cette discussion a été supprimée';
	@override String get settings => 'Paramètres';
	@override String sharedList({required Object name, required Object recipe}) => '${name} a partagé la liste de courses « ${recipe} » avec vous';
	@override String get actionPaywall => 'Voir Premium';
	@override String get actionScreen => 'Ouvrir';
	@override String get actionUrl => 'Ouvrir le lien';
}

// Path: editor
class _Translations$editor$fr extends Translations$editor$he {
	_Translations$editor$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modifier la recette';
	@override String get recipeTitle => 'Nom de la recette';
	@override String get titleHint => 'Par exemple : shakshuka de Jérusalem';
	@override String get topics => 'Thèmes';
	@override String get titleRequired => 'Un nom de recette est requis';
	@override String get prepMinutes => 'Préparation (min)';
	@override String get cookMinutes => 'Cuisson (min)';
	@override String get amount => 'Quantité';
	@override String get unit => 'Unité';
	@override String get ingredientName => 'Nom de l\'ingrédient';
	@override String get stepHint => 'Décrivez l\'étape';
	@override String get addIngredient => 'Ajouter un ingrédient';
	@override String get addStep => 'Ajouter une étape';
	@override String get removeIngredient => 'Retirer l\'ingrédient';
	@override String get removeStep => 'Retirer l\'étape';
	@override String get reorderStep => 'Réordonner l\'étape';
	@override String get fixSpelling => 'Corriger l\'orthographe';
	@override String get refining => 'Correction de la recette...';
	@override String get refineError => 'Impossible de corriger la recette';
	@override String get spellingFixed => 'Recette corrigée';
	@override String get noChanges => 'Aucune faute d\'orthographe trouvée';
	@override String get timesSynced => 'Les durées des étapes ont été mises à jour';
	@override String get discardTitle => 'Abandonner les modifications ?';
	@override String get discardBody => 'Vos modifications ne seront pas enregistrées.';
	@override String get discard => 'Abandonner';
	@override String get saveOptionsTitle => 'Comment enregistrer ?';
	@override String get savePlainHint => 'Enregistrer tel quel, sans attendre';
	@override String get saveWithAi => 'Enregistrer avec relecture IA';
	@override String get saveWithAiHint => 'Corriger l\'orthographe et aligner les durées des étapes';
}

// Path: bulkImport
class _Translations$bulkImport$fr extends Translations$bulkImport$he {
	_Translations$bulkImport$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importer plusieurs recettes';
	@override String get entry => 'Importer plusieurs recettes d\'un coup';
	@override String get entryHint => 'Collez une liste de liens, ou choisissez un export de discussion WhatsApp';
	@override String get pasteHint => 'Collez ici des liens ou des recettes — chacun sur sa ligne ou son paragraphe';
	@override String get findInText => 'Chercher les recettes dans le texte';
	@override String get pickExport => 'Choisir un export de discussion (txt ou zip)';
	@override String get exportHelp => 'Dans WhatsApp : ouvrez la discussion → Plus → Exporter la discussion → Sans médias, puis partagez-la vers EasyPlate ou enregistrez-la dans Fichiers.';
	@override String get privacyNote => 'Seul le texte des messages cochés est envoyé — sans noms, numéros ni dates.';
	@override String get noneFound => 'Aucun lien ni recette trouvé ici';
	@override String get fileUnreadable => 'Impossible de lire ce fichier';
	@override String foundCount({required Object count}) => 'Trouvés : ${count}';
	@override String get quotaNote => 'Chaque recette compte dans votre quota quotidien, comme un import normal.';
	@override String get selectAll => 'Tout cocher';
	@override String get selectNone => 'Tout décocher';
	@override String importCount({required Object count}) => 'Importer ${count}';
	@override String get stop => 'Arrêter';
	@override String get done => 'Terminé';
	@override String get leaveWhileRunning => 'L\'import est en cours. Arrêter et quitter ? Ce qui est déjà enregistré reste.';
	@override String get kindPage => 'Page de recette';
	@override String get kindVideo => 'Vidéo';
	@override String get kindText => 'Recette écrite';
	@override String get statusWaiting => 'En attente';
	@override String get statusRunning => 'Import…';
	@override String get statusDone => 'Enregistrée';
	@override String get statusFailed => 'Échec';
	@override String get statusSkipped => 'Ignorée';
	@override String quotaStopped({required Object done}) => 'Votre quota quotidien est épuisé, nous avons donc arrêté. ${done} recettes enregistrées — le reste pourra être importé demain.';
	@override String refusedStopped({required Object done}) => 'Arrêt : ce compte ne peut pas analyser de recettes pour le moment. ${done} recettes enregistrées.';
	@override String stopped({required Object done}) => 'Arrêté. ${done} recettes enregistrées.';
	@override String finished({required Object done}) => 'C\'est fait ! ${done} recettes enregistrées.';
	@override String finishedWithFailures({required Object done, required Object failed}) => 'Terminé : ${done} enregistrées, ${failed} en échec.';
}

// Path: clipboardPrompt
class _Translations$clipboardPrompt$fr extends Translations$clipboardPrompt$he {
	_Translations$clipboardPrompt$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Un lien est dans le presse-papiers';
	@override String get message => 'L\'ajouter comme recette ?';
	@override String get add => 'Ajouter';
	@override String get dismiss => 'Pas maintenant';
	@override String get noLink => 'Le presse-papiers ne contient plus de lien';
}

// Path: ingestion
class _Translations$ingestion$fr extends Translations$ingestion$he {
	_Translations$ingestion$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajouter une recette';
	@override String get pasteText => 'Coller du texte';
	@override String get pasteHint => 'Collez ici une recette venant de WhatsApp ou de toute autre source';
	@override String get webSearch => 'Rechercher sur le web';
	@override String get urlScrape => 'Lien vers un site';
	@override String get socialVideo => 'Vidéo des réseaux';
	@override String get socialVideoHint => 'Collez un lien vers une vidéo TikTok, Instagram, YouTube ou Facebook';
	@override String get socialUnreadable => 'Impossible de lire cette vidéo. Le compte est peut-être privé, ou la plateforme a bloqué la requête. Vous pouvez copier la description et la coller comme texte.';
	@override String get aiRequest => 'Demander une recette';
	@override String get aiRequestHint => 'Décrivez ce que vous voulez préparer. Par exemple : bouillie de semoule pour un bébé d’un an, avec des fruits';
	@override String get parse => 'Analyser la recette';
	@override String get parsing => 'Analyse de la recette...';
	@override String get searching => 'Recherche de recettes...';
	@override String get parseError => 'Nous n\'avons pas pu analyser la recette';
	@override String get reviewTitle => 'Vérifiez avant d\'enregistrer';
	@override String get notConfigured => 'Cette fonctionnalité nécessite un service externe qui n\'est pas encore configuré';
	@override String get openOptionsTitle => 'Comment ouvrir cette recette ?';
	@override String get viewOriginal => 'Voir l\'original';
	@override String get viewOriginalHint => 'Le texte de la page tel quel, sans traitement — immédiat';
	@override String get generateStructured => 'Créer une recette structurée';
	@override String get generateStructuredHint => 'Extraction automatique des ingrédients, quantités et étapes';
	@override String get originalTitle => 'Recette originale';
	@override String get fetchFailed => 'Impossible de charger la page';
	@override String get loadingOriginal => 'Chargement de la page...';
	@override String get structuredFromSite => 'Lue directement depuis les données structurées du site, sans IA';
	@override String get useStructured => 'Continuer avec la recette structurée';
	@override String get preferAi => 'Traiter avec l\'IA à la place';
	@override String get analysisTimedOut => 'L\'analyse n\'a pas abouti à temps';
	@override String get analysisFailed => 'L\'analyse a échoué';
	@override String get unparsedHint => 'Votre texte est conservé tel quel. Réessayez, modifiez-le à la main, ou enregistrez-le pour l\'analyser plus tard.';
	@override String get retryAnalysis => 'Réessayer';
	@override String get editManually => 'Modifier manuellement';
	@override String get saveForLater => 'Enregistrer et analyser plus tard';
	@override String get untitledRecipe => 'Recette sans titre';
	@override String get manual => 'Saisie manuelle';
	@override String get manualHint => 'Remplissez la recette vous-même, au format structuré — sans IA, sans attente.';
	@override String get openBlankEditor => 'Ouvrir un éditeur vide';
	@override String get generate => 'Créer la recette';
	@override String get generating => 'Rédaction de votre recette...';
	@override String get file => 'Enregistrement / PDF';
	@override String get fileHint => 'Vous pouvez aussi partager un enregistrement ou un PDF directement vers Easy Plate depuis n’importe quelle application, via le bouton de partage habituel.';
	@override String get chooseFile => 'Choisir un fichier';
	@override String get replaceFile => 'Autre fichier';
	@override String get fileTooLarge => 'Les fichiers sont trop volumineux. La limite totale est de 10 Mo, soit environ dix minutes d’enregistrement.';
	@override String textTooLong({required Object max}) => 'Le texte est trop long — jusqu’à ${max} caractères.';
	@override String get fileUnsupported => 'Seuls les fichiers audio et les PDF peuvent être analysés.';
	@override String sharedIn({required Object app}) => 'Depuis ${app}';
	@override String get addFile => 'Ajouter un fichier';
	@override String filesAsOne({required Object count}) => '${count} fichiers — analysés ensemble comme une seule recette, dans l’ordre';
	@override String get shareMoreHint => 'Vous pouvez revenir dans WhatsApp et partager un autre enregistrement : il rejoindra la liste ici.';
	@override String get chooseSource => 'D’où vient la recette ?';
	@override String get autoHint => 'Collez un lien ou une recette, ou écrivez ce qui vous fait envie — on reconnaît le reste';
	@override String get autoPicked => 'Catégorie choisie automatiquement selon le texte · vous pouvez en choisir une autre';
	@override String get autoWaiting => 'La catégorie est choisie automatiquement selon ce que vous écrivez';
	@override String get tapForInfo => 'Touchez une catégorie pour voir ce qu’elle fait';
	@override String get sharedAppended => 'Le texte partagé a été ajouté à la fin';
	@override String autoRunIn({required Object seconds}) => 'Démarrage dans ${seconds}…';
	@override String get autoRunTitle => 'Analyse de la recette partagée';
	@override String get autoRunBody => 'Le lien sera analysé automatiquement. Annulez pour le garder dans le champ.';
	@override String get autoRunNow => 'Commencer maintenant';
	@override String get recentTitle => 'Récents';
	@override String get voiceStart => 'Dicter';
	@override String get voiceStop => 'Arrêter l’enregistrement';
	@override String get voiceUnavailable => 'La reconnaissance vocale n’est pas disponible sur cet appareil';
	@override String get addToBookTitle => 'Ajouter la recette à un livre ?';
	@override String get addToBookSkip => 'Pas maintenant';
	@override String addedToBook({required Object book}) => 'Ajoutée à « ${book} »';
	@override String get pasteTextDescription => 'Vous avez reçu une recette sur WhatsApp, ou copié un texte depuis un site ou un message ? Collez-le ici tel quel. Le modèle repère le nom du plat, les ingrédients avec leurs quantités et les étapes, et range le tout dans un format unique. Sans limite quotidienne.';
	@override String get webSearchDescription => 'Dites-nous ce que vous avez envie de cuisiner et nous cherchons des recettes sur le web. Depuis les résultats, lisez la page d’origine telle quelle ou importez-la dans le format structuré de l’application.';
	@override String get webSearchHint => 'Par exemple : shakshuka, cheesecake, kebbé de betterave';
	@override String get urlScrapeDescription => 'Collez le lien d’une page de recette, site ou blog. Nous lisons la page, ignorons les publicités et les histoires autour, et n’extrayons que la recette : ingrédients, quantités et étapes. Sur beaucoup de sites, cela n’entame même pas votre quota quotidien.';
	@override String get urlScrapeHint => 'https://www.exemple.fr/recette/...';
	@override String get invalidUrl => 'Ce lien n’est pas valide. Collez une adresse complète commençant par http:// ou https://';
	@override String get socialVideoDescription => 'Collez le lien d’une vidéo TikTok, Instagram, YouTube ou Facebook. Nous la regardons pour vous, écoutons ce qui est dit, lisons les sous-titres et la description, et en faisons une recette écrite et structurée. Comptez environ une minute.';
	@override String get aiRequestDescription => 'Pas de recette, juste une idée ? Décrivez le plat, pour qui il est et ce qui compte pour vous : le modèle écrit une recette complète qui respecte vos préférences alimentaires.';
	@override String get manualDescription => 'Écrivez la recette vous-même, directement dans l’éditeur structuré : nom, ingrédients avec quantités et unités, étapes. Sans IA, sans attente. Idéal pour la recette de grand-mère que vous connaissez par cœur.';
	@override String get fileDescription => 'Choisissez un fichier audio où quelqu’un lit ou raconte la recette, un message vocal WhatsApp ou un PDF de recette. Nous transcrivons et lisons tout, puis en extrayons une recette propre. Plusieurs fichiers peuvent être joints : ils sont analysés ensemble comme une seule recette.';
	@override String get saveFailed => 'Impossible d\'enregistrer la recette. Réessayez.';
	@override String get recordingTag => 'Enregistrement';
	@override String get filePhoto => 'Fichier / photo';
	@override String get filePhotoDescription => 'Photographiez une page de livre de cuisine ou une recette manuscrite, choisissez une capture d’écran dans votre galerie (d’un post Instagram, par exemple), ou joignez un enregistrement, un message vocal WhatsApp ou un PDF. Nous lisons tout et en extrayons une recette propre. Plusieurs photos ou fichiers sont analysés ensemble comme une seule recette — une recette sur deux pages, par exemple.';
	@override String get filePhotoHint => 'Vous pouvez aussi partager une photo, une capture d’écran, un enregistrement ou un PDF directement vers Easy Plate depuis n’importe quelle application, via le bouton de partage habituel.';
	@override String get takePhoto => 'Prendre une photo';
	@override String get fromGallery => 'Depuis la galerie';
	@override String get photoTag => 'Photo';
	@override String get filePhotoUnsupported => 'Seuls les photos, les fichiers audio et les PDF peuvent être analysés.';
	@override String sizeKb({required Object n}) => '${n} Ko';
	@override String sizeMb({required Object n}) => '${n} Mo';
	@override String get videoPhotoTitle => 'Image tirée de la vidéo';
	@override String get videoPhotoHint => 'Choisissez l’image qui représentera la recette. Vous pourrez la changer plus tard.';
	@override String get videoPhotoCover => 'Image du post';
	@override String get videoPhotoNone => 'Sans image';
	@override String get videoPhotoFailed => 'Impossible d’enregistrer cette image, essayez-en une autre';
	@override String get suggestForMe => 'Suggestions pour moi';
	@override String get suggestForMeHint => 'Écrivez ce dont vous avez envie (par exemple des desserts) ou laissez vide, et recevez jusqu\'à 10 recettes du web adaptées à vos préférences. Choisissez-en une, analysez-la et enregistrez-la, puis revenez pour la suivante.';
	@override String get suggesting => 'Recherche de recettes pour vous…';
	@override String get suggestionsTitle => 'Choisies pour vous';
	@override String get suggestionsHint => 'Choisissez une recette à analyser. Après l\'enregistrement, vous revenez ici pour la suivante.';
	@override String get savedFromList => 'Recette enregistrée. Choisissez la suivante';
	@override String get savedTag => 'Enregistrée';
	@override String get suggestionsDone => 'Terminé';
	@override String get backToResults => 'Retour à la liste';
	@override String get suggestionsEmpty => 'Aucune suggestion pour l\'instant. Réessayez dans un moment.';
	@override String get suggestTopicLabel => 'De quoi avez-vous envie ? (facultatif)';
	@override String get suggestTopicHint => 'Par exemple : desserts, dîner rapide, soupes';
	@override String get suggestDietLabel => 'Régime pour cette recherche';
	@override String get suggestDietNote => 'Part de vos préférences. Le modifier ici ne change pas vos réglages.';
	@override String get suggestDietReset => 'Revenir à mes préférences';
	@override String get suggestSearch => 'Trouver des suggestions';
}

// Path: mealPlanner
class _Translations$mealPlanner$fr extends Translations$mealPlanner$he {
	_Translations$mealPlanner$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Planification des repas';
	@override String get fillWeek => 'Remplir ma semaine';
	@override String get fillWeekHint => 'Remplit les repas vides avec vos recettes, sans répétition';
	@override String fillWeekDone({required Object count}) => '${count} repas remplis avec vos recettes';
	@override String fillWeekPartial({required Object filled, required Object total}) => '${filled} repas remplis sur ${total} — pas assez de recettes adaptées pour le reste';
	@override String get fillWeekNothing => 'Aucun repas vide à remplir';
	@override String get fillWeekNoRecipes => 'Aucune de vos recettes ne convient aux repas vides';
	@override String get copyWeek => 'Copier la semaine dernière';
	@override String get copyWeekHint => 'Copie les plats d\'un menu précédent dans les repas vides';
	@override String get copyWeekPick => 'Copier depuis quel menu ?';
	@override String copyWeekDone({required Object count, required Object name}) => '${count} repas copiés depuis « ${name} »';
	@override String get copyWeekNothing => 'Aucun repas vide où copier';
	@override String get copyWeekNoSource => 'Aucun menu précédent avec des plats à copier';
	@override String get clearDay => 'Vider la journée';
	@override String get dayCleared => 'Les plats de la journée ont été retirés';
	@override String get mealRemoved => 'Repas supprimé';
	@override String get dishRemoved => 'Plat retiré';
	@override String get emptyWeek => 'Cette semaine est encore vide';
	@override String get emptyWeekHint => 'Remplissez-la avec vos recettes en un geste, ou copiez la semaine dernière';
	@override String get newPlan => 'Nouveau menu';
	@override String get planName => 'Nom du menu';
	@override String get addMeal => 'Ajouter un repas';
	@override String get mealName => 'Nom du repas';
	@override String get addItem => 'Ajouter un élément';
	@override String get pickRecipe => 'Choisir une recette';
	@override String get quickEntry => 'Élément rapide';
	@override String get noPlans => 'Aucun menu pour l\'instant. Créez votre premier !';
	@override String get addMealHint => 'Choisissez une recette ou ajoutez un élément rapide';
	@override String get breakfast => 'Petit-déjeuner';
	@override String get lunch => 'Déjeuner';
	@override String get dinner => 'Dîner';
	@override String get morningSnack => 'Collation du matin';
	@override String get afternoonSnack => 'Collation de l\'après-midi';
	@override String get eveningSnack => 'Collation du soir';
	@override String get template => 'Modèle de départ';
	@override String get templateFree => 'Commencer à vide';
	@override String get templateThree => '3 repas';
	@override String get templateSix => '6 repas';
	@override String get templateFreeHint => 'Un menu vide — ajoutez les repas vous-même';
	@override String get templateThreeHint => 'Petit-déjeuner, déjeuner et dîner chaque jour';
	@override String get templateSixHint => '3 repas principaux et des collations chaque jour';
	@override String get nameRequired => 'Donnez un nom au menu';
	@override String get products => 'Produits';
	@override String get addProduct => 'Ajouter un produit';
	@override String get productName => 'Nom du produit';
	@override String get noProducts => 'Sans produits, l\'élément rejoint la liste de courses comme une seule ligne à son nom';
	@override String get itemName => 'Nom de l\'élément';
	@override String get editItem => 'Modifier l\'élément';
	@override String get planOptions => 'Options du plan';
	@override String get deletePlan => 'Supprimer le plan';
	@override String deletePlanConfirm({required Object name}) => 'Supprimer le plan « ${name} » ? Ses repas seront supprimés aussi.';
	@override String leavePlanConfirm({required Object name}) => 'Quitter le plan partagé « ${name} » ? Il sera retiré de votre liste.';
	@override String get planDeleted => 'Plan supprimé';
}

// Path: groceryList
class _Translations$groceryList$fr extends Translations$groceryList$he {
	_Translations$groceryList$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Liste de courses';
	@override String get voiceAdd => 'Dicter les articles';
	@override String get voiceListening => 'À l\'écoute… ex. : lait, œufs et deux paquets de pain';
	@override String voiceHeard({required Object count}) => '${count} articles entendus — retirez-en avant d\'ajouter';
	@override String voiceAddAll({required Object count}) => 'Ajouter ${count} articles';
	@override String get voiceNothing => 'Aucun article compris, réessayez';
	@override String get voiceUnavailable => 'La reconnaissance vocale n\'est pas disponible sur cet appareil';
	@override String itemsAdded({required Object count}) => '${count} articles ajoutés';
	@override String get boughtAll => 'Tout acheté';
	@override String boughtAllDone({required Object count}) => '${count} articles cochés';
	@override String get itemRemoved => 'Article supprimé';
	@override String checkedDeleted({required Object count}) => '${count} articles supprimés';
	@override String listDeletedUndo({required Object name}) => 'Liste « ${name} » supprimée';
	@override String get aisleSort => 'Par rayon';
	@override String get aisleProduce => 'Fruits et légumes';
	@override String get aisleDairy => 'Crèmerie et œufs';
	@override String get aisleBakery => 'Boulangerie';
	@override String get aisleMeat => 'Viande et poisson';
	@override String get aisleDryGoods => 'Épicerie';
	@override String get aisleFrozen => 'Surgelés';
	@override String get aisleCleaning => 'Entretien et maison';
	@override String get aisleOther => 'Divers';
	@override String get aggregated => 'Regroupée à partir de tous les menus actifs';
	@override String get addItem => 'Nouvel élément';
	@override String get category => 'Catégorie';
	@override String get breakdownTitle => 'Origine des quantités';
	@override String get collectionProgress => 'Progression de la collecte';
	@override String itemsCollected({required Object collected, required Object total}) => '${collected} sur ${total} articles collectés';
	@override String get adjustAmounts => 'Ajuster les quantités';
	@override String get buffer => 'Quantité supplémentaire';
	@override String get share => 'Partager la liste';
	@override String get empty => 'La liste est vide pour le moment';
	@override String get uncheckedSection => 'À collecter';
	@override String get checkedSection => 'Collectés';
	@override String get selectAll => 'Tout sélectionner';
	@override String get clearAll => 'Tout désélectionner';
	@override String get deleteChecked => 'Supprimer les collectés';
	@override String get amount => 'Quantité';
	@override String get unit => 'Unité';
	@override String get lastSource => 'Au moins une source doit rester';
	@override String get itemName => 'Nom de l\'article';
	@override String get planFilter => 'Tous les menus';
	@override String get choosePlans => 'Choisir les menus';
	@override String plansSelected({required Object count}) => '${count} menus sélectionnés';
	@override String get onePlanSelected => 'Un menu sélectionné';
	@override String get noPlansToPick => 'Aucun menu à choisir pour l\'instant';
	@override String get allPlansHint => 'Agrégé depuis tous les menus';
	@override String get selectPlansTitle => 'Quels menus alimentent cette liste ?';
	@override String get applySelection => 'Mettre à jour';
	@override String get selectAllPlans => 'Tous les menus';
	@override String get myLists => 'Mes listes';
	@override String listsCount({required Object count}) => '${count} listes';
	@override String get oneList => 'Une liste';
	@override String get newList => 'Nouvelle liste';
	@override String get newListTitle => 'Nouvelle liste de courses';
	@override String get listName => 'Nom de la liste';
	@override String get defaultListName => 'Liste de courses';
	@override String get fromPlans => 'Depuis les menus';
	@override String get fromPlansHint => 'Regroupe les recettes de vos menus';
	@override String get fromRecipe => 'Depuis une recette';
	@override String get fromRecipeHint => 'Les ingrédients d’une seule recette';
	@override String get emptyList => 'Liste vide';
	@override String get emptyListHint => 'Vous ajoutez les articles vous-même';
	@override String get sourcePlans => 'Depuis les menus';
	@override String sourceRecipe({required Object title}) => 'Depuis la recette « ${title} »';
	@override String get sourceManual => 'Liste manuelle';
	@override String get renameList => 'Renommer la liste';
	@override String get deleteList => 'Supprimer la liste';
	@override String deleteListConfirm({required Object name}) => '« ${name} » et tous ses articles seront supprimés.';
	@override String progress({required Object checked, required Object total}) => '${checked}/${total}';
	@override String get servings => 'Portions';
	@override String get timesOver => 'Quantité';
	@override String scaleValue({required Object value}) => '×${value}';
	@override String get rebuildFromRecipe => 'Reconstruire depuis la recette';
	@override String get createFromRecipe => 'Créer une liste de courses';
	@override String get createList => 'Créer la liste';
	@override String get recipeListTitle => 'Liste de courses depuis une recette';
	@override String get recipeListHint => 'Les ingrédients de la recette, selon la quantité préparée';
	@override String listCreated({required Object name}) => 'La liste « ${name} » a été créée';
	@override String get openList => 'Ouvrir la liste';
	@override String get stayHere => 'Rester ici';
	@override String get noIngredients => 'Cette recette n’a aucun ingrédient à acheter';
	@override String get addFirstItem => 'Ajouter un article';
	@override String leaveListConfirm({required Object name}) => 'Quitter la liste partagée « ${name} » ? Elle sera retirée de vos listes.';
}

// Path: receipt
class _Translations$receipt$fr extends Translations$receipt$he {
	_Translations$receipt$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scanner un ticket';
	@override String get subtitle => 'Photographiez un ticket ou importez un PDF, les prix sont gardés pour votre liste de courses';
	@override String get camera => 'Photographier le ticket';
	@override String get cameraHint => 'Ticket long ? Prenez plusieurs photos, nous les fusionnons';
	@override String get gallery => 'Choisir dans la galerie';
	@override String get pdf => 'Fichier PDF';
	@override String get addPhoto => 'Autre photo';
	@override String get scan => 'Scanner';
	@override String get scanning => 'Lecture du ticket…';
	@override String pagesCount({required Object count}) => '${count} photos';
	@override String get scanFailed => 'Impossible de lire le ticket. Essayez une photo plus nette ou un PDF.';
	@override String get deleteFailed => 'Suppression impossible. Vérifiez la connexion et réessayez.';
	@override String get renameFailed => 'Impossible de renommer le magasin. Vérifiez la connexion et réessayez.';
	@override String get reviewTitle => 'Ce qui a été lu';
	@override String get reviewSubtitle => 'Corrigez les noms et les prix avant d’enregistrer';
	@override String get store => 'Magasin';
	@override String get date => 'Date';
	@override String get receiptTotal => 'Total du ticket';
	@override String get itemsTotal => 'Total des produits lus';
	@override String get captured => 'Produits lus';
	@override String capturedCount({required Object count}) => '${count} produits';
	@override String get unreadable => 'Non lu';
	@override String get unreadableHint => 'Notes sur les lignes illisibles. Ajoutez-les à la main ci-dessous si besoin.';
	@override String get addLine => 'Ajouter un produit';
	@override String get itemName => 'Nom du produit';
	@override String get price => 'Prix unitaire';
	@override String get quantity => 'Quantité';
	@override String get removeLine => 'Supprimer la ligne';
	@override String get shareToggle => 'Partager les prix avec la communauté';
	@override String get shareHint => 'Noms de produits et prix seulement. Ni le magasin, ni la date, ni qui a payé.';
	@override String get save => 'Enregistrer les prix';
	@override String saved({required Object count}) => '${count} prix enregistrés';
	@override String savedShared({required Object count}) => '${count} prix enregistrés et partagés';
	@override String savedShareQuota({required Object count}) => '${count} prix enregistrés. Vous avez atteint la limite de partage du jour, ils n\'ont donc pas été partagés';
	@override String savedShareFailed({required Object count}) => '${count} prix enregistrés. Le partage avec la communauté a échoué';
	@override String get pdfTooLarge => 'Ce PDF est trop volumineux. La limite est de 10 Mo.';
	@override String get nothingToSave => 'Aucun produit à enregistrer';
	@override String get estimated => 'Estimation d’après vos données';
	@override String get estimatedTotal => 'Coût estimé';
	@override String get noData => 'Pas de données';
	@override String get fromReceipt => 'De votre ticket';
	@override String get fromCommunity => 'Médiane de la communauté';
	@override String unpriced({required Object count}) => '${count} articles sans prix';
	@override String get priceBook => 'Mes prix';
	@override String get priceBookEmpty => 'Aucun ticket scanné pour l’instant. Scannez le premier pour voir ce que coûtent les courses.';
	@override String get deleteRecord => 'Supprimer le prix';
	@override String get cameraGuide => 'Placez le ticket dans le cadre';
	@override String get cameraHold => 'Ne bougez plus…';
	@override String get cameraCaptured => 'Capturé !';
	@override String get cameraUnavailable => 'Pas d’accès à la caméra';
	@override String get perUnit => 'l’unité';
	@override String get perKg => 'le kg';
	@override String get perLiter => 'le litre';
	@override String printedAs({required Object name}) => 'Imprimé : ${name}';
	@override String get receipts => 'Tickets';
	@override String get prices => 'Prix';
	@override String get sortBy => 'Trier';
	@override String get sortDate => 'Date';
	@override String get sortStore => 'Magasin';
	@override String get sortTotal => 'Montant';
	@override String get sortName => 'Nom';
	@override String get noReceipts => 'Aucun ticket enregistré';
	@override String get noPrices => 'Aucun prix enregistré';
	@override String get deleteReceipt => 'Supprimer le ticket';
	@override String get deleteReceiptBody => 'Le ticket et tous les prix lus dessus seront supprimés.';
	@override String get addPrice => 'Ajouter un prix';
	@override String get addPriceHint => 'Sans ticket : un prix payé ou connu';
	@override String get manualSource => 'Saisi à la main';
	@override String get lastPaid => 'Dernier prix payé';
	@override String get priceSaved => 'Prix enregistré';
	@override String itemsInReceipt({required Object count}) => '${count} produits';
	@override String get search => 'Rechercher un produit';
	@override String get viewImage => 'Image du ticket';
	@override String get noImage => 'Aucune image gardée pour ce ticket';
	@override String get pdfFile => 'Ticket issu d’un PDF';
	@override String get filter => 'Filtrer';
	@override String get filterAll => 'Tout';
	@override String get periodAll => 'Toute la période';
	@override String get period30 => '30 jours';
	@override String get period90 => '90 jours';
	@override String get sourceReceipt => 'Des tickets';
	@override String get sourceManual => 'Saisis à la main';
	@override String get deleteProduct => 'Supprimer le produit';
	@override String get deleteProductBody => 'Tous les prix enregistrés pour ce produit seront supprimés.';
	@override String get pickFromPrices => 'Choisir dans mes prix';
	@override String get pickerTitle => 'Mes produits';
	@override String existingPrice({required Object price}) => 'Déjà connu : ${price}';
	@override String get keepNew => 'Nouveau prix';
	@override String get keepOld => 'Ancien prix';
	@override String get keepAverage => 'Moyenne';
	@override String get deleteReceiptOnly => 'Supprimer le ticket seulement';
	@override String get deleteReceiptOnlyHint => 'Les prix lus dessus restent';
	@override String get deleteReceiptAndPrices => 'Supprimer le ticket et ses prix';
	@override String get deleteAll => 'Supprimer tous les prix';
	@override String get deleteAllBody => 'Tous les prix, tickets et choix seront supprimés. Irréversible.';
	@override String get pricingTitle => 'Quel prix utiliser';
	@override String get pricingLatest => 'Le dernier';
	@override String get pricingAverage => 'Moyenne de tous';
	@override String get pricingStore => 'Par magasin';
	@override String get pricingReceipts => 'Tickets choisis';
	@override String pricingActive({required Object price}) => 'Utilisé : ${price}';
	@override String get history => 'Historique des prix';
	@override String get noStore => 'Sans magasin';
	@override String get pricingSaved => 'Choix enregistré';
	@override String get renameStore => 'Renommer le magasin';
	@override String get storeName => 'Nom du magasin';
	@override String get allStores => 'Tous les magasins';
	@override String get applyFilters => 'Appliquer';
	@override String get clearFilters => 'Effacer';
}

// Path: unit
class _Translations$unit$fr extends Translations$unit$he {
	_Translations$unit$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get gram => 'g';
	@override String get kilogram => 'kg';
	@override String get milliliter => 'ml';
	@override String get liter => 'L';
	@override String get teaspoon => 'c. à c.';
	@override String get tablespoon => 'c. à s.';
	@override String get cup => 'tasse';
	@override String get unit => 'unité';
	@override String get pinch => 'pincée';
	@override String get unspecified => '—';
}

// Path: image
class _Translations$image$fr extends Translations$image$he {
	_Translations$image$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get add => 'Ajouter une photo';
	@override String get change => 'Changer la photo';
	@override String get gallery => 'Choisir dans la galerie';
	@override String get camera => 'Prendre une photo';
	@override String get remove => 'Supprimer la photo';
	@override String get generate => 'Créer avec l’IA';
	@override String get generating => 'Création de l’image… cela prend quelques secondes';
	@override String get generateFailed => 'La création de l’image a échoué, réessayez';
	@override String get coverTitle => 'Quelle couverture créer ?';
	@override String get coverHint => 'Choisissez une catégorie, écrivez quelque chose, ou les deux';
	@override String get coverFreeText => 'Texte libre, ex. : burgers';
	@override String get coverRequired => 'Choisissez une catégorie ou écrivez quelque chose';
	@override String get coverGenerate => 'Créer la couverture';
	@override String get themeKids => 'Enfants';
	@override String get themeHealthy => 'Sain';
	@override String get themeIndulgent => 'Gourmand';
	@override String get themeSweets => 'Desserts et pâtisserie';
	@override String get themeMeat => 'Viandes et grill';
	@override String get themeVegan => 'Végan';
	@override String get themeHolidays => 'Fêtes';
	@override String get themeQuick => 'Rapide et simple';
	@override String get webSearch => 'Rechercher sur Google Images';
	@override String get webSearchTitle => 'Recherche d’image';
	@override String get webSearchHint => 'Que chercher ? ex. kubbeh à la betterave';
	@override String get webSearchEmpty => 'Aucune image trouvée, essayez d’autres mots';
	@override String get webSearchFailed => 'La recherche a échoué, réessayez';
	@override String get webSearchQuota => 'Vous avez atteint la limite de recherches d\'images pour aujourd\'hui. Réessayez demain';
	@override String get webSearchUnavailable => 'La recherche d’images n’est pas disponible pour le moment';
	@override String get webSearchEnd => 'Ce sont tous les résultats';
	@override String get webSearchDownloadFailed => 'Impossible de télécharger cette image, essayez-en une autre';
}

// Path: nav
class _Translations$nav$fr extends Translations$nav$he {
	_Translations$nav$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get library => 'Livres';
	@override String get recipes => 'Recettes';
	@override String get mealPlan => 'Repas';
	@override String get groceries => 'Courses';
	@override String get settings => 'Réglages';
	@override String get community => 'Communauté';
}

// Path: update
class _Translations$update$fr extends Translations$update$he {
	_Translations$update$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get forcedTitle => 'Mise à jour requise';
	@override String get forcedBody => 'Cette version d’EasyPlate n’est plus prise en charge. Mettez l’application à jour pour continuer.';
	@override String get optionalTitle => 'Une nouvelle version est disponible';
	@override String get optionalBody => 'Mettez à jour pour profiter des dernières améliorations.';
	@override String get updateNow => 'Mettre à jour';
	@override String get later => 'Ignorer';
}

// Path: ads
class _Translations$ads$fr extends Translations$ads$he {
	_Translations$ads$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get badge => 'Publicité';
	@override String freeViewsLeft({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Il vous reste ${count} recette gratuite aujourd\'hui',
		other: 'Il vous reste ${count} recettes gratuites aujourd\'hui',
	);
	@override String rewardedViewsLeft({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Il reste ${count} ouverture avec une courte vidéo aujourd\'hui',
		other: 'Il reste ${count} ouvertures avec une courte vidéo aujourd\'hui',
	);
	@override String get sharedQuotaReached => 'Vous avez atteint la limite quotidienne de recettes partagées. Elle se réinitialise demain !';
	@override String get unlockRecipeTitle => 'Débloquer une recette partagée';
	@override String unlockRecipeMessage({required Object count}) => 'Regardez une courte vidéo pour débloquer cette recette (${count} restantes aujourd\'hui)';
	@override String aiQuotaLeft({required Object remaining, required Object total}) => 'Il vous reste ${remaining}/${total} extractions IA aujourd\'hui';
	@override String get aiQuotaReached => 'Vous avez atteint la limite quotidienne d\'extractions IA. Elle rouvre demain !';
	@override String aiQuotaWeekLeft({required Object remaining, required Object total}) => 'cette semaine : ${remaining}/${total}';
	@override String aiWeeklyQuotaReached({required Object n}) => 'Vous avez utilisé les ${n} extractions IA de la semaine. Elles se renouvellent dimanche. Premium n’a pas de limite hebdomadaire.';
	@override String get aiLockedHint => 'L\'extraction depuis un lien nécessite de regarder une courte vidéo';
	@override String get unlockAiTitle => 'Extraire une recette avec l\'IA';
	@override String unlockAiMessage({required Object count}) => 'Regardez une courte vidéo pour extraire la recette du lien (${count} restantes aujourd\'hui)';
	@override String get watchVideo => 'Regarder la vidéo';
	@override String get parseWithVideo => 'Regarder une vidéo et analyser';
	@override String get blockedForToday => 'Bloqué pour aujourd\'hui';
	@override String get loadingVideo => 'Chargement de la vidéo...';
	@override String get videoNotCompleted => 'La vidéo n\'a pas été terminée, la recette reste verrouillée';
	@override String get videoUnavailable => 'Aucune vidéo disponible pour le moment, réessayez dans un instant';
}

// Path: premium
class _Translations$premium$fr extends Translations$premium$he {
	_Translations$premium$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'EasyPlate Premium';
	@override String get headline => 'Sans publicité, plus d’IA';
	@override String get subtitle => 'Tout ce qu\'EasyPlate sait faire, avec bien plus d’IA chaque jour.';
	@override String get benefitNoAds => 'Aucune publicité dans les fils de la communauté';
	@override String get benefitShared => 'Recettes partagées sans limite quotidienne';
	@override String benefitAi({required Object count}) => 'Extraction de recettes par IA depuis n’importe quel lien, jusqu’à ${count} par jour';
	@override String get periodWeekly => 'Hebdomadaire';
	@override String get periodMonthly => 'Mensuel';
	@override String get periodTwoMonth => 'Tous les 2 mois';
	@override String get periodThreeMonth => 'Trimestriel';
	@override String get periodSixMonth => 'Tous les 6 mois';
	@override String get periodAnnual => 'Annuel';
	@override String get periodLifetime => 'À vie';
	@override String get bestValue => 'Meilleure offre';
	@override String subscribeFor({required Object price}) => 'S\'abonner pour ${price}';
	@override String buyFor({required Object price}) => 'Acheter pour ${price}';
	@override String get restore => 'Restaurer les achats';
	@override String get restored => 'Votre abonnement a été restauré';
	@override String get nothingToRestore => 'Aucun achat à restaurer';
	@override String get activeTitle => 'Premium actif';
	@override String get activeBody => 'Merci ! Les publicités et les limites quotidiennes sont désactivées sur ce compte.';
	@override String get manage => 'Gérer l’abonnement';
	@override String get cancel => 'Annuler l’abonnement';
	@override String get cancelNote => 'L’annulation désactive le renouvellement automatique. Premium reste actif jusqu’à la fin de la période déjà payée. Aucun remboursement.';
	@override String get unavailable => 'Les abonnements ne sont pas disponibles pour le moment. Réessayez plus tard.';
	@override String get purchaseFailed => 'L\'achat n\'a pas abouti';
	@override String get purchased => 'Bienvenue dans Premium !';
	@override String get legal => 'L\'abonnement se renouvelle automatiquement à la fin de chaque période, sauf annulation au moins 24 heures avant son terme. Le paiement est prélevé sur votre compte de la boutique et peut être géré ou annulé dans ses réglages.';
	@override String get terms => 'Conditions d\'utilisation';
	@override String get privacy => 'Politique de confidentialité';
	@override String startFor({required Object price}) => 'Commencer à ${price}';
	@override String get startFree => 'Commencer gratuitement';
	@override String get free => 'Gratuit';
	@override String introDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'le premier jour',
		other: 'les ${n} premiers jours',
	);
	@override String introWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'la première semaine',
		other: 'les ${n} premières semaines',
	);
	@override String introMonths({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'le premier mois',
		other: 'les ${n} premiers mois',
	);
	@override String introYears({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'la première année',
		other: 'les ${n} premières années',
	);
	@override String introPaidTerms({required Object price, required Object span, required Object then}) => '${price} ${span}, puis ${then}. Le prix change automatiquement.';
	@override String introFreeTerms({required Object span, required Object then}) => 'Gratuit ${span}, puis ${then}. La facturation démarre automatiquement.';
	@override String get redeem => 'J\'ai un code promo';
	@override String get redeemTitle => 'Code promo';
	@override String get redeemHint => 'Saisissez le code reçu';
	@override String get redeemConfirm => 'Utiliser dans la boutique';
	@override String get perWeekly => 'par semaine';
	@override String get perMonthly => 'par mois';
	@override String get perTwoMonth => 'tous les 2 mois';
	@override String get perThreeMonth => 'tous les 3 mois';
	@override String get perSixMonth => 'tous les 6 mois';
	@override String get perAnnual => 'par an';
	@override String get tierPro => 'Pro';
	@override String get tierDuo => 'Pro Duo';
	@override String get tierFamily => 'Pro Family';
	@override String get tierProHint => 'Un compte';
	@override String get tierDuoHint => '2 comptes, tout synchronisé';
	@override String get tierFamilyHint => 'Jusqu’à 6 comptes, tout synchronisé';
	@override String benefitHousehold({required Object n}) => 'Compte partagé pour ${n} personnes : recettes, plans et listes synchronisés';
	@override String get switchTitle => 'Changer de formule';
	@override String get switchHint => 'Passez à une autre formule à tout moment. Le changement est immédiat et le temps restant sur votre formule actuelle est crédité.';
	@override String get switchInherited => 'Votre formule vient de votre foyer. Seule la personne qui paie le foyer peut la changer.';
	@override String get currentPlan => 'Votre formule';
	@override String switchTo({required Object price}) => 'Changer pour ${price}';
	@override String get switched => 'Formule modifiée';
	@override String get webRow => 'Passer à Premium ou gérer sur le site';
	@override String get webRowHint => 'Carte, Apple Pay ou Google Pay, sans commission de store';
	@override String get webManagedTitle => 'Votre abonnement a été acheté sur le site';
	@override String get webManagedBody => 'Changer de formule, annuler ou modifier le moyen de paiement se fait depuis votre compte sur le site.';
	@override String get otherStoreBody => 'Votre forfait a été acheté dans l\'autre boutique d\'applications (App Store ou Google Play). Le changement ou la résiliation se fait là-bas.';
	@override String get paymentPending => 'Votre paiement est en attente. Premium s\'activera tout seul une fois validé, inutile d\'acheter à nouveau.';
	@override String get webOpen => 'Ouvrir le site';
	@override String get webLinkFailed => 'Impossible d’ouvrir le site. Réessayez.';
}

// Path: upsell
class _Translations$upsell$fr extends Translations$upsell$he {
	_Translations$upsell$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get channelName => 'Offres Premium';
	@override String get nudge1Title => 'Votre essai gratuit de Premium vous attend';
	@override String get nudge1Body => 'Sans pub, plus d’IA chaque jour et tous les outils verrouillés. Résiliable à tout moment.';
	@override String get nudge3Title => 'On cuisine quoi cette semaine ?';
	@override String get nudge3Body => 'Avec Premium, ajoutez une recette depuis un lien, une vidéo ou un fichier sans attendre de pub. Essayez gratuitement.';
	@override String get nudge5Title => 'Votre essai gratuit est toujours ouvert';
	@override String get nudge5Body => 'Essayez Premium gratuitement, sans engagement. Résiliation en un geste dans les réglages du store.';
	@override String get abandonedTitle => 'Encore en réflexion ?';
	@override String get abandonedBody => 'Premium vous attend toujours : sans pub et plus d’IA chaque jour. Résiliable à tout moment dans les réglages du store.';
	@override String get quotaPremium => 'Premium : sans vidéos, sans attente';
	@override String get quotaSpentTitle => 'Le quota du jour est épuisé';
	@override String get quotaSpentPitch => 'Premium vous donne plus chaque jour, sans vidéos ni pubs.';
	@override String get quotaSpentConfirm => 'Essayer Premium';
	@override String get notNow => 'Pas maintenant';
	@override String get seePlans => 'Voir Premium';
	@override String get tryFree => 'Essayer gratuitement';
	@override String tryFreeDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Essayer 1 jour gratuit',
		other: 'Essayer ${n} jours gratuits',
	);
	@override String momentTitle({required Object n}) => 'Déjà ${n} recettes enregistrées !';
	@override String momentBody({required Object count}) => 'Avec Premium : jusqu’à ${count} analyses IA par jour sans vidéos, sans pub, et tous les outils verrouillés en compte gratuit.';
	@override String get headlineB => 'Cuisinez plus, cherchez moins';
	@override String get headlineC => 'Votre cuisine, niveau supérieur';
	@override String get colFree => 'Gratuit';
	@override String get colPremium => 'Premium';
	@override String get rowAi => 'Analyses IA de recettes';
	@override String perDayWithVideo({required Object n}) => '${n} par jour, avec une vidéo';
	@override String perDayAndWeekWithVideo({required Object n, required Object w}) => '${n} par jour, jusqu’à ${w} par semaine, avec une vidéo';
	@override String perDay({required Object n}) => 'Jusqu’à ${n} par jour';
	@override String get none => '—';
	@override String get rowAds => 'Publicités';
	@override String get adsYes => 'Oui';
	@override String get adsNo => 'Aucune';
	@override String get rowShared => 'Recettes de la communauté';
	@override String sharedFree({required Object n, required Object m}) => '${n} par jour + ${m} avec une vidéo';
	@override String get noDailyLimit => 'Sans limite quotidienne';
	@override String get cancelAnytime => 'Sans engagement. Résiliable à tout moment dans les réglages du store.';
	@override String get continueFree => 'Continuer gratuitement';
}

// Path: walkthrough
class _Translations$walkthrough$fr extends Translations$walkthrough$he {
	_Translations$walkthrough$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Guide';
	@override String get start => 'Lancer le guide';
	@override String get startHint => 'Une visite guidée de toutes les fonctions de l\'application, pas à pas';
	@override String get startFull => 'Lancer la visite complète';
	@override String get focused => 'Afficher l\'aide ciblée';
	@override String get next => 'Suivant';
	@override String get finish => 'Terminer';
	@override String get skipStep => 'Passer l\'étape';
	@override String get close => 'Fermer le guide';
	@override String stepOf({required Object current, required Object total}) => 'Étape ${current} sur ${total}';
	@override String get tapHint => 'Touchez la zone en surbrillance ou « Suivant »';
	@override String get bookTitle => 'Guide EasyPlate';
	@override String get bookSubtitle => 'Tout ce que l\'application sait faire, chapitre par chapitre. Les exemples de ce livre ne sont jamais enregistrés ; la visite en direct fait les vraies actions, avec les champs déjà remplis.';
	@override String get contents => 'Sommaire';
	@override String chapter({required Object number}) => 'Chapitre ${number}';
	@override String get backToContents => 'Retour au sommaire';
	@override String get stepsTitle => 'Les étapes';
	@override String get welcomeTitle => 'Bienvenue sur EasyPlate';
	@override String get welcomeBody => 'Parcourons ensemble les actions principales et faisons-les vraiment : les champs sont déjà remplis pour vous. Sautez une étape, ou fermez et recommencez depuis l\'écran d\'assistance.';
	@override late final _Translations$walkthrough$topics$fr topics = _Translations$walkthrough$topics$fr._(_root);
	@override late final _Translations$walkthrough$demo$fr demo = _Translations$walkthrough$demo$fr._(_root);
	@override String get demoRecipes => 'Recettes d\'exemple';
	@override String get demoRecipesHint => 'Voici à quoi ressemblent les recettes dans l\'application. Touchez-en une pour voir sa page complète : temps, thèmes, allergènes, ingrédients et étapes.';
	@override String get demoBooks => 'Livres d\'exemple';
	@override String get demoBooksHint => 'Voici à quoi ressemble un livre de recettes. Touchez-en un pour l\'ouvrir, tourner ses pages et naviguer depuis le sommaire.';
	@override String get demoOnly => 'Exemple seulement, rien n\'est enregistré';
}

// Path: whatsNew
class _Translations$whatsNew$fr extends Translations$whatsNew$he {
	_Translations$whatsNew$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nouveautés d\'EasyPlate';
	@override String pageOf({required Object current, required Object total}) => '${current} sur ${total}';
	@override String releasedIn({required Object version}) => 'Version ${version}';
	@override String get next => 'Suivant';
	@override String get gotIt => 'Compris';
	@override String get tryIt => 'Essayer';
	@override String get close => 'Fermer';
	@override String get premiumTag => 'Premium';
	@override String get supportTitle => 'Nouveautés';
	@override String get supportHint => 'Les nouveautés de la dernière version, page par page';
	@override String get nothingYet => 'Pas encore de nouveautés';
}

// Path: feedback
class _Translations$feedback$fr extends Translations$feedback$he {
	_Translations$feedback$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contacter le support';
	@override String get subtitle => 'Un bug, une idée, une question ? Choisissez un motif, écrivez-nous, et nous répondons ici même dans le chat.';
	@override String get reasonLabel => 'Motif';
	@override String get reasonHint => 'Choisir un motif…';
	@override late final _Translations$feedback$reasons$fr reasons = _Translations$feedback$reasons$fr._(_root);
	@override String get messageLabel => 'Message';
	@override String get messageHint => 'Dites-nous ce qui s\'est passé ou ce que vous souhaitez…';
	@override String get send => 'Envoyer';
	@override String get sent => 'Merci ! Votre message est envoyé, nous répondrons bientôt.';
	@override String get failed => 'L\'envoi a échoué, réessayez plus tard';
	@override String get myConversations => 'Mes conversations';
	@override String get noConversations => 'Pas encore de conversation';
	@override String get chatTitle => 'Chat avec le support';
	@override String get team => 'Équipe EasyPlate';
	@override String get you => 'Vous';
	@override String get replyHint => 'Écrire une réponse…';
	@override String get waitingForReply => 'Message bien reçu, nous vous répondrons ici.';
	@override String get viaShefi => 'via Shefi';
	@override String get details => 'Détails';
	@override String get conversationGone => 'Cette conversation n\'existe plus';
	@override String get admin => 'Boîte de retours';
	@override String get all => 'Tout';
	@override String get bugs => 'Bugs';
	@override String get suggestions => 'Suggestions';
	@override String get none => 'Aucun message';
	@override String version({required Object version}) => 'Version ${version}';
	@override String get notAllowed => 'Cet écran est réservé à l\'administrateur';
	@override String userWrote({required Object date}) => 'Utilisateur · ${date}';
	@override String get bug => 'Bug';
	@override String get suggestion => 'Suggestion';
	@override String get closedNotice => 'L\'équipe a clos cette conversation. Vous pouvez la lire mais plus y écrire ; ouvrez-en une nouvelle pour un autre sujet.';
	@override String get threadFull => 'Cette conversation est pleine. Ouvrez-en une nouvelle pour continuer à écrire.';
	@override String closedConversations({required Object n}) => 'Conversations closes (${n})';
	@override String get noOpenConversations => 'Aucune conversation ouverte';
	@override String get closedTag => 'Close';
	@override String get dailyLimit => 'Vous avez atteint la limite quotidienne de nouveaux messages au support. Réessayez demain, ou écrivez dans une conversation déjà ouverte.';
}

// Path: adminBilling
class _Translations$adminBilling$fr extends Translations$adminBilling$he {
	_Translations$adminBilling$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Utilisateurs';
	@override String get all => 'Tous';
	@override String get paying => 'Payants';
	@override String get problems => 'Problèmes';
	@override String get searchHint => 'Rechercher par nom, e-mail, téléphone ou uid';
	@override String get none => 'Aucun compte à afficher';
	@override String get premium => 'Premium';
	@override String get free => 'Gratuit';
	@override String untilDate({required Object date}) => 'Jusqu\'au ${date}';
	@override String get adminLocked => 'Défini par l\'admin';
	@override String get viaRevenueCat => 'Via RevenueCat';
	@override String get sandbox => 'Sandbox';
	@override String lastEvent({required Object type, required Object date}) => '${type} · ${date}';
	@override String product({required Object id}) => 'Produit : ${id}';
	@override String eventsCount({required Object count}) => '${count} événements';
	@override String get grant => 'Accorder premium';
	@override String get revoke => 'Retirer premium';
	@override String get release => 'Rendre à RevenueCat';
	@override String get releaseHint => 'Défini à la main : le prochain événement RevenueCat est ignoré jusqu\'à la libération.';
	@override String get granted => 'Premium accordé';
	@override String get revoked => 'Premium retiré';
	@override String get released => 'De nouveau géré par RevenueCat';
	@override String revokeConfirm({required Object name}) => 'Retirer premium à ${name} ?';
	@override String get problemPaidNotPremium => 'A payé, mais le compte n\'est pas premium';
	@override String get problemNoEntitlement => 'Un achat est arrivé sans l\'entitlement (produit non rattaché dans RevenueCat)';
	@override String get orphanTitle => 'Achats sans compte';
	@override String get orphanBody => 'Reçus arrivés sous un identifiant RevenueCat anonyme, sans utilisateur à débloquer';
	@override String summary({required Object premium, required Object problems, required Object total}) => '${premium} premium · ${problems} problèmes · ${total} comptes';
	@override String get noEntitlementTag => 'Sans entitlement';
}

// Path: adminDashboard
class _Translations$adminDashboard$fr extends Translations$adminDashboard$he {
	_Translations$adminDashboard$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tableau de bord';
	@override String get tabDashboard => 'Tableau';
	@override String get tabSubscriptions => 'Utilisateurs';
	@override String get tabTickets => 'Messages';
	@override String get rangeToday => 'Aujourd\'hui';
	@override String get rangeMonth => '30 jours';
	@override String get rangeAll => 'Tout';
	@override String get aiCost => 'Coût IA';
	@override String get aiCostHint => 'jetons × tarifs';
	@override String get revenue => 'Revenus';
	@override String get revenueNone => 'Aucun paiement sur la période';
	@override String sandboxNote({required Object count}) => '${count} paiements sandbox non comptés';
	@override String paymentsCount({required Object count}) => '${count} paiements';
	@override String get aiCalls => 'Appels IA';
	@override String cacheSaved({required Object count}) => '${count} depuis le cache (gratuit)';
	@override String errorsCount({required Object count}) => '${count} erreurs';
	@override String get tokens => 'Jetons';
	@override String tokensHint({required Object input, required Object output}) => 'entrée ${input} · sortie ${output}';
	@override String get usersTotal => 'Utilisateurs';
	@override String newUsers({required Object count}) => '${count} nouveaux';
	@override String disabledCount({required Object count}) => '${count} bloqués';
	@override String get premiumUsers => 'Payants';
	@override String freeCount({required Object count}) => '${count} gratuits';
	@override String get freeUsers => 'Gratuits';
	@override String get activeUsers => 'Utilisateurs IA actifs';
	@override String get costPerUser => 'Coût par utilisateur actif';
	@override String get tickets => 'Messages';
	@override String unreadCount({required Object count}) => '${count} nouveaux';
	@override String get chartCost => 'Coût IA par jour';
	@override String get chartCalls => 'Appels IA par jour';
	@override String get chartSignups => 'Inscriptions par jour';
	@override String get chartPlatform => 'Utilisateurs par plateforme';
	@override String get chartPlan => 'Gratuit vs payant';
	@override String get chartKinds => 'Appels par fonction';
	@override String get chartModels => 'Coût par modèle';
	@override String get chartVersions => 'Versions de l\'application';
	@override String get platformIos => 'iOS';
	@override String get platformAndroid => 'Android';
	@override String get platformUnknown => 'Inconnu';
	@override String get noAiUsage => 'Aucune utilisation IA sur cette période';
	@override String get unknownModel => 'absent des tarifs';
	@override String get usersCost => 'Coût par utilisateur';
	@override String usersCount({required Object count}) => '${count} utilisateurs';
	@override String get searchUser => 'Rechercher par nom, e-mail ou uid';
	@override String showAll({required Object count}) => 'Afficher les ${count} utilisateurs';
	@override String callsCount({required Object count}) => '${count} appels';
	@override String get content => 'Contenu et communauté';
	@override String get sharedRecipes => 'Recettes partagées';
	@override String get forumPosts => 'Fils du forum';
	@override String get withPush => 'Appareils avec notifications';
	@override String get cacheEntries => 'Liens en cache';
	@override String get cacheHits => 'Hits du cache (appels économisés)';
	@override String get config => 'Configuration à distance';
	@override String get environment => 'Environnement';
	@override String get prod => 'Production';
	@override String get dev => 'Dev';
	@override String get adsEnabled => 'Publicités';
	@override String get adsFailOpen => 'Ouvrir sans publicité';
	@override String get on => 'Actif';
	@override String get off => 'Inactif';
	@override String get feedInterval => 'Intervalle des pubs';
	@override String get quotaSharedFree => 'Vues gratuites par jour';
	@override String get quotaSharedRewarded => 'Vues vidéo par jour';
	@override String get quotaAiRewarded => 'IA vidéo par jour';
	@override String get quotaAiRewardedWeekly => 'IA gratuite par semaine';
	@override String get quotaAiPremium => 'IA premium par jour';
	@override String get minVersion => 'Version minimale';
	@override String get latestVersion => 'Version en boutique';
	@override String get thisBuild => 'Cette version';
	@override String get pricing => 'Tarifs des jetons';
	@override String get pricingHint => 'Dollars US par million de jetons. Les valeurs par défaut sont une estimation — à mettre à jour d\'après les tarifs de Google.';
	@override String get editPricing => 'Modifier les tarifs';
	@override String get priceInput => 'Entrée';
	@override String get priceOutput => 'Sortie';
	@override String get priceCached => 'Entrée en cache';
	@override String get usdToIls => 'Taux USD/ILS';
	@override String get pricingSaved => 'Tarifs enregistrés';
	@override String loadedAt({required Object date}) => 'Mis à jour ${date}';
	@override String get kindText => 'Texte';
	@override String get kindUrl => 'Lien';
	@override String get kindSocial => 'Réseau social';
	@override String get kindSocialVideo => 'Vidéo (serveur)';
	@override String get kindVideo => 'Vidéo';
	@override String get kindSearch => 'Recherche';
	@override String get kindImage => 'Image';
	@override String get kindReceipt => 'Ticket de caisse';
	@override String get kindNutrition => 'Nutrition';
	@override String get kindRefine => 'Correction';
	@override String get kindGenerate => 'Génération';
	@override String get allTime => 'depuis toujours';
	@override String get recentCalls => 'Derniers appels';
	@override String get noCalls => 'Aucun appel';
	@override String get cacheHit => 'cache';
	@override String get statusOk => 'ok';
	@override String get pushTitle => 'Titre (facultatif)';
	@override String get pushBody => 'Message';
	@override String get send => 'Envoyer';
	@override String get blocked => 'Bloqués';
	@override String get disable => 'Bloquer le compte';
	@override String get enable => 'Débloquer';
	@override String get blockMessageHint => 'Ce que l\'utilisateur verra en essayant de se connecter';
	@override String get disabledDone => 'Compte bloqué';
	@override String get enabledDone => 'Blocage levé';
	@override String get deleteAccount => 'Supprimer le compte';
	@override String deleteAccountConfirm({required Object name}) => 'Supprimer ${name} définitivement ? L\'utilisateur, ses recettes, livres et menus seront effacés sans retour possible.';
	@override String get deleted => 'Compte supprimé';
	@override String get sendPush => 'Envoyer une notification';
	@override String get noPush => 'Cet appareil n\'a pas de jeton push — le message n\'apparaîtra que dans l\'écran des notifications';
	@override String get pushSent => 'Notification envoyée';
	@override String get sendPushAll => 'Notifier tous les utilisateurs';
	@override String broadcastConfirm({required Object count}) => 'Envoyer ce message aux ${count} utilisateurs ?';
	@override String broadcastDone({required Object items, required Object sent, required Object failed}) => 'Écrit dans ${items} boîtes · ${sent} envois réussis · ${failed} échoués';
	@override String platformTag({required Object platform, required Object version}) => '${platform} · v${version}';
	@override String lastSeen({required Object date}) => 'Vu le ${date}';
	@override String disabledSince({required Object message}) => 'Motif du blocage : ${message}';
	@override String get unread => 'Nouveaux';
	@override String get markAllRead => 'Tout lu';
	@override String get allRead => 'Tous les messages sont marqués lus';
	@override String get noUnread => 'Aucun nouveau message';
	@override String get deleteTicket => 'Supprimer le message';
	@override String deleteTicketConfirm({required Object name}) => 'Supprimer le message de ${name} ?';
	@override String get ticketDeleted => 'Message supprimé';
	@override String get reply => 'Répondre';
	@override String get replyHint => 'La réponse arrive dans les notifications de l\'utilisateur (et en push)';
	@override String get replySent => 'Réponse envoyée';
	@override String yourReply({required Object date}) => 'Votre réponse · ${date}';
	@override String get markRead => 'Marquer comme lu';
	@override String get markUnread => 'Marquer comme non lu';
	@override String get pricingSync => 'Synchroniser les prix depuis Google';
	@override String pricingSynced({required Object count}) => '${count} modèles mis à jour depuis le catalogue Google Cloud Billing';
	@override String pricingSyncFailed({required Object reason}) => 'Échec de la synchronisation : ${reason}';
	@override String pricingSourceCatalog({required Object date}) => 'Source : Google Cloud Billing (tarifs réels) · ${date}';
	@override String pricingSourceManual({required Object date}) => 'Source : saisi à la main · ${date}';
	@override String get pricingSourceDefaults => 'Estimation seulement — synchronisez pour récupérer les tarifs réels de Google';
	@override String get searchPrice => 'Recherche Google (grounding, \$ pour 1 000 requêtes)';
	@override String rateLine({required Object rate, required Object date}) => '${rate} · actualisé chaque semaine · ${date}';
	@override String searchesCount({required Object count}) => '${count} recherches';
	@override String get rangeCustom => 'Choisir';
	@override String customRange({required Object from, required Object to}) => '${from} – ${to} · toucher pour changer';
	@override String get priceImageOutput => 'Sortie image';
	@override String dataSince({required Object date}) => 'Données collectées depuis le ${date}. Les frais Google antérieurs n\'y figurent pas.';
	@override String grantTitle({required Object name}) => 'Premium pour ${name} — pour combien de temps ?';
	@override String get grantForever => 'Pour toujours (jusqu\'à révocation)';
	@override String get grantWeek => 'Une semaine';
	@override String get grantMonth => 'Un mois';
	@override String get grantYear => 'Un an';
	@override String get grantRange => 'Dates exactes';
	@override String grantedUntil({required Object date}) => 'Premium accordé jusqu\'au ${date}';
	@override String grantStarts({required Object date}) => 'Commence le ${date}';
	@override String cappedAccounts({required Object count}) => 'Seuls les ${count} premiers comptes sont affichés';
	@override String cappedEvents({required Object count}) => 'Seuls les ${count} premiers événements d\'achat sont affichés';
	@override String get chartActions => 'Ce qu\'ils ont fait avec l\'IA';
	@override String get whatTheyDid => 'Ce qu\'ils ont fait';
	@override late final _Translations$adminDashboard$actions$fr actions = _Translations$adminDashboard$actions$fr._(_root);
	@override late final _Translations$adminDashboard$subHistory$fr subHistory = _Translations$adminDashboard$subHistory$fr._(_root);
	@override late final _Translations$adminDashboard$osPlan$fr osPlan = _Translations$adminDashboard$osPlan$fr._(_root);
	@override String premiumSince({required Object date}) => 'Premium depuis le ${date}';
	@override String cancelledOn({required Object date}) => 'Résilié le ${date}';
	@override String get chartCategories => 'Par domaine';
	@override late final _Translations$adminDashboard$categories$fr categories = _Translations$adminDashboard$categories$fr._(_root);
}

// Path: assistant
class _Translations$assistant$fr extends Translations$assistant$he {
	_Translations$assistant$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Shefi';
	@override String get subtitle => 'Votre sous-chef : questions, planning, courses, cuisine';
	@override String get placeholder => 'Demandez ou dites-moi quoi faire…';
	@override String get send => 'Envoyer';
	@override String get thinking => 'Je réfléchis…';
	@override String working({required Object tool}) => 'En cours : ${tool}';
	@override String welcome({required Object name}) => 'Bonjour ${name} ! Je peux ajouter des courses, planifier votre semaine, importer des recettes depuis des liens, lancer le mode cuisine et plus. On fait quoi ?';
	@override String get error => 'Une erreur est survenue. Réessayez.';
	@override String get quotaReached => 'Le quota IA du jour est épuisé. Il se renouvelle demain.';
	@override String get premiumOnly => 'L\'assistant fait partie d\'EasyPlate Premium';
	@override String get unlock => 'Voir Premium';
	@override String get clear => 'Nouvelle conversation';
	@override String get openResult => 'Ouvrir';
	@override String get done => 'Fait';
	@override String get undone => 'Annulé';
	@override String get confirmTitle => 'Supprimer ?';
	@override String confirmBody({required Object what}) => '${what} sera supprimé.';
	@override String notFound({required Object name}) => 'Je n\'ai pas trouvé « ${name} ».';
	@override String get listTitle => 'Liste de courses';
	@override String addedItems({required Object count}) => '${count} articles ajoutés';
	@override String plannedMeal({required Object day, required Object slot}) => 'Prévu pour ${day} · ${slot}';
	@override String get recipeSaved => 'Recette enregistrée';
	@override String get cookStarted => 'Mode cuisine lancé';
	@override String timerSet({required Object n}) => 'Minuteur réglé pour l\'étape ${n}';
	@override String get prefSaved => 'Préférence enregistrée';
	@override String get needsPremium => 'Cela nécessite EasyPlate Premium.';
	@override String results({required Object count}) => '${count} résultats';
	@override late final _Translations$assistant$suggest$fr suggest = _Translations$assistant$suggest$fr._(_root);
	@override String get whichList => 'Quelle liste ?';
	@override String get listCreated => 'Liste créée';
	@override String get offTopic => 'Je suis là pour la cuisine, les recettes, les plans de repas et les courses. Demandez-moi n\'importe quoi côté cuisine et je m\'en occupe !';
	@override String get welcomeAnon => 'Bonjour ! Je peux ajouter des courses, planifier votre semaine, importer des recettes depuis des liens, lancer le mode cuisine et plus. On fait quoi ?';
	@override String scopedWelcome({required Object name}) => 'Que voulez-vous savoir sur « ${name} » ?';
	@override String scopedOffTopic({required Object name}) => 'Ici je n’aide que pour « ${name} ». Pour le reste, ouvrez Shefi depuis le menu.';
	@override String get askAboutRecipe => 'Demander à Shefi sur cette recette';
	@override String get askAboutPlan => 'Demander à Shefi sur ce menu';
	@override String get askAboutList => 'Demander à Shefi sur cette liste';
	@override String get listen => 'Parler à Shefi';
	@override String get stopListening => 'Arrêter l’écoute';
	@override String get speakReplies => 'Lire les réponses à voix haute';
	@override String get micUnavailable => 'Le micro ne peut pas être utilisé. Vérifiez les autorisations micro et reconnaissance vocale dans les réglages de l’appareil.';
	@override late final _Translations$assistant$scopedPrompts$fr scopedPrompts = _Translations$assistant$scopedPrompts$fr._(_root);
	@override String get listening => 'J’écoute…';
	@override String get stop => 'Arrêter';
	@override String get cancelled => 'Annulé.';
	@override String get toggleFailed => 'Impossible de mettre à jour la liste. Réessayez.';
	@override String get roundsExhausted => 'Je n’ai pas pu terminer en un seul tour. Essayez de demander par étapes plus petites.';
}

// Path: shareCode
class _Translations$shareCode$fr extends Translations$shareCode$he {
	_Translations$shareCode$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Code et lien';
	@override String get tabContact => 'Contact';
	@override String get tabCode => 'Code ou lien';
	@override String explain({required Object role}) => 'Toute personne avec ce code peut rejoindre en tant que ${role}. Valable 30 jours.';
	@override String get create => 'Créer un code';
	@override String get code => 'Code';
	@override String get link => 'Lien';
	@override String get copy => 'Copier';
	@override String get copied => 'Copié';
	@override String get share => 'Partager';
	@override String get showQr => 'Afficher le QR';
	@override String get scanQr => 'Scanner un QR';
	@override String get enterCode => 'Saisir un code';
	@override String get join => 'Rejoindre';
	@override String get joinTitle => 'Rejoindre avec un code';
	@override String get joinHint => 'Collez le code reçu, ou scannez son QR.';
	@override String get joinPlaceholder => 'XXXXXXXX';
	@override String joined({required Object title}) => 'Rejoint : ${title}';
	@override String get alreadyMember => 'Vous l\'avez déjà.';
	@override String get invalid => 'Ce code n\'est pas valide.';
	@override String get expired => 'Ce code a expiré.';
	@override String get revoked => 'Ce code a été annulé.';
	@override String get usedUp => 'Ce code a été épuisé.';
	@override String get self => 'C\'est votre propre code.';
	@override String get gone => 'Ce que ce code partageait n\'existe plus.';
	@override String get tooManyRecipes => 'Ce partage contient trop de recettes pour être rejoint d\'un coup. Demandez au propriétaire de le diviser.';
	@override String get failed => 'Impossible de rejoindre. Réessayez.';
	@override String messageText({required Object name, required Object title, required Object code, required Object link}) => '${name} a partagé « ${title} » avec vous sur EasyPlate. Code : ${code}\n${link}';
	@override String get revoke => 'Annuler le code';
	@override String limitRecipes({required Object count}) => 'Un compte gratuit peut partager jusqu\'à ${count} recettes par semaine.';
	@override String limitBooks({required Object count}) => 'Un compte gratuit peut partager jusqu\'à ${count} livres.';
	@override String limitPlans({required Object count}) => 'Un compte gratuit peut partager jusqu\'à ${count} plans.';
	@override String get upgrade => 'Voir Premium';
	@override String get scanHint => 'Pointez la caméra vers un QR de partage';
	@override String householdMessage({required Object name, required Object code, required Object link}) => '${name} vous invite à rejoindre son compte partagé EasyPlate. Code : ${code}\n${link}';
	@override String limitLists({required Object count}) => 'Un compte gratuit peut partager jusqu’à ${count} listes de courses.';
}

// Path: household
class _Translations$household$fr extends Translations$household$he {
	_Translations$household$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Compte partagé';
	@override String get duo => 'Pro Duo';
	@override String get family => 'Pro Family';
	@override String seats({required Object used, required Object total}) => '${used} places sur ${total} utilisées';
	@override String get intro => 'Ouvrez un compte partagé : recettes, livres, plans et listes sont synchronisés pour tous ses membres, qui profitent de Premium avec vous.';
	@override String get create => 'Ouvrir un compte partagé';
	@override String get nameHint => 'Nom, p. ex. famille Martin';
	@override String get notEligible => 'Le compte partagé est inclus avec Pro Duo (2 comptes) ou Pro Family (jusqu’à 6 comptes).';
	@override String get seePlans => 'Voir les offres';
	@override String get members => 'Membres';
	@override String get owner => 'Propriétaire';
	@override String get you => 'Vous';
	@override String get invite => 'Inviter un membre';
	@override String inviteExplain({required num free}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(free,
		one: 'Toute personne ayant ce code rejoint le compte partagé. ${free} place restante.',
		other: 'Toute personne ayant ce code rejoint le compte partagé. ${free} places restantes.',
	);
	@override String get noSeats => 'Toutes les places sont prises.';
	@override String get remove => 'Retirer';
	@override String removeConfirm({required Object name}) => 'Retirer ${name} du compte partagé ? Il perd l’accès et Premium.';
	@override String get leave => 'Quitter le compte partagé';
	@override String get leaveConfirm => 'Quitter ? Ce qui a été enregistré ici reste dans le compte partagé ; votre compte revient à ce que vous aviez avant.';
	@override String get dissolve => 'Fermer le compte partagé';
	@override String get dissolveConfirm => 'Fermer le compte partagé ? Les membres perdent l’accès et Premium. Vos données reviennent sur votre propre compte.';
	@override String get joined => 'Bienvenue dans le compte partagé !';
	@override String inheritedNote({required Object name}) => 'Premium vient de l’abonnement de ${name}.';
	@override String get failed => 'Cela n’a pas fonctionné. Réessayez.';
	@override String get full => 'Le compte partagé est complet.';
	@override String get inHousehold => 'Vous êtes déjà dans un compte partagé.';
	@override String get notEligibleCode => 'L’offre du propriétaire n’inclut plus de compte partagé.';
	@override String get lapsed => 'L’abonnement du propriétaire est terminé ; Premium est suspendu pour les membres.';
}

// Path: homeWidgets
class _Translations$homeWidgets$fr extends Translations$homeWidgets$he {
	_Translations$homeWidgets$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Widgets d\'écran d\'accueil';
	@override String get hint => 'Shefi, une liste de courses et le menu du jour, directement sur l\'écran d\'accueil';
	@override String get intro => 'Ajoutez les widgets EasyPlate à votre écran d\'accueil : demandez à Shefi, ajoutez à une liste de courses, voyez votre liste et le menu du jour sans ouvrir l\'app.';
	@override String get howToIos => 'Appuyez longuement sur un espace vide de l\'écran d\'accueil, touchez +, cherchez EasyPlate et choisissez un widget. Les mêmes widgets conviennent à l\'écran verrouillé.';
	@override String get howToAndroid => 'Appuyez longuement sur un espace vide de l\'écran d\'accueil, choisissez Widgets et trouvez EasyPlate, ou touchez « Ajouter à l\'écran d\'accueil » ci-dessous.';
	@override String get addToHome => 'Ajouter à l\'écran d\'accueil';
	@override String installed({required Object count}) => '${count} sur l\'écran d\'accueil';
	@override String get pinFailed => 'Le lanceur n\'a pas proposé d\'ajouter le widget. Ajoutez-le depuis la liste des widgets de l\'écran d\'accueil.';
	@override String get defaults => 'Valeurs par défaut des nouveaux widgets';
	@override String get defaultsHint => 'Chaque widget peut être modifié ensuite depuis ses propres réglages (appui long sur le widget).';
	@override String get defaultList => 'Liste de courses';
	@override String get openList => 'La liste ouverte';
	@override String get defaultPlan => 'Plan de repas';
	@override String get firstPlan => 'Le premier plan';
	@override String get noLists => 'Pas encore de liste de courses';
	@override String get noPlans => 'Pas encore de plan de repas';
	@override String get followApp => 'Comme l\'app';
	@override String get voiceOpen => 'Shefi s\'ouvre à l\'écoute';
	@override String get voiceOpenHint => 'Le bouton Shefi lance le micro immédiatement';
	@override String get widgetAssistant => 'Demander à Shefi';
	@override String get widgetAssistantHint => 'Un bouton qui ouvre Shefi, avec le micro si vous voulez, et des questions rapides.';
	@override String get widgetGroceryAdd => 'Ajout rapide à la liste';
	@override String get widgetGroceryAddHint => 'Tapez ou dictez un article directement dans la liste de votre choix.';
	@override String get widgetGroceryList => 'Liste de courses';
	@override String get widgetGroceryListHint => 'Ce qu\'il reste à acheter ; cochez les articles depuis le widget.';
	@override String get widgetTodayMenu => 'Menu du jour';
	@override String get widgetTodayMenuHint => 'Les repas du jour d\'un plan de votre choix, chaque jour.';
	@override String get askShefi => 'Demander à Shefi';
	@override String get tapToAsk => 'On cuisine quoi ?';
	@override String get speak => 'Parler';
	@override String get quickAdd => 'Ajout rapide';
	@override String get addItem => 'Ajouter un article';
	@override String get itemHint => 'Quoi acheter ?';
	@override String get add => 'Ajouter';
	@override String get todayMenu => 'Menu du jour';
	@override String get today => 'Aujourd\'hui';
	@override String get noMeals => 'Rien de prévu aujourd\'hui';
	@override String get noPlan => 'Pas encore de plan de repas';
	@override String get emptyList => 'La liste est vide';
	@override String get allDone => 'Tout est acheté';
	@override String get remainingNative => '{n} à acheter';
	@override String get signIn => 'Connectez-vous à EasyPlate pour voir vos listes';
	@override String get openApp => 'Ouvrir EasyPlate';
	@override String get showChecked => 'Afficher aussi les articles cochés';
	@override String get pendingSync => 'Synchronisé à l\'ouverture de l\'app';
	@override String get configTitle => 'Réglages du widget';
	@override String get prompt1 => 'Je cuisine quoi aujourd\'hui ?';
	@override String get prompt2 => 'Que manque-t-il sur la liste ?';
	@override String get prompt3 => 'Planifie ma semaine';
	@override String get demo1 => 'Lait';
	@override String get demo2 => 'Pain';
	@override String get demo3 => 'Œufs';
}

// Path: feature
class _Translations$feature$fr extends Translations$feature$he {
	_Translations$feature$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get comingSoon => 'Bientôt';
	@override String get comingSoonMessage => 'Cette fonctionnalité arrive bientôt';
	@override String get maintenance => 'Maintenance';
	@override String get maintenanceMessage => 'Cette fonctionnalité est en maintenance et temporairement indisponible. De retour bientôt';
	@override String get unavailable => 'Cette fonctionnalité n’est pas disponible pour le moment';
	@override String get premiumOnly => 'Premium';
	@override String get premiumOnlyMessage => 'Cette fonctionnalité est réservée aux abonnés Premium';
	@override String get premiumOnlyTitle => 'Réservé à Premium';
	@override String premiumOnlyFor({required Object name}) => 'L’option « ${name} » est réservée aux abonnés Premium';
	@override String get goPremium => 'Passer à Premium';
}

// Path: featureName
class _Translations$featureName$fr extends Translations$featureName$he {
	_Translations$featureName$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get books => 'Livres de recettes';
	@override String get mealPlans => 'Plans de repas';
	@override String get groceryLists => 'Listes de courses';
	@override String get community => 'Communauté';
	@override String get ingestText => 'Recette depuis un texte';
	@override String get ingestWebSearch => 'Recherche de recette sur le web';
	@override String get ingestLink => 'Recette depuis un lien';
	@override String get ingestSocialVideo => 'Recette depuis une vidéo';
	@override String get ingestAiRequest => 'Demander une recette à l’IA';
	@override String get ingestFile => 'Recette depuis un fichier';
	@override String get ingestAutoChannel => 'Catégorie automatique à l’ajout d’une recette';
	@override String get ingestPasteAutoRun => 'Analyse automatique d’un lien collé';
	@override String get ingestRecent => 'Saisies récentes à l’ajout d’une recette';
	@override String get ingestVoice => 'Dictée à l’ajout d’une recette';
	@override String get saveToBookPrompt => 'Proposer d’ajouter à un livre après l’enregistrement';
	@override String get clipboardLinkPrompt => 'Proposer un lien du presse-papiers';
	@override String get ingestPhoto => 'Recette depuis une photo';
	@override String get reviewStickySave => 'Bouton Enregistrer fixe';
	@override String get bulkImport => 'Importer plusieurs recettes';
	@override String get recipeQuickMenu => 'Menu rapide par appui long';
	@override String get undoInsteadOfConfirm => 'Annuler au lieu de confirmer';
	@override String get rememberLastChoices => 'Mémoriser les derniers choix';
	@override String get recentCooked => 'Cuisinées récemment / le plus';
	@override String get planAutofill => 'Remplir ma semaine';
	@override String get planCopyWeek => 'Copier la semaine dernière';
	@override String get groceryVoiceAdd => 'Ajout vocal à la liste';
	@override String get groceryAisleSort => 'Tri par rayon';
	@override String get groceryCheckAll => 'Tout acheté';
	@override String get textSize => 'Taille du texte';
	@override String get cookVoiceNext => '« Suivant » à la voix en mode cuisine';
	@override String get shareIn => 'Partage depuis une autre application';
	@override String get saveWithAi => 'Enregistrer avec l’IA';
	@override String get cookMode => 'Mode cuisine';
	@override String get cookTimers => 'Minuteurs de cuisson';
	@override String get nutrition => 'Nutrition';
	@override String get recipeImageAi => 'Image par IA';
	@override String get recipeImageSearch => 'Recherche d’image Google';
	@override String get groceryFromRecipe => 'Liste de courses depuis une recette';
	@override String get sharedRecipes => 'Recettes partagées';
	@override String get forum => 'Forum';
	@override String get likes => 'J’aime';
	@override String get shareRecipes => 'Partage de recettes';
	@override String get shareBooks => 'Partage de livres';
	@override String get sharePlans => 'Partage de plans';
	@override String get shareGroceryLists => 'Partage de listes de courses';
	@override String get shareCodes => 'Partage par code';
	@override String get households => 'Foyer';
	@override String get priceBook => 'Carnet de prix';
	@override String get receiptScan => 'Scan de ticket';
	@override String get groceryCost => 'Coût estimé';
	@override String get shoppingReminder => 'Rappel de courses';
	@override String get multiShoppingDays => 'Plusieurs jours de courses';
	@override String get assistant => 'Shefi (l’assistant)';
	@override String get notifications => 'Notifications';
	@override String get pushReplyMyPost => 'Réponse à ma publication';
	@override String get pushReplyThread => 'Réponse dans une discussion';
	@override String get pushShareInvite => 'Invitation de partage';
	@override String get pushSharedUpdate => 'Mise à jour d’une recette partagée';
	@override String get pushAdminReply => 'Réponse du support';
	@override String get pushAnnouncements => 'Annonces';
	@override String get premium => 'Premium';
	@override String get contentTranslation => 'Traduction du contenu';
	@override String get theming => 'Apparence';
	@override String get walkthrough => 'Visite guidée';
	@override String get tutorialBook => 'Livre de tutoriel';
	@override String get feedback => 'Commentaires';
	@override String get assistantScoped => 'Shefi dans un élément';
	@override String get assistantVoice => 'Voix avec Shefi';
	@override String get singleSession => 'Un appareil par compte';
	@override String get phoneOptional => 'Inscription sans téléphone (Google/Apple)';
	@override String get homeWidgets => 'Widgets d\'écran d\'accueil';
	@override String get wakeWord => 'Hé Shefi';
	@override String get voiceAssistants => 'Shefi dans Siri et Gemini';
	@override String get shefiLauncher => 'Icône Shefi';
	@override String get whatsNew => 'Nouveautés';
	@override String get supportChat => 'Chat support';
	@override String get storeReview => 'Invitation à noter l’app';
	@override String get quickActions => 'Raccourcis de l’icône';
	@override String get webCheckout => 'Achat sur le site';
	@override String get socialVideoPhoto => 'Image depuis une vidéo';
	@override String get recipeSourceLink => 'Lien vers la recette originale';
	@override String get deleteRecipe => 'Supprimer une recette';
	@override String get ingredientSections => 'Titres des groupes d\'ingrédients';
	@override String get recipeSuggestions => 'Suggestions de recettes selon les préférences';
	@override String get webCheckoutIl => 'Achat sur le site (Israël)';
	@override String get webCheckoutIntl => 'Achat sur le site (étranger)';
	@override String get whatsappBot => 'Bot WhatsApp de liste de courses';
	@override String get profanityFilter => 'Filtre de grossièretés';
	@override String get rateApp => 'Bouton « Notez-nous »';
	@override String get paywallFirstRun => 'Écran Premium après l’inscription';
	@override String get paywallMoments => 'Offre Premium aux bons moments';
	@override String get paywallOnQuota => 'Offre Premium quand le quota est épuisé';
	@override String get trialNudges => 'Rappels d’essai Premium';
	@override String get notificationActions => 'Action au toucher d’un message';
	@override String get bookCookMode => 'Bouton cuisine dans le livre';
	@override String get cookTimerRange => 'Durée du minuteur dans une plage';
	@override String get cookVoiceReadStep => 'Lire l’étape à chaque passage';
	@override String get mostCookedList => 'Liste des plus cuisinés';
	@override String get recipeViewModes => 'Options d’affichage des recettes';
	@override String get recipeReorder => 'Réorganiser les recettes';
	@override String get bookReorder => 'Réorganiser les livres';
}

// Path: wakeWord
class _Translations$wakeWord$fr extends Translations$wakeWord$he {
	_Translations$wakeWord$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hé Shefi';
	@override String get hint => 'Parlez à Shefi à la voix, sans toucher le téléphone';
	@override String get intro => 'Dites « Hé Shefi » : Shefi s\'ouvre et écoute. Vous pouvez enchaîner dans la même phrase et Shefi répond aussitôt.';
	@override List<String> get examples => [
		'Hé Shefi',
		'Hé Shefi, qu\'est-ce que je cuisine aujourd\'hui ?',
		'Hé Shefi, ajoute du lait à la liste de courses',
		'Hé Shefi, lance un minuteur de dix minutes',
	];
	@override String get enable => 'Écouter « Hé Shefi »';
	@override String get enableHint => 'Le micro n\'est ouvert que pour reconnaître les mots d\'activation. Rien n\'est enregistré ni conservé.';
	@override String get closedTitle => 'Quand l\'app est fermée';
	@override String get background => 'Aussi quand l\'app est fermée';
	@override String get backgroundHint => 'L’écoute continue en arrière-plan avec une notification permanente, et le micro apparaît comme utilisé. Le repérage se fait sur le téléphone et consomme peu de batterie. Elle s’arrête écran éteint, et après un redémarrage il faut ouvrir l’app une fois.';
	@override String get openDirectly => 'Ouvrir directement depuis l\'arrière-plan';
	@override String get openDirectlyHint => 'Sans « Afficher par-dessus les autres apps », Shefi apparaît sous forme de notification à toucher. Touchez ici pour l\'autoriser.';
	@override String get openDirectlyGranted => 'Autorisé : Shefi s\'ouvre tout de suite, même depuis une autre app';
	@override String get siriBody => 'Sur iOS, une app fermée ne peut pas utiliser le micro. Quand l\'app est fermée, dites simplement à Siri :';
	@override List<String> get siriPhrases => [
		'Dis Siri, hé Shefi',
		'Dis Siri, parler à Shefi dans Easy Plate',
	];
	@override String get privacyAndroid => 'Sur Android, « Hé Shefi » est repéré sur le téléphone par un petit modèle, sans internet : tant qu’il n’est pas entendu, aucun son ne quitte l’appareil. Seule la demande dite ensuite part vers la reconnaissance vocale de Google. EasyPlate n’enregistre ni ne conserve aucun son.';
	@override String get privacyIos => 'La reconnaissance se fait sur l\'appareil quand c\'est possible, sinon via le service vocal d\'Apple. EasyPlate n\'enregistre ni ne conserve aucun son.';
	@override String get permissionTitle => 'Micro nécessaire';
	@override String get permissionDenied => 'Pour entendre « Hé Shefi », l\'app a besoin du micro (et, sur iOS, de la reconnaissance vocale).';
	@override String get toggleFailed => 'Impossible de modifier « Hé Shefi » pour le moment. Réessayez.';
	@override String get openSettings => 'Ouvrir les réglages';
	@override String get notificationTitle => 'Shefi écoute';
	@override String get notificationBody => 'Dites « Hé Shefi » pour commencer une conversation';
	@override String get notificationStop => 'Arrêter';
	@override String get heardTitle => 'Shefi est là';
	@override String get heardBody => 'Touchez pour parler à Shefi';
	@override String get channelListening => 'Écoute de « Hé Shefi »';
	@override String get channelHeard => 'Shefi vous a entendu';
	@override String get overlayListening => 'Shefi écoute…';
	@override String get overlayThinking => 'Shefi réfléchit…';
	@override String get overlayNoSpeech => 'Je n\'ai pas compris. Réessayez.';
	@override String get overlayHint => 'Écrivez à Shefi…';
	@override String get overlayTapToTalk => 'Touchez le micro ou écrivez';
}

// Path: voiceAssistants
class _Translations$voiceAssistants$fr extends Translations$voiceAssistants$he {
	_Translations$voiceAssistants$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Shefi dans Siri et Gemini';
	@override String get intro => 'Demandez à Shefi via l\'assistant du téléphone, en voiture aussi, sans ouvrir l\'app. Shefi s\'en charge et l\'assistant lit la réponse.';
	@override String get iosHow => 'Dites « Dis Siri, hé Shefi ». Siri demande ce que vous voulez, puis dites votre demande. Fonctionne aussi dans CarPlay avec le bouton vocal du volant.';
	@override List<String> get iosExamples => [
		'Ajoute du lait et des œufs à la liste de courses',
		'Qu\'est-ce qu\'il y a au menu aujourd\'hui ?',
		'Qu\'est-ce qu\'il reste à acheter ?',
		'Combien de temps cuire le riz ?',
	];
	@override String get androidHow => 'Sur Android, via Gemini : dites « ouvre Easy Plate » (ou touchez l\'icône « Shefi ») et Shefi s\'ouvre, prêt à écouter. Le micro d\'EasyPlate reste fermé jusque-là.';
	@override String get limits => 'À la voix, impossible de supprimer, d\'importer depuis un lien ou d\'ouvrir des écrans. Faites-le dans l\'app.';
	@override String get signedOut => 'Pour parler à Shefi, connectez-vous d\'abord à l\'app EasyPlate.';
	@override String get empty => 'Je n\'ai pas entendu de demande. Réessayez.';
	@override String get premiumOnly => 'Shefi est disponible avec Premium. Vous pouvez passer à Premium dans l\'app EasyPlate.';
	@override String get unavailable => 'Shefi n\'est pas disponible pour le moment.';
	@override String get failed => 'Shefi n\'a pas pu répondre. Réessayez dans un instant.';
	@override String get goodbye => 'Avec plaisir ! Je suis là quand vous voulez.';
	@override String get geminiOpensShefi => 'Ouvrir via Gemini mène à Shefi';
	@override String get geminiOpensShefiHint => 'Dites à Gemini « ouvre Easy Plate » et l’app s’ouvre directement sur une conversation avec Shefi, prêt à écouter. Le micro d’EasyPlate reste fermé jusque-là. Ouvrir depuis l’icône de l’app mène toujours à l’accueil.';
	@override String get geminiPanel => 'En panneau flottant';
	@override String get geminiPanelHint => 'Shefi s’ouvre en panneau flottant en bas de l’écran, par-dessus ce qui était ouvert, au lieu d’ouvrir l’app. Touchez à l’extérieur pour revenir.';
}

// Path: adminConfig
class _Translations$adminConfig$fr extends Translations$adminConfig$he {
	_Translations$adminConfig$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$adminConfig$labels$fr labels = _Translations$adminConfig$labels$fr._(_root);
}

// Path: quickActions
class _Translations$quickActions$fr extends Translations$quickActions$he {
	_Translations$quickActions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get shefi => 'Parler à Shefi';
	@override String get groceryAdd => 'Ajouter aux courses';
	@override String get receipt => 'Ajouter un ticket';
	@override String get support => 'Contacter le support';
}

// Path: countries
class _Translations$countries$fr extends Translations$countries$he {
	_Translations$countries$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get IL => 'Israël';
	@override String get US => 'États-Unis';
	@override String get CA => 'Canada';
	@override String get GB => 'Royaume-Uni';
	@override String get FR => 'France';
	@override String get RU => 'Russie';
	@override String get UA => 'Ukraine';
	@override String get DE => 'Allemagne';
	@override String get ES => 'Espagne';
	@override String get IT => 'Italie';
	@override String get NL => 'Pays-Bas';
	@override String get BE => 'Belgique';
	@override String get CH => 'Suisse';
	@override String get AE => 'Émirats arabes unis';
	@override String get PS => 'Palestine';
	@override String get JO => 'Jordanie';
	@override String get EG => 'Égypte';
	@override String get MA => 'Maroc';
	@override String get ET => 'Éthiopie';
	@override String get AU => 'Australie';
	@override String get BR => 'Brésil';
}

// Path: whatsappBot
class _Translations$whatsappBot$fr extends Translations$whatsappBot$he {
	_Translations$whatsappBot$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Connecter WhatsApp';
	@override String get hint => 'Ajoutez des courses à votre liste par un message WhatsApp';
	@override String get connected => 'WhatsApp connecté';
	@override String get notConnected => 'WhatsApp non connecté';
	@override String get intro => 'Écrivez au bot d\'EasyPlate sur WhatsApp ce qu\'il faut acheter — « lait, 2 baguettes et huile d\'olive » — et les articles arrivent sur votre liste.';
	@override String get howTitle => 'Comment connecter';
	@override String get step1 => 'Touchez « Obtenir un code » pour recevoir un code à 6 chiffres.';
	@override String get step2 => 'Touchez « Envoyer le code sur WhatsApp » — une conversation avec le bot s\'ouvre, message prêt.';
	@override String get step3 => 'Envoyez-le. Le numéro d\'envoi est lié à votre compte.';
	@override String get getCode => 'Obtenir un code';
	@override String get yourCode => 'Votre code de liaison';
	@override String validUntil({required Object time}) => 'Valable jusqu\'à ${time}';
	@override String get copy => 'Copier';
	@override String get copied => 'Code copié';
	@override String get sendCode => 'Envoyer le code sur WhatsApp';
	@override String codeMessage({required Object code}) => 'Mon code de liaison EasyPlate : ${code}';
	@override String get waiting => 'Une fois envoyé, cet écran se met à jour tout seul.';
	@override String get newCode => 'Nouveau code';
	@override String get linkedNumber => 'Numéro lié';
	@override String get usageTitle => 'Ce mois-ci';
	@override String usage({required Object used, required Object limit}) => '${used} messages mensuels utilisés sur ${limit}';
	@override String get premiumTag => 'Premium';
	@override String get freeNote => 'L\'offre gratuite a une allocation mensuelle. Un message sans courses n\'est pas compté.';
	@override String get quotaReached => 'L\'allocation du mois est épuisée. Elle repart le mois prochain, ou passez à Premium.';
	@override String get upgrade => 'Passer à Premium';
	@override String get targetList => 'Liste de destination';
	@override String get targetAuto => 'Automatique (votre liste principale)';
	@override String get targetHint => 'Les listes partagées n\'apparaissent pas — le bot n\'ajoute qu\'à vos propres listes.';
	@override String get openChat => 'Ouvrir la conversation avec le bot';
	@override String get unlink => 'Délier le numéro';
	@override String get unlinkConfirm => 'Délier ce numéro du bot ? Ses messages n\'arriveront plus sur votre liste. Vous pourrez le relier à tout moment.';
	@override String get unlinked => 'Numéro délié';
	@override String get unavailable => 'La connexion WhatsApp n\'est pas disponible pour le moment.';
	@override String get listGone => 'Cette liste n\'existe plus ou n\'est pas modifiable.';
	@override String get failed => 'Un problème est survenu. Réessayez.';
	@override String get offline => 'Pas de connexion Internet. Vérifiez-la et réessayez.';
	@override String get botNotReady => 'Le bot n\'est pas encore configuré. Réessayez plus tard.';
	@override String get cannotOpen => 'Impossible d\'ouvrir WhatsApp. Vérifiez qu\'il est installé.';
	@override String get retry => 'Réessayer';
}

// Path: recipe.viewModes
class _Translations$recipe$viewModes$fr extends Translations$recipe$viewModes$he {
	_Translations$recipe$viewModes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Affichage';
	@override String get one => 'Grand';
	@override String get oneHint => 'Une recette par ligne, grande photo';
	@override String get two => '2 par ligne';
	@override String get twoHint => 'Deux cartes par ligne (par défaut)';
	@override String get four => '4 par ligne';
	@override String get fourHint => 'Petites photos, beaucoup de recettes d’un coup d’œil';
	@override String get list => 'Liste';
	@override String get listHint => 'Miniature, nom, temps et calories';
	@override String get compact => 'Liste compacte';
	@override String get compactHint => 'Texte seul, dense, pour les grandes collections';
	@override String get magazine => 'Magazine';
	@override String get magazineHint => 'Une grande carte, puis deux, en alternance';
	@override String get mosaic => 'Mosaïque';
	@override String get mosaicHint => 'Deux courtes à côté d’une haute, en alternance';
	@override String get reorder => 'Réorganiser par glisser';
	@override String get reorderHint => 'Maintenez une recette et faites-la glisser';
	@override String get reorderReset => 'Revenir à l’ordre d’origine';
	@override String get reorderDone => 'Terminé';
}

// Path: walkthrough.topics
class _Translations$walkthrough$topics$fr extends Translations$walkthrough$topics$he {
	_Translations$walkthrough$topics$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$walkthrough$topics$addRecipe$fr addRecipe = _Translations$walkthrough$topics$addRecipe$fr._(_root);
	@override late final _Translations$walkthrough$topics$myRecipes$fr myRecipes = _Translations$walkthrough$topics$myRecipes$fr._(_root);
	@override late final _Translations$walkthrough$topics$library$fr library = _Translations$walkthrough$topics$library$fr._(_root);
	@override late final _Translations$walkthrough$topics$mealPlan$fr mealPlan = _Translations$walkthrough$topics$mealPlan$fr._(_root);
	@override late final _Translations$walkthrough$topics$groceries$fr groceries = _Translations$walkthrough$topics$groceries$fr._(_root);
	@override late final _Translations$walkthrough$topics$community$fr community = _Translations$walkthrough$topics$community$fr._(_root);
	@override late final _Translations$walkthrough$topics$account$fr account = _Translations$walkthrough$topics$account$fr._(_root);
	@override late final _Translations$walkthrough$topics$settings$fr settings = _Translations$walkthrough$topics$settings$fr._(_root);
}

// Path: walkthrough.demo
class _Translations$walkthrough$demo$fr extends Translations$walkthrough$demo$he {
	_Translations$walkthrough$demo$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get bookTitle => 'Tutoriel';
	@override String get planName => 'Plan tutoriel';
	@override String get mealName => 'Dîner';
	@override String get groceryItem => 'Tomates';
	@override String get recipeText => 'Chakchouka de Jérusalem\n\nIngrédients :\n400 g de tomates concassées\n4 œufs\n1 oignon\n2 c. à s. d\'huile d\'olive\n1 c. à c. de paprika doux\nUne pincée de sel\n\nPréparation :\n1. Chauffer l\'huile d\'olive dans une poêle et faire dorer l\'oignon.\n2. Ajouter les tomates et le paprika, laisser mijoter 10 minutes.\n3. Casser les œufs dans la sauce, couvrir et cuire jusqu\'à ce que le blanc prenne.';
}

// Path: feedback.reasons
class _Translations$feedback$reasons$fr extends Translations$feedback$reasons$he {
	_Translations$feedback$reasons$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get bug => 'Bug';
	@override String get suggestion => 'Suggestion';
	@override String get account => 'Compte et connexion';
	@override String get billing => 'Premium et paiement';
	@override String get sharing => 'Partage et partenaires';
	@override String get recipes => 'Ajout de recettes et IA';
	@override String get other => 'Autre';
}

// Path: adminDashboard.actions
class _Translations$adminDashboard$actions$fr extends Translations$adminDashboard$actions$he {
	_Translations$adminDashboard$actions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get recipe_text => 'Recette depuis un texte';
	@override String get recipe_photo => 'Recette depuis une photo';
	@override String get recipe_pdf => 'Recette depuis un PDF';
	@override String get recipe_audio => 'Recette depuis un enregistrement';
	@override String get recipe_file => 'Recette depuis un fichier';
	@override String get recipe_url => 'Recette depuis un lien';
	@override String get recipe_video => 'Recette depuis une vidéo';
	@override String get recipe_generate => 'Nouvelle recette générée';
	@override String get recipe_refine => 'Recette améliorée';
	@override String get recipe_search => 'Recherche de recettes sur le web';
	@override String get recipe_suggest => 'Suggestions de recettes';
	@override String get nutrition => 'Estimation nutritionnelle';
	@override String get receipt_scan => 'Scan de ticket';
	@override String get image_recipe => 'Image pour une recette';
	@override String get image_book_cover => 'Couverture de livre';
	@override String get image_other => 'Image';
	@override String get assistant_chat => 'Discussion avec Shefi';
	@override String get translate => 'Traduction du contenu';
	@override String get whatsapp => 'Bot WhatsApp';
	@override String get admin => 'Contenu de la console';
	@override String get other => 'Autre';
}

// Path: adminDashboard.subHistory
class _Translations$adminDashboard$subHistory$fr extends Translations$adminDashboard$subHistory$he {
	_Translations$adminDashboard$subHistory$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Historique d\'abonnement';
	@override String get empty => 'Aucun événement d\'abonnement';
	@override String get joinedAt => 'Passé à Premium';
	@override String get lastCancelledAt => 'Dernière résiliation';
	@override String get lastEndedAt => 'Abonnement terminé';
	@override String get renewals => 'Renouvellements';
	@override String get sandbox => 'Test';
	@override String by({required Object email}) => 'par ${email}';
	@override late final _Translations$adminDashboard$subHistory$steps$fr steps = _Translations$adminDashboard$subHistory$steps$fr._(_root);
	@override String get firstPaidAt => 'Premier paiement';
	@override String get lastPaidAt => 'Dernier paiement';
}

// Path: adminDashboard.osPlan
class _Translations$adminDashboard$osPlan$fr extends Translations$adminDashboard$osPlan$he {
	_Translations$adminDashboard$osPlan$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Utilisateurs et Premium par système';
	@override String get os => 'Système';
	@override String get users => 'Utilisateurs';
	@override String get premium => 'Premium';
	@override String get free => 'Gratuit';
	@override String get premiumShare => '% Premium';
	@override String get ofUsers => '% des utilisateurs';
	@override String get ofPremium => '% du Premium';
	@override String get total => 'Total';
	@override String get hint => '% Premium = parmi les utilisateurs de ce système';
}

// Path: adminDashboard.categories
class _Translations$adminDashboard$categories$fr extends Translations$adminDashboard$categories$he {
	_Translations$adminDashboard$categories$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get recipes => 'Recettes';
	@override String get books => 'Livres';
	@override String get shopping => 'Courses';
	@override String get assistant => 'Shefi';
	@override String get translate => 'Traduction';
	@override String get admin => 'Console';
	@override String get other => 'Autre';
}

// Path: assistant.suggest
class _Translations$assistant$suggest$fr extends Translations$assistant$suggest$he {
	_Translations$assistant$suggest$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override List<String> get templates => [
		'Ajoute {food} à ma liste de courses',
		'Ajoute {food} et {food2} à la liste',
		'Prévois {dish} pour le {meal} de {day}',
		'Prévois quelque chose de rapide pour le {meal} de {day}',
		'Que cuisiner avec {food} et {food2} ?',
		'Importe une recette depuis {site}',
		'Trouve une recette de {dish} en ligne',
		'Lance la cuisson de {dish}',
		'Mets un minuteur de {n} minutes pour l\'étape 2',
		'Fais une liste de courses à partir de {dish}',
		'Crée un livre nommé {book}',
		'Lesquelles de mes recettes sont {diet} ?',
		'Marque {food} comme acheté',
		'Retire {food} de la liste',
		'Crée un plan pour la semaine prochaine',
		'Qu\'est-ce qui est prévu {day} ?',
		'Change mon jour de courses pour {day}',
		'Propose un dîner {diet} pour {day}',
		'Combien de temps pour un œuf dur ?',
		'Par quoi remplacer {food} dans une recette ?',
		'Comment conserver {food} ?',
		'Combien de calories dans {dish} ?',
		'Quelle température de four pour {dish} ?',
		'Comment rendre {dish} végane ?',
		'Combien de grammes font {n} cuillères à soupe ?',
		'Pourquoi mon {dish} est sec ?',
		'Qu\'est-ce qui va bien avec {dish} ?',
		'Peut-on congeler {food} ?',
		'Comment épaissir une sauce ?',
		'Une idée de {meal} {diet} rapide ?',
	];
	@override List<String> get food => [
		'du lait',
		'des œufs',
		'du pain',
		'des tomates',
		'des oignons',
		'de l\'huile d\'olive',
		'du riz',
		'du poulet',
		'des citrons',
		'de l\'ail',
		'du beurre',
		'de la farine',
		'du fromage',
		'du yaourt',
		'des concombres',
		'des pâtes',
	];
	@override List<String> get dish => [
		'chakchouka',
		'soupe de lentilles',
		'pâtes au pesto',
		'curry de poulet',
		'saumon',
		'sauté de légumes',
		'pancakes',
		'houmous',
		'légumes rôtis',
		'banana bread',
	];
	@override List<String> get day => [
		'dimanche',
		'lundi',
		'mardi',
		'mercredi',
		'jeudi',
		'vendredi',
		'samedi',
		'demain',
	];
	@override List<String> get meal => [
		'petit-déjeuner',
		'déjeuner',
		'dîner',
	];
	@override List<String> get n => [
		'5',
		'8',
		'10',
		'12',
		'15',
		'20',
		'25',
		'30',
	];
	@override List<String> get site => [
		'TikTok',
		'Instagram',
		'YouTube',
		'un blog',
	];
	@override List<String> get book => [
		'Semaine',
		'Shabbat',
		'Enfants',
		'Desserts',
	];
	@override List<String> get diet => [
		'végétariennes',
		'véganes',
		'sans gluten',
		'lactées',
	];
}

// Path: assistant.scopedPrompts
class _Translations$assistant$scopedPrompts$fr extends Translations$assistant$scopedPrompts$he {
	_Translations$assistant$scopedPrompts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override List<String> get recipe => [
		'Quelle est la nutrition par portion ?',
		'Comment la faire pour 8 personnes ?',
		'Par quoi remplacer un ingrédient qui me manque ?',
		'Ajoute cette recette au menu de demain',
		'Crée une liste de courses depuis cette recette',
	];
	@override List<String> get mealPlan => [
		'Qu’est-ce qu’on mange aujourd’hui ?',
		'Ajoute un dîner mardi',
		'Que manque-t-il cette semaine ?',
		'Crée une liste de courses depuis ce menu',
		'Combien de calories mercredi ?',
	];
	@override List<String> get groceryList => [
		'Que reste-t-il à acheter ?',
		'Ajoute du lait et des œufs',
		'Marque les tomates comme achetées',
		'Supprime ce que j’ai déjà acheté',
		'Combien font 2 tasses de farine en grammes ?',
	];
}

// Path: adminConfig.labels
class _Translations$adminConfig$labels$fr extends Translations$adminConfig$labels$he {
	_Translations$adminConfig$labels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get admin_all_features => 'Montrer toutes les fonctionnalités à l\'admin';
	@override String get quota_whatsapp_free_monthly => 'Allocation WhatsApp mensuelle (gratuit)';
	@override String get quota_whatsapp_premium_monthly => 'Allocation WhatsApp mensuelle (Premium)';
	@override String get paywall_headline_variant => 'Titre de l’écran Premium (test 0/1/2)';
	@override String get paywall_first_run_timing => 'Moment du premier écran Premium (0 tout de suite, 1 après une recette)';
	@override String get upsell_recipe_moment => 'Offre Premium après la recette n°';
	@override String get upsell_cooldown_days => 'Jours entre deux offres Premium';
	@override String get paywall_social_proof => 'Ligne de preuve sociale sur l’écran Premium';
}

// Path: walkthrough.topics.addRecipe
class _Translations$walkthrough$topics$addRecipe$fr extends Translations$walkthrough$topics$addRecipe$he {
	_Translations$walkthrough$topics$addRecipe$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajouter une recette';
	@override String get summary => 'Importez une recette de n\'importe quelle source et l\'IA la met dans un format unique : ingrédients, quantités, étapes, tags, portions et nutrition.';
	@override String get s1 => 'Touchez le bouton plus à côté du titre pour ajouter une recette.';
	@override String get s2 => 'Choisissez une source : texte collé, recherche web, lien de site, vidéo TikTok, Instagram, YouTube ou Facebook, demande libre à l\'IA, ou saisie à la main.';
	@override String get s3 => 'Une recette d\'exemple est remplie ici, comme si vous l\'aviez collée. Le bouton en dessous l\'envoie à l\'IA, qui renvoie une recette rangée à relire, modifier et enregistrer. L\'analyse prend jusqu\'à une demi-minute : gardez-la pour après la visite.';
}

// Path: walkthrough.topics.myRecipes
class _Translations$walkthrough$topics$myRecipes$fr extends Translations$walkthrough$topics$myRecipes$he {
	_Translations$walkthrough$topics$myRecipes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mes recettes et enregistrées';
	@override String get summary => 'Les recettes que vous avez écrites et celles enregistrées depuis la communauté, avec recherche et filtres par thème.';
	@override String get s1 => 'Passez ici des recettes que vous avez écrites à celles enregistrées depuis la communauté.';
	@override String get s2 => 'Recherche par nom, et filtre par thème : viande, lait, végétarien, végan, casher, sans gluten et allergie. Chaque recette signale aussi ses allergènes.';
}

// Path: walkthrough.topics.library
class _Translations$walkthrough$topics$library$fr extends Translations$walkthrough$topics$library$he {
	_Translations$walkthrough$topics$library$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Livres de recettes';
	@override String get summary => 'Rangez les recettes dans des livres avec sommaire, couverture et pages à tourner, et partagez un livre entier avec un autre compte.';
	@override String get s1 => 'Touchez « Bibliothèque » pour passer aux livres.';
	@override String get s2 => 'Touchez le plus pour créer un nouveau livre.';
	@override String get s3 => 'Le nom du livre est déjà rempli : « Tutoriel ». Touchez le champ pour le changer, puis continuez.';
	@override String get s4 => 'Touchez « Enregistrer » pour créer le livre.';
	@override String get s5 => 'Choisissez une couleur de dos, qui distingue les livres sur l\'étagère, et touchez « Enregistrer ». Le livre s\'ouvre aussitôt.';
	@override String get s6 => 'Voici le livre que vous avez créé. Ajoutez-y des recettes d\'ici ; à l\'intérieur, tournez les pages et sautez depuis le sommaire. Un appui long sur un livre de l\'étagère ouvre partage, couverture, renommage et suppression.';
}

// Path: walkthrough.topics.mealPlan
class _Translations$walkthrough$topics$mealPlan$fr extends Translations$walkthrough$topics$mealPlan$he {
	_Translations$walkthrough$topics$mealPlan$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Menu de la semaine et nutrition';
	@override String get summary => 'Un plan pour toute la semaine avec un résumé nutritionnel par jour, qui alimente la liste de courses.';
	@override String get s1 => 'Touchez « Repas » pour planifier la semaine.';
	@override String get s2 => 'Touchez ici pour créer un plan hebdomadaire.';
	@override String get s3 => 'Le nom du plan est déjà rempli. En dessous, choisissez un modèle : libre, trois repas par jour ou six.';
	@override String get s4 => 'Touchez « Enregistrer » pour créer le plan.';
	@override String get s5 => 'Placez des recettes dans les repas de chaque jour. La carte nutrition additionne calories, protéines, glucides et lipides selon les portions. Touchez le graphique pour ouvrir le tableau de bord de la semaine.';
	@override String get s6 => 'Le tableau de bord : moyenne quotidienne, total de la semaine, une barre par jour et la répartition des macros. Les valeurs sont estimées par l\'IA pour chaque recette, par portion.';
	@override String get s7 => 'Le bouton de partage envoie le plan à un autre compte, en éditeur ou en lecteur. Une modification d\'un côté arrive chez tout le monde.';
}

// Path: walkthrough.topics.groceries
class _Translations$walkthrough$topics$groceries$fr extends Translations$walkthrough$topics$groceries$he {
	_Translations$walkthrough$topics$groceries$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Liste de courses et prix';
	@override String get summary => 'Une liste construite depuis le plan, avec ce qui est déjà pris coché, une estimation du coût d’après vos tickets, et le partage avec qui fait les courses avec vous.';
	@override String get s1 => 'Touchez « Courses ».';
	@override String get s2 => 'Actualiser reconstruit la liste à partir de toutes les recettes du plan de la semaine.';
	@override String get s3 => 'Touchez le plus pour ajouter un article à la main.';
	@override String get s4 => 'Le nom de l\'article est déjà rempli. Choisissez une quantité et une unité, ou partez d\'un produit que vos tickets connaissent déjà.';
	@override String get s5 => 'Touchez « Ajouter » et l\'article rejoint la liste.';
	@override String get s6 => 'Touchez ici pour ouvrir le carnet de prix.';
	@override String get s7 => 'Scannez un ticket et le prix de chaque produit est conservé. La liste de courses reçoit alors une estimation du coût, et les prix médians de la communauté complètent ce que vous n\'avez pas encore acheté.';
	@override String get shefi => 'Demandez à Shefi à propos de cette liste : ce qui manque pour un repas, quoi remplacer, ou ajoutez des articles à la voix.';
}

// Path: walkthrough.topics.community
class _Translations$walkthrough$topics$community$fr extends Translations$walkthrough$topics$community$he {
	_Translations$walkthrough$topics$community$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Communauté';
	@override String get summary => 'Les recettes partagées par tous, et un forum de questions et réponses.';
	@override String get s1 => 'Touchez « Communauté ».';
	@override String get s2 => 'Recettes partagées et forum. Aimez une recette, un fil ou une réponse, enregistrez une recette chez vous, et joignez une recette à une réponse du forum.';
	@override String get s3 => 'Le bouton de partage publie l\'une de vos recettes dans la communauté.';
}

// Path: walkthrough.topics.account
class _Translations$walkthrough$topics$account$fr extends Translations$walkthrough$topics$account$he {
	_Translations$walkthrough$topics$account$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Compte, premium et réglages';
	@override String get summary => 'Notifications d\'invitations au partage, et le compte avec premium, accès partagé, réglages et mode d\'affichage.';
	@override String get s1 => 'Notifications : invitations à partager des livres et des plans, et mises à jour.';
	@override String get s2 => 'Touchez la photo pour ouvrir votre compte.';
	@override String get s3 => 'Premium : un quota quotidien d’analyses IA plus large, et sans publicité. Un compte gratuit a un quota quotidien, qu\'une courte vidéo prolonge.';
	@override String get s4 => 'Accès partagé : qui partage des livres, des plans et des listes de courses avec vous, et ce que vous avez partagé.';
	@override String get s5 => 'Touchez « Réglages ».';
	@override String get s6 => 'Mode d\'affichage : clair, sombre ou selon l\'appareil. Les réglages tiennent aussi la langue, les préférences alimentaires et les allergènes. Ce guide se relance depuis l\'écran d\'assistance du compte.';
	@override String get shefi => 'Shefi, l’assistant intelligent : ce bouton flottant ouvre une conversation. Posez la question à l’écrit ou à voix haute ; Shefi répond, ajoute au plan, construit une liste ou lance le mode cuisine. Dans une recette, un plan ou une liste, le bouton « Demander à Shefi » ne parle que de cet élément.';
}

// Path: walkthrough.topics.settings
class _Translations$walkthrough$topics$settings$fr extends Translations$walkthrough$topics$settings$he {
	_Translations$walkthrough$topics$settings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Réglages et préférences';
	@override String get summary => 'Chaque ligne des réglages et des préférences : profil, partage, notifications, langue, apparence, suppression du compte, jour des courses, prix, alimentation et livres.';
	@override String get s1 => 'Touchez « Réglages » : le compte et l’application sont ici.';
	@override String get s2 => 'Profil : le nom et la photo que voient les personnes avec qui vous partagez, et les méthodes de connexion liées.';
	@override String get s3 => 'Accès partagé : qui partage recettes, livres, menus et listes avec vous, et ce que vous avez partagé. Rejoindre par code ou QR commence ici aussi.';
	@override String get s4 => 'Touchez « Réglages des notifications ».';
	@override String get s5 => 'Notifications push : l’interrupteur principal. Éteint, rien n’est envoyé ; en dessous vous choisissez quoi : réponses, invitations, mises à jour et messages de l’équipe.';
	@override String get s6 => 'Rappels du jour des courses : quand vous rappeler avant les courses. Programmés sur l’appareil, indépendamment du push.';
	@override String get s7 => 'Langue : changer traduit aussi vos recettes, livres, menus et listes.';
	@override String get s8 => 'Apparence : clair, sombre ou selon l’appareil. Le choix est enregistré sur le compte et vous suit sur l’appareil suivant.';
	@override String get s9 => 'Supprimer le compte : efface définitivement le compte et tout son contenu, après confirmation. Un abonnement en boutique s’annule à part.';
	@override String get s10 => 'Retour au compte : touchez « Préférences », la façon dont l’application se comporte pour vous.';
	@override String get s11 => 'Jour des courses : le jour autour duquel la liste est construite et les rappels programmés.';
	@override String get s12 => 'Prix communautaires : activés, les prix de vos tickets rejoignent des moyennes anonymes et les lignes jamais achetées sont estimées d’après elles.';
	@override String get s13 => 'Préférences alimentaires et allergènes : cochez-les ici et l’application les met en évidence dans les recettes et les recettes partagées.';
	@override String get s14 => 'Tourne-page rapide dans les livres : sauter à une page lointaine ne tourne qu’une page. Désactivé, toutes les pages du chemin défilent.';
	@override String get s15 => 'Sons : effets sonores au tourne-page et aux actions. Peut être désactivé.';
}

// Path: adminDashboard.subHistory.steps
class _Translations$adminDashboard$subHistory$steps$fr extends Translations$adminDashboard$subHistory$steps$he {
	_Translations$adminDashboard$subHistory$steps$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Passé à Premium';
	@override String get trial => 'Essai commencé';
	@override String get renewed => 'Renouvelé';
	@override String cancelled({required Object date}) => 'Résilié · Premium jusqu\'au ${date}';
	@override String get cancelledNoDate => 'Résilié';
	@override String get uncancelled => 'Résiliation annulée';
	@override String get ended => 'Abonnement terminé';
	@override String get billingIssue => 'Problème de paiement';
	@override String get changedPlan => 'Formule changée';
	@override String get oneTime => 'Achat unique';
	@override String get paused => 'En pause';
	@override String get transferred => 'Transféré';
	@override String get refunded => 'Remboursé';
	@override String adminGrant({required Object date}) => 'Accordé par un admin · jusqu\'au ${date}';
	@override String get adminGrantForever => 'Accordé par un admin · sans limite';
	@override String get adminRevoke => 'Retiré par un admin';
	@override String other({required Object type}) => 'Événement : ${type}';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Easy Plate',
			'common.save' => 'Enregistrer',
			'common.cancel' => 'Annuler',
			'common.ok' => 'OK',
			'common.next' => 'Suivant',
			'common.back' => 'Retour',
			'common.like' => 'J’aime',
			'common.increase' => 'Augmenter',
			'common.decrease' => 'Diminuer',
			'common.filters' => 'Filtres',
			'common.done' => 'Terminé',
			'common.add' => 'Ajouter',
			'common.edit' => 'Modifier',
			'common.delete' => 'Supprimer',
			'common.search' => 'Rechercher',
			'common.retry' => 'Réessayer',
			'common.loading' => 'Chargement...',
			'common.error' => 'Une erreur est survenue',
			'common.or' => 'ou',
			'common.missingInfo' => '[information manquante]',
			'common.networkError' => 'Pas de connexion Internet',
			'common.loadFailed' => 'Le chargement a échoué. Vérifiez la connexion et réessayez',
			'common.landscapeHint' => 'Plus pratique en mode paysage',
			'common.rotateLandscape' => 'Pivoter',
			'common.rotatePortrait' => 'Retour en portrait',
			'auth.welcome' => 'Bienvenue sur EasyPlate',
			'auth.subtitle' => 'Connectez-vous pour garder vos recettes',
			'auth.signIn' => 'Se connecter',
			'auth.signUp' => 'S\'inscrire',
			'auth.signOut' => 'Se déconnecter',
			'auth.email' => 'E-mail',
			'auth.emailHint' => 'nom@exemple.com',
			'auth.password' => 'Mot de passe',
			'auth.passwordHint' => 'Au moins 6 caractères',
			'auth.continueWithGoogle' => 'Se connecter avec Google',
			'auth.continueWithPhone' => 'Se connecter avec le téléphone',
			'auth.continueWithEmail' => 'Se connecter avec l\'e-mail',
			'auth.phoneNumber' => 'Numéro de téléphone',
			'auth.phoneHint' => '0501234567',
			'auth.countryCode' => 'Indicatif',
			'auth.countrySearch' => 'Rechercher un pays ou un indicatif',
			'auth.countryNotFound' => 'Aucun pays trouvé',
			'auth.sendCode' => 'Envoyer le code',
			'auth.smsCode' => 'Code SMS',
			'auth.codeSentTo' => ({required Object phone}) => 'Nous avons envoyé un code à ${phone}',
			'auth.verify' => 'Vérifier',
			'auth.resendCode' => 'Renvoyer',
			'auth.resendIn' => ({required Object seconds}) => 'Renvoyer dans ${seconds}s',
			'auth.forgotPassword' => 'Mot de passe oublié',
			'auth.resetSent' => 'E-mail de réinitialisation envoyé',
			'auth.noAccount' => 'Pas de compte ? Inscrivez-vous',
			'auth.haveAccount' => 'Déjà un compte ? Connectez-vous',
			'auth.invalidEmail' => 'Adresse e-mail invalide',
			'auth.passwordTooShort' => 'Le mot de passe doit faire au moins 6 caractères',
			'auth.invalidPhone' => 'Numéro de téléphone invalide',
			'auth.phoneNeedsCountryCode' => 'Ajoutez l’indicatif du pays, par ex. +33 6 12 34 56 78',
			'auth.codeRequired' => 'Saisissez le code reçu',
			'auth.errorUnauthorized' => 'Ces informations sont incorrectes',
			'auth.errorNetwork' => 'Pas de connexion Internet',
			'auth.errorUnknown' => 'Échec de la connexion, réessayez',
			'auth.signOutTitle' => 'Se déconnecter ?',
			'auth.signOutBody' => 'Vous devrez vous reconnecter pour accéder à vos recettes.',
			'auth.errorOperationNotAllowed' => 'Cette méthode de connexion n\'est pas disponible',
			'auth.errorTooManyRequests' => 'Trop de tentatives. Réessayez dans quelques minutes',
			'auth.errorInvalidPhone' => 'Ce numéro de téléphone n\'est pas valide',
			'auth.errorEmailInUse' => 'Cet e-mail est déjà enregistré',
			'auth.verifyEmailTitle' => 'Vérifiez votre e-mail',
			'auth.verifyEmailBody' => ({required Object email}) => 'Nous avons envoyé un lien à ${email}. Ouvrez-le puis revenez ici.',
			'auth.resendEmail' => 'Renvoyer le lien',
			'auth.emailResent' => 'Lien renvoyé',
			'auth.checkVerification' => 'J\'ai vérifié',
			'auth.stillNotVerified' => 'Pas encore vérifié',
			'auth.linkPhone' => 'Vérifier le téléphone',
			'auth.phoneLinked' => 'Téléphone vérifié',
			'auth.phoneAlreadyUsed' => 'Ce numéro appartient déjà à un autre compte',
			'auth.emailAlreadyLinked' => 'Ce compte a déjà un e-mail',
			'auth.addEmailPassword' => 'Ajouter e-mail et mot de passe',
			'auth.verified' => 'Vérifié',
			'auth.linkGoogle' => 'Lier un compte Google',
			'auth.googleLinked' => 'Lié',
			'auth.googleAlreadyUsed' => 'Ce compte Google appartient déjà à un autre utilisateur',
			'auth.googleAlreadyLinked' => 'Un compte Google est déjà lié',
			'auth.phoneGateTitle' => 'Vérifiez votre téléphone',
			'auth.phoneGateBody' => 'Chaque compte est vérifié par téléphone. Nous vous enverrons un code par SMS.',
			'auth.changeNumber' => 'Changer de numéro',
			'auth.signInTitle' => 'Connexion',
			'auth.phoneFirstHint' => 'Nouveau ici ? Continuez avec le téléphone ou Google.',
			'auth.errorAccountExistsDifferentCredential' => 'Cet e-mail appartient déjà à un autre compte. Connectez-vous comme lors de votre inscription.',
			'auth.errorCredentialInUse' => 'Ces informations appartiennent déjà à un autre compte',
			'auth.continueWithApple' => 'Se connecter avec Apple',
			'auth.linkApple' => 'Lier un compte Apple',
			'auth.appleLinked' => 'Lié',
			'auth.appleAlreadyUsed' => 'Ce compte Apple appartient déjà à un autre utilisateur',
			'auth.appleAlreadyLinked' => 'Un compte Apple est déjà lié',
			'auth.blockedTitle' => 'Compte bloqué',
			'auth.blockedBody' => 'Ce compte a été bloqué par l\'administrateur de l\'application. Contactez-nous depuis l\'écran d\'assistance.',
			'auth.phoneClaimedTitle' => 'Ce numéro appartient à un compte existant',
			'auth.phoneClaimedBody' => ({required Object phone}) => 'Le numéro ${phone} est déjà lié à un autre compte EasyPlate. Pour retrouver ce compte et ses recettes, connectez-vous comme avant (Google, Apple ou e-mail) et vérifiez-y à nouveau le numéro.',
			'auth.phoneClaimedSignIn' => 'Me connecter à mon compte existant',
			'auth.phoneClaimedCreateNew' => 'Créer quand même un nouveau compte',
			'auth.phoneClaimedCreateNewConfirm' => 'Un nouveau compte vide sera ouvert pour ce numéro. Le compte existant reste tel quel, mais ne sera plus accessible avec ce numéro.',
			'auth.sessionOtherDeviceTitle' => 'Connecté sur un autre appareil',
			'auth.sessionOtherDeviceBody' => ({required Object platform, required Object since}) => 'Ce compte est ouvert sur ${platform}${since}. Il ne peut servir que sur un appareil à la fois : déconnectez-vous là-bas, puis touchez « Réessayer ».',
			'auth.sessionSince' => ({required Object date}) => ' depuis le ${date}',
			'auth.sessionExpiredTitle' => 'Votre session a expiré',
			'auth.sessionExpiredBody' => 'Une connexion dure au plus un mois. Reconnectez-vous pour continuer.',
			'auth.sessionRetry' => 'Réessayer',
			'auth.platformIos' => 'un iPhone',
			'auth.platformAndroid' => 'un téléphone Android',
			'auth.platformOther' => 'un autre appareil',
			'auth.sessionRequestRelease' => 'Demander la déconnexion',
			'auth.sessionRequestSent' => 'Nous avons prévenu l\'appareil connecté. Dès qu\'il se déconnecte, vous entrez ici automatiquement.',
			'auth.sessionRequestQueued' => 'Impossible d\'envoyer une notification à l\'autre appareil. Il verra la demande à la prochaine ouverture de l\'app.',
			'auth.sessionRequestFailed' => 'La demande n\'a pas pu être envoyée. Réessayez dans un instant.',
			'auth.sessionRequestDeclined' => 'L\'autre appareil a choisi de rester connecté.',
			'auth.sessionRequestTakeover' => ({required Object when}) => 'Si l’autre appareil ne répond pas, vous serez connecté ici le ${when} et il sera déconnecté.',
			'auth.sessionTakeover' => 'Pas d’accès à l’autre appareil – se connecter ici',
			'auth.sessionTakeoverTitle' => 'Se connecter sur cet appareil',
			'auth.sessionTakeoverBody' => ({required Object phone}) => 'Nous enverrons un nouveau code au ${phone}. Une fois confirmé, le compte passe sur cet appareil et l’autre est déconnecté.',
			'auth.sessionTakeoverNoPhone' => 'Ce compte n’a pas de numéro de téléphone, il ne peut donc pas être confirmé ici. Demandez la déconnexion ou contactez le support.',
			'auth.sessionTakeoverFailed' => 'Impossible de transférer le compte sur cet appareil. Réessayez.',
			'auth.reverifyTitle' => 'Vérifiez à nouveau votre téléphone',
			'auth.reverifyBody' => ({required Object phone}) => 'Pour votre sécurité, vérifiez à nouveau votre téléphone avant de supprimer le compte. Nous enverrons un nouveau code au ${phone}.',
			'auth.reverifyNoPhone' => 'Ce compte n\'a pas de numéro de téléphone, il ne peut donc pas être vérifié ici. Contactez l\'assistance pour supprimer le compte.',
			'auth.socialTakeoverBody' => ({required Object provider}) => 'Nous allons confirmer à nouveau le compte avec ${provider}. Une fois confirmé, le compte passe sur cet appareil et l’autre est déconnecté.',
			'auth.socialReverifyBody' => ({required Object provider}) => 'Pour votre sécurité, confirmez à nouveau le compte avec ${provider} avant de le supprimer.',
			'auth.socialReverifyButton' => ({required Object provider}) => 'Confirmer avec ${provider}',
			'auth.sessionReleaseTitle' => 'Un autre appareil veut se connecter',
			'auth.sessionReleaseBody' => ({required Object platform}) => 'Un appareil (${platform}) veut se connecter à votre compte. Se déconnecter sur cet appareil ?',
			'auth.sessionReleaseConfirm' => 'Me déconnecter ici',
			'auth.sessionReleaseStay' => 'Rester connecté',
			'auth.sessionReleasePushTitle' => 'Demande de déconnexion',
			'auth.sessionReleasePushBody' => 'Un autre appareil veut se connecter à votre compte. Touchez pour décider.',
			'profile.setupTitle' => 'Encore quelques détails',
			'profile.setupSubtitle' => 'Pour savoir comment vous appeler',
			'profile.fullName' => 'Nom complet',
			'profile.fullNameHint' => 'Jean Dupont',
			'profile.fullNameRequired' => 'Le nom complet est requis',
			'profile.photo' => 'Photo de profil',
			'profile.addPhoto' => 'Ajouter une photo',
			'profile.phoneOptional' => 'Téléphone (facultatif)',
			'profile.emailOptional' => 'E-mail (facultatif)',
			'profile.save' => 'Terminer l\'inscription',
			'profile.saving' => 'Enregistrement...',
			'profile.saveFailed' => 'Impossible d\'enregistrer le profil',
			'profile.myProfile' => 'Mon profil',
			'onboarding.lookAndLanguage' => 'Apparence et langue',
			'onboarding.welcomeTitle' => 'Bienvenue sur EasyPlate',
			'onboarding.welcomeSubtitle' => 'Planifiez vos repas, cuisinez et faites vos courses — tout au même endroit',
			'onboarding.shoppingDayTitle' => 'Quel est votre jour de courses hebdomadaire ?',
			'onboarding.dietaryTitle' => 'Quelles sont vos préférences alimentaires ?',
			'onboarding.dietarySubtitle' => 'Vous pouvez en choisir plusieurs',
			'onboarding.finish' => 'C\'est parti',
			'onboarding.saveFailed' => 'Impossible d\'enregistrer vos choix. Vérifiez votre connexion et réessayez.',
			'dietary.meat' => 'Viande',
			'dietary.dairy' => 'Produits laitiers',
			'dietary.vegetarian' => 'Végétarien',
			'dietary.vegan' => 'Végétalien',
			'dietary.kosher' => 'Casher',
			'dietary.glutenFree' => 'Sans gluten',
			'dietary.allergy' => 'Allergie',
			'allergens.title' => 'Allergènes',
			'allergens.avoid' => 'J’évite :',
			'allergens.pick' => 'Indiquer les allergènes',
			'allergens.contains' => 'Contient',
			'allergens.mayContain' => 'Peut contenir',
			'allergens.gluten' => 'Gluten',
			'allergens.milk' => 'Lait',
			'allergens.eggs' => 'Œufs',
			'allergens.fish' => 'Poisson',
			'allergens.shellfish' => 'Fruits de mer',
			'allergens.peanuts' => 'Arachides',
			'allergens.treeNuts' => 'Fruits à coque',
			'allergens.sesame' => 'Sésame',
			'allergens.soy' => 'Soja',
			'weekday.sunday' => 'Dimanche',
			'weekday.monday' => 'Lundi',
			'weekday.tuesday' => 'Mardi',
			'weekday.wednesday' => 'Mercredi',
			'weekday.thursday' => 'Jeudi',
			'weekday.friday' => 'Vendredi',
			'weekday.saturday' => 'Samedi',
			'settings.title' => 'Paramètres',
			'settings.dietaryPreferences' => 'Préférences alimentaires',
			'settings.shoppingDay' => 'Jour de courses',
			'settings.shoppingDays' => 'Jours de courses',
			'settings.shoppingDaysHint' => 'Choisissez un ou plusieurs jours par semaine. Les rappels arrivent avant chacun d\'eux.',
			'settings.language' => 'Langue',
			'settings.appearance' => 'Apparence',
			'settings.themeSystem' => 'Système',
			'settings.themeLight' => 'Clair',
			'settings.themeDark' => 'Sombre',
			'settings.textSize' => 'Taille du texte',
			'settings.textSizeNormal' => 'Normale',
			'settings.textSizeLarge' => 'Grande',
			'settings.textSizeExtraLarge' => 'Très grande',
			'settings.textSizePreview' => 'Voici à quoi ressemblera le texte dans l’app',
			'settings.soundEffects' => 'Effets sonores (tourner les pages)',
			'settings.fastPageTurn' => 'Feuilletage rapide',
			'settings.fastPageTurnHint' => 'Sauter depuis la table des matières ou la navigation rapide ne tourne qu’une page jusqu’à la destination. Désactivez pour feuilleter toutes les pages du chemin.',
			'settings.sharedAccess' => 'Gérer le partage',
			'settings.noSharedAccess' => 'Vous n\'avez encore partagé aucun livre ni aucune liste',
			'settings.communityPrices' => 'Prix moyens de la communauté',
			'settings.communityPricesHint' => 'Quand vous n’avez pas votre propre prix pour un produit, afficher le prix médian partagé par les autres',
			'settings.shoppingReminders' => 'Rappels du jour des courses',
			'settings.shoppingRemindersHint' => 'Envoyés par l’appareil, selon le jour des courses choisi',
			'settings.reminderTwoDaysBefore' => 'Deux jours avant (soir)',
			'settings.reminderDayBefore' => 'La veille (soir)',
			'settings.reminderSameDayMorning' => 'Le jour même (matin)',
			'settings.reminderSameDayAfternoon' => 'Le jour même (après-midi)',
			'settings.translatingContent' => 'Traduction de vos recettes et menus…',
			'settings.translatedContent' => ({required Object count}) => '${count} éléments traduits',
			'settings.translationPartialTitle' => 'Traduction incomplète',
			'settings.translationPartial' => ({required Object count}) => '${count} éléments sont restés dans leur langue. Réessayez plus tard.',
			'settings.translationFailed' => 'La traduction a échoué. Votre contenu est resté dans sa langue.',
			'settings.saveFailed' => 'Impossible d\'enregistrer ce changement. Vérifiez votre connexion et réessayez.',
			'settings.account' => 'Compte',
			'settings.notifications' => 'Notifications',
			'settings.notificationsHint' => 'Quelles alertes vous parviennent, et comment',
			'settings.settingsHint' => 'Compte, notifications, langue et apparence',
			'settings.dangerZone' => 'Zone sensible',
			'settings.deleteAccount' => 'Supprimer le compte',
			'settings.deleteAccountHint' => 'Supprimer définitivement le compte et tout son contenu',
			'settings.rateApp' => 'Notez-nous dans le store',
			'settings.rateAppHint' => 'Quelques étoiles et un mot gentil aident les autres à nous trouver',
			'settings.rateAppFailed' => 'Impossible d’ouvrir le store. Réessayez plus tard.',
			'settings.deleteAccountTitle' => 'Supprimer définitivement le compte ?',
			'settings.deleteAccountBody' => 'Votre compte, vos recettes, livres, plans de repas, listes de courses, tickets, photos, publications et réponses seront définitivement supprimés de nos serveurs et de cet appareil, sans possibilité de récupération. Ce que vous avez partagé est retiré chez les personnes concernées. Un abonnement actif n’est pas annulé automatiquement : annulez-le dans l’App Store ou Google Play.',
			'settings.deleteAccountConfirm' => 'Supprimer définitivement',
			'settings.deletingAccount' => 'Suppression du compte…',
			'settings.deleteAccountFailed' => 'La suppression du compte a échoué. Réessayez ou écrivez à support@aieasyplate.app.',
			'settings.deleteAccountHousehold' => 'Vous êtes propriétaire d’un foyer partagé. Fermez-le d’abord depuis l’écran Foyer, puis réessayez.',
			'notificationSettings.title' => 'Paramètres des notifications',
			'notificationSettings.push' => 'Notifications push',
			'notificationSettings.pushHint' => 'Alertes sur cet appareil. Désactivé, rien n’est envoyé au téléphone ; la boîte de réception continue de se remplir.',
			'notificationSettings.pushDenied' => 'Les notifications d’EasyPlate sont bloquées dans les réglages de l’appareil. Autorisez-les pour recevoir les alertes.',
			'notificationSettings.community' => 'Communauté',
			'notificationSettings.repliesOnMyPosts' => 'Réponses à mes publications',
			'notificationSettings.repliesOnMyPostsHint' => 'Quelqu’un a répondu dans une discussion que vous avez ouverte',
			'notificationSettings.repliesOnThreads' => 'Réponses dans les discussions où je participe',
			'notificationSettings.repliesOnThreadsHint' => 'Une nouvelle réponse dans une discussion où vous avez répondu',
			'notificationSettings.sharing' => 'Partage',
			'notificationSettings.shareInvites' => 'Invitations de partage',
			'notificationSettings.shareInvitesHint' => 'Quelqu’un a partagé une recette, un livre ou un menu avec vous. L’invitation arrive toujours dans la boîte ; ceci ne concerne que l’alerte.',
			'notificationSettings.sharedRecipeUpdates' => 'Mises à jour des recettes enregistrées',
			'notificationSettings.sharedRecipeUpdatesHint' => 'L’auteur a modifié une recette de la communauté que vous avez enregistrée',
			'notificationSettings.easyPlate' => 'De la part d’EasyPlate',
			'notificationSettings.adminReplies' => 'Réponses à mes messages au support',
			'notificationSettings.announcements' => 'Annonces',
			'notificationSettings.announcementsHint' => 'Nouvelles et mises à jour de l’équipe EasyPlate',
			'notificationSettings.inApp' => 'Quand l’application est ouverte',
			'notificationSettings.foregroundPopups' => 'Afficher les alertes en fenêtre',
			'notificationSettings.foregroundPopupsHint' => 'Une notification reçue pendant que vous êtes dans l’application ouvre une petite carte. Désactivé, elle va seulement dans la boîte.',
			'notificationSettings.reminders' => 'Rappels de courses',
			'shoppingReminder.twoDaysBefore' => 'Le jour des courses approche — c’est le moment de planifier le menu',
			'shoppingReminder.dayBefore' => 'Demain, c’est le jour des courses — vérifiez que votre menu est à jour',
			'shoppingReminder.sameDayMorning' => 'Aujourd’hui, c’est le jour des courses — terminez le menu pour une liste précise',
			'shoppingReminder.sameDayAfternoon' => 'Dernier rappel avant les courses — votre liste vous attend',
			'preferences.title' => 'Préférences',
			'preferences.hint' => 'Courses, régime alimentaire et comportement des livres',
			'preferences.shopping' => 'Courses',
			'preferences.books' => 'Livres de recettes',
			'more.title' => 'Plus',
			'more.settings' => 'Paramètres',
			'more.profile' => 'Mon profil',
			'more.support' => 'Assistance',
			'more.supportTitle' => 'Comment pouvons-nous aider ?',
			'more.supportBody' => 'Écrivez-nous et nous reviendrons vers vous.',
			'more.whatsapp' => 'Nous écrire sur WhatsApp',
			'more.email' => 'Envoyer un e-mail',
			'more.supportUnavailable' => 'Impossible d\'ouvrir cette application',
			'more.appVersion' => ({required Object version}) => 'Version ${version}',
			'more.signatureTitle' => 'Informations pour l’équipe d’assistance',
			'more.signatureName' => 'Nom',
			'more.signatureEmail' => 'E-mail',
			'more.signaturePhone' => 'Téléphone',
			'more.signatureId' => 'ID du compte',
			'more.signatureVersion' => 'Version',
			'more.preferences' => 'Préférences',
			'more.help' => 'Support et mentions légales',
			'more.helpHint' => 'Support, politique de confidentialité et conditions',
			'more.legal' => 'Mentions légales',
			'language.hebrew' => 'עברית',
			'language.english' => 'English',
			'language.arabic' => 'العربية',
			'language.french' => 'Français',
			'language.russian' => 'Русский',
			'books.myLibrary' => 'Ma bibliothèque',
			'books.myRecipes' => 'Mes recettes',
			'books.librarySubtitle' => 'Tous vos livres de recettes au même endroit',
			'books.recipesSubtitle' => 'Recherchez et filtrez toutes les recettes que vous avez collectées',
			'books.collection' => 'Collection',
			'books.recipesCount' => ({required Object count}) => '${count} recettes',
			'books.newBook' => 'Nouveau livre',
			'books.newBookTitle' => 'Nom du livre',
			'books.tableOfContents' => 'Table des matières',
			'books.emptyLibrary' => 'Vous n\'avez encore aucun livre. Créez votre premier !',
			'books.emptyBook' => 'Ce livre est vide. Ajoutez votre première recette',
			'books.quickNav' => 'Navigation rapide',
			'books.share' => 'Partager le livre',
			'books.viewer' => 'Lecteur',
			'books.editor' => 'Éditeur',
			'books.reorderHint' => 'Faites glisser pour réorganiser les recettes',
			'books.coverImage' => 'Photo de couverture',
			'books.bookOptions' => 'Options du livre',
			'books.renameBook' => 'Renommer le livre',
			'books.spineColor' => 'Couleur de la tranche',
			'books.deleteConfirm' => ({required Object title}) => 'Supprimer « ${title} » ? Les recettes qu\'il contient restent dans votre bibliothèque.',
			'books.deleteSharedConfirm' => ({required Object title}) => 'Supprimer « ${title} » ? Il disparaîtra aussi pour toutes les personnes avec qui vous l\'avez partagé. Les recettes restent dans votre bibliothèque.',
			'books.leaveConfirm' => ({required Object title}) => 'Quitter « ${title} » ? Il n\'apparaîtra plus sur votre étagère.',
			'recipe.prepTime' => 'Temps de préparation',
			'recipe.cookTime' => 'Temps de cuisson',
			'recipe.ingredients' => 'Ingrédients',
			'recipe.ingredientsCount' => ({required Object count}) => '${count} ingrédients',
			'recipe.minutes' => ({required Object count}) => '${count} min',
			'recipe.hours' => ({required Object count}) => '${count} h',
			'recipe.hoursAndMinutes' => ({required Object hours, required Object minutes}) => '${hours} h ${minutes} min',
			'recipe.instructions' => 'Préparation',
			'recipe.addToBook' => 'Ajouter au livre',
			'recipe.removeFromBook' => 'Retirer du livre',
			'recipe.deleteRecipe' => 'Supprimer la recette',
			'recipe.photo' => 'Photo de la recette',
			'recipe.mine' => 'Mes recettes',
			'recipe.saved' => 'Recettes enregistrées',
			'recipe.noneMine' => 'Vous n\'avez pas encore créé de recette',
			'recipe.noneSaved' => 'Vous n\'avez encore rien enregistré',
			'recipe.pendingAnalysis' => 'En attente d\'analyse',
			'recipe.pendingAnalysisHint' => 'Enregistrée en texte brut. Analysez-la maintenant ou modifiez-la à la main.',
			'recipe.analyzeNow' => 'Analyser avec l\'IA maintenant',
			'recipe.analyzing' => 'Analyse de la recette...',
			'recipe.analyzeFailed' => 'L\'analyse a échoué — réessayez plus tard',
			'recipe.communityUpdateTitle' => 'Cette recette est partagée',
			'recipe.communityUpdateBody' => 'Mettre à jour aussi la copie de la communauté, ou seulement la vôtre ?',
			'recipe.communityUpdateBoth' => 'La communauté aussi',
			'recipe.communityUpdateLocal' => 'Seulement la mienne',
			'recipe.communityUpdated' => 'La copie de la communauté a été mise à jour',
			'recipe.communityGone' => 'La recette n’est plus dans la communauté ; enregistrée pour vous seulement',
			'recipe.communityUpdateFailed' => 'Enregistré pour vous. La publication dans la communauté n\'a pas été mise à jour ; réessayez plus tard.',
			'recipe.sourceLink' => 'Recette originale',
			'recipe.sourceLinkHint' => 'Ouvrir la source d’où la recette a été importée',
			'recipe.sourceOpenFailed' => 'Impossible d’ouvrir le lien',
			'recipe.delete' => 'Supprimer la recette',
			'recipe.deleteConfirm' => 'La recette sera supprimée définitivement. Cette action est irréversible.',
			'recipe.deleteSharedConfirm' => 'La recette est retirée seulement pour vous. Les autres participants la gardent.',
			'recipe.deleted' => 'Recette supprimée',
			'recipe.undo' => 'Annuler',
			'recipe.savedRemoved' => 'Retirée de vos recettes enregistrées',
			'recipe.bookDeleted' => ({required Object title}) => 'Livre « ${title} » supprimé',
			'recipe.removedFromBook' => 'Retirée du livre',
			'recipe.noBookToAdd' => 'Aucun livre où l’ajouter — elle est déjà dans tous, ou vous n’avez pas encore de livre',
			'recipe.lastUsedBook' => 'Utilisé la dernière fois',
			'recipe.alreadyInBook' => 'Déjà dans ce livre',
			'recipe.viewOnlyBook' => 'Lecture seule',
			'recipe.addToPlan' => 'Ajouter au menu',
			'recipe.planLabel' => 'Menu',
			'recipe.dayLabel' => 'Jour',
			'recipe.mealLabel' => 'Repas',
			'recipe.noPlanToAdd' => 'Pas encore de menu où l’ajouter. Créez-en un dans l’onglet menu',
			'recipe.addedToPlan' => ({required Object day, required Object meal}) => 'Ajoutée au menu : ${day} · ${meal}',
			'recipe.recentlyCooked' => 'Cuisinées récemment',
			'recipe.mostCooked' => 'Vos plats les plus cuisinés',
			'recipe.cookedTimes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Cuisiné une fois', other: 'Cuisiné ${n} fois', ), 
			'recipe.allCooked' => 'Tout ce que vous avez cuisiné',
			'recipe.prepShort' => 'Préparation',
			'recipe.viewModes.title' => 'Affichage',
			'recipe.viewModes.one' => 'Grand',
			'recipe.viewModes.oneHint' => 'Une recette par ligne, grande photo',
			'recipe.viewModes.two' => '2 par ligne',
			'recipe.viewModes.twoHint' => 'Deux cartes par ligne (par défaut)',
			'recipe.viewModes.four' => '4 par ligne',
			'recipe.viewModes.fourHint' => 'Petites photos, beaucoup de recettes d’un coup d’œil',
			'recipe.viewModes.list' => 'Liste',
			'recipe.viewModes.listHint' => 'Miniature, nom, temps et calories',
			'recipe.viewModes.compact' => 'Liste compacte',
			'recipe.viewModes.compactHint' => 'Texte seul, dense, pour les grandes collections',
			'recipe.viewModes.magazine' => 'Magazine',
			'recipe.viewModes.magazineHint' => 'Une grande carte, puis deux, en alternance',
			'recipe.viewModes.mosaic' => 'Mosaïque',
			'recipe.viewModes.mosaicHint' => 'Deux courtes à côté d’une haute, en alternance',
			'recipe.viewModes.reorder' => 'Réorganiser par glisser',
			'recipe.viewModes.reorderHint' => 'Maintenez une recette et faites-la glisser',
			'recipe.viewModes.reorderReset' => 'Revenir à l’ordre d’origine',
			'recipe.viewModes.reorderDone' => 'Terminé',
			'recipe.shareWithUsers' => 'Partager avec des personnes',
			'recipe.shareToCommunity' => 'Partager dans la communauté',
			'recipe.sharedToCommunity' => 'Recette partagée dans la communauté',
			'recipe.alreadyInCommunity' => 'Cette recette est déjà dans la communauté',
			'recipe.cookedHint' => 'Faites défiler vers le haut pour vos derniers plats',
			'recipe.cookedLockedTitle' => 'Vos plats les plus cuisinés et récents',
			'recipe.cookedLockedBody' => 'Les recettes que vous refaites, au même endroit — une fonction Premium.',
			'recipe.cookedHintLocked' => 'Faites défiler vers le haut · Premium',
			'recipe.cookedRelease' => 'Relâchez pour afficher',
			'cookMode.title' => 'Mode cuisine',
			'cookMode.start' => 'Commencer à cuisiner',
			'cookMode.stepOf' => ({required Object n, required Object total}) => 'Étape ${n} sur ${total}',
			'cookMode.ingredients' => 'Ingrédients',
			'cookMode.inThisStep' => 'Dans cette étape',
			'cookMode.timer' => 'Minuteur',
			'cookMode.startTimer' => 'Lancer le minuteur',
			'cookMode.pause' => 'Pause',
			'cookMode.resume' => 'Reprendre',
			'cookMode.reset' => 'Réinitialiser',
			'cookMode.timeUp' => 'C’est prêt !',
			'cookMode.next' => 'Étape suivante',
			'cookMode.previous' => 'Précédente',
			'cookMode.finish' => 'J’ai fini',
			'cookMode.finishedTitle' => 'Bon appétit !',
			'cookMode.finishedBody' => 'Toutes les étapes sont faites. L’écran peut se rendormir.',
			'cookMode.screenOn' => 'L’écran reste allumé pendant la cuisine',
			'cookMode.noSteps' => 'Cette recette n’a pas encore d’étapes',
			'cookMode.runningOnStep' => ({required Object n}) => 'Minuteur en cours à l’étape ${n}',
			'cookMode.inProgress' => 'Cuisine en cours',
			'cookMode.inProgressBody' => ({required Object recipe, required Object n, required Object total}) => '« ${recipe} » · étape ${n} sur ${total}',
			'cookMode.resumeCooking' => 'Continuer',
			'cookMode.endCooking' => 'Terminer',
			'cookMode.stepLabel' => ({required Object n}) => 'Étape ${n}',
			'cookMode.ongoingBody' => ({required Object time, required Object total, required Object n}) => 'Fin à ${time} · ${total} · étape ${n}',
			'cookMode.timeUpBody' => ({required Object n}) => 'Étape ${n} : c’est prêt',
			'cookMode.runningTimers' => 'Minuteurs en cours',
			'cookMode.premiumOnly' => 'Le mode cuisine fait partie d’EasyPlate Premium',
			'cookMode.voiceOn' => 'Activer les commandes vocales',
			'cookMode.voiceOff' => 'Désactiver les commandes vocales',
			'cookMode.voiceListening' => 'J’écoute… dites « suivant », « précédent », « encore » ou « minuteur »',
			'cookMode.voiceHeard' => ({required Object command}) => 'Entendu : ${command}',
			'cookMode.voiceMicDenied' => 'Les commandes vocales ont besoin du micro',
			'cookMode.voiceUnavailable' => 'La reconnaissance vocale n’est pas disponible sur cet appareil',
			'cookMode.repeat' => 'Encore',
			'cookMode.chooseLength' => 'Choisissez la durée',
			'cookMode.minutesShort' => ({required Object n}) => '${n} min',
			'nutrition.title' => 'Valeurs nutritionnelles',
			'nutrition.perServing' => 'par portion',
			'nutrition.perServingHint' => 'Toutes les valeurs sont pour une portion. Laissez vide pour retirer l’estimation.',
			'nutrition.servings' => 'portions',
			'nutrition.servingsCount' => ({required Object count}) => '${count} portions',
			'nutrition.calories' => 'Calories',
			'nutrition.kcal' => 'kcal',
			'nutrition.protein' => 'Protéines',
			'nutrition.carbs' => 'Glucides',
			'nutrition.fat' => 'Lipides',
			'nutrition.gramsShort' => 'g',
			'nutrition.estimate' => 'Estimer avec l’IA',
			'nutrition.estimating' => 'Estimation en cours…',
			'nutrition.estimateFailed' => 'L’estimation a échoué, réessayez',
			'nutrition.none' => 'Pas encore de valeurs nutritionnelles pour cette recette',
			'nutrition.noneHint' => 'L’IA peut estimer calories, protéines, glucides et lipides à partir des ingrédients',
			'nutrition.estimated' => 'Valeurs nutritionnelles mises à jour',
			'nutrition.editorServings' => 'Nombre de portions',
			'nutrition.editorCalories' => 'Calories par portion',
			'nutrition.editorProtein' => 'Protéines (g)',
			'nutrition.editorCarbs' => 'Glucides (g)',
			'nutrition.editorFat' => 'Lipides (g)',
			'nutrition.dashboard' => 'Tableau nutrition',
			'nutrition.weekly' => 'Cette semaine',
			'nutrition.today' => 'Aujourd’hui',
			'nutrition.dayTotal' => 'Total du jour',
			'nutrition.weekTotal' => 'Total de la semaine',
			'nutrition.dailyAverage' => 'Moyenne par jour planifié',
			'nutrition.perMeal' => 'Par repas',
			'nutrition.perDay' => 'Par jour',
			'nutrition.noPlanned' => 'Aucun repas avec recette planifié pour l’instant',
			'nutrition.missingCount' => ({required Object count}) => '${count} éléments sans valeurs nutritionnelles',
			'nutrition.macroSplit' => 'Répartition des calories',
			'nutrition.kcalPerDay' => 'kcal par jour',
			'nutrition.openDashboard' => 'Tableau hebdomadaire',
			'nutrition.perRecipe' => 'Toute la recette',
			'nutrition.perRecipeServings' => ({required Object count}) => '${count} portions',
			'community.title' => 'Communauté',
			'community.forum' => 'Forum',
			'community.sharedRecipes' => 'Recettes partagées',
			'community.newPost' => 'Nouveau message',
			'community.postTitle' => 'Titre',
			'community.postBody' => 'Que voulez-vous demander ou partager ?',
			'community.postTitleRequired' => 'Un titre est requis',
			'community.postBodyRequired' => 'Un contenu est requis',
			'community.publish' => 'Publier',
			'community.replies' => ({required Object count}) => '${count} réponses',
			'community.noReplies' => 'Aucune réponse pour l\'instant',
			'community.oneReply' => 'Une réponse',
			'community.writeReply' => 'Écrire une réponse...',
			'community.send' => 'Envoyer',
			'community.noPosts' => 'Aucun message. Soyez le premier !',
			'community.noSharedRecipes' => 'Aucune recette partagée. Partagez la première !',
			'community.shareRecipe' => 'Partager une recette',
			'community.pickRecipeToShare' => 'Quelle recette partager ?',
			'community.saveToMyRecipes' => 'Enregistrer dans mes recettes',
			'community.savedToMyRecipes' => 'Recette enregistrée',
			'community.deletePost' => 'Supprimer le message',
			'community.deletePostConfirm' => 'Le message et ses réponses seront supprimés définitivement.',
			'community.unshare' => 'Retirer du fil',
			'community.unshareConfirm' => 'La recette sera retirée du fil partagé.',
			'community.byAuthor' => ({required Object name}) => 'par ${name}',
			'community.loadFailed' => 'Impossible de charger le contenu',
			'community.allRecipes' => 'Toutes les recettes',
			'community.myRecipes' => 'Mes recettes',
			'community.editShared' => 'Modifier la recette partagée',
			'community.sharedUpdated' => 'Recette mise à jour',
			'community.noneOfMine' => 'Vous n\'avez encore rien partagé',
			'community.search' => 'Recherche',
			'community.searchHint' => 'Nom de recette ou d\'auteur',
			'community.savedOnly' => 'Enregistrées',
			'community.noResults' => 'Aucun résultat',
			'community.attachRecipe' => 'Joindre une recette',
			'community.openRecipe' => 'Ouvrir la recette',
			'community.recipeUnavailable' => 'Cette recette n\'est plus disponible',
			'community.sortAndFilter' => 'Trier et filtrer',
			'community.sort' => 'Tri',
			'community.sortNewest' => 'Plus récentes',
			'community.sortOldest' => 'Plus anciennes',
			'community.sortMostLiked' => 'Plus aimées',
			'community.topics' => 'Thèmes',
			'community.likes' => 'J\'aime',
			'community.anyLikes' => 'Peu importe',
			_ => null,
		} ?? switch (path) {
			'community.atLeastLikes' => ({required Object count}) => '${count} et plus',
			'community.totalTime' => 'Temps total',
			'community.anyTime' => 'Toute durée',
			'community.upTo' => ({required Object duration}) => 'Jusqu\'à ${duration}',
			'community.clearFilters' => 'Effacer les filtres',
			'community.applyFilters' => 'Voir les résultats',
			'community.likesPlus' => ({required Object count}) => '${count}+',
			'community.durationPlus' => ({required Object duration}) => '${duration}+',
			'community.splitTimes' => 'Séparer préparation et cuisson',
			'community.alreadySaved' => 'Vous avez déjà cette recette',
			'community.savedTag' => 'Enregistrée',
			'community.removeSaved' => 'Retirer des recettes enregistrées',
			'community.removeSavedConfirm' => 'La recette sera retirée de vos recettes enregistrées. Vous pourrez la réenregistrer depuis la communauté.',
			'community.oneNewPost' => '1 nouvelle publication',
			'community.newPosts' => ({required Object count}) => '${count} nouvelles publications',
			'community.replyFailed' => 'Votre réponse n’a pas pu être envoyée',
			'community.postFailed' => 'Votre publication n’a pas pu être envoyée',
			'community.deletePostFailed' => 'La publication n’a pas pu être supprimée',
			'community.shareFailed' => 'La recette n’a pas pu être partagée',
			'community.updateFailed' => 'La recette partagée n’a pas pu être mise à jour',
			'community.unshareFailed' => 'La recette n’a pas pu être retirée du fil',
			'community.importFailed' => 'La recette n’a pas pu être enregistrée',
			'community.ageMinutes' => ({required Object n}) => '${n} min',
			'community.ageHours' => ({required Object n}) => '${n} h',
			'community.ageDays' => ({required Object n}) => '${n} j',
			'community.offensiveText' => 'Les grossièretés et propos offensants ne peuvent pas être publiés. Merci de reformuler.',
			'sharing.title' => 'Partager la recette',
			'sharing.contactLabel' => 'E-mail ou téléphone de la personne',
			'sharing.contactHint' => 'nom@exemple.com ou 05…',
			'sharing.roleTitle' => 'Autorisation',
			'sharing.roleViewer' => 'Lecture seule',
			'sharing.roleViewerHint' => 'Voit la recette sans pouvoir la modifier',
			'sharing.roleEditor' => 'Modification',
			'sharing.roleEditorHint' => 'Ses modifications apparaissent aussi chez vous',
			'sharing.send' => 'Envoyer l\'invitation',
			'sharing.sent' => 'Invitation envoyée',
			'sharing.invalidContact' => 'Saisissez un e-mail valide, ou un téléphone avec son indicatif pays (+…)',
			'sharing.notFound' => 'Aucun compte ne correspond. Vérifiez que l\'e-mail ou le téléphone est lié à son compte et qu\'il/elle a ouvert l\'application récemment.',
			'sharing.self' => 'Impossible de partager avec vous-même',
			'sharing.failed' => 'Le partage a échoué, réessayez',
			'sharing.pendingInvites' => 'Invitations en attente',
			'sharing.noPendingInvites' => 'Aucune invitation en attente',
			'sharing.sharedByMe' => 'Partagé par moi',
			'sharing.sharedWithMe' => 'Partagé avec moi',
			'sharing.nothingSharedByMe' => 'Vous n\'avez encore rien partagé',
			'sharing.nothingSharedWithMe' => 'Rien n\'a encore été partagé avec vous',
			'sharing.accept' => 'Accepter',
			'sharing.decline' => 'Refuser',
			'sharing.accepted' => 'La recette a été ajoutée à vos recettes',
			'sharing.declined' => 'Invitation refusée',
			'sharing.acceptFailed' => 'L\'acceptation a échoué, réessayez',
			'sharing.acceptQueued' => 'Pas de connexion pour le moment. Vous avez rejoint le partage ; la copie sera ajoutée à la prochaine ouverture de l\'app en ligne.',
			'sharing.collabMissing' => 'Ce partage n’est plus disponible : son propriétaire l’a retiré',
			'sharing.members' => 'Membres',
			'sharing.noMembersYet' => 'Personne n\'a encore accepté',
			'sharing.remove' => 'Retirer',
			'sharing.leave' => 'Quitter',
			'sharing.removed' => 'Membre retiré',
			'sharing.left' => 'Vous avez quitté le partage',
			'sharing.invitedBy' => ({required Object name}) => 'de ${name}',
			'sharing.sharedTag' => 'Partagée',
			'sharing.viewerTag' => 'Lecture seule',
			'sharing.editorTag' => 'Éditeur',
			'sharing.ownerTag' => 'Propriétaire',
			'sharing.syncFailed' => 'Impossible d\'actualiser la recette partagée, version enregistrée affichée',
			'sharing.viewerCannotEdit' => 'Cette recette vous est partagée en lecture seule',
			'sharing.shareAction' => 'Partager',
			'sharing.directoryUnavailable' => 'Le partage n\'est pas encore configuré côté serveur. Déconnectez-vous puis reconnectez-vous ; si cela persiste, les règles Firestore doivent être déployées.',
			'sharing.shareBook' => 'Partager le livre',
			'sharing.sharePlan' => 'Partager le menu',
			'sharing.acceptedBook' => 'Le livre a été ajouté à votre bibliothèque',
			'sharing.acceptedPlan' => 'Le menu a été ajouté à vos menus',
			'sharing.viewerCannotEditBook' => 'Ce livre est partagé avec vous en lecture seule',
			'sharing.viewerCannotEditPlan' => 'Ce menu est partagé avec vous en lecture seule',
			'sharing.kindRecipe' => 'Recette',
			'sharing.kindBook' => 'Livre',
			'sharing.kindPlan' => 'Menu',
			'sharing.recipesTravel' => 'Les recettes qu’il contient sont partagées avec lui',
			'sharing.shareList' => 'Partager la liste de courses',
			'sharing.acceptedList' => 'La liste a été ajoutée à vos listes de courses',
			'sharing.viewerCannotEditList' => 'Cette liste est partagée avec vous en lecture seule',
			'sharing.kindList' => 'liste de courses',
			'sharing.sharedBooksCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '1 livre partagé', other: '${n} livres partagés', ), 
			'sharing.sharedListsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: '1 liste de courses partagée', other: '${n} listes de courses partagées', ), 
			'notifications.title' => 'Notifications',
			'notifications.empty' => 'Aucune notification',
			'notifications.sharedRecipe' => ({required Object name, required Object recipe}) => '${name} a partagé « ${recipe} » avec vous',
			'notifications.asViewer' => 'en lecture seule',
			'notifications.asEditor' => 'en modification',
			'notifications.markAllRead' => 'Tout marquer comme lu',
			'notifications.openRecipe' => 'Ouvrir la recette',
			'notifications.alreadyHandled' => 'Cette invitation a déjà été traitée',
			'notifications.recipeUpdated' => ({required Object name, required Object recipe}) => '${name} a mis à jour « ${recipe} »',
			'notifications.recipeUpdatedHint' => 'Une nouvelle version d’une recette enregistrée est disponible',
			'notifications.refreshCopy' => 'Passer à la nouvelle version',
			'notifications.keepCopy' => 'Garder ma copie',
			'notifications.refreshed' => 'Votre copie a été mise à jour',
			'notifications.keptCopy' => 'Votre copie reste telle quelle',
			'notifications.recipeGone' => 'La recette n’est plus dans la communauté',
			'notifications.deleteAll' => 'Supprimer toutes les notifications',
			'notifications.deleteAllBody' => 'Toutes les notifications seront supprimées.',
			'notifications.openInbox' => 'Ouvrir les notifications',
			'notifications.sharedBook' => ({required Object name, required Object recipe}) => '${name} a partagé le livre « ${recipe} » avec vous',
			'notifications.sharedPlan' => ({required Object name, required Object recipe}) => '${name} a partagé le menu « ${recipe} » avec vous',
			'notifications.adminReply' => 'Réponse de l\'équipe EasyPlate à votre message',
			'notifications.adminTicketNew' => ({required Object name}) => 'Nouvelle demande de ${name}',
			'notifications.adminTicketFollowUp' => ({required Object name}) => '${name} a écrit dans une demande',
			'notifications.adminReplyQuote' => ({required Object excerpt}) => 'Votre message : "${excerpt}"',
			'notifications.adminMessage' => 'Un message d\'EasyPlate',
			'notifications.forumReplyOnMyPost' => ({required Object name, required Object post}) => '${name} a répondu à votre publication « ${post} »',
			'notifications.forumReplyOnThread' => ({required Object name, required Object post}) => '${name} a répondu dans « ${post} »',
			'notifications.openThread' => 'Ouvrir la discussion',
			'notifications.threadGone' => 'Cette discussion a été supprimée',
			'notifications.settings' => 'Paramètres',
			'notifications.sharedList' => ({required Object name, required Object recipe}) => '${name} a partagé la liste de courses « ${recipe} » avec vous',
			'notifications.actionPaywall' => 'Voir Premium',
			'notifications.actionScreen' => 'Ouvrir',
			'notifications.actionUrl' => 'Ouvrir le lien',
			'editor.title' => 'Modifier la recette',
			'editor.recipeTitle' => 'Nom de la recette',
			'editor.titleHint' => 'Par exemple : shakshuka de Jérusalem',
			'editor.topics' => 'Thèmes',
			'editor.titleRequired' => 'Un nom de recette est requis',
			'editor.prepMinutes' => 'Préparation (min)',
			'editor.cookMinutes' => 'Cuisson (min)',
			'editor.amount' => 'Quantité',
			'editor.unit' => 'Unité',
			'editor.ingredientName' => 'Nom de l\'ingrédient',
			'editor.stepHint' => 'Décrivez l\'étape',
			'editor.addIngredient' => 'Ajouter un ingrédient',
			'editor.addStep' => 'Ajouter une étape',
			'editor.removeIngredient' => 'Retirer l\'ingrédient',
			'editor.removeStep' => 'Retirer l\'étape',
			'editor.reorderStep' => 'Réordonner l\'étape',
			'editor.fixSpelling' => 'Corriger l\'orthographe',
			'editor.refining' => 'Correction de la recette...',
			'editor.refineError' => 'Impossible de corriger la recette',
			'editor.spellingFixed' => 'Recette corrigée',
			'editor.noChanges' => 'Aucune faute d\'orthographe trouvée',
			'editor.timesSynced' => 'Les durées des étapes ont été mises à jour',
			'editor.discardTitle' => 'Abandonner les modifications ?',
			'editor.discardBody' => 'Vos modifications ne seront pas enregistrées.',
			'editor.discard' => 'Abandonner',
			'editor.saveOptionsTitle' => 'Comment enregistrer ?',
			'editor.savePlainHint' => 'Enregistrer tel quel, sans attendre',
			'editor.saveWithAi' => 'Enregistrer avec relecture IA',
			'editor.saveWithAiHint' => 'Corriger l\'orthographe et aligner les durées des étapes',
			'bulkImport.title' => 'Importer plusieurs recettes',
			'bulkImport.entry' => 'Importer plusieurs recettes d\'un coup',
			'bulkImport.entryHint' => 'Collez une liste de liens, ou choisissez un export de discussion WhatsApp',
			'bulkImport.pasteHint' => 'Collez ici des liens ou des recettes — chacun sur sa ligne ou son paragraphe',
			'bulkImport.findInText' => 'Chercher les recettes dans le texte',
			'bulkImport.pickExport' => 'Choisir un export de discussion (txt ou zip)',
			'bulkImport.exportHelp' => 'Dans WhatsApp : ouvrez la discussion → Plus → Exporter la discussion → Sans médias, puis partagez-la vers EasyPlate ou enregistrez-la dans Fichiers.',
			'bulkImport.privacyNote' => 'Seul le texte des messages cochés est envoyé — sans noms, numéros ni dates.',
			'bulkImport.noneFound' => 'Aucun lien ni recette trouvé ici',
			'bulkImport.fileUnreadable' => 'Impossible de lire ce fichier',
			'bulkImport.foundCount' => ({required Object count}) => 'Trouvés : ${count}',
			'bulkImport.quotaNote' => 'Chaque recette compte dans votre quota quotidien, comme un import normal.',
			'bulkImport.selectAll' => 'Tout cocher',
			'bulkImport.selectNone' => 'Tout décocher',
			'bulkImport.importCount' => ({required Object count}) => 'Importer ${count}',
			'bulkImport.stop' => 'Arrêter',
			'bulkImport.done' => 'Terminé',
			'bulkImport.leaveWhileRunning' => 'L\'import est en cours. Arrêter et quitter ? Ce qui est déjà enregistré reste.',
			'bulkImport.kindPage' => 'Page de recette',
			'bulkImport.kindVideo' => 'Vidéo',
			'bulkImport.kindText' => 'Recette écrite',
			'bulkImport.statusWaiting' => 'En attente',
			'bulkImport.statusRunning' => 'Import…',
			'bulkImport.statusDone' => 'Enregistrée',
			'bulkImport.statusFailed' => 'Échec',
			'bulkImport.statusSkipped' => 'Ignorée',
			'bulkImport.quotaStopped' => ({required Object done}) => 'Votre quota quotidien est épuisé, nous avons donc arrêté. ${done} recettes enregistrées — le reste pourra être importé demain.',
			'bulkImport.refusedStopped' => ({required Object done}) => 'Arrêt : ce compte ne peut pas analyser de recettes pour le moment. ${done} recettes enregistrées.',
			'bulkImport.stopped' => ({required Object done}) => 'Arrêté. ${done} recettes enregistrées.',
			'bulkImport.finished' => ({required Object done}) => 'C\'est fait ! ${done} recettes enregistrées.',
			'bulkImport.finishedWithFailures' => ({required Object done, required Object failed}) => 'Terminé : ${done} enregistrées, ${failed} en échec.',
			'clipboardPrompt.title' => 'Un lien est dans le presse-papiers',
			'clipboardPrompt.message' => 'L\'ajouter comme recette ?',
			'clipboardPrompt.add' => 'Ajouter',
			'clipboardPrompt.dismiss' => 'Pas maintenant',
			'clipboardPrompt.noLink' => 'Le presse-papiers ne contient plus de lien',
			'ingestion.title' => 'Ajouter une recette',
			'ingestion.pasteText' => 'Coller du texte',
			'ingestion.pasteHint' => 'Collez ici une recette venant de WhatsApp ou de toute autre source',
			'ingestion.webSearch' => 'Rechercher sur le web',
			'ingestion.urlScrape' => 'Lien vers un site',
			'ingestion.socialVideo' => 'Vidéo des réseaux',
			'ingestion.socialVideoHint' => 'Collez un lien vers une vidéo TikTok, Instagram, YouTube ou Facebook',
			'ingestion.socialUnreadable' => 'Impossible de lire cette vidéo. Le compte est peut-être privé, ou la plateforme a bloqué la requête. Vous pouvez copier la description et la coller comme texte.',
			'ingestion.aiRequest' => 'Demander une recette',
			'ingestion.aiRequestHint' => 'Décrivez ce que vous voulez préparer. Par exemple : bouillie de semoule pour un bébé d’un an, avec des fruits',
			'ingestion.parse' => 'Analyser la recette',
			'ingestion.parsing' => 'Analyse de la recette...',
			'ingestion.searching' => 'Recherche de recettes...',
			'ingestion.parseError' => 'Nous n\'avons pas pu analyser la recette',
			'ingestion.reviewTitle' => 'Vérifiez avant d\'enregistrer',
			'ingestion.notConfigured' => 'Cette fonctionnalité nécessite un service externe qui n\'est pas encore configuré',
			'ingestion.openOptionsTitle' => 'Comment ouvrir cette recette ?',
			'ingestion.viewOriginal' => 'Voir l\'original',
			'ingestion.viewOriginalHint' => 'Le texte de la page tel quel, sans traitement — immédiat',
			'ingestion.generateStructured' => 'Créer une recette structurée',
			'ingestion.generateStructuredHint' => 'Extraction automatique des ingrédients, quantités et étapes',
			'ingestion.originalTitle' => 'Recette originale',
			'ingestion.fetchFailed' => 'Impossible de charger la page',
			'ingestion.loadingOriginal' => 'Chargement de la page...',
			'ingestion.structuredFromSite' => 'Lue directement depuis les données structurées du site, sans IA',
			'ingestion.useStructured' => 'Continuer avec la recette structurée',
			'ingestion.preferAi' => 'Traiter avec l\'IA à la place',
			'ingestion.analysisTimedOut' => 'L\'analyse n\'a pas abouti à temps',
			'ingestion.analysisFailed' => 'L\'analyse a échoué',
			'ingestion.unparsedHint' => 'Votre texte est conservé tel quel. Réessayez, modifiez-le à la main, ou enregistrez-le pour l\'analyser plus tard.',
			'ingestion.retryAnalysis' => 'Réessayer',
			'ingestion.editManually' => 'Modifier manuellement',
			'ingestion.saveForLater' => 'Enregistrer et analyser plus tard',
			'ingestion.untitledRecipe' => 'Recette sans titre',
			'ingestion.manual' => 'Saisie manuelle',
			'ingestion.manualHint' => 'Remplissez la recette vous-même, au format structuré — sans IA, sans attente.',
			'ingestion.openBlankEditor' => 'Ouvrir un éditeur vide',
			'ingestion.generate' => 'Créer la recette',
			'ingestion.generating' => 'Rédaction de votre recette...',
			'ingestion.file' => 'Enregistrement / PDF',
			'ingestion.fileHint' => 'Vous pouvez aussi partager un enregistrement ou un PDF directement vers Easy Plate depuis n’importe quelle application, via le bouton de partage habituel.',
			'ingestion.chooseFile' => 'Choisir un fichier',
			'ingestion.replaceFile' => 'Autre fichier',
			'ingestion.fileTooLarge' => 'Les fichiers sont trop volumineux. La limite totale est de 10 Mo, soit environ dix minutes d’enregistrement.',
			'ingestion.textTooLong' => ({required Object max}) => 'Le texte est trop long — jusqu’à ${max} caractères.',
			'ingestion.fileUnsupported' => 'Seuls les fichiers audio et les PDF peuvent être analysés.',
			'ingestion.sharedIn' => ({required Object app}) => 'Depuis ${app}',
			'ingestion.addFile' => 'Ajouter un fichier',
			'ingestion.filesAsOne' => ({required Object count}) => '${count} fichiers — analysés ensemble comme une seule recette, dans l’ordre',
			'ingestion.shareMoreHint' => 'Vous pouvez revenir dans WhatsApp et partager un autre enregistrement : il rejoindra la liste ici.',
			'ingestion.chooseSource' => 'D’où vient la recette ?',
			'ingestion.autoHint' => 'Collez un lien ou une recette, ou écrivez ce qui vous fait envie — on reconnaît le reste',
			'ingestion.autoPicked' => 'Catégorie choisie automatiquement selon le texte · vous pouvez en choisir une autre',
			'ingestion.autoWaiting' => 'La catégorie est choisie automatiquement selon ce que vous écrivez',
			'ingestion.tapForInfo' => 'Touchez une catégorie pour voir ce qu’elle fait',
			'ingestion.sharedAppended' => 'Le texte partagé a été ajouté à la fin',
			'ingestion.autoRunIn' => ({required Object seconds}) => 'Démarrage dans ${seconds}…',
			'ingestion.autoRunTitle' => 'Analyse de la recette partagée',
			'ingestion.autoRunBody' => 'Le lien sera analysé automatiquement. Annulez pour le garder dans le champ.',
			'ingestion.autoRunNow' => 'Commencer maintenant',
			'ingestion.recentTitle' => 'Récents',
			'ingestion.voiceStart' => 'Dicter',
			'ingestion.voiceStop' => 'Arrêter l’enregistrement',
			'ingestion.voiceUnavailable' => 'La reconnaissance vocale n’est pas disponible sur cet appareil',
			'ingestion.addToBookTitle' => 'Ajouter la recette à un livre ?',
			'ingestion.addToBookSkip' => 'Pas maintenant',
			'ingestion.addedToBook' => ({required Object book}) => 'Ajoutée à « ${book} »',
			'ingestion.pasteTextDescription' => 'Vous avez reçu une recette sur WhatsApp, ou copié un texte depuis un site ou un message ? Collez-le ici tel quel. Le modèle repère le nom du plat, les ingrédients avec leurs quantités et les étapes, et range le tout dans un format unique. Sans limite quotidienne.',
			'ingestion.webSearchDescription' => 'Dites-nous ce que vous avez envie de cuisiner et nous cherchons des recettes sur le web. Depuis les résultats, lisez la page d’origine telle quelle ou importez-la dans le format structuré de l’application.',
			'ingestion.webSearchHint' => 'Par exemple : shakshuka, cheesecake, kebbé de betterave',
			'ingestion.urlScrapeDescription' => 'Collez le lien d’une page de recette, site ou blog. Nous lisons la page, ignorons les publicités et les histoires autour, et n’extrayons que la recette : ingrédients, quantités et étapes. Sur beaucoup de sites, cela n’entame même pas votre quota quotidien.',
			'ingestion.urlScrapeHint' => 'https://www.exemple.fr/recette/...',
			'ingestion.invalidUrl' => 'Ce lien n’est pas valide. Collez une adresse complète commençant par http:// ou https://',
			'ingestion.socialVideoDescription' => 'Collez le lien d’une vidéo TikTok, Instagram, YouTube ou Facebook. Nous la regardons pour vous, écoutons ce qui est dit, lisons les sous-titres et la description, et en faisons une recette écrite et structurée. Comptez environ une minute.',
			'ingestion.aiRequestDescription' => 'Pas de recette, juste une idée ? Décrivez le plat, pour qui il est et ce qui compte pour vous : le modèle écrit une recette complète qui respecte vos préférences alimentaires.',
			'ingestion.manualDescription' => 'Écrivez la recette vous-même, directement dans l’éditeur structuré : nom, ingrédients avec quantités et unités, étapes. Sans IA, sans attente. Idéal pour la recette de grand-mère que vous connaissez par cœur.',
			'ingestion.fileDescription' => 'Choisissez un fichier audio où quelqu’un lit ou raconte la recette, un message vocal WhatsApp ou un PDF de recette. Nous transcrivons et lisons tout, puis en extrayons une recette propre. Plusieurs fichiers peuvent être joints : ils sont analysés ensemble comme une seule recette.',
			'ingestion.saveFailed' => 'Impossible d\'enregistrer la recette. Réessayez.',
			'ingestion.recordingTag' => 'Enregistrement',
			'ingestion.filePhoto' => 'Fichier / photo',
			'ingestion.filePhotoDescription' => 'Photographiez une page de livre de cuisine ou une recette manuscrite, choisissez une capture d’écran dans votre galerie (d’un post Instagram, par exemple), ou joignez un enregistrement, un message vocal WhatsApp ou un PDF. Nous lisons tout et en extrayons une recette propre. Plusieurs photos ou fichiers sont analysés ensemble comme une seule recette — une recette sur deux pages, par exemple.',
			'ingestion.filePhotoHint' => 'Vous pouvez aussi partager une photo, une capture d’écran, un enregistrement ou un PDF directement vers Easy Plate depuis n’importe quelle application, via le bouton de partage habituel.',
			'ingestion.takePhoto' => 'Prendre une photo',
			'ingestion.fromGallery' => 'Depuis la galerie',
			'ingestion.photoTag' => 'Photo',
			'ingestion.filePhotoUnsupported' => 'Seuls les photos, les fichiers audio et les PDF peuvent être analysés.',
			'ingestion.sizeKb' => ({required Object n}) => '${n} Ko',
			'ingestion.sizeMb' => ({required Object n}) => '${n} Mo',
			'ingestion.videoPhotoTitle' => 'Image tirée de la vidéo',
			'ingestion.videoPhotoHint' => 'Choisissez l’image qui représentera la recette. Vous pourrez la changer plus tard.',
			'ingestion.videoPhotoCover' => 'Image du post',
			'ingestion.videoPhotoNone' => 'Sans image',
			'ingestion.videoPhotoFailed' => 'Impossible d’enregistrer cette image, essayez-en une autre',
			'ingestion.suggestForMe' => 'Suggestions pour moi',
			'ingestion.suggestForMeHint' => 'Écrivez ce dont vous avez envie (par exemple des desserts) ou laissez vide, et recevez jusqu\'à 10 recettes du web adaptées à vos préférences. Choisissez-en une, analysez-la et enregistrez-la, puis revenez pour la suivante.',
			'ingestion.suggesting' => 'Recherche de recettes pour vous…',
			'ingestion.suggestionsTitle' => 'Choisies pour vous',
			'ingestion.suggestionsHint' => 'Choisissez une recette à analyser. Après l\'enregistrement, vous revenez ici pour la suivante.',
			'ingestion.savedFromList' => 'Recette enregistrée. Choisissez la suivante',
			'ingestion.savedTag' => 'Enregistrée',
			'ingestion.suggestionsDone' => 'Terminé',
			'ingestion.backToResults' => 'Retour à la liste',
			'ingestion.suggestionsEmpty' => 'Aucune suggestion pour l\'instant. Réessayez dans un moment.',
			'ingestion.suggestTopicLabel' => 'De quoi avez-vous envie ? (facultatif)',
			'ingestion.suggestTopicHint' => 'Par exemple : desserts, dîner rapide, soupes',
			'ingestion.suggestDietLabel' => 'Régime pour cette recherche',
			'ingestion.suggestDietNote' => 'Part de vos préférences. Le modifier ici ne change pas vos réglages.',
			'ingestion.suggestDietReset' => 'Revenir à mes préférences',
			'ingestion.suggestSearch' => 'Trouver des suggestions',
			'mealPlanner.title' => 'Planification des repas',
			'mealPlanner.fillWeek' => 'Remplir ma semaine',
			'mealPlanner.fillWeekHint' => 'Remplit les repas vides avec vos recettes, sans répétition',
			'mealPlanner.fillWeekDone' => ({required Object count}) => '${count} repas remplis avec vos recettes',
			'mealPlanner.fillWeekPartial' => ({required Object filled, required Object total}) => '${filled} repas remplis sur ${total} — pas assez de recettes adaptées pour le reste',
			'mealPlanner.fillWeekNothing' => 'Aucun repas vide à remplir',
			'mealPlanner.fillWeekNoRecipes' => 'Aucune de vos recettes ne convient aux repas vides',
			'mealPlanner.copyWeek' => 'Copier la semaine dernière',
			'mealPlanner.copyWeekHint' => 'Copie les plats d\'un menu précédent dans les repas vides',
			'mealPlanner.copyWeekPick' => 'Copier depuis quel menu ?',
			'mealPlanner.copyWeekDone' => ({required Object count, required Object name}) => '${count} repas copiés depuis « ${name} »',
			'mealPlanner.copyWeekNothing' => 'Aucun repas vide où copier',
			'mealPlanner.copyWeekNoSource' => 'Aucun menu précédent avec des plats à copier',
			'mealPlanner.clearDay' => 'Vider la journée',
			'mealPlanner.dayCleared' => 'Les plats de la journée ont été retirés',
			'mealPlanner.mealRemoved' => 'Repas supprimé',
			'mealPlanner.dishRemoved' => 'Plat retiré',
			'mealPlanner.emptyWeek' => 'Cette semaine est encore vide',
			'mealPlanner.emptyWeekHint' => 'Remplissez-la avec vos recettes en un geste, ou copiez la semaine dernière',
			'mealPlanner.newPlan' => 'Nouveau menu',
			'mealPlanner.planName' => 'Nom du menu',
			'mealPlanner.addMeal' => 'Ajouter un repas',
			'mealPlanner.mealName' => 'Nom du repas',
			'mealPlanner.addItem' => 'Ajouter un élément',
			'mealPlanner.pickRecipe' => 'Choisir une recette',
			'mealPlanner.quickEntry' => 'Élément rapide',
			'mealPlanner.noPlans' => 'Aucun menu pour l\'instant. Créez votre premier !',
			'mealPlanner.addMealHint' => 'Choisissez une recette ou ajoutez un élément rapide',
			'mealPlanner.breakfast' => 'Petit-déjeuner',
			'mealPlanner.lunch' => 'Déjeuner',
			'mealPlanner.dinner' => 'Dîner',
			'mealPlanner.morningSnack' => 'Collation du matin',
			'mealPlanner.afternoonSnack' => 'Collation de l\'après-midi',
			'mealPlanner.eveningSnack' => 'Collation du soir',
			'mealPlanner.template' => 'Modèle de départ',
			'mealPlanner.templateFree' => 'Commencer à vide',
			'mealPlanner.templateThree' => '3 repas',
			'mealPlanner.templateSix' => '6 repas',
			'mealPlanner.templateFreeHint' => 'Un menu vide — ajoutez les repas vous-même',
			'mealPlanner.templateThreeHint' => 'Petit-déjeuner, déjeuner et dîner chaque jour',
			'mealPlanner.templateSixHint' => '3 repas principaux et des collations chaque jour',
			'mealPlanner.nameRequired' => 'Donnez un nom au menu',
			'mealPlanner.products' => 'Produits',
			'mealPlanner.addProduct' => 'Ajouter un produit',
			'mealPlanner.productName' => 'Nom du produit',
			'mealPlanner.noProducts' => 'Sans produits, l\'élément rejoint la liste de courses comme une seule ligne à son nom',
			'mealPlanner.itemName' => 'Nom de l\'élément',
			'mealPlanner.editItem' => 'Modifier l\'élément',
			'mealPlanner.planOptions' => 'Options du plan',
			'mealPlanner.deletePlan' => 'Supprimer le plan',
			'mealPlanner.deletePlanConfirm' => ({required Object name}) => 'Supprimer le plan « ${name} » ? Ses repas seront supprimés aussi.',
			'mealPlanner.leavePlanConfirm' => ({required Object name}) => 'Quitter le plan partagé « ${name} » ? Il sera retiré de votre liste.',
			'mealPlanner.planDeleted' => 'Plan supprimé',
			'groceryList.title' => 'Liste de courses',
			'groceryList.voiceAdd' => 'Dicter les articles',
			'groceryList.voiceListening' => 'À l\'écoute… ex. : lait, œufs et deux paquets de pain',
			'groceryList.voiceHeard' => ({required Object count}) => '${count} articles entendus — retirez-en avant d\'ajouter',
			'groceryList.voiceAddAll' => ({required Object count}) => 'Ajouter ${count} articles',
			'groceryList.voiceNothing' => 'Aucun article compris, réessayez',
			'groceryList.voiceUnavailable' => 'La reconnaissance vocale n\'est pas disponible sur cet appareil',
			'groceryList.itemsAdded' => ({required Object count}) => '${count} articles ajoutés',
			'groceryList.boughtAll' => 'Tout acheté',
			'groceryList.boughtAllDone' => ({required Object count}) => '${count} articles cochés',
			'groceryList.itemRemoved' => 'Article supprimé',
			'groceryList.checkedDeleted' => ({required Object count}) => '${count} articles supprimés',
			'groceryList.listDeletedUndo' => ({required Object name}) => 'Liste « ${name} » supprimée',
			'groceryList.aisleSort' => 'Par rayon',
			'groceryList.aisleProduce' => 'Fruits et légumes',
			'groceryList.aisleDairy' => 'Crèmerie et œufs',
			'groceryList.aisleBakery' => 'Boulangerie',
			'groceryList.aisleMeat' => 'Viande et poisson',
			'groceryList.aisleDryGoods' => 'Épicerie',
			'groceryList.aisleFrozen' => 'Surgelés',
			'groceryList.aisleCleaning' => 'Entretien et maison',
			'groceryList.aisleOther' => 'Divers',
			'groceryList.aggregated' => 'Regroupée à partir de tous les menus actifs',
			'groceryList.addItem' => 'Nouvel élément',
			'groceryList.category' => 'Catégorie',
			'groceryList.breakdownTitle' => 'Origine des quantités',
			'groceryList.collectionProgress' => 'Progression de la collecte',
			'groceryList.itemsCollected' => ({required Object collected, required Object total}) => '${collected} sur ${total} articles collectés',
			'groceryList.adjustAmounts' => 'Ajuster les quantités',
			'groceryList.buffer' => 'Quantité supplémentaire',
			'groceryList.share' => 'Partager la liste',
			'groceryList.empty' => 'La liste est vide pour le moment',
			'groceryList.uncheckedSection' => 'À collecter',
			'groceryList.checkedSection' => 'Collectés',
			'groceryList.selectAll' => 'Tout sélectionner',
			'groceryList.clearAll' => 'Tout désélectionner',
			'groceryList.deleteChecked' => 'Supprimer les collectés',
			'groceryList.amount' => 'Quantité',
			'groceryList.unit' => 'Unité',
			'groceryList.lastSource' => 'Au moins une source doit rester',
			'groceryList.itemName' => 'Nom de l\'article',
			'groceryList.planFilter' => 'Tous les menus',
			'groceryList.choosePlans' => 'Choisir les menus',
			'groceryList.plansSelected' => ({required Object count}) => '${count} menus sélectionnés',
			'groceryList.onePlanSelected' => 'Un menu sélectionné',
			'groceryList.noPlansToPick' => 'Aucun menu à choisir pour l\'instant',
			'groceryList.allPlansHint' => 'Agrégé depuis tous les menus',
			'groceryList.selectPlansTitle' => 'Quels menus alimentent cette liste ?',
			'groceryList.applySelection' => 'Mettre à jour',
			'groceryList.selectAllPlans' => 'Tous les menus',
			'groceryList.myLists' => 'Mes listes',
			'groceryList.listsCount' => ({required Object count}) => '${count} listes',
			'groceryList.oneList' => 'Une liste',
			'groceryList.newList' => 'Nouvelle liste',
			'groceryList.newListTitle' => 'Nouvelle liste de courses',
			'groceryList.listName' => 'Nom de la liste',
			'groceryList.defaultListName' => 'Liste de courses',
			'groceryList.fromPlans' => 'Depuis les menus',
			'groceryList.fromPlansHint' => 'Regroupe les recettes de vos menus',
			'groceryList.fromRecipe' => 'Depuis une recette',
			'groceryList.fromRecipeHint' => 'Les ingrédients d’une seule recette',
			'groceryList.emptyList' => 'Liste vide',
			'groceryList.emptyListHint' => 'Vous ajoutez les articles vous-même',
			'groceryList.sourcePlans' => 'Depuis les menus',
			'groceryList.sourceRecipe' => ({required Object title}) => 'Depuis la recette « ${title} »',
			'groceryList.sourceManual' => 'Liste manuelle',
			'groceryList.renameList' => 'Renommer la liste',
			'groceryList.deleteList' => 'Supprimer la liste',
			'groceryList.deleteListConfirm' => ({required Object name}) => '« ${name} » et tous ses articles seront supprimés.',
			'groceryList.progress' => ({required Object checked, required Object total}) => '${checked}/${total}',
			'groceryList.servings' => 'Portions',
			'groceryList.timesOver' => 'Quantité',
			'groceryList.scaleValue' => ({required Object value}) => '×${value}',
			'groceryList.rebuildFromRecipe' => 'Reconstruire depuis la recette',
			'groceryList.createFromRecipe' => 'Créer une liste de courses',
			'groceryList.createList' => 'Créer la liste',
			'groceryList.recipeListTitle' => 'Liste de courses depuis une recette',
			'groceryList.recipeListHint' => 'Les ingrédients de la recette, selon la quantité préparée',
			'groceryList.listCreated' => ({required Object name}) => 'La liste « ${name} » a été créée',
			'groceryList.openList' => 'Ouvrir la liste',
			'groceryList.stayHere' => 'Rester ici',
			'groceryList.noIngredients' => 'Cette recette n’a aucun ingrédient à acheter',
			'groceryList.addFirstItem' => 'Ajouter un article',
			'groceryList.leaveListConfirm' => ({required Object name}) => 'Quitter la liste partagée « ${name} » ? Elle sera retirée de vos listes.',
			'receipt.title' => 'Scanner un ticket',
			'receipt.subtitle' => 'Photographiez un ticket ou importez un PDF, les prix sont gardés pour votre liste de courses',
			'receipt.camera' => 'Photographier le ticket',
			'receipt.cameraHint' => 'Ticket long ? Prenez plusieurs photos, nous les fusionnons',
			'receipt.gallery' => 'Choisir dans la galerie',
			'receipt.pdf' => 'Fichier PDF',
			'receipt.addPhoto' => 'Autre photo',
			'receipt.scan' => 'Scanner',
			'receipt.scanning' => 'Lecture du ticket…',
			'receipt.pagesCount' => ({required Object count}) => '${count} photos',
			'receipt.scanFailed' => 'Impossible de lire le ticket. Essayez une photo plus nette ou un PDF.',
			'receipt.deleteFailed' => 'Suppression impossible. Vérifiez la connexion et réessayez.',
			'receipt.renameFailed' => 'Impossible de renommer le magasin. Vérifiez la connexion et réessayez.',
			'receipt.reviewTitle' => 'Ce qui a été lu',
			'receipt.reviewSubtitle' => 'Corrigez les noms et les prix avant d’enregistrer',
			'receipt.store' => 'Magasin',
			'receipt.date' => 'Date',
			'receipt.receiptTotal' => 'Total du ticket',
			'receipt.itemsTotal' => 'Total des produits lus',
			'receipt.captured' => 'Produits lus',
			'receipt.capturedCount' => ({required Object count}) => '${count} produits',
			'receipt.unreadable' => 'Non lu',
			'receipt.unreadableHint' => 'Notes sur les lignes illisibles. Ajoutez-les à la main ci-dessous si besoin.',
			'receipt.addLine' => 'Ajouter un produit',
			'receipt.itemName' => 'Nom du produit',
			'receipt.price' => 'Prix unitaire',
			'receipt.quantity' => 'Quantité',
			'receipt.removeLine' => 'Supprimer la ligne',
			'receipt.shareToggle' => 'Partager les prix avec la communauté',
			'receipt.shareHint' => 'Noms de produits et prix seulement. Ni le magasin, ni la date, ni qui a payé.',
			'receipt.save' => 'Enregistrer les prix',
			'receipt.saved' => ({required Object count}) => '${count} prix enregistrés',
			'receipt.savedShared' => ({required Object count}) => '${count} prix enregistrés et partagés',
			'receipt.savedShareQuota' => ({required Object count}) => '${count} prix enregistrés. Vous avez atteint la limite de partage du jour, ils n\'ont donc pas été partagés',
			'receipt.savedShareFailed' => ({required Object count}) => '${count} prix enregistrés. Le partage avec la communauté a échoué',
			'receipt.pdfTooLarge' => 'Ce PDF est trop volumineux. La limite est de 10 Mo.',
			'receipt.nothingToSave' => 'Aucun produit à enregistrer',
			'receipt.estimated' => 'Estimation d’après vos données',
			'receipt.estimatedTotal' => 'Coût estimé',
			'receipt.noData' => 'Pas de données',
			'receipt.fromReceipt' => 'De votre ticket',
			'receipt.fromCommunity' => 'Médiane de la communauté',
			'receipt.unpriced' => ({required Object count}) => '${count} articles sans prix',
			'receipt.priceBook' => 'Mes prix',
			'receipt.priceBookEmpty' => 'Aucun ticket scanné pour l’instant. Scannez le premier pour voir ce que coûtent les courses.',
			'receipt.deleteRecord' => 'Supprimer le prix',
			'receipt.cameraGuide' => 'Placez le ticket dans le cadre',
			'receipt.cameraHold' => 'Ne bougez plus…',
			'receipt.cameraCaptured' => 'Capturé !',
			'receipt.cameraUnavailable' => 'Pas d’accès à la caméra',
			'receipt.perUnit' => 'l’unité',
			'receipt.perKg' => 'le kg',
			'receipt.perLiter' => 'le litre',
			'receipt.printedAs' => ({required Object name}) => 'Imprimé : ${name}',
			'receipt.receipts' => 'Tickets',
			'receipt.prices' => 'Prix',
			'receipt.sortBy' => 'Trier',
			'receipt.sortDate' => 'Date',
			'receipt.sortStore' => 'Magasin',
			'receipt.sortTotal' => 'Montant',
			'receipt.sortName' => 'Nom',
			'receipt.noReceipts' => 'Aucun ticket enregistré',
			'receipt.noPrices' => 'Aucun prix enregistré',
			'receipt.deleteReceipt' => 'Supprimer le ticket',
			'receipt.deleteReceiptBody' => 'Le ticket et tous les prix lus dessus seront supprimés.',
			'receipt.addPrice' => 'Ajouter un prix',
			'receipt.addPriceHint' => 'Sans ticket : un prix payé ou connu',
			'receipt.manualSource' => 'Saisi à la main',
			'receipt.lastPaid' => 'Dernier prix payé',
			'receipt.priceSaved' => 'Prix enregistré',
			'receipt.itemsInReceipt' => ({required Object count}) => '${count} produits',
			'receipt.search' => 'Rechercher un produit',
			'receipt.viewImage' => 'Image du ticket',
			'receipt.noImage' => 'Aucune image gardée pour ce ticket',
			'receipt.pdfFile' => 'Ticket issu d’un PDF',
			'receipt.filter' => 'Filtrer',
			'receipt.filterAll' => 'Tout',
			'receipt.periodAll' => 'Toute la période',
			'receipt.period30' => '30 jours',
			'receipt.period90' => '90 jours',
			'receipt.sourceReceipt' => 'Des tickets',
			'receipt.sourceManual' => 'Saisis à la main',
			'receipt.deleteProduct' => 'Supprimer le produit',
			_ => null,
		} ?? switch (path) {
			'receipt.deleteProductBody' => 'Tous les prix enregistrés pour ce produit seront supprimés.',
			'receipt.pickFromPrices' => 'Choisir dans mes prix',
			'receipt.pickerTitle' => 'Mes produits',
			'receipt.existingPrice' => ({required Object price}) => 'Déjà connu : ${price}',
			'receipt.keepNew' => 'Nouveau prix',
			'receipt.keepOld' => 'Ancien prix',
			'receipt.keepAverage' => 'Moyenne',
			'receipt.deleteReceiptOnly' => 'Supprimer le ticket seulement',
			'receipt.deleteReceiptOnlyHint' => 'Les prix lus dessus restent',
			'receipt.deleteReceiptAndPrices' => 'Supprimer le ticket et ses prix',
			'receipt.deleteAll' => 'Supprimer tous les prix',
			'receipt.deleteAllBody' => 'Tous les prix, tickets et choix seront supprimés. Irréversible.',
			'receipt.pricingTitle' => 'Quel prix utiliser',
			'receipt.pricingLatest' => 'Le dernier',
			'receipt.pricingAverage' => 'Moyenne de tous',
			'receipt.pricingStore' => 'Par magasin',
			'receipt.pricingReceipts' => 'Tickets choisis',
			'receipt.pricingActive' => ({required Object price}) => 'Utilisé : ${price}',
			'receipt.history' => 'Historique des prix',
			'receipt.noStore' => 'Sans magasin',
			'receipt.pricingSaved' => 'Choix enregistré',
			'receipt.renameStore' => 'Renommer le magasin',
			'receipt.storeName' => 'Nom du magasin',
			'receipt.allStores' => 'Tous les magasins',
			'receipt.applyFilters' => 'Appliquer',
			'receipt.clearFilters' => 'Effacer',
			'unit.gram' => 'g',
			'unit.kilogram' => 'kg',
			'unit.milliliter' => 'ml',
			'unit.liter' => 'L',
			'unit.teaspoon' => 'c. à c.',
			'unit.tablespoon' => 'c. à s.',
			'unit.cup' => 'tasse',
			'unit.unit' => 'unité',
			'unit.pinch' => 'pincée',
			'unit.unspecified' => '—',
			'image.add' => 'Ajouter une photo',
			'image.change' => 'Changer la photo',
			'image.gallery' => 'Choisir dans la galerie',
			'image.camera' => 'Prendre une photo',
			'image.remove' => 'Supprimer la photo',
			'image.generate' => 'Créer avec l’IA',
			'image.generating' => 'Création de l’image… cela prend quelques secondes',
			'image.generateFailed' => 'La création de l’image a échoué, réessayez',
			'image.coverTitle' => 'Quelle couverture créer ?',
			'image.coverHint' => 'Choisissez une catégorie, écrivez quelque chose, ou les deux',
			'image.coverFreeText' => 'Texte libre, ex. : burgers',
			'image.coverRequired' => 'Choisissez une catégorie ou écrivez quelque chose',
			'image.coverGenerate' => 'Créer la couverture',
			'image.themeKids' => 'Enfants',
			'image.themeHealthy' => 'Sain',
			'image.themeIndulgent' => 'Gourmand',
			'image.themeSweets' => 'Desserts et pâtisserie',
			'image.themeMeat' => 'Viandes et grill',
			'image.themeVegan' => 'Végan',
			'image.themeHolidays' => 'Fêtes',
			'image.themeQuick' => 'Rapide et simple',
			'image.webSearch' => 'Rechercher sur Google Images',
			'image.webSearchTitle' => 'Recherche d’image',
			'image.webSearchHint' => 'Que chercher ? ex. kubbeh à la betterave',
			'image.webSearchEmpty' => 'Aucune image trouvée, essayez d’autres mots',
			'image.webSearchFailed' => 'La recherche a échoué, réessayez',
			'image.webSearchQuota' => 'Vous avez atteint la limite de recherches d\'images pour aujourd\'hui. Réessayez demain',
			'image.webSearchUnavailable' => 'La recherche d’images n’est pas disponible pour le moment',
			'image.webSearchEnd' => 'Ce sont tous les résultats',
			'image.webSearchDownloadFailed' => 'Impossible de télécharger cette image, essayez-en une autre',
			'nav.library' => 'Livres',
			'nav.recipes' => 'Recettes',
			'nav.mealPlan' => 'Repas',
			'nav.groceries' => 'Courses',
			'nav.settings' => 'Réglages',
			'nav.community' => 'Communauté',
			'update.forcedTitle' => 'Mise à jour requise',
			'update.forcedBody' => 'Cette version d’EasyPlate n’est plus prise en charge. Mettez l’application à jour pour continuer.',
			'update.optionalTitle' => 'Une nouvelle version est disponible',
			'update.optionalBody' => 'Mettez à jour pour profiter des dernières améliorations.',
			'update.updateNow' => 'Mettre à jour',
			'update.later' => 'Ignorer',
			'ads.badge' => 'Publicité',
			'ads.freeViewsLeft' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Il vous reste ${count} recette gratuite aujourd\'hui', other: 'Il vous reste ${count} recettes gratuites aujourd\'hui', ), 
			'ads.rewardedViewsLeft' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Il reste ${count} ouverture avec une courte vidéo aujourd\'hui', other: 'Il reste ${count} ouvertures avec une courte vidéo aujourd\'hui', ), 
			'ads.sharedQuotaReached' => 'Vous avez atteint la limite quotidienne de recettes partagées. Elle se réinitialise demain !',
			'ads.unlockRecipeTitle' => 'Débloquer une recette partagée',
			'ads.unlockRecipeMessage' => ({required Object count}) => 'Regardez une courte vidéo pour débloquer cette recette (${count} restantes aujourd\'hui)',
			'ads.aiQuotaLeft' => ({required Object remaining, required Object total}) => 'Il vous reste ${remaining}/${total} extractions IA aujourd\'hui',
			'ads.aiQuotaReached' => 'Vous avez atteint la limite quotidienne d\'extractions IA. Elle rouvre demain !',
			'ads.aiQuotaWeekLeft' => ({required Object remaining, required Object total}) => 'cette semaine : ${remaining}/${total}',
			'ads.aiWeeklyQuotaReached' => ({required Object n}) => 'Vous avez utilisé les ${n} extractions IA de la semaine. Elles se renouvellent dimanche. Premium n’a pas de limite hebdomadaire.',
			'ads.aiLockedHint' => 'L\'extraction depuis un lien nécessite de regarder une courte vidéo',
			'ads.unlockAiTitle' => 'Extraire une recette avec l\'IA',
			'ads.unlockAiMessage' => ({required Object count}) => 'Regardez une courte vidéo pour extraire la recette du lien (${count} restantes aujourd\'hui)',
			'ads.watchVideo' => 'Regarder la vidéo',
			'ads.parseWithVideo' => 'Regarder une vidéo et analyser',
			'ads.blockedForToday' => 'Bloqué pour aujourd\'hui',
			'ads.loadingVideo' => 'Chargement de la vidéo...',
			'ads.videoNotCompleted' => 'La vidéo n\'a pas été terminée, la recette reste verrouillée',
			'ads.videoUnavailable' => 'Aucune vidéo disponible pour le moment, réessayez dans un instant',
			'premium.title' => 'EasyPlate Premium',
			'premium.headline' => 'Sans publicité, plus d’IA',
			'premium.subtitle' => 'Tout ce qu\'EasyPlate sait faire, avec bien plus d’IA chaque jour.',
			'premium.benefitNoAds' => 'Aucune publicité dans les fils de la communauté',
			'premium.benefitShared' => 'Recettes partagées sans limite quotidienne',
			'premium.benefitAi' => ({required Object count}) => 'Extraction de recettes par IA depuis n’importe quel lien, jusqu’à ${count} par jour',
			'premium.periodWeekly' => 'Hebdomadaire',
			'premium.periodMonthly' => 'Mensuel',
			'premium.periodTwoMonth' => 'Tous les 2 mois',
			'premium.periodThreeMonth' => 'Trimestriel',
			'premium.periodSixMonth' => 'Tous les 6 mois',
			'premium.periodAnnual' => 'Annuel',
			'premium.periodLifetime' => 'À vie',
			'premium.bestValue' => 'Meilleure offre',
			'premium.subscribeFor' => ({required Object price}) => 'S\'abonner pour ${price}',
			'premium.buyFor' => ({required Object price}) => 'Acheter pour ${price}',
			'premium.restore' => 'Restaurer les achats',
			'premium.restored' => 'Votre abonnement a été restauré',
			'premium.nothingToRestore' => 'Aucun achat à restaurer',
			'premium.activeTitle' => 'Premium actif',
			'premium.activeBody' => 'Merci ! Les publicités et les limites quotidiennes sont désactivées sur ce compte.',
			'premium.manage' => 'Gérer l’abonnement',
			'premium.cancel' => 'Annuler l’abonnement',
			'premium.cancelNote' => 'L’annulation désactive le renouvellement automatique. Premium reste actif jusqu’à la fin de la période déjà payée. Aucun remboursement.',
			'premium.unavailable' => 'Les abonnements ne sont pas disponibles pour le moment. Réessayez plus tard.',
			'premium.purchaseFailed' => 'L\'achat n\'a pas abouti',
			'premium.purchased' => 'Bienvenue dans Premium !',
			'premium.legal' => 'L\'abonnement se renouvelle automatiquement à la fin de chaque période, sauf annulation au moins 24 heures avant son terme. Le paiement est prélevé sur votre compte de la boutique et peut être géré ou annulé dans ses réglages.',
			'premium.terms' => 'Conditions d\'utilisation',
			'premium.privacy' => 'Politique de confidentialité',
			'premium.startFor' => ({required Object price}) => 'Commencer à ${price}',
			'premium.startFree' => 'Commencer gratuitement',
			'premium.free' => 'Gratuit',
			'premium.introDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'le premier jour', other: 'les ${n} premiers jours', ), 
			'premium.introWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'la première semaine', other: 'les ${n} premières semaines', ), 
			'premium.introMonths' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'le premier mois', other: 'les ${n} premiers mois', ), 
			'premium.introYears' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'la première année', other: 'les ${n} premières années', ), 
			'premium.introPaidTerms' => ({required Object price, required Object span, required Object then}) => '${price} ${span}, puis ${then}. Le prix change automatiquement.',
			'premium.introFreeTerms' => ({required Object span, required Object then}) => 'Gratuit ${span}, puis ${then}. La facturation démarre automatiquement.',
			'premium.redeem' => 'J\'ai un code promo',
			'premium.redeemTitle' => 'Code promo',
			'premium.redeemHint' => 'Saisissez le code reçu',
			'premium.redeemConfirm' => 'Utiliser dans la boutique',
			'premium.perWeekly' => 'par semaine',
			'premium.perMonthly' => 'par mois',
			'premium.perTwoMonth' => 'tous les 2 mois',
			'premium.perThreeMonth' => 'tous les 3 mois',
			'premium.perSixMonth' => 'tous les 6 mois',
			'premium.perAnnual' => 'par an',
			'premium.tierPro' => 'Pro',
			'premium.tierDuo' => 'Pro Duo',
			'premium.tierFamily' => 'Pro Family',
			'premium.tierProHint' => 'Un compte',
			'premium.tierDuoHint' => '2 comptes, tout synchronisé',
			'premium.tierFamilyHint' => 'Jusqu’à 6 comptes, tout synchronisé',
			'premium.benefitHousehold' => ({required Object n}) => 'Compte partagé pour ${n} personnes : recettes, plans et listes synchronisés',
			'premium.switchTitle' => 'Changer de formule',
			'premium.switchHint' => 'Passez à une autre formule à tout moment. Le changement est immédiat et le temps restant sur votre formule actuelle est crédité.',
			'premium.switchInherited' => 'Votre formule vient de votre foyer. Seule la personne qui paie le foyer peut la changer.',
			'premium.currentPlan' => 'Votre formule',
			'premium.switchTo' => ({required Object price}) => 'Changer pour ${price}',
			'premium.switched' => 'Formule modifiée',
			'premium.webRow' => 'Passer à Premium ou gérer sur le site',
			'premium.webRowHint' => 'Carte, Apple Pay ou Google Pay, sans commission de store',
			'premium.webManagedTitle' => 'Votre abonnement a été acheté sur le site',
			'premium.webManagedBody' => 'Changer de formule, annuler ou modifier le moyen de paiement se fait depuis votre compte sur le site.',
			'premium.otherStoreBody' => 'Votre forfait a été acheté dans l\'autre boutique d\'applications (App Store ou Google Play). Le changement ou la résiliation se fait là-bas.',
			'premium.paymentPending' => 'Votre paiement est en attente. Premium s\'activera tout seul une fois validé, inutile d\'acheter à nouveau.',
			'premium.webOpen' => 'Ouvrir le site',
			'premium.webLinkFailed' => 'Impossible d’ouvrir le site. Réessayez.',
			'upsell.channelName' => 'Offres Premium',
			'upsell.nudge1Title' => 'Votre essai gratuit de Premium vous attend',
			'upsell.nudge1Body' => 'Sans pub, plus d’IA chaque jour et tous les outils verrouillés. Résiliable à tout moment.',
			'upsell.nudge3Title' => 'On cuisine quoi cette semaine ?',
			'upsell.nudge3Body' => 'Avec Premium, ajoutez une recette depuis un lien, une vidéo ou un fichier sans attendre de pub. Essayez gratuitement.',
			'upsell.nudge5Title' => 'Votre essai gratuit est toujours ouvert',
			'upsell.nudge5Body' => 'Essayez Premium gratuitement, sans engagement. Résiliation en un geste dans les réglages du store.',
			'upsell.abandonedTitle' => 'Encore en réflexion ?',
			'upsell.abandonedBody' => 'Premium vous attend toujours : sans pub et plus d’IA chaque jour. Résiliable à tout moment dans les réglages du store.',
			'upsell.quotaPremium' => 'Premium : sans vidéos, sans attente',
			'upsell.quotaSpentTitle' => 'Le quota du jour est épuisé',
			'upsell.quotaSpentPitch' => 'Premium vous donne plus chaque jour, sans vidéos ni pubs.',
			'upsell.quotaSpentConfirm' => 'Essayer Premium',
			'upsell.notNow' => 'Pas maintenant',
			'upsell.seePlans' => 'Voir Premium',
			'upsell.tryFree' => 'Essayer gratuitement',
			'upsell.tryFreeDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Essayer 1 jour gratuit', other: 'Essayer ${n} jours gratuits', ), 
			'upsell.momentTitle' => ({required Object n}) => 'Déjà ${n} recettes enregistrées !',
			'upsell.momentBody' => ({required Object count}) => 'Avec Premium : jusqu’à ${count} analyses IA par jour sans vidéos, sans pub, et tous les outils verrouillés en compte gratuit.',
			'upsell.headlineB' => 'Cuisinez plus, cherchez moins',
			'upsell.headlineC' => 'Votre cuisine, niveau supérieur',
			'upsell.colFree' => 'Gratuit',
			'upsell.colPremium' => 'Premium',
			'upsell.rowAi' => 'Analyses IA de recettes',
			'upsell.perDayWithVideo' => ({required Object n}) => '${n} par jour, avec une vidéo',
			'upsell.perDayAndWeekWithVideo' => ({required Object n, required Object w}) => '${n} par jour, jusqu’à ${w} par semaine, avec une vidéo',
			'upsell.perDay' => ({required Object n}) => 'Jusqu’à ${n} par jour',
			'upsell.none' => '—',
			'upsell.rowAds' => 'Publicités',
			'upsell.adsYes' => 'Oui',
			'upsell.adsNo' => 'Aucune',
			'upsell.rowShared' => 'Recettes de la communauté',
			'upsell.sharedFree' => ({required Object n, required Object m}) => '${n} par jour + ${m} avec une vidéo',
			'upsell.noDailyLimit' => 'Sans limite quotidienne',
			'upsell.cancelAnytime' => 'Sans engagement. Résiliable à tout moment dans les réglages du store.',
			'upsell.continueFree' => 'Continuer gratuitement',
			'walkthrough.title' => 'Guide',
			'walkthrough.start' => 'Lancer le guide',
			'walkthrough.startHint' => 'Une visite guidée de toutes les fonctions de l\'application, pas à pas',
			'walkthrough.startFull' => 'Lancer la visite complète',
			'walkthrough.focused' => 'Afficher l\'aide ciblée',
			'walkthrough.next' => 'Suivant',
			'walkthrough.finish' => 'Terminer',
			'walkthrough.skipStep' => 'Passer l\'étape',
			'walkthrough.close' => 'Fermer le guide',
			'walkthrough.stepOf' => ({required Object current, required Object total}) => 'Étape ${current} sur ${total}',
			'walkthrough.tapHint' => 'Touchez la zone en surbrillance ou « Suivant »',
			'walkthrough.bookTitle' => 'Guide EasyPlate',
			'walkthrough.bookSubtitle' => 'Tout ce que l\'application sait faire, chapitre par chapitre. Les exemples de ce livre ne sont jamais enregistrés ; la visite en direct fait les vraies actions, avec les champs déjà remplis.',
			'walkthrough.contents' => 'Sommaire',
			'walkthrough.chapter' => ({required Object number}) => 'Chapitre ${number}',
			'walkthrough.backToContents' => 'Retour au sommaire',
			'walkthrough.stepsTitle' => 'Les étapes',
			'walkthrough.welcomeTitle' => 'Bienvenue sur EasyPlate',
			'walkthrough.welcomeBody' => 'Parcourons ensemble les actions principales et faisons-les vraiment : les champs sont déjà remplis pour vous. Sautez une étape, ou fermez et recommencez depuis l\'écran d\'assistance.',
			'walkthrough.topics.addRecipe.title' => 'Ajouter une recette',
			'walkthrough.topics.addRecipe.summary' => 'Importez une recette de n\'importe quelle source et l\'IA la met dans un format unique : ingrédients, quantités, étapes, tags, portions et nutrition.',
			'walkthrough.topics.addRecipe.s1' => 'Touchez le bouton plus à côté du titre pour ajouter une recette.',
			'walkthrough.topics.addRecipe.s2' => 'Choisissez une source : texte collé, recherche web, lien de site, vidéo TikTok, Instagram, YouTube ou Facebook, demande libre à l\'IA, ou saisie à la main.',
			'walkthrough.topics.addRecipe.s3' => 'Une recette d\'exemple est remplie ici, comme si vous l\'aviez collée. Le bouton en dessous l\'envoie à l\'IA, qui renvoie une recette rangée à relire, modifier et enregistrer. L\'analyse prend jusqu\'à une demi-minute : gardez-la pour après la visite.',
			'walkthrough.topics.myRecipes.title' => 'Mes recettes et enregistrées',
			'walkthrough.topics.myRecipes.summary' => 'Les recettes que vous avez écrites et celles enregistrées depuis la communauté, avec recherche et filtres par thème.',
			'walkthrough.topics.myRecipes.s1' => 'Passez ici des recettes que vous avez écrites à celles enregistrées depuis la communauté.',
			'walkthrough.topics.myRecipes.s2' => 'Recherche par nom, et filtre par thème : viande, lait, végétarien, végan, casher, sans gluten et allergie. Chaque recette signale aussi ses allergènes.',
			'walkthrough.topics.library.title' => 'Livres de recettes',
			'walkthrough.topics.library.summary' => 'Rangez les recettes dans des livres avec sommaire, couverture et pages à tourner, et partagez un livre entier avec un autre compte.',
			'walkthrough.topics.library.s1' => 'Touchez « Bibliothèque » pour passer aux livres.',
			'walkthrough.topics.library.s2' => 'Touchez le plus pour créer un nouveau livre.',
			'walkthrough.topics.library.s3' => 'Le nom du livre est déjà rempli : « Tutoriel ». Touchez le champ pour le changer, puis continuez.',
			'walkthrough.topics.library.s4' => 'Touchez « Enregistrer » pour créer le livre.',
			'walkthrough.topics.library.s5' => 'Choisissez une couleur de dos, qui distingue les livres sur l\'étagère, et touchez « Enregistrer ». Le livre s\'ouvre aussitôt.',
			'walkthrough.topics.library.s6' => 'Voici le livre que vous avez créé. Ajoutez-y des recettes d\'ici ; à l\'intérieur, tournez les pages et sautez depuis le sommaire. Un appui long sur un livre de l\'étagère ouvre partage, couverture, renommage et suppression.',
			'walkthrough.topics.mealPlan.title' => 'Menu de la semaine et nutrition',
			'walkthrough.topics.mealPlan.summary' => 'Un plan pour toute la semaine avec un résumé nutritionnel par jour, qui alimente la liste de courses.',
			'walkthrough.topics.mealPlan.s1' => 'Touchez « Repas » pour planifier la semaine.',
			'walkthrough.topics.mealPlan.s2' => 'Touchez ici pour créer un plan hebdomadaire.',
			'walkthrough.topics.mealPlan.s3' => 'Le nom du plan est déjà rempli. En dessous, choisissez un modèle : libre, trois repas par jour ou six.',
			'walkthrough.topics.mealPlan.s4' => 'Touchez « Enregistrer » pour créer le plan.',
			'walkthrough.topics.mealPlan.s5' => 'Placez des recettes dans les repas de chaque jour. La carte nutrition additionne calories, protéines, glucides et lipides selon les portions. Touchez le graphique pour ouvrir le tableau de bord de la semaine.',
			'walkthrough.topics.mealPlan.s6' => 'Le tableau de bord : moyenne quotidienne, total de la semaine, une barre par jour et la répartition des macros. Les valeurs sont estimées par l\'IA pour chaque recette, par portion.',
			'walkthrough.topics.mealPlan.s7' => 'Le bouton de partage envoie le plan à un autre compte, en éditeur ou en lecteur. Une modification d\'un côté arrive chez tout le monde.',
			'walkthrough.topics.groceries.title' => 'Liste de courses et prix',
			'walkthrough.topics.groceries.summary' => 'Une liste construite depuis le plan, avec ce qui est déjà pris coché, une estimation du coût d’après vos tickets, et le partage avec qui fait les courses avec vous.',
			'walkthrough.topics.groceries.s1' => 'Touchez « Courses ».',
			'walkthrough.topics.groceries.s2' => 'Actualiser reconstruit la liste à partir de toutes les recettes du plan de la semaine.',
			'walkthrough.topics.groceries.s3' => 'Touchez le plus pour ajouter un article à la main.',
			'walkthrough.topics.groceries.s4' => 'Le nom de l\'article est déjà rempli. Choisissez une quantité et une unité, ou partez d\'un produit que vos tickets connaissent déjà.',
			'walkthrough.topics.groceries.s5' => 'Touchez « Ajouter » et l\'article rejoint la liste.',
			'walkthrough.topics.groceries.s6' => 'Touchez ici pour ouvrir le carnet de prix.',
			'walkthrough.topics.groceries.s7' => 'Scannez un ticket et le prix de chaque produit est conservé. La liste de courses reçoit alors une estimation du coût, et les prix médians de la communauté complètent ce que vous n\'avez pas encore acheté.',
			'walkthrough.topics.groceries.shefi' => 'Demandez à Shefi à propos de cette liste : ce qui manque pour un repas, quoi remplacer, ou ajoutez des articles à la voix.',
			'walkthrough.topics.community.title' => 'Communauté',
			'walkthrough.topics.community.summary' => 'Les recettes partagées par tous, et un forum de questions et réponses.',
			'walkthrough.topics.community.s1' => 'Touchez « Communauté ».',
			'walkthrough.topics.community.s2' => 'Recettes partagées et forum. Aimez une recette, un fil ou une réponse, enregistrez une recette chez vous, et joignez une recette à une réponse du forum.',
			'walkthrough.topics.community.s3' => 'Le bouton de partage publie l\'une de vos recettes dans la communauté.',
			'walkthrough.topics.account.title' => 'Compte, premium et réglages',
			'walkthrough.topics.account.summary' => 'Notifications d\'invitations au partage, et le compte avec premium, accès partagé, réglages et mode d\'affichage.',
			'walkthrough.topics.account.s1' => 'Notifications : invitations à partager des livres et des plans, et mises à jour.',
			'walkthrough.topics.account.s2' => 'Touchez la photo pour ouvrir votre compte.',
			'walkthrough.topics.account.s3' => 'Premium : un quota quotidien d’analyses IA plus large, et sans publicité. Un compte gratuit a un quota quotidien, qu\'une courte vidéo prolonge.',
			'walkthrough.topics.account.s4' => 'Accès partagé : qui partage des livres, des plans et des listes de courses avec vous, et ce que vous avez partagé.',
			'walkthrough.topics.account.s5' => 'Touchez « Réglages ».',
			'walkthrough.topics.account.s6' => 'Mode d\'affichage : clair, sombre ou selon l\'appareil. Les réglages tiennent aussi la langue, les préférences alimentaires et les allergènes. Ce guide se relance depuis l\'écran d\'assistance du compte.',
			'walkthrough.topics.account.shefi' => 'Shefi, l’assistant intelligent : ce bouton flottant ouvre une conversation. Posez la question à l’écrit ou à voix haute ; Shefi répond, ajoute au plan, construit une liste ou lance le mode cuisine. Dans une recette, un plan ou une liste, le bouton « Demander à Shefi » ne parle que de cet élément.',
			'walkthrough.topics.settings.title' => 'Réglages et préférences',
			'walkthrough.topics.settings.summary' => 'Chaque ligne des réglages et des préférences : profil, partage, notifications, langue, apparence, suppression du compte, jour des courses, prix, alimentation et livres.',
			'walkthrough.topics.settings.s1' => 'Touchez « Réglages » : le compte et l’application sont ici.',
			'walkthrough.topics.settings.s2' => 'Profil : le nom et la photo que voient les personnes avec qui vous partagez, et les méthodes de connexion liées.',
			'walkthrough.topics.settings.s3' => 'Accès partagé : qui partage recettes, livres, menus et listes avec vous, et ce que vous avez partagé. Rejoindre par code ou QR commence ici aussi.',
			'walkthrough.topics.settings.s4' => 'Touchez « Réglages des notifications ».',
			'walkthrough.topics.settings.s5' => 'Notifications push : l’interrupteur principal. Éteint, rien n’est envoyé ; en dessous vous choisissez quoi : réponses, invitations, mises à jour et messages de l’équipe.',
			'walkthrough.topics.settings.s6' => 'Rappels du jour des courses : quand vous rappeler avant les courses. Programmés sur l’appareil, indépendamment du push.',
			'walkthrough.topics.settings.s7' => 'Langue : changer traduit aussi vos recettes, livres, menus et listes.',
			'walkthrough.topics.settings.s8' => 'Apparence : clair, sombre ou selon l’appareil. Le choix est enregistré sur le compte et vous suit sur l’appareil suivant.',
			'walkthrough.topics.settings.s9' => 'Supprimer le compte : efface définitivement le compte et tout son contenu, après confirmation. Un abonnement en boutique s’annule à part.',
			'walkthrough.topics.settings.s10' => 'Retour au compte : touchez « Préférences », la façon dont l’application se comporte pour vous.',
			'walkthrough.topics.settings.s11' => 'Jour des courses : le jour autour duquel la liste est construite et les rappels programmés.',
			'walkthrough.topics.settings.s12' => 'Prix communautaires : activés, les prix de vos tickets rejoignent des moyennes anonymes et les lignes jamais achetées sont estimées d’après elles.',
			'walkthrough.topics.settings.s13' => 'Préférences alimentaires et allergènes : cochez-les ici et l’application les met en évidence dans les recettes et les recettes partagées.',
			'walkthrough.topics.settings.s14' => 'Tourne-page rapide dans les livres : sauter à une page lointaine ne tourne qu’une page. Désactivé, toutes les pages du chemin défilent.',
			'walkthrough.topics.settings.s15' => 'Sons : effets sonores au tourne-page et aux actions. Peut être désactivé.',
			'walkthrough.demo.bookTitle' => 'Tutoriel',
			'walkthrough.demo.planName' => 'Plan tutoriel',
			'walkthrough.demo.mealName' => 'Dîner',
			'walkthrough.demo.groceryItem' => 'Tomates',
			'walkthrough.demo.recipeText' => 'Chakchouka de Jérusalem\n\nIngrédients :\n400 g de tomates concassées\n4 œufs\n1 oignon\n2 c. à s. d\'huile d\'olive\n1 c. à c. de paprika doux\nUne pincée de sel\n\nPréparation :\n1. Chauffer l\'huile d\'olive dans une poêle et faire dorer l\'oignon.\n2. Ajouter les tomates et le paprika, laisser mijoter 10 minutes.\n3. Casser les œufs dans la sauce, couvrir et cuire jusqu\'à ce que le blanc prenne.',
			'walkthrough.demoRecipes' => 'Recettes d\'exemple',
			'walkthrough.demoRecipesHint' => 'Voici à quoi ressemblent les recettes dans l\'application. Touchez-en une pour voir sa page complète : temps, thèmes, allergènes, ingrédients et étapes.',
			'walkthrough.demoBooks' => 'Livres d\'exemple',
			'walkthrough.demoBooksHint' => 'Voici à quoi ressemble un livre de recettes. Touchez-en un pour l\'ouvrir, tourner ses pages et naviguer depuis le sommaire.',
			'walkthrough.demoOnly' => 'Exemple seulement, rien n\'est enregistré',
			'whatsNew.title' => 'Nouveautés d\'EasyPlate',
			'whatsNew.pageOf' => ({required Object current, required Object total}) => '${current} sur ${total}',
			'whatsNew.releasedIn' => ({required Object version}) => 'Version ${version}',
			'whatsNew.next' => 'Suivant',
			'whatsNew.gotIt' => 'Compris',
			'whatsNew.tryIt' => 'Essayer',
			'whatsNew.close' => 'Fermer',
			'whatsNew.premiumTag' => 'Premium',
			'whatsNew.supportTitle' => 'Nouveautés',
			'whatsNew.supportHint' => 'Les nouveautés de la dernière version, page par page',
			'whatsNew.nothingYet' => 'Pas encore de nouveautés',
			'feedback.title' => 'Contacter le support',
			'feedback.subtitle' => 'Un bug, une idée, une question ? Choisissez un motif, écrivez-nous, et nous répondons ici même dans le chat.',
			'feedback.reasonLabel' => 'Motif',
			'feedback.reasonHint' => 'Choisir un motif…',
			'feedback.reasons.bug' => 'Bug',
			'feedback.reasons.suggestion' => 'Suggestion',
			'feedback.reasons.account' => 'Compte et connexion',
			'feedback.reasons.billing' => 'Premium et paiement',
			'feedback.reasons.sharing' => 'Partage et partenaires',
			'feedback.reasons.recipes' => 'Ajout de recettes et IA',
			'feedback.reasons.other' => 'Autre',
			'feedback.messageLabel' => 'Message',
			'feedback.messageHint' => 'Dites-nous ce qui s\'est passé ou ce que vous souhaitez…',
			'feedback.send' => 'Envoyer',
			'feedback.sent' => 'Merci ! Votre message est envoyé, nous répondrons bientôt.',
			'feedback.failed' => 'L\'envoi a échoué, réessayez plus tard',
			'feedback.myConversations' => 'Mes conversations',
			'feedback.noConversations' => 'Pas encore de conversation',
			'feedback.chatTitle' => 'Chat avec le support',
			'feedback.team' => 'Équipe EasyPlate',
			'feedback.you' => 'Vous',
			'feedback.replyHint' => 'Écrire une réponse…',
			'feedback.waitingForReply' => 'Message bien reçu, nous vous répondrons ici.',
			'feedback.viaShefi' => 'via Shefi',
			'feedback.details' => 'Détails',
			'feedback.conversationGone' => 'Cette conversation n\'existe plus',
			'feedback.admin' => 'Boîte de retours',
			'feedback.all' => 'Tout',
			'feedback.bugs' => 'Bugs',
			'feedback.suggestions' => 'Suggestions',
			'feedback.none' => 'Aucun message',
			'feedback.version' => ({required Object version}) => 'Version ${version}',
			'feedback.notAllowed' => 'Cet écran est réservé à l\'administrateur',
			'feedback.userWrote' => ({required Object date}) => 'Utilisateur · ${date}',
			'feedback.bug' => 'Bug',
			'feedback.suggestion' => 'Suggestion',
			'feedback.closedNotice' => 'L\'équipe a clos cette conversation. Vous pouvez la lire mais plus y écrire ; ouvrez-en une nouvelle pour un autre sujet.',
			'feedback.threadFull' => 'Cette conversation est pleine. Ouvrez-en une nouvelle pour continuer à écrire.',
			'feedback.closedConversations' => ({required Object n}) => 'Conversations closes (${n})',
			'feedback.noOpenConversations' => 'Aucune conversation ouverte',
			'feedback.closedTag' => 'Close',
			'feedback.dailyLimit' => 'Vous avez atteint la limite quotidienne de nouveaux messages au support. Réessayez demain, ou écrivez dans une conversation déjà ouverte.',
			'adminBilling.title' => 'Utilisateurs',
			'adminBilling.all' => 'Tous',
			'adminBilling.paying' => 'Payants',
			'adminBilling.problems' => 'Problèmes',
			'adminBilling.searchHint' => 'Rechercher par nom, e-mail, téléphone ou uid',
			'adminBilling.none' => 'Aucun compte à afficher',
			'adminBilling.premium' => 'Premium',
			'adminBilling.free' => 'Gratuit',
			'adminBilling.untilDate' => ({required Object date}) => 'Jusqu\'au ${date}',
			'adminBilling.adminLocked' => 'Défini par l\'admin',
			'adminBilling.viaRevenueCat' => 'Via RevenueCat',
			'adminBilling.sandbox' => 'Sandbox',
			'adminBilling.lastEvent' => ({required Object type, required Object date}) => '${type} · ${date}',
			'adminBilling.product' => ({required Object id}) => 'Produit : ${id}',
			'adminBilling.eventsCount' => ({required Object count}) => '${count} événements',
			'adminBilling.grant' => 'Accorder premium',
			'adminBilling.revoke' => 'Retirer premium',
			'adminBilling.release' => 'Rendre à RevenueCat',
			'adminBilling.releaseHint' => 'Défini à la main : le prochain événement RevenueCat est ignoré jusqu\'à la libération.',
			'adminBilling.granted' => 'Premium accordé',
			'adminBilling.revoked' => 'Premium retiré',
			'adminBilling.released' => 'De nouveau géré par RevenueCat',
			'adminBilling.revokeConfirm' => ({required Object name}) => 'Retirer premium à ${name} ?',
			'adminBilling.problemPaidNotPremium' => 'A payé, mais le compte n\'est pas premium',
			'adminBilling.problemNoEntitlement' => 'Un achat est arrivé sans l\'entitlement (produit non rattaché dans RevenueCat)',
			'adminBilling.orphanTitle' => 'Achats sans compte',
			'adminBilling.orphanBody' => 'Reçus arrivés sous un identifiant RevenueCat anonyme, sans utilisateur à débloquer',
			'adminBilling.summary' => ({required Object premium, required Object problems, required Object total}) => '${premium} premium · ${problems} problèmes · ${total} comptes',
			'adminBilling.noEntitlementTag' => 'Sans entitlement',
			'adminDashboard.title' => 'Tableau de bord',
			'adminDashboard.tabDashboard' => 'Tableau',
			'adminDashboard.tabSubscriptions' => 'Utilisateurs',
			'adminDashboard.tabTickets' => 'Messages',
			'adminDashboard.rangeToday' => 'Aujourd\'hui',
			'adminDashboard.rangeMonth' => '30 jours',
			'adminDashboard.rangeAll' => 'Tout',
			'adminDashboard.aiCost' => 'Coût IA',
			'adminDashboard.aiCostHint' => 'jetons × tarifs',
			'adminDashboard.revenue' => 'Revenus',
			'adminDashboard.revenueNone' => 'Aucun paiement sur la période',
			'adminDashboard.sandboxNote' => ({required Object count}) => '${count} paiements sandbox non comptés',
			'adminDashboard.paymentsCount' => ({required Object count}) => '${count} paiements',
			'adminDashboard.aiCalls' => 'Appels IA',
			'adminDashboard.cacheSaved' => ({required Object count}) => '${count} depuis le cache (gratuit)',
			'adminDashboard.errorsCount' => ({required Object count}) => '${count} erreurs',
			'adminDashboard.tokens' => 'Jetons',
			'adminDashboard.tokensHint' => ({required Object input, required Object output}) => 'entrée ${input} · sortie ${output}',
			'adminDashboard.usersTotal' => 'Utilisateurs',
			'adminDashboard.newUsers' => ({required Object count}) => '${count} nouveaux',
			'adminDashboard.disabledCount' => ({required Object count}) => '${count} bloqués',
			'adminDashboard.premiumUsers' => 'Payants',
			'adminDashboard.freeCount' => ({required Object count}) => '${count} gratuits',
			'adminDashboard.freeUsers' => 'Gratuits',
			'adminDashboard.activeUsers' => 'Utilisateurs IA actifs',
			'adminDashboard.costPerUser' => 'Coût par utilisateur actif',
			'adminDashboard.tickets' => 'Messages',
			'adminDashboard.unreadCount' => ({required Object count}) => '${count} nouveaux',
			'adminDashboard.chartCost' => 'Coût IA par jour',
			'adminDashboard.chartCalls' => 'Appels IA par jour',
			'adminDashboard.chartSignups' => 'Inscriptions par jour',
			'adminDashboard.chartPlatform' => 'Utilisateurs par plateforme',
			'adminDashboard.chartPlan' => 'Gratuit vs payant',
			'adminDashboard.chartKinds' => 'Appels par fonction',
			'adminDashboard.chartModels' => 'Coût par modèle',
			'adminDashboard.chartVersions' => 'Versions de l\'application',
			'adminDashboard.platformIos' => 'iOS',
			'adminDashboard.platformAndroid' => 'Android',
			'adminDashboard.platformUnknown' => 'Inconnu',
			'adminDashboard.noAiUsage' => 'Aucune utilisation IA sur cette période',
			'adminDashboard.unknownModel' => 'absent des tarifs',
			'adminDashboard.usersCost' => 'Coût par utilisateur',
			'adminDashboard.usersCount' => ({required Object count}) => '${count} utilisateurs',
			'adminDashboard.searchUser' => 'Rechercher par nom, e-mail ou uid',
			'adminDashboard.showAll' => ({required Object count}) => 'Afficher les ${count} utilisateurs',
			'adminDashboard.callsCount' => ({required Object count}) => '${count} appels',
			'adminDashboard.content' => 'Contenu et communauté',
			'adminDashboard.sharedRecipes' => 'Recettes partagées',
			'adminDashboard.forumPosts' => 'Fils du forum',
			'adminDashboard.withPush' => 'Appareils avec notifications',
			'adminDashboard.cacheEntries' => 'Liens en cache',
			'adminDashboard.cacheHits' => 'Hits du cache (appels économisés)',
			'adminDashboard.config' => 'Configuration à distance',
			'adminDashboard.environment' => 'Environnement',
			'adminDashboard.prod' => 'Production',
			'adminDashboard.dev' => 'Dev',
			'adminDashboard.adsEnabled' => 'Publicités',
			'adminDashboard.adsFailOpen' => 'Ouvrir sans publicité',
			'adminDashboard.on' => 'Actif',
			'adminDashboard.off' => 'Inactif',
			'adminDashboard.feedInterval' => 'Intervalle des pubs',
			'adminDashboard.quotaSharedFree' => 'Vues gratuites par jour',
			'adminDashboard.quotaSharedRewarded' => 'Vues vidéo par jour',
			'adminDashboard.quotaAiRewarded' => 'IA vidéo par jour',
			'adminDashboard.quotaAiRewardedWeekly' => 'IA gratuite par semaine',
			'adminDashboard.quotaAiPremium' => 'IA premium par jour',
			'adminDashboard.minVersion' => 'Version minimale',
			'adminDashboard.latestVersion' => 'Version en boutique',
			'adminDashboard.thisBuild' => 'Cette version',
			'adminDashboard.pricing' => 'Tarifs des jetons',
			'adminDashboard.pricingHint' => 'Dollars US par million de jetons. Les valeurs par défaut sont une estimation — à mettre à jour d\'après les tarifs de Google.',
			'adminDashboard.editPricing' => 'Modifier les tarifs',
			'adminDashboard.priceInput' => 'Entrée',
			'adminDashboard.priceOutput' => 'Sortie',
			'adminDashboard.priceCached' => 'Entrée en cache',
			'adminDashboard.usdToIls' => 'Taux USD/ILS',
			'adminDashboard.pricingSaved' => 'Tarifs enregistrés',
			'adminDashboard.loadedAt' => ({required Object date}) => 'Mis à jour ${date}',
			'adminDashboard.kindText' => 'Texte',
			'adminDashboard.kindUrl' => 'Lien',
			'adminDashboard.kindSocial' => 'Réseau social',
			'adminDashboard.kindSocialVideo' => 'Vidéo (serveur)',
			'adminDashboard.kindVideo' => 'Vidéo',
			'adminDashboard.kindSearch' => 'Recherche',
			'adminDashboard.kindImage' => 'Image',
			'adminDashboard.kindReceipt' => 'Ticket de caisse',
			'adminDashboard.kindNutrition' => 'Nutrition',
			'adminDashboard.kindRefine' => 'Correction',
			'adminDashboard.kindGenerate' => 'Génération',
			'adminDashboard.allTime' => 'depuis toujours',
			'adminDashboard.recentCalls' => 'Derniers appels',
			'adminDashboard.noCalls' => 'Aucun appel',
			'adminDashboard.cacheHit' => 'cache',
			'adminDashboard.statusOk' => 'ok',
			'adminDashboard.pushTitle' => 'Titre (facultatif)',
			'adminDashboard.pushBody' => 'Message',
			'adminDashboard.send' => 'Envoyer',
			'adminDashboard.blocked' => 'Bloqués',
			'adminDashboard.disable' => 'Bloquer le compte',
			'adminDashboard.enable' => 'Débloquer',
			'adminDashboard.blockMessageHint' => 'Ce que l\'utilisateur verra en essayant de se connecter',
			'adminDashboard.disabledDone' => 'Compte bloqué',
			'adminDashboard.enabledDone' => 'Blocage levé',
			'adminDashboard.deleteAccount' => 'Supprimer le compte',
			'adminDashboard.deleteAccountConfirm' => ({required Object name}) => 'Supprimer ${name} définitivement ? L\'utilisateur, ses recettes, livres et menus seront effacés sans retour possible.',
			'adminDashboard.deleted' => 'Compte supprimé',
			'adminDashboard.sendPush' => 'Envoyer une notification',
			'adminDashboard.noPush' => 'Cet appareil n\'a pas de jeton push — le message n\'apparaîtra que dans l\'écran des notifications',
			'adminDashboard.pushSent' => 'Notification envoyée',
			'adminDashboard.sendPushAll' => 'Notifier tous les utilisateurs',
			'adminDashboard.broadcastConfirm' => ({required Object count}) => 'Envoyer ce message aux ${count} utilisateurs ?',
			'adminDashboard.broadcastDone' => ({required Object items, required Object sent, required Object failed}) => 'Écrit dans ${items} boîtes · ${sent} envois réussis · ${failed} échoués',
			'adminDashboard.platformTag' => ({required Object platform, required Object version}) => '${platform} · v${version}',
			'adminDashboard.lastSeen' => ({required Object date}) => 'Vu le ${date}',
			'adminDashboard.disabledSince' => ({required Object message}) => 'Motif du blocage : ${message}',
			'adminDashboard.unread' => 'Nouveaux',
			'adminDashboard.markAllRead' => 'Tout lu',
			'adminDashboard.allRead' => 'Tous les messages sont marqués lus',
			'adminDashboard.noUnread' => 'Aucun nouveau message',
			'adminDashboard.deleteTicket' => 'Supprimer le message',
			'adminDashboard.deleteTicketConfirm' => ({required Object name}) => 'Supprimer le message de ${name} ?',
			'adminDashboard.ticketDeleted' => 'Message supprimé',
			'adminDashboard.reply' => 'Répondre',
			'adminDashboard.replyHint' => 'La réponse arrive dans les notifications de l\'utilisateur (et en push)',
			'adminDashboard.replySent' => 'Réponse envoyée',
			'adminDashboard.yourReply' => ({required Object date}) => 'Votre réponse · ${date}',
			'adminDashboard.markRead' => 'Marquer comme lu',
			'adminDashboard.markUnread' => 'Marquer comme non lu',
			'adminDashboard.pricingSync' => 'Synchroniser les prix depuis Google',
			'adminDashboard.pricingSynced' => ({required Object count}) => '${count} modèles mis à jour depuis le catalogue Google Cloud Billing',
			'adminDashboard.pricingSyncFailed' => ({required Object reason}) => 'Échec de la synchronisation : ${reason}',
			_ => null,
		} ?? switch (path) {
			'adminDashboard.pricingSourceCatalog' => ({required Object date}) => 'Source : Google Cloud Billing (tarifs réels) · ${date}',
			'adminDashboard.pricingSourceManual' => ({required Object date}) => 'Source : saisi à la main · ${date}',
			'adminDashboard.pricingSourceDefaults' => 'Estimation seulement — synchronisez pour récupérer les tarifs réels de Google',
			'adminDashboard.searchPrice' => 'Recherche Google (grounding, \$ pour 1 000 requêtes)',
			'adminDashboard.rateLine' => ({required Object rate, required Object date}) => '${rate} · actualisé chaque semaine · ${date}',
			'adminDashboard.searchesCount' => ({required Object count}) => '${count} recherches',
			'adminDashboard.rangeCustom' => 'Choisir',
			'adminDashboard.customRange' => ({required Object from, required Object to}) => '${from} – ${to} · toucher pour changer',
			'adminDashboard.priceImageOutput' => 'Sortie image',
			'adminDashboard.dataSince' => ({required Object date}) => 'Données collectées depuis le ${date}. Les frais Google antérieurs n\'y figurent pas.',
			'adminDashboard.grantTitle' => ({required Object name}) => 'Premium pour ${name} — pour combien de temps ?',
			'adminDashboard.grantForever' => 'Pour toujours (jusqu\'à révocation)',
			'adminDashboard.grantWeek' => 'Une semaine',
			'adminDashboard.grantMonth' => 'Un mois',
			'adminDashboard.grantYear' => 'Un an',
			'adminDashboard.grantRange' => 'Dates exactes',
			'adminDashboard.grantedUntil' => ({required Object date}) => 'Premium accordé jusqu\'au ${date}',
			'adminDashboard.grantStarts' => ({required Object date}) => 'Commence le ${date}',
			'adminDashboard.cappedAccounts' => ({required Object count}) => 'Seuls les ${count} premiers comptes sont affichés',
			'adminDashboard.cappedEvents' => ({required Object count}) => 'Seuls les ${count} premiers événements d\'achat sont affichés',
			'adminDashboard.chartActions' => 'Ce qu\'ils ont fait avec l\'IA',
			'adminDashboard.whatTheyDid' => 'Ce qu\'ils ont fait',
			'adminDashboard.actions.recipe_text' => 'Recette depuis un texte',
			'adminDashboard.actions.recipe_photo' => 'Recette depuis une photo',
			'adminDashboard.actions.recipe_pdf' => 'Recette depuis un PDF',
			'adminDashboard.actions.recipe_audio' => 'Recette depuis un enregistrement',
			'adminDashboard.actions.recipe_file' => 'Recette depuis un fichier',
			'adminDashboard.actions.recipe_url' => 'Recette depuis un lien',
			'adminDashboard.actions.recipe_video' => 'Recette depuis une vidéo',
			'adminDashboard.actions.recipe_generate' => 'Nouvelle recette générée',
			'adminDashboard.actions.recipe_refine' => 'Recette améliorée',
			'adminDashboard.actions.recipe_search' => 'Recherche de recettes sur le web',
			'adminDashboard.actions.recipe_suggest' => 'Suggestions de recettes',
			'adminDashboard.actions.nutrition' => 'Estimation nutritionnelle',
			'adminDashboard.actions.receipt_scan' => 'Scan de ticket',
			'adminDashboard.actions.image_recipe' => 'Image pour une recette',
			'adminDashboard.actions.image_book_cover' => 'Couverture de livre',
			'adminDashboard.actions.image_other' => 'Image',
			'adminDashboard.actions.assistant_chat' => 'Discussion avec Shefi',
			'adminDashboard.actions.translate' => 'Traduction du contenu',
			'adminDashboard.actions.whatsapp' => 'Bot WhatsApp',
			'adminDashboard.actions.admin' => 'Contenu de la console',
			'adminDashboard.actions.other' => 'Autre',
			'adminDashboard.subHistory.title' => 'Historique d\'abonnement',
			'adminDashboard.subHistory.empty' => 'Aucun événement d\'abonnement',
			'adminDashboard.subHistory.joinedAt' => 'Passé à Premium',
			'adminDashboard.subHistory.lastCancelledAt' => 'Dernière résiliation',
			'adminDashboard.subHistory.lastEndedAt' => 'Abonnement terminé',
			'adminDashboard.subHistory.renewals' => 'Renouvellements',
			'adminDashboard.subHistory.sandbox' => 'Test',
			'adminDashboard.subHistory.by' => ({required Object email}) => 'par ${email}',
			'adminDashboard.subHistory.steps.joined' => 'Passé à Premium',
			'adminDashboard.subHistory.steps.trial' => 'Essai commencé',
			'adminDashboard.subHistory.steps.renewed' => 'Renouvelé',
			'adminDashboard.subHistory.steps.cancelled' => ({required Object date}) => 'Résilié · Premium jusqu\'au ${date}',
			'adminDashboard.subHistory.steps.cancelledNoDate' => 'Résilié',
			'adminDashboard.subHistory.steps.uncancelled' => 'Résiliation annulée',
			'adminDashboard.subHistory.steps.ended' => 'Abonnement terminé',
			'adminDashboard.subHistory.steps.billingIssue' => 'Problème de paiement',
			'adminDashboard.subHistory.steps.changedPlan' => 'Formule changée',
			'adminDashboard.subHistory.steps.oneTime' => 'Achat unique',
			'adminDashboard.subHistory.steps.paused' => 'En pause',
			'adminDashboard.subHistory.steps.transferred' => 'Transféré',
			'adminDashboard.subHistory.steps.refunded' => 'Remboursé',
			'adminDashboard.subHistory.steps.adminGrant' => ({required Object date}) => 'Accordé par un admin · jusqu\'au ${date}',
			'adminDashboard.subHistory.steps.adminGrantForever' => 'Accordé par un admin · sans limite',
			'adminDashboard.subHistory.steps.adminRevoke' => 'Retiré par un admin',
			'adminDashboard.subHistory.steps.other' => ({required Object type}) => 'Événement : ${type}',
			'adminDashboard.subHistory.firstPaidAt' => 'Premier paiement',
			'adminDashboard.subHistory.lastPaidAt' => 'Dernier paiement',
			'adminDashboard.osPlan.title' => 'Utilisateurs et Premium par système',
			'adminDashboard.osPlan.os' => 'Système',
			'adminDashboard.osPlan.users' => 'Utilisateurs',
			'adminDashboard.osPlan.premium' => 'Premium',
			'adminDashboard.osPlan.free' => 'Gratuit',
			'adminDashboard.osPlan.premiumShare' => '% Premium',
			'adminDashboard.osPlan.ofUsers' => '% des utilisateurs',
			'adminDashboard.osPlan.ofPremium' => '% du Premium',
			'adminDashboard.osPlan.total' => 'Total',
			'adminDashboard.osPlan.hint' => '% Premium = parmi les utilisateurs de ce système',
			'adminDashboard.premiumSince' => ({required Object date}) => 'Premium depuis le ${date}',
			'adminDashboard.cancelledOn' => ({required Object date}) => 'Résilié le ${date}',
			'adminDashboard.chartCategories' => 'Par domaine',
			'adminDashboard.categories.recipes' => 'Recettes',
			'adminDashboard.categories.books' => 'Livres',
			'adminDashboard.categories.shopping' => 'Courses',
			'adminDashboard.categories.assistant' => 'Shefi',
			'adminDashboard.categories.translate' => 'Traduction',
			'adminDashboard.categories.admin' => 'Console',
			'adminDashboard.categories.other' => 'Autre',
			'assistant.title' => 'Shefi',
			'assistant.subtitle' => 'Votre sous-chef : questions, planning, courses, cuisine',
			'assistant.placeholder' => 'Demandez ou dites-moi quoi faire…',
			'assistant.send' => 'Envoyer',
			'assistant.thinking' => 'Je réfléchis…',
			'assistant.working' => ({required Object tool}) => 'En cours : ${tool}',
			'assistant.welcome' => ({required Object name}) => 'Bonjour ${name} ! Je peux ajouter des courses, planifier votre semaine, importer des recettes depuis des liens, lancer le mode cuisine et plus. On fait quoi ?',
			'assistant.error' => 'Une erreur est survenue. Réessayez.',
			'assistant.quotaReached' => 'Le quota IA du jour est épuisé. Il se renouvelle demain.',
			'assistant.premiumOnly' => 'L\'assistant fait partie d\'EasyPlate Premium',
			'assistant.unlock' => 'Voir Premium',
			'assistant.clear' => 'Nouvelle conversation',
			'assistant.openResult' => 'Ouvrir',
			'assistant.done' => 'Fait',
			'assistant.undone' => 'Annulé',
			'assistant.confirmTitle' => 'Supprimer ?',
			'assistant.confirmBody' => ({required Object what}) => '${what} sera supprimé.',
			'assistant.notFound' => ({required Object name}) => 'Je n\'ai pas trouvé « ${name} ».',
			'assistant.listTitle' => 'Liste de courses',
			'assistant.addedItems' => ({required Object count}) => '${count} articles ajoutés',
			'assistant.plannedMeal' => ({required Object day, required Object slot}) => 'Prévu pour ${day} · ${slot}',
			'assistant.recipeSaved' => 'Recette enregistrée',
			'assistant.cookStarted' => 'Mode cuisine lancé',
			'assistant.timerSet' => ({required Object n}) => 'Minuteur réglé pour l\'étape ${n}',
			'assistant.prefSaved' => 'Préférence enregistrée',
			'assistant.needsPremium' => 'Cela nécessite EasyPlate Premium.',
			'assistant.results' => ({required Object count}) => '${count} résultats',
			'assistant.suggest.templates.0' => 'Ajoute {food} à ma liste de courses',
			'assistant.suggest.templates.1' => 'Ajoute {food} et {food2} à la liste',
			'assistant.suggest.templates.2' => 'Prévois {dish} pour le {meal} de {day}',
			'assistant.suggest.templates.3' => 'Prévois quelque chose de rapide pour le {meal} de {day}',
			'assistant.suggest.templates.4' => 'Que cuisiner avec {food} et {food2} ?',
			'assistant.suggest.templates.5' => 'Importe une recette depuis {site}',
			'assistant.suggest.templates.6' => 'Trouve une recette de {dish} en ligne',
			'assistant.suggest.templates.7' => 'Lance la cuisson de {dish}',
			'assistant.suggest.templates.8' => 'Mets un minuteur de {n} minutes pour l\'étape 2',
			'assistant.suggest.templates.9' => 'Fais une liste de courses à partir de {dish}',
			'assistant.suggest.templates.10' => 'Crée un livre nommé {book}',
			'assistant.suggest.templates.11' => 'Lesquelles de mes recettes sont {diet} ?',
			'assistant.suggest.templates.12' => 'Marque {food} comme acheté',
			'assistant.suggest.templates.13' => 'Retire {food} de la liste',
			'assistant.suggest.templates.14' => 'Crée un plan pour la semaine prochaine',
			'assistant.suggest.templates.15' => 'Qu\'est-ce qui est prévu {day} ?',
			'assistant.suggest.templates.16' => 'Change mon jour de courses pour {day}',
			'assistant.suggest.templates.17' => 'Propose un dîner {diet} pour {day}',
			'assistant.suggest.templates.18' => 'Combien de temps pour un œuf dur ?',
			'assistant.suggest.templates.19' => 'Par quoi remplacer {food} dans une recette ?',
			'assistant.suggest.templates.20' => 'Comment conserver {food} ?',
			'assistant.suggest.templates.21' => 'Combien de calories dans {dish} ?',
			'assistant.suggest.templates.22' => 'Quelle température de four pour {dish} ?',
			'assistant.suggest.templates.23' => 'Comment rendre {dish} végane ?',
			'assistant.suggest.templates.24' => 'Combien de grammes font {n} cuillères à soupe ?',
			'assistant.suggest.templates.25' => 'Pourquoi mon {dish} est sec ?',
			'assistant.suggest.templates.26' => 'Qu\'est-ce qui va bien avec {dish} ?',
			'assistant.suggest.templates.27' => 'Peut-on congeler {food} ?',
			'assistant.suggest.templates.28' => 'Comment épaissir une sauce ?',
			'assistant.suggest.templates.29' => 'Une idée de {meal} {diet} rapide ?',
			'assistant.suggest.food.0' => 'du lait',
			'assistant.suggest.food.1' => 'des œufs',
			'assistant.suggest.food.2' => 'du pain',
			'assistant.suggest.food.3' => 'des tomates',
			'assistant.suggest.food.4' => 'des oignons',
			'assistant.suggest.food.5' => 'de l\'huile d\'olive',
			'assistant.suggest.food.6' => 'du riz',
			'assistant.suggest.food.7' => 'du poulet',
			'assistant.suggest.food.8' => 'des citrons',
			'assistant.suggest.food.9' => 'de l\'ail',
			'assistant.suggest.food.10' => 'du beurre',
			'assistant.suggest.food.11' => 'de la farine',
			'assistant.suggest.food.12' => 'du fromage',
			'assistant.suggest.food.13' => 'du yaourt',
			'assistant.suggest.food.14' => 'des concombres',
			'assistant.suggest.food.15' => 'des pâtes',
			'assistant.suggest.dish.0' => 'chakchouka',
			'assistant.suggest.dish.1' => 'soupe de lentilles',
			'assistant.suggest.dish.2' => 'pâtes au pesto',
			'assistant.suggest.dish.3' => 'curry de poulet',
			'assistant.suggest.dish.4' => 'saumon',
			'assistant.suggest.dish.5' => 'sauté de légumes',
			'assistant.suggest.dish.6' => 'pancakes',
			'assistant.suggest.dish.7' => 'houmous',
			'assistant.suggest.dish.8' => 'légumes rôtis',
			'assistant.suggest.dish.9' => 'banana bread',
			'assistant.suggest.day.0' => 'dimanche',
			'assistant.suggest.day.1' => 'lundi',
			'assistant.suggest.day.2' => 'mardi',
			'assistant.suggest.day.3' => 'mercredi',
			'assistant.suggest.day.4' => 'jeudi',
			'assistant.suggest.day.5' => 'vendredi',
			'assistant.suggest.day.6' => 'samedi',
			'assistant.suggest.day.7' => 'demain',
			'assistant.suggest.meal.0' => 'petit-déjeuner',
			'assistant.suggest.meal.1' => 'déjeuner',
			'assistant.suggest.meal.2' => 'dîner',
			'assistant.suggest.n.0' => '5',
			'assistant.suggest.n.1' => '8',
			'assistant.suggest.n.2' => '10',
			'assistant.suggest.n.3' => '12',
			'assistant.suggest.n.4' => '15',
			'assistant.suggest.n.5' => '20',
			'assistant.suggest.n.6' => '25',
			'assistant.suggest.n.7' => '30',
			'assistant.suggest.site.0' => 'TikTok',
			'assistant.suggest.site.1' => 'Instagram',
			'assistant.suggest.site.2' => 'YouTube',
			'assistant.suggest.site.3' => 'un blog',
			'assistant.suggest.book.0' => 'Semaine',
			'assistant.suggest.book.1' => 'Shabbat',
			'assistant.suggest.book.2' => 'Enfants',
			'assistant.suggest.book.3' => 'Desserts',
			'assistant.suggest.diet.0' => 'végétariennes',
			'assistant.suggest.diet.1' => 'véganes',
			'assistant.suggest.diet.2' => 'sans gluten',
			'assistant.suggest.diet.3' => 'lactées',
			'assistant.whichList' => 'Quelle liste ?',
			'assistant.listCreated' => 'Liste créée',
			'assistant.offTopic' => 'Je suis là pour la cuisine, les recettes, les plans de repas et les courses. Demandez-moi n\'importe quoi côté cuisine et je m\'en occupe !',
			'assistant.welcomeAnon' => 'Bonjour ! Je peux ajouter des courses, planifier votre semaine, importer des recettes depuis des liens, lancer le mode cuisine et plus. On fait quoi ?',
			'assistant.scopedWelcome' => ({required Object name}) => 'Que voulez-vous savoir sur « ${name} » ?',
			'assistant.scopedOffTopic' => ({required Object name}) => 'Ici je n’aide que pour « ${name} ». Pour le reste, ouvrez Shefi depuis le menu.',
			'assistant.askAboutRecipe' => 'Demander à Shefi sur cette recette',
			'assistant.askAboutPlan' => 'Demander à Shefi sur ce menu',
			'assistant.askAboutList' => 'Demander à Shefi sur cette liste',
			'assistant.listen' => 'Parler à Shefi',
			'assistant.stopListening' => 'Arrêter l’écoute',
			'assistant.speakReplies' => 'Lire les réponses à voix haute',
			'assistant.micUnavailable' => 'Le micro ne peut pas être utilisé. Vérifiez les autorisations micro et reconnaissance vocale dans les réglages de l’appareil.',
			'assistant.scopedPrompts.recipe.0' => 'Quelle est la nutrition par portion ?',
			'assistant.scopedPrompts.recipe.1' => 'Comment la faire pour 8 personnes ?',
			'assistant.scopedPrompts.recipe.2' => 'Par quoi remplacer un ingrédient qui me manque ?',
			'assistant.scopedPrompts.recipe.3' => 'Ajoute cette recette au menu de demain',
			'assistant.scopedPrompts.recipe.4' => 'Crée une liste de courses depuis cette recette',
			'assistant.scopedPrompts.mealPlan.0' => 'Qu’est-ce qu’on mange aujourd’hui ?',
			'assistant.scopedPrompts.mealPlan.1' => 'Ajoute un dîner mardi',
			'assistant.scopedPrompts.mealPlan.2' => 'Que manque-t-il cette semaine ?',
			'assistant.scopedPrompts.mealPlan.3' => 'Crée une liste de courses depuis ce menu',
			'assistant.scopedPrompts.mealPlan.4' => 'Combien de calories mercredi ?',
			'assistant.scopedPrompts.groceryList.0' => 'Que reste-t-il à acheter ?',
			'assistant.scopedPrompts.groceryList.1' => 'Ajoute du lait et des œufs',
			'assistant.scopedPrompts.groceryList.2' => 'Marque les tomates comme achetées',
			'assistant.scopedPrompts.groceryList.3' => 'Supprime ce que j’ai déjà acheté',
			'assistant.scopedPrompts.groceryList.4' => 'Combien font 2 tasses de farine en grammes ?',
			'assistant.listening' => 'J’écoute…',
			'assistant.stop' => 'Arrêter',
			'assistant.cancelled' => 'Annulé.',
			'assistant.toggleFailed' => 'Impossible de mettre à jour la liste. Réessayez.',
			'assistant.roundsExhausted' => 'Je n’ai pas pu terminer en un seul tour. Essayez de demander par étapes plus petites.',
			'shareCode.title' => 'Code et lien',
			'shareCode.tabContact' => 'Contact',
			'shareCode.tabCode' => 'Code ou lien',
			'shareCode.explain' => ({required Object role}) => 'Toute personne avec ce code peut rejoindre en tant que ${role}. Valable 30 jours.',
			'shareCode.create' => 'Créer un code',
			'shareCode.code' => 'Code',
			'shareCode.link' => 'Lien',
			'shareCode.copy' => 'Copier',
			'shareCode.copied' => 'Copié',
			'shareCode.share' => 'Partager',
			'shareCode.showQr' => 'Afficher le QR',
			'shareCode.scanQr' => 'Scanner un QR',
			'shareCode.enterCode' => 'Saisir un code',
			'shareCode.join' => 'Rejoindre',
			'shareCode.joinTitle' => 'Rejoindre avec un code',
			'shareCode.joinHint' => 'Collez le code reçu, ou scannez son QR.',
			'shareCode.joinPlaceholder' => 'XXXXXXXX',
			'shareCode.joined' => ({required Object title}) => 'Rejoint : ${title}',
			'shareCode.alreadyMember' => 'Vous l\'avez déjà.',
			'shareCode.invalid' => 'Ce code n\'est pas valide.',
			'shareCode.expired' => 'Ce code a expiré.',
			'shareCode.revoked' => 'Ce code a été annulé.',
			'shareCode.usedUp' => 'Ce code a été épuisé.',
			'shareCode.self' => 'C\'est votre propre code.',
			'shareCode.gone' => 'Ce que ce code partageait n\'existe plus.',
			'shareCode.tooManyRecipes' => 'Ce partage contient trop de recettes pour être rejoint d\'un coup. Demandez au propriétaire de le diviser.',
			'shareCode.failed' => 'Impossible de rejoindre. Réessayez.',
			'shareCode.messageText' => ({required Object name, required Object title, required Object code, required Object link}) => '${name} a partagé « ${title} » avec vous sur EasyPlate. Code : ${code}\n${link}',
			'shareCode.revoke' => 'Annuler le code',
			'shareCode.limitRecipes' => ({required Object count}) => 'Un compte gratuit peut partager jusqu\'à ${count} recettes par semaine.',
			'shareCode.limitBooks' => ({required Object count}) => 'Un compte gratuit peut partager jusqu\'à ${count} livres.',
			'shareCode.limitPlans' => ({required Object count}) => 'Un compte gratuit peut partager jusqu\'à ${count} plans.',
			'shareCode.upgrade' => 'Voir Premium',
			'shareCode.scanHint' => 'Pointez la caméra vers un QR de partage',
			'shareCode.householdMessage' => ({required Object name, required Object code, required Object link}) => '${name} vous invite à rejoindre son compte partagé EasyPlate. Code : ${code}\n${link}',
			'shareCode.limitLists' => ({required Object count}) => 'Un compte gratuit peut partager jusqu’à ${count} listes de courses.',
			'household.title' => 'Compte partagé',
			'household.duo' => 'Pro Duo',
			'household.family' => 'Pro Family',
			'household.seats' => ({required Object used, required Object total}) => '${used} places sur ${total} utilisées',
			'household.intro' => 'Ouvrez un compte partagé : recettes, livres, plans et listes sont synchronisés pour tous ses membres, qui profitent de Premium avec vous.',
			'household.create' => 'Ouvrir un compte partagé',
			'household.nameHint' => 'Nom, p. ex. famille Martin',
			'household.notEligible' => 'Le compte partagé est inclus avec Pro Duo (2 comptes) ou Pro Family (jusqu’à 6 comptes).',
			'household.seePlans' => 'Voir les offres',
			'household.members' => 'Membres',
			'household.owner' => 'Propriétaire',
			'household.you' => 'Vous',
			'household.invite' => 'Inviter un membre',
			'household.inviteExplain' => ({required num free}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(free, one: 'Toute personne ayant ce code rejoint le compte partagé. ${free} place restante.', other: 'Toute personne ayant ce code rejoint le compte partagé. ${free} places restantes.', ), 
			'household.noSeats' => 'Toutes les places sont prises.',
			'household.remove' => 'Retirer',
			'household.removeConfirm' => ({required Object name}) => 'Retirer ${name} du compte partagé ? Il perd l’accès et Premium.',
			'household.leave' => 'Quitter le compte partagé',
			'household.leaveConfirm' => 'Quitter ? Ce qui a été enregistré ici reste dans le compte partagé ; votre compte revient à ce que vous aviez avant.',
			'household.dissolve' => 'Fermer le compte partagé',
			'household.dissolveConfirm' => 'Fermer le compte partagé ? Les membres perdent l’accès et Premium. Vos données reviennent sur votre propre compte.',
			'household.joined' => 'Bienvenue dans le compte partagé !',
			'household.inheritedNote' => ({required Object name}) => 'Premium vient de l’abonnement de ${name}.',
			'household.failed' => 'Cela n’a pas fonctionné. Réessayez.',
			'household.full' => 'Le compte partagé est complet.',
			'household.inHousehold' => 'Vous êtes déjà dans un compte partagé.',
			'household.notEligibleCode' => 'L’offre du propriétaire n’inclut plus de compte partagé.',
			'household.lapsed' => 'L’abonnement du propriétaire est terminé ; Premium est suspendu pour les membres.',
			'homeWidgets.title' => 'Widgets d\'écran d\'accueil',
			'homeWidgets.hint' => 'Shefi, une liste de courses et le menu du jour, directement sur l\'écran d\'accueil',
			'homeWidgets.intro' => 'Ajoutez les widgets EasyPlate à votre écran d\'accueil : demandez à Shefi, ajoutez à une liste de courses, voyez votre liste et le menu du jour sans ouvrir l\'app.',
			'homeWidgets.howToIos' => 'Appuyez longuement sur un espace vide de l\'écran d\'accueil, touchez +, cherchez EasyPlate et choisissez un widget. Les mêmes widgets conviennent à l\'écran verrouillé.',
			'homeWidgets.howToAndroid' => 'Appuyez longuement sur un espace vide de l\'écran d\'accueil, choisissez Widgets et trouvez EasyPlate, ou touchez « Ajouter à l\'écran d\'accueil » ci-dessous.',
			'homeWidgets.addToHome' => 'Ajouter à l\'écran d\'accueil',
			'homeWidgets.installed' => ({required Object count}) => '${count} sur l\'écran d\'accueil',
			'homeWidgets.pinFailed' => 'Le lanceur n\'a pas proposé d\'ajouter le widget. Ajoutez-le depuis la liste des widgets de l\'écran d\'accueil.',
			'homeWidgets.defaults' => 'Valeurs par défaut des nouveaux widgets',
			'homeWidgets.defaultsHint' => 'Chaque widget peut être modifié ensuite depuis ses propres réglages (appui long sur le widget).',
			'homeWidgets.defaultList' => 'Liste de courses',
			'homeWidgets.openList' => 'La liste ouverte',
			'homeWidgets.defaultPlan' => 'Plan de repas',
			'homeWidgets.firstPlan' => 'Le premier plan',
			'homeWidgets.noLists' => 'Pas encore de liste de courses',
			'homeWidgets.noPlans' => 'Pas encore de plan de repas',
			'homeWidgets.followApp' => 'Comme l\'app',
			'homeWidgets.voiceOpen' => 'Shefi s\'ouvre à l\'écoute',
			'homeWidgets.voiceOpenHint' => 'Le bouton Shefi lance le micro immédiatement',
			'homeWidgets.widgetAssistant' => 'Demander à Shefi',
			'homeWidgets.widgetAssistantHint' => 'Un bouton qui ouvre Shefi, avec le micro si vous voulez, et des questions rapides.',
			'homeWidgets.widgetGroceryAdd' => 'Ajout rapide à la liste',
			'homeWidgets.widgetGroceryAddHint' => 'Tapez ou dictez un article directement dans la liste de votre choix.',
			'homeWidgets.widgetGroceryList' => 'Liste de courses',
			'homeWidgets.widgetGroceryListHint' => 'Ce qu\'il reste à acheter ; cochez les articles depuis le widget.',
			'homeWidgets.widgetTodayMenu' => 'Menu du jour',
			'homeWidgets.widgetTodayMenuHint' => 'Les repas du jour d\'un plan de votre choix, chaque jour.',
			'homeWidgets.askShefi' => 'Demander à Shefi',
			'homeWidgets.tapToAsk' => 'On cuisine quoi ?',
			'homeWidgets.speak' => 'Parler',
			'homeWidgets.quickAdd' => 'Ajout rapide',
			'homeWidgets.addItem' => 'Ajouter un article',
			'homeWidgets.itemHint' => 'Quoi acheter ?',
			'homeWidgets.add' => 'Ajouter',
			'homeWidgets.todayMenu' => 'Menu du jour',
			'homeWidgets.today' => 'Aujourd\'hui',
			'homeWidgets.noMeals' => 'Rien de prévu aujourd\'hui',
			'homeWidgets.noPlan' => 'Pas encore de plan de repas',
			'homeWidgets.emptyList' => 'La liste est vide',
			'homeWidgets.allDone' => 'Tout est acheté',
			'homeWidgets.remainingNative' => '{n} à acheter',
			'homeWidgets.signIn' => 'Connectez-vous à EasyPlate pour voir vos listes',
			'homeWidgets.openApp' => 'Ouvrir EasyPlate',
			'homeWidgets.showChecked' => 'Afficher aussi les articles cochés',
			'homeWidgets.pendingSync' => 'Synchronisé à l\'ouverture de l\'app',
			'homeWidgets.configTitle' => 'Réglages du widget',
			'homeWidgets.prompt1' => 'Je cuisine quoi aujourd\'hui ?',
			'homeWidgets.prompt2' => 'Que manque-t-il sur la liste ?',
			'homeWidgets.prompt3' => 'Planifie ma semaine',
			'homeWidgets.demo1' => 'Lait',
			'homeWidgets.demo2' => 'Pain',
			'homeWidgets.demo3' => 'Œufs',
			'feature.comingSoon' => 'Bientôt',
			'feature.comingSoonMessage' => 'Cette fonctionnalité arrive bientôt',
			'feature.maintenance' => 'Maintenance',
			'feature.maintenanceMessage' => 'Cette fonctionnalité est en maintenance et temporairement indisponible. De retour bientôt',
			'feature.unavailable' => 'Cette fonctionnalité n’est pas disponible pour le moment',
			'feature.premiumOnly' => 'Premium',
			'feature.premiumOnlyMessage' => 'Cette fonctionnalité est réservée aux abonnés Premium',
			'feature.premiumOnlyTitle' => 'Réservé à Premium',
			'feature.premiumOnlyFor' => ({required Object name}) => 'L’option « ${name} » est réservée aux abonnés Premium',
			'feature.goPremium' => 'Passer à Premium',
			'featureName.books' => 'Livres de recettes',
			'featureName.mealPlans' => 'Plans de repas',
			'featureName.groceryLists' => 'Listes de courses',
			'featureName.community' => 'Communauté',
			'featureName.ingestText' => 'Recette depuis un texte',
			'featureName.ingestWebSearch' => 'Recherche de recette sur le web',
			'featureName.ingestLink' => 'Recette depuis un lien',
			'featureName.ingestSocialVideo' => 'Recette depuis une vidéo',
			'featureName.ingestAiRequest' => 'Demander une recette à l’IA',
			'featureName.ingestFile' => 'Recette depuis un fichier',
			'featureName.ingestAutoChannel' => 'Catégorie automatique à l’ajout d’une recette',
			'featureName.ingestPasteAutoRun' => 'Analyse automatique d’un lien collé',
			'featureName.ingestRecent' => 'Saisies récentes à l’ajout d’une recette',
			'featureName.ingestVoice' => 'Dictée à l’ajout d’une recette',
			'featureName.saveToBookPrompt' => 'Proposer d’ajouter à un livre après l’enregistrement',
			'featureName.clipboardLinkPrompt' => 'Proposer un lien du presse-papiers',
			'featureName.ingestPhoto' => 'Recette depuis une photo',
			'featureName.reviewStickySave' => 'Bouton Enregistrer fixe',
			'featureName.bulkImport' => 'Importer plusieurs recettes',
			'featureName.recipeQuickMenu' => 'Menu rapide par appui long',
			'featureName.undoInsteadOfConfirm' => 'Annuler au lieu de confirmer',
			'featureName.rememberLastChoices' => 'Mémoriser les derniers choix',
			'featureName.recentCooked' => 'Cuisinées récemment / le plus',
			'featureName.planAutofill' => 'Remplir ma semaine',
			'featureName.planCopyWeek' => 'Copier la semaine dernière',
			'featureName.groceryVoiceAdd' => 'Ajout vocal à la liste',
			'featureName.groceryAisleSort' => 'Tri par rayon',
			'featureName.groceryCheckAll' => 'Tout acheté',
			'featureName.textSize' => 'Taille du texte',
			'featureName.cookVoiceNext' => '« Suivant » à la voix en mode cuisine',
			'featureName.shareIn' => 'Partage depuis une autre application',
			'featureName.saveWithAi' => 'Enregistrer avec l’IA',
			'featureName.cookMode' => 'Mode cuisine',
			'featureName.cookTimers' => 'Minuteurs de cuisson',
			'featureName.nutrition' => 'Nutrition',
			'featureName.recipeImageAi' => 'Image par IA',
			'featureName.recipeImageSearch' => 'Recherche d’image Google',
			'featureName.groceryFromRecipe' => 'Liste de courses depuis une recette',
			'featureName.sharedRecipes' => 'Recettes partagées',
			'featureName.forum' => 'Forum',
			'featureName.likes' => 'J’aime',
			'featureName.shareRecipes' => 'Partage de recettes',
			'featureName.shareBooks' => 'Partage de livres',
			'featureName.sharePlans' => 'Partage de plans',
			'featureName.shareGroceryLists' => 'Partage de listes de courses',
			'featureName.shareCodes' => 'Partage par code',
			'featureName.households' => 'Foyer',
			'featureName.priceBook' => 'Carnet de prix',
			'featureName.receiptScan' => 'Scan de ticket',
			'featureName.groceryCost' => 'Coût estimé',
			'featureName.shoppingReminder' => 'Rappel de courses',
			'featureName.multiShoppingDays' => 'Plusieurs jours de courses',
			'featureName.assistant' => 'Shefi (l’assistant)',
			'featureName.notifications' => 'Notifications',
			'featureName.pushReplyMyPost' => 'Réponse à ma publication',
			'featureName.pushReplyThread' => 'Réponse dans une discussion',
			'featureName.pushShareInvite' => 'Invitation de partage',
			'featureName.pushSharedUpdate' => 'Mise à jour d’une recette partagée',
			'featureName.pushAdminReply' => 'Réponse du support',
			'featureName.pushAnnouncements' => 'Annonces',
			'featureName.premium' => 'Premium',
			'featureName.contentTranslation' => 'Traduction du contenu',
			'featureName.theming' => 'Apparence',
			'featureName.walkthrough' => 'Visite guidée',
			'featureName.tutorialBook' => 'Livre de tutoriel',
			'featureName.feedback' => 'Commentaires',
			'featureName.assistantScoped' => 'Shefi dans un élément',
			'featureName.assistantVoice' => 'Voix avec Shefi',
			'featureName.singleSession' => 'Un appareil par compte',
			'featureName.phoneOptional' => 'Inscription sans téléphone (Google/Apple)',
			'featureName.homeWidgets' => 'Widgets d\'écran d\'accueil',
			'featureName.wakeWord' => 'Hé Shefi',
			'featureName.voiceAssistants' => 'Shefi dans Siri et Gemini',
			'featureName.shefiLauncher' => 'Icône Shefi',
			'featureName.whatsNew' => 'Nouveautés',
			'featureName.supportChat' => 'Chat support',
			'featureName.storeReview' => 'Invitation à noter l’app',
			'featureName.quickActions' => 'Raccourcis de l’icône',
			'featureName.webCheckout' => 'Achat sur le site',
			'featureName.socialVideoPhoto' => 'Image depuis une vidéo',
			'featureName.recipeSourceLink' => 'Lien vers la recette originale',
			'featureName.deleteRecipe' => 'Supprimer une recette',
			'featureName.ingredientSections' => 'Titres des groupes d\'ingrédients',
			'featureName.recipeSuggestions' => 'Suggestions de recettes selon les préférences',
			'featureName.webCheckoutIl' => 'Achat sur le site (Israël)',
			'featureName.webCheckoutIntl' => 'Achat sur le site (étranger)',
			'featureName.whatsappBot' => 'Bot WhatsApp de liste de courses',
			'featureName.profanityFilter' => 'Filtre de grossièretés',
			'featureName.rateApp' => 'Bouton « Notez-nous »',
			'featureName.paywallFirstRun' => 'Écran Premium après l’inscription',
			'featureName.paywallMoments' => 'Offre Premium aux bons moments',
			'featureName.paywallOnQuota' => 'Offre Premium quand le quota est épuisé',
			'featureName.trialNudges' => 'Rappels d’essai Premium',
			'featureName.notificationActions' => 'Action au toucher d’un message',
			'featureName.bookCookMode' => 'Bouton cuisine dans le livre',
			'featureName.cookTimerRange' => 'Durée du minuteur dans une plage',
			'featureName.cookVoiceReadStep' => 'Lire l’étape à chaque passage',
			'featureName.mostCookedList' => 'Liste des plus cuisinés',
			'featureName.recipeViewModes' => 'Options d’affichage des recettes',
			'featureName.recipeReorder' => 'Réorganiser les recettes',
			'featureName.bookReorder' => 'Réorganiser les livres',
			'wakeWord.title' => 'Hé Shefi',
			'wakeWord.hint' => 'Parlez à Shefi à la voix, sans toucher le téléphone',
			'wakeWord.intro' => 'Dites « Hé Shefi » : Shefi s\'ouvre et écoute. Vous pouvez enchaîner dans la même phrase et Shefi répond aussitôt.',
			'wakeWord.examples.0' => 'Hé Shefi',
			'wakeWord.examples.1' => 'Hé Shefi, qu\'est-ce que je cuisine aujourd\'hui ?',
			'wakeWord.examples.2' => 'Hé Shefi, ajoute du lait à la liste de courses',
			'wakeWord.examples.3' => 'Hé Shefi, lance un minuteur de dix minutes',
			'wakeWord.enable' => 'Écouter « Hé Shefi »',
			'wakeWord.enableHint' => 'Le micro n\'est ouvert que pour reconnaître les mots d\'activation. Rien n\'est enregistré ni conservé.',
			'wakeWord.closedTitle' => 'Quand l\'app est fermée',
			'wakeWord.background' => 'Aussi quand l\'app est fermée',
			'wakeWord.backgroundHint' => 'L’écoute continue en arrière-plan avec une notification permanente, et le micro apparaît comme utilisé. Le repérage se fait sur le téléphone et consomme peu de batterie. Elle s’arrête écran éteint, et après un redémarrage il faut ouvrir l’app une fois.',
			'wakeWord.openDirectly' => 'Ouvrir directement depuis l\'arrière-plan',
			'wakeWord.openDirectlyHint' => 'Sans « Afficher par-dessus les autres apps », Shefi apparaît sous forme de notification à toucher. Touchez ici pour l\'autoriser.',
			'wakeWord.openDirectlyGranted' => 'Autorisé : Shefi s\'ouvre tout de suite, même depuis une autre app',
			'wakeWord.siriBody' => 'Sur iOS, une app fermée ne peut pas utiliser le micro. Quand l\'app est fermée, dites simplement à Siri :',
			'wakeWord.siriPhrases.0' => 'Dis Siri, hé Shefi',
			'wakeWord.siriPhrases.1' => 'Dis Siri, parler à Shefi dans Easy Plate',
			'wakeWord.privacyAndroid' => 'Sur Android, « Hé Shefi » est repéré sur le téléphone par un petit modèle, sans internet : tant qu’il n’est pas entendu, aucun son ne quitte l’appareil. Seule la demande dite ensuite part vers la reconnaissance vocale de Google. EasyPlate n’enregistre ni ne conserve aucun son.',
			'wakeWord.privacyIos' => 'La reconnaissance se fait sur l\'appareil quand c\'est possible, sinon via le service vocal d\'Apple. EasyPlate n\'enregistre ni ne conserve aucun son.',
			'wakeWord.permissionTitle' => 'Micro nécessaire',
			'wakeWord.permissionDenied' => 'Pour entendre « Hé Shefi », l\'app a besoin du micro (et, sur iOS, de la reconnaissance vocale).',
			'wakeWord.toggleFailed' => 'Impossible de modifier « Hé Shefi » pour le moment. Réessayez.',
			'wakeWord.openSettings' => 'Ouvrir les réglages',
			'wakeWord.notificationTitle' => 'Shefi écoute',
			'wakeWord.notificationBody' => 'Dites « Hé Shefi » pour commencer une conversation',
			'wakeWord.notificationStop' => 'Arrêter',
			'wakeWord.heardTitle' => 'Shefi est là',
			'wakeWord.heardBody' => 'Touchez pour parler à Shefi',
			'wakeWord.channelListening' => 'Écoute de « Hé Shefi »',
			'wakeWord.channelHeard' => 'Shefi vous a entendu',
			'wakeWord.overlayListening' => 'Shefi écoute…',
			'wakeWord.overlayThinking' => 'Shefi réfléchit…',
			'wakeWord.overlayNoSpeech' => 'Je n\'ai pas compris. Réessayez.',
			'wakeWord.overlayHint' => 'Écrivez à Shefi…',
			'wakeWord.overlayTapToTalk' => 'Touchez le micro ou écrivez',
			'voiceAssistants.title' => 'Shefi dans Siri et Gemini',
			'voiceAssistants.intro' => 'Demandez à Shefi via l\'assistant du téléphone, en voiture aussi, sans ouvrir l\'app. Shefi s\'en charge et l\'assistant lit la réponse.',
			'voiceAssistants.iosHow' => 'Dites « Dis Siri, hé Shefi ». Siri demande ce que vous voulez, puis dites votre demande. Fonctionne aussi dans CarPlay avec le bouton vocal du volant.',
			'voiceAssistants.iosExamples.0' => 'Ajoute du lait et des œufs à la liste de courses',
			'voiceAssistants.iosExamples.1' => 'Qu\'est-ce qu\'il y a au menu aujourd\'hui ?',
			'voiceAssistants.iosExamples.2' => 'Qu\'est-ce qu\'il reste à acheter ?',
			'voiceAssistants.iosExamples.3' => 'Combien de temps cuire le riz ?',
			'voiceAssistants.androidHow' => 'Sur Android, via Gemini : dites « ouvre Easy Plate » (ou touchez l\'icône « Shefi ») et Shefi s\'ouvre, prêt à écouter. Le micro d\'EasyPlate reste fermé jusque-là.',
			'voiceAssistants.limits' => 'À la voix, impossible de supprimer, d\'importer depuis un lien ou d\'ouvrir des écrans. Faites-le dans l\'app.',
			'voiceAssistants.signedOut' => 'Pour parler à Shefi, connectez-vous d\'abord à l\'app EasyPlate.',
			'voiceAssistants.empty' => 'Je n\'ai pas entendu de demande. Réessayez.',
			'voiceAssistants.premiumOnly' => 'Shefi est disponible avec Premium. Vous pouvez passer à Premium dans l\'app EasyPlate.',
			_ => null,
		} ?? switch (path) {
			'voiceAssistants.unavailable' => 'Shefi n\'est pas disponible pour le moment.',
			'voiceAssistants.failed' => 'Shefi n\'a pas pu répondre. Réessayez dans un instant.',
			'voiceAssistants.goodbye' => 'Avec plaisir ! Je suis là quand vous voulez.',
			'voiceAssistants.geminiOpensShefi' => 'Ouvrir via Gemini mène à Shefi',
			'voiceAssistants.geminiOpensShefiHint' => 'Dites à Gemini « ouvre Easy Plate » et l’app s’ouvre directement sur une conversation avec Shefi, prêt à écouter. Le micro d’EasyPlate reste fermé jusque-là. Ouvrir depuis l’icône de l’app mène toujours à l’accueil.',
			'voiceAssistants.geminiPanel' => 'En panneau flottant',
			'voiceAssistants.geminiPanelHint' => 'Shefi s’ouvre en panneau flottant en bas de l’écran, par-dessus ce qui était ouvert, au lieu d’ouvrir l’app. Touchez à l’extérieur pour revenir.',
			'adminConfig.labels.admin_all_features' => 'Montrer toutes les fonctionnalités à l\'admin',
			'adminConfig.labels.quota_whatsapp_free_monthly' => 'Allocation WhatsApp mensuelle (gratuit)',
			'adminConfig.labels.quota_whatsapp_premium_monthly' => 'Allocation WhatsApp mensuelle (Premium)',
			'adminConfig.labels.paywall_headline_variant' => 'Titre de l’écran Premium (test 0/1/2)',
			'adminConfig.labels.paywall_first_run_timing' => 'Moment du premier écran Premium (0 tout de suite, 1 après une recette)',
			'adminConfig.labels.upsell_recipe_moment' => 'Offre Premium après la recette n°',
			'adminConfig.labels.upsell_cooldown_days' => 'Jours entre deux offres Premium',
			'adminConfig.labels.paywall_social_proof' => 'Ligne de preuve sociale sur l’écran Premium',
			'quickActions.shefi' => 'Parler à Shefi',
			'quickActions.groceryAdd' => 'Ajouter aux courses',
			'quickActions.receipt' => 'Ajouter un ticket',
			'quickActions.support' => 'Contacter le support',
			'countries.IL' => 'Israël',
			'countries.US' => 'États-Unis',
			'countries.CA' => 'Canada',
			'countries.GB' => 'Royaume-Uni',
			'countries.FR' => 'France',
			'countries.RU' => 'Russie',
			'countries.UA' => 'Ukraine',
			'countries.DE' => 'Allemagne',
			'countries.ES' => 'Espagne',
			'countries.IT' => 'Italie',
			'countries.NL' => 'Pays-Bas',
			'countries.BE' => 'Belgique',
			'countries.CH' => 'Suisse',
			'countries.AE' => 'Émirats arabes unis',
			'countries.PS' => 'Palestine',
			'countries.JO' => 'Jordanie',
			'countries.EG' => 'Égypte',
			'countries.MA' => 'Maroc',
			'countries.ET' => 'Éthiopie',
			'countries.AU' => 'Australie',
			'countries.BR' => 'Brésil',
			'whatsappBot.title' => 'Connecter WhatsApp',
			'whatsappBot.hint' => 'Ajoutez des courses à votre liste par un message WhatsApp',
			'whatsappBot.connected' => 'WhatsApp connecté',
			'whatsappBot.notConnected' => 'WhatsApp non connecté',
			'whatsappBot.intro' => 'Écrivez au bot d\'EasyPlate sur WhatsApp ce qu\'il faut acheter — « lait, 2 baguettes et huile d\'olive » — et les articles arrivent sur votre liste.',
			'whatsappBot.howTitle' => 'Comment connecter',
			'whatsappBot.step1' => 'Touchez « Obtenir un code » pour recevoir un code à 6 chiffres.',
			'whatsappBot.step2' => 'Touchez « Envoyer le code sur WhatsApp » — une conversation avec le bot s\'ouvre, message prêt.',
			'whatsappBot.step3' => 'Envoyez-le. Le numéro d\'envoi est lié à votre compte.',
			'whatsappBot.getCode' => 'Obtenir un code',
			'whatsappBot.yourCode' => 'Votre code de liaison',
			'whatsappBot.validUntil' => ({required Object time}) => 'Valable jusqu\'à ${time}',
			'whatsappBot.copy' => 'Copier',
			'whatsappBot.copied' => 'Code copié',
			'whatsappBot.sendCode' => 'Envoyer le code sur WhatsApp',
			'whatsappBot.codeMessage' => ({required Object code}) => 'Mon code de liaison EasyPlate : ${code}',
			'whatsappBot.waiting' => 'Une fois envoyé, cet écran se met à jour tout seul.',
			'whatsappBot.newCode' => 'Nouveau code',
			'whatsappBot.linkedNumber' => 'Numéro lié',
			'whatsappBot.usageTitle' => 'Ce mois-ci',
			'whatsappBot.usage' => ({required Object used, required Object limit}) => '${used} messages mensuels utilisés sur ${limit}',
			'whatsappBot.premiumTag' => 'Premium',
			'whatsappBot.freeNote' => 'L\'offre gratuite a une allocation mensuelle. Un message sans courses n\'est pas compté.',
			'whatsappBot.quotaReached' => 'L\'allocation du mois est épuisée. Elle repart le mois prochain, ou passez à Premium.',
			'whatsappBot.upgrade' => 'Passer à Premium',
			'whatsappBot.targetList' => 'Liste de destination',
			'whatsappBot.targetAuto' => 'Automatique (votre liste principale)',
			'whatsappBot.targetHint' => 'Les listes partagées n\'apparaissent pas — le bot n\'ajoute qu\'à vos propres listes.',
			'whatsappBot.openChat' => 'Ouvrir la conversation avec le bot',
			'whatsappBot.unlink' => 'Délier le numéro',
			'whatsappBot.unlinkConfirm' => 'Délier ce numéro du bot ? Ses messages n\'arriveront plus sur votre liste. Vous pourrez le relier à tout moment.',
			'whatsappBot.unlinked' => 'Numéro délié',
			'whatsappBot.unavailable' => 'La connexion WhatsApp n\'est pas disponible pour le moment.',
			'whatsappBot.listGone' => 'Cette liste n\'existe plus ou n\'est pas modifiable.',
			'whatsappBot.failed' => 'Un problème est survenu. Réessayez.',
			'whatsappBot.offline' => 'Pas de connexion Internet. Vérifiez-la et réessayez.',
			'whatsappBot.botNotReady' => 'Le bot n\'est pas encore configuré. Réessayez plus tard.',
			'whatsappBot.cannotOpen' => 'Impossible d\'ouvrir WhatsApp. Vérifiez qu\'il est installé.',
			'whatsappBot.retry' => 'Réessayer',
			_ => null,
		};
	}
}
