///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsHe = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.he,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <he>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// he: 'Easy Plate'
	String get appName => 'Easy Plate';

	late final Translations$common$he common = Translations$common$he.internal(_root);
	late final Translations$auth$he auth = Translations$auth$he.internal(_root);
	late final Translations$profile$he profile = Translations$profile$he.internal(_root);
	late final Translations$onboarding$he onboarding = Translations$onboarding$he.internal(_root);
	late final Translations$dietary$he dietary = Translations$dietary$he.internal(_root);
	late final Translations$allergens$he allergens = Translations$allergens$he.internal(_root);
	late final Translations$weekday$he weekday = Translations$weekday$he.internal(_root);
	late final Translations$settings$he settings = Translations$settings$he.internal(_root);
	late final Translations$notificationSettings$he notificationSettings = Translations$notificationSettings$he.internal(_root);
	late final Translations$shoppingReminder$he shoppingReminder = Translations$shoppingReminder$he.internal(_root);
	late final Translations$preferences$he preferences = Translations$preferences$he.internal(_root);
	late final Translations$more$he more = Translations$more$he.internal(_root);
	late final Translations$language$he language = Translations$language$he.internal(_root);
	late final Translations$books$he books = Translations$books$he.internal(_root);
	late final Translations$recipe$he recipe = Translations$recipe$he.internal(_root);
	late final Translations$cookMode$he cookMode = Translations$cookMode$he.internal(_root);
	late final Translations$nutrition$he nutrition = Translations$nutrition$he.internal(_root);
	late final Translations$community$he community = Translations$community$he.internal(_root);
	late final Translations$sharing$he sharing = Translations$sharing$he.internal(_root);
	late final Translations$notifications$he notifications = Translations$notifications$he.internal(_root);
	late final Translations$editor$he editor = Translations$editor$he.internal(_root);
	late final Translations$bulkImport$he bulkImport = Translations$bulkImport$he.internal(_root);
	late final Translations$clipboardPrompt$he clipboardPrompt = Translations$clipboardPrompt$he.internal(_root);
	late final Translations$ingestion$he ingestion = Translations$ingestion$he.internal(_root);
	late final Translations$mealPlanner$he mealPlanner = Translations$mealPlanner$he.internal(_root);
	late final Translations$groceryList$he groceryList = Translations$groceryList$he.internal(_root);
	late final Translations$receipt$he receipt = Translations$receipt$he.internal(_root);
	late final Translations$unit$he unit = Translations$unit$he.internal(_root);
	late final Translations$image$he image = Translations$image$he.internal(_root);
	late final Translations$nav$he nav = Translations$nav$he.internal(_root);
	late final Translations$update$he update = Translations$update$he.internal(_root);
	late final Translations$ads$he ads = Translations$ads$he.internal(_root);
	late final Translations$premium$he premium = Translations$premium$he.internal(_root);
	late final Translations$upsell$he upsell = Translations$upsell$he.internal(_root);
	late final Translations$walkthrough$he walkthrough = Translations$walkthrough$he.internal(_root);
	late final Translations$whatsNew$he whatsNew = Translations$whatsNew$he.internal(_root);
	late final Translations$feedback$he feedback = Translations$feedback$he.internal(_root);
	late final Translations$adminBilling$he adminBilling = Translations$adminBilling$he.internal(_root);
	late final Translations$adminDashboard$he adminDashboard = Translations$adminDashboard$he.internal(_root);
	late final Translations$assistant$he assistant = Translations$assistant$he.internal(_root);
	late final Translations$shareCode$he shareCode = Translations$shareCode$he.internal(_root);
	late final Translations$household$he household = Translations$household$he.internal(_root);
	late final Translations$homeWidgets$he homeWidgets = Translations$homeWidgets$he.internal(_root);
	late final Translations$feature$he feature = Translations$feature$he.internal(_root);
	late final Translations$featureName$he featureName = Translations$featureName$he.internal(_root);
	late final Translations$adminConfig$he adminConfig = Translations$adminConfig$he.internal(_root);
	late final Translations$wakeWord$he wakeWord = Translations$wakeWord$he.internal(_root);
	late final Translations$voiceAssistants$he voiceAssistants = Translations$voiceAssistants$he.internal(_root);
	late final Translations$adminUser$he adminUser = Translations$adminUser$he.internal(_root);
	late final Translations$quickActions$he quickActions = Translations$quickActions$he.internal(_root);
	late final Translations$countries$he countries = Translations$countries$he.internal(_root);
	late final Translations$whatsappBot$he whatsappBot = Translations$whatsappBot$he.internal(_root);
}

// Path: common
class Translations$common$he {
	Translations$common$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שמירה'
	String get save => 'שמירה';

	/// he: 'ביטול'
	String get cancel => 'ביטול';

	/// he: 'הבנתי'
	String get ok => 'הבנתי';

	/// he: 'הבא'
	String get next => 'הבא';

	/// he: 'חזרה'
	String get back => 'חזרה';

	/// he: 'לייק'
	String get like => 'לייק';

	/// he: 'להגדיל'
	String get increase => 'להגדיל';

	/// he: 'להקטין'
	String get decrease => 'להקטין';

	/// he: 'סינון'
	String get filters => 'סינון';

	/// he: 'סיום'
	String get done => 'סיום';

	/// he: 'הוספה'
	String get add => 'הוספה';

	/// he: 'עריכה'
	String get edit => 'עריכה';

	/// he: 'מחיקה'
	String get delete => 'מחיקה';

	/// he: 'חיפוש'
	String get search => 'חיפוש';

	/// he: 'נסה שוב'
	String get retry => 'נסה שוב';

	/// he: 'טוען...'
	String get loading => 'טוען...';

	/// he: 'אירעה שגיאה'
	String get error => 'אירעה שגיאה';

	/// he: 'או'
	String get or => 'או';

	/// he: '[חסר מידע]'
	String get missingInfo => '[חסר מידע]';

	/// he: 'אין חיבור לאינטרנט'
	String get networkError => 'אין חיבור לאינטרנט';

	/// he: 'לא הצלחנו לטעון. בדקו את החיבור ונסו שוב'
	String get loadFailed => 'לא הצלחנו לטעון. בדקו את החיבור ונסו שוב';

	/// he: 'מומלץ לעבוד עם מסך לרוחב'
	String get landscapeHint => 'מומלץ לעבוד עם מסך לרוחב';

	/// he: 'סובב לרוחב'
	String get rotateLandscape => 'סובב לרוחב';

	/// he: 'חזרה לאורך'
	String get rotatePortrait => 'חזרה לאורך';
}

// Path: auth
class Translations$auth$he {
	Translations$auth$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ברוכים הבאים ל-EasyPlate'
	String get welcome => 'ברוכים הבאים ל-EasyPlate';

	/// he: 'התחברו כדי לשמור את המתכונים שלכם'
	String get subtitle => 'התחברו כדי לשמור את המתכונים שלכם';

	/// he: 'התחברות'
	String get signIn => 'התחברות';

	/// he: 'הרשמה'
	String get signUp => 'הרשמה';

	/// he: 'התנתקות'
	String get signOut => 'התנתקות';

	/// he: 'אימייל'
	String get email => 'אימייל';

	/// he: 'name@example.com'
	String get emailHint => 'name@example.com';

	/// he: 'סיסמה'
	String get password => 'סיסמה';

	/// he: 'לפחות 6 תווים'
	String get passwordHint => 'לפחות 6 תווים';

	/// he: 'כניסה עם Google'
	String get continueWithGoogle => 'כניסה עם Google';

	/// he: 'כניסה עם טלפון'
	String get continueWithPhone => 'כניסה עם טלפון';

	/// he: 'כניסה עם אימייל'
	String get continueWithEmail => 'כניסה עם אימייל';

	/// he: 'מספר טלפון'
	String get phoneNumber => 'מספר טלפון';

	/// he: '0501234567'
	String get phoneHint => '0501234567';

	/// he: 'קידומת'
	String get countryCode => 'קידומת';

	/// he: 'חיפוש מדינה או קידומת'
	String get countrySearch => 'חיפוש מדינה או קידומת';

	/// he: 'לא נמצאה מדינה'
	String get countryNotFound => 'לא נמצאה מדינה';

	/// he: 'שליחת קוד'
	String get sendCode => 'שליחת קוד';

	/// he: 'קוד מה-SMS'
	String get smsCode => 'קוד מה-SMS';

	/// he: 'שלחנו קוד אימות אל $phone'
	String codeSentTo({required Object phone}) => 'שלחנו קוד אימות אל ${phone}';

	/// he: 'אימות'
	String get verify => 'אימות';

	/// he: 'שליחה מחדש'
	String get resendCode => 'שליחה מחדש';

	/// he: 'שליחה מחדש בעוד $seconds שניות'
	String resendIn({required Object seconds}) => 'שליחה מחדש בעוד ${seconds} שניות';

	/// he: 'שכחתי סיסמה'
	String get forgotPassword => 'שכחתי סיסמה';

	/// he: 'נשלח מייל לאיפוס הסיסמה'
	String get resetSent => 'נשלח מייל לאיפוס הסיסמה';

	/// he: 'אין לכם חשבון? הרשמו'
	String get noAccount => 'אין לכם חשבון? הרשמו';

	/// he: 'יש לכם חשבון? התחברו'
	String get haveAccount => 'יש לכם חשבון? התחברו';

	/// he: 'כתובת אימייל לא תקינה'
	String get invalidEmail => 'כתובת אימייל לא תקינה';

	/// he: 'הסיסמה חייבת להכיל לפחות 6 תווים'
	String get passwordTooShort => 'הסיסמה חייבת להכיל לפחות 6 תווים';

	/// he: 'מספר טלפון לא תקין'
	String get invalidPhone => 'מספר טלפון לא תקין';

	/// he: 'יש לכלול קידומת מדינה, למשל ‎+972 50 123 4567'
	String get phoneNeedsCountryCode => 'יש לכלול קידומת מדינה, למשל ‎+972 50 123 4567';

	/// he: 'יש להזין את הקוד שקיבלתם'
	String get codeRequired => 'יש להזין את הקוד שקיבלתם';

	/// he: 'הפרטים שהוזנו שגויים'
	String get errorUnauthorized => 'הפרטים שהוזנו שגויים';

	/// he: 'אין חיבור לאינטרנט'
	String get errorNetwork => 'אין חיבור לאינטרנט';

	/// he: 'ההתחברות נכשלה, נסו שוב'
	String get errorUnknown => 'ההתחברות נכשלה, נסו שוב';

	/// he: 'להתנתק?'
	String get signOutTitle => 'להתנתק?';

	/// he: 'תצטרכו להתחבר מחדש כדי להגיע למתכונים שלכם.'
	String get signOutBody => 'תצטרכו להתחבר מחדש כדי להגיע למתכונים שלכם.';

	/// he: 'שיטת ההתחברות הזו אינה זמינה כרגע'
	String get errorOperationNotAllowed => 'שיטת ההתחברות הזו אינה זמינה כרגע';

	/// he: 'יותר מדי ניסיונות. נסו שוב עוד כמה דקות'
	String get errorTooManyRequests => 'יותר מדי ניסיונות. נסו שוב עוד כמה דקות';

	/// he: 'מספר הטלפון אינו תקין'
	String get errorInvalidPhone => 'מספר הטלפון אינו תקין';

	/// he: 'כתובת האימייל כבר רשומה'
	String get errorEmailInUse => 'כתובת האימייל כבר רשומה';

	/// he: 'אימות כתובת המייל'
	String get verifyEmailTitle => 'אימות כתובת המייל';

	/// he: 'שלחנו קישור אימות אל $email. פתחו אותו ואז חזרו לכאן.'
	String verifyEmailBody({required Object email}) => 'שלחנו קישור אימות אל ${email}. פתחו אותו ואז חזרו לכאן.';

	/// he: 'שליחת הקישור מחדש'
	String get resendEmail => 'שליחת הקישור מחדש';

	/// he: 'הקישור נשלח שוב'
	String get emailResent => 'הקישור נשלח שוב';

	/// he: 'כבר אימתתי'
	String get checkVerification => 'כבר אימתתי';

	/// he: 'הכתובת עדיין לא אומתה'
	String get stillNotVerified => 'הכתובת עדיין לא אומתה';

	/// he: 'אימות טלפון'
	String get linkPhone => 'אימות טלפון';

	/// he: 'הטלפון אומת'
	String get phoneLinked => 'הטלפון אומת';

	/// he: 'המספר הזה כבר משויך לחשבון אחר'
	String get phoneAlreadyUsed => 'המספר הזה כבר משויך לחשבון אחר';

	/// he: 'לחשבון כבר משויכת כתובת מייל'
	String get emailAlreadyLinked => 'לחשבון כבר משויכת כתובת מייל';

	/// he: 'הוספת מייל וסיסמה'
	String get addEmailPassword => 'הוספת מייל וסיסמה';

	/// he: 'מאומת'
	String get verified => 'מאומת';

	/// he: 'קישור חשבון Google'
	String get linkGoogle => 'קישור חשבון Google';

	/// he: 'מקושר'
	String get googleLinked => 'מקושר';

	/// he: 'חשבון Google הזה כבר משויך למשתמש אחר'
	String get googleAlreadyUsed => 'חשבון Google הזה כבר משויך למשתמש אחר';

	/// he: 'כבר מקושר חשבון Google'
	String get googleAlreadyLinked => 'כבר מקושר חשבון Google';

	/// he: 'אימות מספר טלפון'
	String get phoneGateTitle => 'אימות מספר טלפון';

	/// he: 'כל חשבון מאומת במספר טלפון. נשלח לכם קוד ב-SMS.'
	String get phoneGateBody => 'כל חשבון מאומת במספר טלפון. נשלח לכם קוד ב-SMS.';

	/// he: 'שינוי המספר'
	String get changeNumber => 'שינוי המספר';

	/// he: 'כניסה'
	String get signInTitle => 'כניסה';

	/// he: 'חדשים כאן? המשיכו עם טלפון או עם Google.'
	String get phoneFirstHint => 'חדשים כאן? המשיכו עם טלפון או עם Google.';

	/// he: 'כתובת המייל הזו כבר משויכת לחשבון אחר. היכנסו בדרך שבה נרשמתם.'
	String get errorAccountExistsDifferentCredential => 'כתובת המייל הזו כבר משויכת לחשבון אחר. היכנסו בדרך שבה נרשמתם.';

	/// he: 'הפרטים האלה כבר משויכים לחשבון אחר'
	String get errorCredentialInUse => 'הפרטים האלה כבר משויכים לחשבון אחר';

	/// he: 'כניסה עם Apple'
	String get continueWithApple => 'כניסה עם Apple';

	/// he: 'קישור חשבון Apple'
	String get linkApple => 'קישור חשבון Apple';

	/// he: 'מקושר'
	String get appleLinked => 'מקושר';

	/// he: 'חשבון Apple הזה כבר משויך למשתמש אחר'
	String get appleAlreadyUsed => 'חשבון Apple הזה כבר משויך למשתמש אחר';

	/// he: 'כבר מקושר חשבון Apple'
	String get appleAlreadyLinked => 'כבר מקושר חשבון Apple';

	/// he: 'החשבון נחסם'
	String get blockedTitle => 'החשבון נחסם';

	/// he: 'החשבון הזה נחסם על ידי מנהל האפליקציה. לפרטים אפשר לפנות אלינו במסך התמיכה.'
	String get blockedBody => 'החשבון הזה נחסם על ידי מנהל האפליקציה. לפרטים אפשר לפנות אלינו במסך התמיכה.';

	/// he: 'המספר הזה שייך לחשבון קיים'
	String get phoneClaimedTitle => 'המספר הזה שייך לחשבון קיים';

	/// he: 'המספר $phone כבר מחובר לחשבון EasyPlate אחר. כדי להגיע לחשבון הזה ולמתכונים שלו, היכנסו כמו שנכנסתם אליו עד עכשיו (Google, ‏Apple או מייל), ואמתו שם את המספר מחדש.'
	String phoneClaimedBody({required Object phone}) => 'המספר ${phone} כבר מחובר לחשבון EasyPlate אחר. כדי להגיע לחשבון הזה ולמתכונים שלו, היכנסו כמו שנכנסתם אליו עד עכשיו (Google, ‏Apple או מייל), ואמתו שם את המספר מחדש.';

	/// he: 'כניסה לחשבון הקיים שלי'
	String get phoneClaimedSignIn => 'כניסה לחשבון הקיים שלי';

	/// he: 'יצירת חשבון חדש בכל זאת'
	String get phoneClaimedCreateNew => 'יצירת חשבון חדש בכל זאת';

	/// he: 'ייפתח חשבון חדש וריק עבור המספר הזה. החשבון הקיים יישאר כמו שהוא, אבל לא יהיה אפשר להגיע אליו יותר עם המספר הזה.'
	String get phoneClaimedCreateNewConfirm => 'ייפתח חשבון חדש וריק עבור המספר הזה. החשבון הקיים יישאר כמו שהוא, אבל לא יהיה אפשר להגיע אליו יותר עם המספר הזה.';

	/// he: 'החשבון מחובר במכשיר אחר'
	String get sessionOtherDeviceTitle => 'החשבון מחובר במכשיר אחר';

	/// he: 'החשבון הזה פתוח כרגע ב$platform$since. אפשר להשתמש בו במכשיר אחד בכל פעם: התנתקו שם, ואז לחצו ״נסו שוב״.'
	String sessionOtherDeviceBody({required Object platform, required Object since}) => 'החשבון הזה פתוח כרגע ב${platform}${since}. אפשר להשתמש בו במכשיר אחד בכל פעם: התנתקו שם, ואז לחצו ״נסו שוב״.';

	/// he: ' מאז $date'
	String sessionSince({required Object date}) => ' מאז ${date}';

	/// he: 'ההתחברות פגה'
	String get sessionExpiredTitle => 'ההתחברות פגה';

	/// he: 'התחברות נמשכת עד חודש. כדי להמשיך, התחברו מחדש.'
	String get sessionExpiredBody => 'התחברות נמשכת עד חודש. כדי להמשיך, התחברו מחדש.';

	/// he: 'נסו שוב'
	String get sessionRetry => 'נסו שוב';

	/// he: 'אייפון'
	String get platformIos => 'אייפון';

	/// he: 'אנדרואיד'
	String get platformAndroid => 'אנדרואיד';

	/// he: 'מכשיר אחר'
	String get platformOther => 'מכשיר אחר';

	/// he: 'בקשת התנתקות'
	String get sessionRequestRelease => 'בקשת התנתקות';

	/// he: 'שלחנו בקשה למכשיר המחובר. ברגע שיתנתק, תיכנסו כאן לבד.'
	String get sessionRequestSent => 'שלחנו בקשה למכשיר המחובר. ברגע שיתנתק, תיכנסו כאן לבד.';

	/// he: 'לא הצלחנו לשלוח התראה למכשיר השני. הבקשה תופיע בו בפעם הבאה שהאפליקציה תיפתח שם.'
	String get sessionRequestQueued => 'לא הצלחנו לשלוח התראה למכשיר השני. הבקשה תופיע בו בפעם הבאה שהאפליקציה תיפתח שם.';

	/// he: 'לא הצלחנו לשלוח את הבקשה. נסו שוב בעוד רגע.'
	String get sessionRequestFailed => 'לא הצלחנו לשלוח את הבקשה. נסו שוב בעוד רגע.';

	/// he: 'המכשיר השני בחר להישאר מחובר.'
	String get sessionRequestDeclined => 'המכשיר השני בחר להישאר מחובר.';

	/// he: 'אם המכשיר השני לא יענה, תיכנסו כאן לבד ב-$when, והוא יתנתק.'
	String sessionRequestTakeover({required Object when}) => 'אם המכשיר השני לא יענה, תיכנסו כאן לבד ב-${when}, והוא יתנתק.';

	/// he: 'אין לי גישה למכשיר השני – התחברות מכאן'
	String get sessionTakeover => 'אין לי גישה למכשיר השני – התחברות מכאן';

	/// he: 'התחברות מהמכשיר הזה'
	String get sessionTakeoverTitle => 'התחברות מהמכשיר הזה';

	/// he: 'נשלח קוד חדש ל-$phone. אחרי האימות החשבון יעבור למכשיר הזה, והמכשיר השני יתנתק.'
	String sessionTakeoverBody({required Object phone}) => 'נשלח קוד חדש ל-${phone}. אחרי האימות החשבון יעבור למכשיר הזה, והמכשיר השני יתנתק.';

	/// he: 'אין מספר טלפון בחשבון, אז אי אפשר לאמת מכאן. אפשר לבקש התנתקות או לפנות לתמיכה.'
	String get sessionTakeoverNoPhone => 'אין מספר טלפון בחשבון, אז אי אפשר לאמת מכאן. אפשר לבקש התנתקות או לפנות לתמיכה.';

	/// he: 'לא הצלחנו להעביר את החשבון למכשיר הזה. נסו שוב.'
	String get sessionTakeoverFailed => 'לא הצלחנו להעביר את החשבון למכשיר הזה. נסו שוב.';

	/// he: 'אימות מחדש של הטלפון'
	String get reverifyTitle => 'אימות מחדש של הטלפון';

	/// he: 'לביטחונך, צריך לאמת שוב את הטלפון לפני מחיקת החשבון. נשלח קוד חדש ל-$phone.'
	String reverifyBody({required Object phone}) => 'לביטחונך, צריך לאמת שוב את הטלפון לפני מחיקת החשבון. נשלח קוד חדש ל-${phone}.';

	/// he: 'לחשבון הזה אין מספר טלפון, אז אי אפשר לאמת אותו כאן. פנו לתמיכה כדי למחוק את החשבון.'
	String get reverifyNoPhone => 'לחשבון הזה אין מספר טלפון, אז אי אפשר לאמת אותו כאן. פנו לתמיכה כדי למחוק את החשבון.';

	/// he: 'נאמת שוב את החשבון דרך $provider. אחרי האימות החשבון יעבור למכשיר הזה, והמכשיר השני יתנתק.'
	String socialTakeoverBody({required Object provider}) => 'נאמת שוב את החשבון דרך ${provider}. אחרי האימות החשבון יעבור למכשיר הזה, והמכשיר השני יתנתק.';

	/// he: 'לביטחונך, צריך לאמת שוב את החשבון דרך $provider לפני מחיקתו.'
	String socialReverifyBody({required Object provider}) => 'לביטחונך, צריך לאמת שוב את החשבון דרך ${provider} לפני מחיקתו.';

	/// he: 'אימות עם $provider'
	String socialReverifyButton({required Object provider}) => 'אימות עם ${provider}';

	/// he: 'מכשיר אחר מבקש להתחבר'
	String get sessionReleaseTitle => 'מכשיר אחר מבקש להתחבר';

	/// he: 'מכשיר $platform מבקש להתחבר לחשבון שלך. להתנתק מהמכשיר הזה?'
	String sessionReleaseBody({required Object platform}) => 'מכשיר ${platform} מבקש להתחבר לחשבון שלך. להתנתק מהמכשיר הזה?';

	/// he: 'להתנתק כאן'
	String get sessionReleaseConfirm => 'להתנתק כאן';

	/// he: 'להישאר מחובר'
	String get sessionReleaseStay => 'להישאר מחובר';

	/// he: 'בקשת התנתקות'
	String get sessionReleasePushTitle => 'בקשת התנתקות';

	/// he: 'מכשיר אחר מבקש להיכנס לחשבון שלך. הקישו כדי להחליט.'
	String get sessionReleasePushBody => 'מכשיר אחר מבקש להיכנס לחשבון שלך. הקישו כדי להחליט.';
}

// Path: profile
class Translations$profile$he {
	Translations$profile$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'כמה פרטים אחרונים'
	String get setupTitle => 'כמה פרטים אחרונים';

	/// he: 'כדי שנדע איך לפנות אליכם'
	String get setupSubtitle => 'כדי שנדע איך לפנות אליכם';

	/// he: 'שם מלא'
	String get fullName => 'שם מלא';

	/// he: 'ישראל ישראלי'
	String get fullNameHint => 'ישראל ישראלי';

	/// he: 'יש להזין שם מלא'
	String get fullNameRequired => 'יש להזין שם מלא';

	/// he: 'תמונת פרופיל'
	String get photo => 'תמונת פרופיל';

	/// he: 'הוספת תמונה'
	String get addPhoto => 'הוספת תמונה';

	/// he: 'טלפון (לא חובה)'
	String get phoneOptional => 'טלפון (לא חובה)';

	/// he: 'אימייל (לא חובה)'
	String get emailOptional => 'אימייל (לא חובה)';

	/// he: 'סיום הרשמה'
	String get save => 'סיום הרשמה';

	/// he: 'שומר...'
	String get saving => 'שומר...';

	/// he: 'לא הצלחנו לשמור את הפרופיל'
	String get saveFailed => 'לא הצלחנו לשמור את הפרופיל';

	/// he: 'הפרופיל שלי'
	String get myProfile => 'הפרופיל שלי';
}

// Path: onboarding
class Translations$onboarding$he {
	Translations$onboarding$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מראה ושפה'
	String get lookAndLanguage => 'מראה ושפה';

	/// he: 'ברוכים הבאים ל-EasyPlate'
	String get welcomeTitle => 'ברוכים הבאים ל-EasyPlate';

	/// he: 'תכננו ארוחות, בשלו וקנו — הכל במקום אחד'
	String get welcomeSubtitle => 'תכננו ארוחות, בשלו וקנו — הכל במקום אחד';

	/// he: 'מתי יום הקניות השבועי שלכם?'
	String get shoppingDayTitle => 'מתי יום הקניות השבועי שלכם?';

	/// he: 'מהן ההעדפות התזונתיות שלכם?'
	String get dietaryTitle => 'מהן ההעדפות התזונתיות שלכם?';

	/// he: 'אפשר לבחור יותר מאחת'
	String get dietarySubtitle => 'אפשר לבחור יותר מאחת';

	/// he: 'בואו נתחיל'
	String get finish => 'בואו נתחיל';

	/// he: 'לא הצלחנו לשמור את הבחירות. בדקו את החיבור ונסו שוב.'
	String get saveFailed => 'לא הצלחנו לשמור את הבחירות. בדקו את החיבור ונסו שוב.';
}

// Path: dietary
class Translations$dietary$he {
	Translations$dietary$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'בשרי'
	String get meat => 'בשרי';

	/// he: 'חלבי'
	String get dairy => 'חלבי';

	/// he: 'צמחוני'
	String get vegetarian => 'צמחוני';

	/// he: 'טבעוני'
	String get vegan => 'טבעוני';

	/// he: 'כשר'
	String get kosher => 'כשר';

	/// he: 'ללא גלוטן'
	String get glutenFree => 'ללא גלוטן';

	/// he: 'אלרגיה'
	String get allergy => 'אלרגיה';
}

// Path: allergens
class Translations$allergens$he {
	Translations$allergens$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'אלרגנים'
	String get title => 'אלרגנים';

	/// he: 'אני נמנע/ת מ:'
	String get avoid => 'אני נמנע/ת מ:';

	/// he: 'סימון אלרגנים'
	String get pick => 'סימון אלרגנים';

	/// he: 'מכיל'
	String get contains => 'מכיל';

	/// he: 'עלול להכיל'
	String get mayContain => 'עלול להכיל';

	/// he: 'גלוטן'
	String get gluten => 'גלוטן';

	/// he: 'חלב'
	String get milk => 'חלב';

	/// he: 'ביצים'
	String get eggs => 'ביצים';

	/// he: 'דגים'
	String get fish => 'דגים';

	/// he: 'פירות ים'
	String get shellfish => 'פירות ים';

	/// he: 'בוטנים'
	String get peanuts => 'בוטנים';

	/// he: 'אגוזים'
	String get treeNuts => 'אגוזים';

	/// he: 'שומשום'
	String get sesame => 'שומשום';

	/// he: 'סויה'
	String get soy => 'סויה';
}

// Path: weekday
class Translations$weekday$he {
	Translations$weekday$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ראשון'
	String get sunday => 'ראשון';

	/// he: 'שני'
	String get monday => 'שני';

	/// he: 'שלישי'
	String get tuesday => 'שלישי';

	/// he: 'רביעי'
	String get wednesday => 'רביעי';

	/// he: 'חמישי'
	String get thursday => 'חמישי';

	/// he: 'שישי'
	String get friday => 'שישי';

	/// he: 'שבת'
	String get saturday => 'שבת';
}

// Path: settings
class Translations$settings$he {
	Translations$settings$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הגדרות'
	String get title => 'הגדרות';

	/// he: 'העדפות תזונתיות'
	String get dietaryPreferences => 'העדפות תזונתיות';

	/// he: 'יום קניות'
	String get shoppingDay => 'יום קניות';

	/// he: 'ימי קניות'
	String get shoppingDays => 'ימי קניות';

	/// he: 'אפשר לבחור כמה ימים בשבוע. התזכורות נשלחות לפני כל אחד מהם.'
	String get shoppingDaysHint => 'אפשר לבחור כמה ימים בשבוע. התזכורות נשלחות לפני כל אחד מהם.';

	/// he: 'שפה'
	String get language => 'שפה';

	/// he: 'מראה'
	String get appearance => 'מראה';

	/// he: 'לפי המכשיר'
	String get themeSystem => 'לפי המכשיר';

	/// he: 'בהיר'
	String get themeLight => 'בהיר';

	/// he: 'כהה'
	String get themeDark => 'כהה';

	/// he: 'גודל טקסט'
	String get textSize => 'גודל טקסט';

	/// he: 'רגיל'
	String get textSizeNormal => 'רגיל';

	/// he: 'גדול'
	String get textSizeLarge => 'גדול';

	/// he: 'גדול מאוד'
	String get textSizeExtraLarge => 'גדול מאוד';

	/// he: 'ככה ייראה הטקסט באפליקציה'
	String get textSizePreview => 'ככה ייראה הטקסט באפליקציה';

	/// he: 'אפקטי קול (דפדוף עמודים)'
	String get soundEffects => 'אפקטי קול (דפדוף עמודים)';

	/// he: 'מעבר מהיר בספר'
	String get fastPageTurn => 'מעבר מהיר בספר';

	/// he: 'קפיצה מתוכן העניינים או מהניווט המהיר מדפדפת דף אחד בלבד אל היעד. בכיבוי מדפדפים דרך כל העמודים שבדרך.'
	String get fastPageTurnHint => 'קפיצה מתוכן העניינים או מהניווט המהיר מדפדפת דף אחד בלבד אל היעד. בכיבוי מדפדפים דרך כל העמודים שבדרך.';

	/// he: 'ניהול שיתופים'
	String get sharedAccess => 'ניהול שיתופים';

	/// he: 'עדיין לא שיתפתם ספרים או רשימות'
	String get noSharedAccess => 'עדיין לא שיתפתם ספרים או רשימות';

	/// he: 'מחירים לפי ממוצע המשתמשים'
	String get communityPrices => 'מחירים לפי ממוצע המשתמשים';

	/// he: 'כשאין לך מחיר משלך למוצר, הצג את המחיר החציוני שאנשים אחרים שיתפו'
	String get communityPricesHint => 'כשאין לך מחיר משלך למוצר, הצג את המחיר החציוני שאנשים אחרים שיתפו';

	/// he: 'תזכורות ליום הקניות'
	String get shoppingReminders => 'תזכורות ליום הקניות';

	/// he: 'ההתראות נשלחות מהמכשיר, לפי יום הקניות שנבחר'
	String get shoppingRemindersHint => 'ההתראות נשלחות מהמכשיר, לפי יום הקניות שנבחר';

	/// he: 'יומיים לפני (ערב)'
	String get reminderTwoDaysBefore => 'יומיים לפני (ערב)';

	/// he: 'יום לפני (ערב)'
	String get reminderDayBefore => 'יום לפני (ערב)';

	/// he: 'ביום הקניות (בוקר)'
	String get reminderSameDayMorning => 'ביום הקניות (בוקר)';

	/// he: 'ביום הקניות (אחה״צ)'
	String get reminderSameDayAfternoon => 'ביום הקניות (אחה״צ)';

	/// he: 'מתרגם את המתכונים והתפריטים שלך...'
	String get translatingContent => 'מתרגם את המתכונים והתפריטים שלך...';

	/// he: '$count פריטים תורגמו'
	String translatedContent({required Object count}) => '${count} פריטים תורגמו';

	/// he: 'התרגום לא הושלם'
	String get translationPartialTitle => 'התרגום לא הושלם';

	/// he: '$count פריטים נשארו בשפת המקור. אפשר לנסות שוב מאוחר יותר.'
	String translationPartial({required Object count}) => '${count} פריטים נשארו בשפת המקור. אפשר לנסות שוב מאוחר יותר.';

	/// he: 'התרגום נכשל. התוכן נשאר בשפת המקור.'
	String get translationFailed => 'התרגום נכשל. התוכן נשאר בשפת המקור.';

	/// he: 'לא הצלחנו לשמור את השינוי. בדקו את החיבור ונסו שוב.'
	String get saveFailed => 'לא הצלחנו לשמור את השינוי. בדקו את החיבור ונסו שוב.';

	/// he: 'חשבון'
	String get account => 'חשבון';

	/// he: 'התראות'
	String get notifications => 'התראות';

	/// he: 'אילו התראות מגיעות אליך, ואיך'
	String get notificationsHint => 'אילו התראות מגיעות אליך, ואיך';

	/// he: 'חשבון, התראות, שפה ומראה'
	String get settingsHint => 'חשבון, התראות, שפה ומראה';

	/// he: 'אזור מסוכן'
	String get dangerZone => 'אזור מסוכן';

	/// he: 'מחיקת החשבון'
	String get deleteAccount => 'מחיקת החשבון';

	/// he: 'מחיקה לצמיתות של החשבון וכל המידע שבו'
	String get deleteAccountHint => 'מחיקה לצמיתות של החשבון וכל המידע שבו';

	/// he: 'דרגו אותנו בחנות'
	String get rateApp => 'דרגו אותנו בחנות';

	/// he: 'כמה כוכבים ומילה טובה עוזרים לאחרים למצוא אותנו'
	String get rateAppHint => 'כמה כוכבים ומילה טובה עוזרים לאחרים למצוא אותנו';

	/// he: 'לא הצלחנו לפתוח את החנות. נסו שוב מאוחר יותר.'
	String get rateAppFailed => 'לא הצלחנו לפתוח את החנות. נסו שוב מאוחר יותר.';

	/// he: 'למחוק את החשבון לצמיתות?'
	String get deleteAccountTitle => 'למחוק את החשבון לצמיתות?';

	/// he: 'החשבון, המתכונים, הספרים, התפריטים, רשימות הקניות, הקבלות, התמונות, הפוסטים והתגובות שלכם יימחקו לצמיתות משרתינו ומהמכשיר הזה, ואי אפשר יהיה לשחזר אותם. מה ששיתפתם יוסר גם ממי ששיתפתם איתו. מנוי פעיל אינו מתבטל אוטומטית: בטלו אותו ב-App Store או ב-Google Play.'
	String get deleteAccountBody => 'החשבון, המתכונים, הספרים, התפריטים, רשימות הקניות, הקבלות, התמונות, הפוסטים והתגובות שלכם יימחקו לצמיתות משרתינו ומהמכשיר הזה, ואי אפשר יהיה לשחזר אותם. מה ששיתפתם יוסר גם ממי ששיתפתם איתו. מנוי פעיל אינו מתבטל אוטומטית: בטלו אותו ב-App Store או ב-Google Play.';

	/// he: 'מחיקה לצמיתות'
	String get deleteAccountConfirm => 'מחיקה לצמיתות';

	/// he: 'מוחקים את החשבון…'
	String get deletingAccount => 'מוחקים את החשבון…';

	/// he: 'מחיקת החשבון נכשלה. נסו שוב, או כתבו ל-support@aieasyplate.app.'
	String get deleteAccountFailed => 'מחיקת החשבון נכשלה. נסו שוב, או כתבו ל-support@aieasyplate.app.';

	/// he: 'אתם הבעלים של משק בית משותף. סגרו אותו קודם במסך "משק בית" ואז נסו שוב.'
	String get deleteAccountHousehold => 'אתם הבעלים של משק בית משותף. סגרו אותו קודם במסך "משק בית" ואז נסו שוב.';
}

// Path: notificationSettings
class Translations$notificationSettings$he {
	Translations$notificationSettings$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הגדרות התראות'
	String get title => 'הגדרות התראות';

	/// he: 'התראות דחיפה'
	String get push => 'התראות דחיפה';

	/// he: 'התראות במכשיר הזה. בכיבוי, שום דבר לא נשלח לטלפון; תיבת ההתראות ממשיכה להתמלא.'
	String get pushHint => 'התראות במכשיר הזה. בכיבוי, שום דבר לא נשלח לטלפון; תיבת ההתראות ממשיכה להתמלא.';

	/// he: 'ההתראות של EasyPlate חסומות בהגדרות המכשיר. כדי לקבל התראות, יש לאפשר אותן שם.'
	String get pushDenied => 'ההתראות של EasyPlate חסומות בהגדרות המכשיר. כדי לקבל התראות, יש לאפשר אותן שם.';

	/// he: 'קהילה'
	String get community => 'קהילה';

	/// he: 'תגובות לפוסטים שלי'
	String get repliesOnMyPosts => 'תגובות לפוסטים שלי';

	/// he: 'מישהו ענה בדיון שפתחת'
	String get repliesOnMyPostsHint => 'מישהו ענה בדיון שפתחת';

	/// he: 'תגובות בדיונים שהשתתפתי בהם'
	String get repliesOnThreads => 'תגובות בדיונים שהשתתפתי בהם';

	/// he: 'תגובה חדשה בדיון שהגבת בו'
	String get repliesOnThreadsHint => 'תגובה חדשה בדיון שהגבת בו';

	/// he: 'שיתוף'
	String get sharing => 'שיתוף';

	/// he: 'הזמנות לשיתוף'
	String get shareInvites => 'הזמנות לשיתוף';

	/// he: 'מישהו שיתף איתך מתכון, ספר או תפריט. ההזמנה תמיד מגיעה לתיבה; כאן נקבע רק אם תישלח התראה.'
	String get shareInvitesHint => 'מישהו שיתף איתך מתכון, ספר או תפריט. ההזמנה תמיד מגיעה לתיבה; כאן נקבע רק אם תישלח התראה.';

	/// he: 'עדכונים למתכונים ששמרתי'
	String get sharedRecipeUpdates => 'עדכונים למתכונים ששמרתי';

	/// he: 'הכותב/ת שינה/תה מתכון מהקהילה ששמרת'
	String get sharedRecipeUpdatesHint => 'הכותב/ת שינה/תה מתכון מהקהילה ששמרת';

	/// he: 'מ-EasyPlate'
	String get easyPlate => 'מ-EasyPlate';

	/// he: 'תשובות לפניות שלי לתמיכה'
	String get adminReplies => 'תשובות לפניות שלי לתמיכה';

	/// he: 'הודעות מהצוות'
	String get announcements => 'הודעות מהצוות';

	/// he: 'חדשות ועדכונים מצוות EasyPlate'
	String get announcementsHint => 'חדשות ועדכונים מצוות EasyPlate';

	/// he: 'כשהאפליקציה פתוחה'
	String get inApp => 'כשהאפליקציה פתוחה';

	/// he: 'הצגת התראות כחלונית'
	String get foregroundPopups => 'הצגת התראות כחלונית';

	/// he: 'התראה שמגיעה בזמן שהאפליקציה פתוחה נפתחת בכרטיס קטן. בכיבוי, היא מגיעה רק לתיבת ההתראות.'
	String get foregroundPopupsHint => 'התראה שמגיעה בזמן שהאפליקציה פתוחה נפתחת בכרטיס קטן. בכיבוי, היא מגיעה רק לתיבת ההתראות.';

	/// he: 'תזכורות קניות'
	String get reminders => 'תזכורות קניות';
}

// Path: shoppingReminder
class Translations$shoppingReminder$he {
	Translations$shoppingReminder$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'יום הקניות מתקרב — כדאי להתחיל לתכנן את התפריט'
	String get twoDaysBefore => 'יום הקניות מתקרב — כדאי להתחיל לתכנן את התפריט';

	/// he: 'מחר יום הקניות — בדקו שהתפריט שלכם מעודכן'
	String get dayBefore => 'מחר יום הקניות — בדקו שהתפריט שלכם מעודכן';

	/// he: 'היום יום הקניות — סיימו את התפריט כדי לקבל רשימה מדויקת'
	String get sameDayMorning => 'היום יום הקניות — סיימו את התפריט כדי לקבל רשימה מדויקת';

	/// he: 'תזכורת אחרונה לפני הקניות — רשימת הקניות מחכה לכם'
	String get sameDayAfternoon => 'תזכורת אחרונה לפני הקניות — רשימת הקניות מחכה לכם';
}

// Path: preferences
class Translations$preferences$he {
	Translations$preferences$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'העדפות'
	String get title => 'העדפות';

	/// he: 'קניות, העדפות תזונתיות והתנהגות הספרים'
	String get hint => 'קניות, העדפות תזונתיות והתנהגות הספרים';

	/// he: 'קניות'
	String get shopping => 'קניות';

	/// he: 'ספרי מתכונים'
	String get books => 'ספרי מתכונים';
}

// Path: more
class Translations$more$he {
	Translations$more$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'עוד'
	String get title => 'עוד';

	/// he: 'הגדרות'
	String get settings => 'הגדרות';

	/// he: 'פרופיל אישי'
	String get profile => 'פרופיל אישי';

	/// he: 'תמיכה'
	String get support => 'תמיכה';

	/// he: 'איך אפשר לעזור?'
	String get supportTitle => 'איך אפשר לעזור?';

	/// he: 'כתבו לנו ונחזור אליכם בהקדם.'
	String get supportBody => 'כתבו לנו ונחזור אליכם בהקדם.';

	/// he: 'שליחת הודעה בוואטסאפ'
	String get whatsapp => 'שליחת הודעה בוואטסאפ';

	/// he: 'שליחת מייל'
	String get email => 'שליחת מייל';

	/// he: 'לא הצלחנו לפתוח את האפליקציה'
	String get supportUnavailable => 'לא הצלחנו לפתוח את האפליקציה';

	/// he: 'גרסה $version'
	String appVersion({required Object version}) => 'גרסה ${version}';

	/// he: 'פרטים לצוות התמיכה'
	String get signatureTitle => 'פרטים לצוות התמיכה';

	/// he: 'שם'
	String get signatureName => 'שם';

	/// he: 'אימייל'
	String get signatureEmail => 'אימייל';

	/// he: 'טלפון'
	String get signaturePhone => 'טלפון';

	/// he: 'מזהה חשבון'
	String get signatureId => 'מזהה חשבון';

	/// he: 'גרסה'
	String get signatureVersion => 'גרסה';

	/// he: 'העדפות'
	String get preferences => 'העדפות';

	/// he: 'תמיכה ומידע'
	String get help => 'תמיכה ומידע';

	/// he: 'תמיכה, מדיניות פרטיות ותנאי שימוש'
	String get helpHint => 'תמיכה, מדיניות פרטיות ותנאי שימוש';

	/// he: 'מידע משפטי'
	String get legal => 'מידע משפטי';
}

// Path: language
class Translations$language$he {
	Translations$language$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'עברית'
	String get hebrew => 'עברית';

	/// he: 'English'
	String get english => 'English';

	/// he: 'العربية'
	String get arabic => 'العربية';

	/// he: 'Français'
	String get french => 'Français';

	/// he: 'Русский'
	String get russian => 'Русский';
}

// Path: books
class Translations$books$he {
	Translations$books$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הספרייה שלי'
	String get myLibrary => 'הספרייה שלי';

	/// he: 'המתכונים שלי'
	String get myRecipes => 'המתכונים שלי';

	/// he: 'כל ספרי המתכונים שלכם במקום אחד'
	String get librarySubtitle => 'כל ספרי המתכונים שלכם במקום אחד';

	/// he: 'חפשו וסננו את כל המתכונים שאספתם'
	String get recipesSubtitle => 'חפשו וסננו את כל המתכונים שאספתם';

	/// he: 'אוסף'
	String get collection => 'אוסף';

	/// he: '$count מתכונים'
	String recipesCount({required Object count}) => '${count} מתכונים';

	/// he: 'ספר חדש'
	String get newBook => 'ספר חדש';

	/// he: 'שם הספר'
	String get newBookTitle => 'שם הספר';

	/// he: 'תוכן עניינים'
	String get tableOfContents => 'תוכן עניינים';

	/// he: 'עדיין אין לכם ספרים. צרו את הספר הראשון שלכם!'
	String get emptyLibrary => 'עדיין אין לכם ספרים. צרו את הספר הראשון שלכם!';

	/// he: 'הספר הזה ריק. הוסיפו מתכון ראשון'
	String get emptyBook => 'הספר הזה ריק. הוסיפו מתכון ראשון';

	/// he: 'ניווט מהיר'
	String get quickNav => 'ניווט מהיר';

	/// he: 'שיתוף ספר'
	String get share => 'שיתוף ספר';

	/// he: 'צופה'
	String get viewer => 'צופה';

	/// he: 'עורך'
	String get editor => 'עורך';

	/// he: 'גררו כדי לשנות את סדר המתכונים'
	String get reorderHint => 'גררו כדי לשנות את סדר המתכונים';

	/// he: 'תמונת כריכה'
	String get coverImage => 'תמונת כריכה';

	/// he: 'אפשרויות ספר'
	String get bookOptions => 'אפשרויות ספר';

	/// he: 'עריכת שם הספר'
	String get renameBook => 'עריכת שם הספר';

	/// he: 'צבע הפס'
	String get spineColor => 'צבע הפס';

	/// he: 'למחוק את "$title"? המתכונים שבו נשארים בספרייה שלך.'
	String deleteConfirm({required Object title}) => 'למחוק את "${title}"? המתכונים שבו נשארים בספרייה שלך.';

	/// he: 'למחוק את "$title"? הוא ייעלם גם אצל כל מי ששיתפת איתו. המתכונים נשארים בספרייה שלך.'
	String deleteSharedConfirm({required Object title}) => 'למחוק את "${title}"? הוא ייעלם גם אצל כל מי ששיתפת איתו. המתכונים נשארים בספרייה שלך.';

	/// he: 'לעזוב את "$title"? הוא לא יופיע יותר על המדף שלך.'
	String leaveConfirm({required Object title}) => 'לעזוב את "${title}"? הוא לא יופיע יותר על המדף שלך.';
}

// Path: recipe
class Translations$recipe$he {
	Translations$recipe$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'זמן הכנה'
	String get prepTime => 'זמן הכנה';

	/// he: 'זמן בישול'
	String get cookTime => 'זמן בישול';

	/// he: 'מצרכים'
	String get ingredients => 'מצרכים';

	/// he: '$count מצרכים'
	String ingredientsCount({required Object count}) => '${count} מצרכים';

	/// he: '$count דק׳'
	String minutes({required Object count}) => '${count} דק׳';

	/// he: '$count שע׳'
	String hours({required Object count}) => '${count} שע׳';

	/// he: '$hours שע׳ ו$minutes דק׳'
	String hoursAndMinutes({required Object hours, required Object minutes}) => '${hours} שע׳ ו${minutes} דק׳';

	/// he: 'אופן ההכנה'
	String get instructions => 'אופן ההכנה';

	/// he: 'הוסף לספר'
	String get addToBook => 'הוסף לספר';

	/// he: 'הסר מהספר'
	String get removeFromBook => 'הסר מהספר';

	/// he: 'מחיקת מתכון'
	String get deleteRecipe => 'מחיקת מתכון';

	/// he: 'תמונת המתכון'
	String get photo => 'תמונת המתכון';

	/// he: 'המתכונים שלי'
	String get mine => 'המתכונים שלי';

	/// he: 'מתכונים ששמרתי'
	String get saved => 'מתכונים ששמרתי';

	/// he: 'עדיין לא יצרתם מתכונים'
	String get noneMine => 'עדיין לא יצרתם מתכונים';

	/// he: 'עדיין לא שמרתם מתכונים מהקהילה'
	String get noneSaved => 'עדיין לא שמרתם מתכונים מהקהילה';

	/// he: 'ממתין לניתוח'
	String get pendingAnalysis => 'ממתין לניתוח';

	/// he: 'המתכון נשמר כטקסט גולמי. אפשר לנתח אותו עכשיו או לערוך ידנית.'
	String get pendingAnalysisHint => 'המתכון נשמר כטקסט גולמי. אפשר לנתח אותו עכשיו או לערוך ידנית.';

	/// he: 'ניתוח באמצעות AI עכשיו'
	String get analyzeNow => 'ניתוח באמצעות AI עכשיו';

	/// he: 'מנתח את המתכון...'
	String get analyzing => 'מנתח את המתכון...';

	/// he: 'הניתוח נכשל, אפשר לנסות שוב מאוחר יותר'
	String get analyzeFailed => 'הניתוח נכשל, אפשר לנסות שוב מאוחר יותר';

	/// he: 'המתכון משותף בקהילה'
	String get communityUpdateTitle => 'המתכון משותף בקהילה';

	/// he: 'לעדכן גם את העותק בקהילה, או רק אצלך?'
	String get communityUpdateBody => 'לעדכן גם את העותק בקהילה, או רק אצלך?';

	/// he: 'גם בקהילה'
	String get communityUpdateBoth => 'גם בקהילה';

	/// he: 'רק אצלי'
	String get communityUpdateLocal => 'רק אצלי';

	/// he: 'העותק בקהילה עודכן'
	String get communityUpdated => 'העותק בקהילה עודכן';

	/// he: 'המתכון כבר לא בקהילה, נשמר רק אצלך'
	String get communityGone => 'המתכון כבר לא בקהילה, נשמר רק אצלך';

	/// he: 'נשמר אצלך. הפוסט בקהילה לא עודכן, נסו שוב מאוחר יותר.'
	String get communityUpdateFailed => 'נשמר אצלך. הפוסט בקהילה לא עודכן, נסו שוב מאוחר יותר.';

	/// he: 'למתכון המקורי'
	String get sourceLink => 'למתכון המקורי';

	/// he: 'פתיחת המקור שממנו יובא המתכון'
	String get sourceLinkHint => 'פתיחת המקור שממנו יובא המתכון';

	/// he: 'לא הצלחנו לפתוח את הקישור'
	String get sourceOpenFailed => 'לא הצלחנו לפתוח את הקישור';

	/// he: 'מחיקת מתכון'
	String get delete => 'מחיקת מתכון';

	/// he: 'המתכון יימחק לצמיתות. אי אפשר לבטל את הפעולה.'
	String get deleteConfirm => 'המתכון יימחק לצמיתות. אי אפשר לבטל את הפעולה.';

	/// he: 'המתכון יוסר רק אצלך. שאר המשתתפים בשיתוף ימשיכו לראות אותו.'
	String get deleteSharedConfirm => 'המתכון יוסר רק אצלך. שאר המשתתפים בשיתוף ימשיכו לראות אותו.';

	/// he: 'המתכון נמחק'
	String get deleted => 'המתכון נמחק';

	/// he: 'ביטול'
	String get undo => 'ביטול';

	/// he: 'הוסר מהמתכונים השמורים'
	String get savedRemoved => 'הוסר מהמתכונים השמורים';

	/// he: 'הספר „$title” נמחק'
	String bookDeleted({required Object title}) => 'הספר „${title}” נמחק';

	/// he: 'הוסר מהספר'
	String get removedFromBook => 'הוסר מהספר';

	/// he: 'אין ספר להוסיף אליו — המתכון כבר בכל הספרים, או שעוד לא יצרתם ספר'
	String get noBookToAdd => 'אין ספר להוסיף אליו — המתכון כבר בכל הספרים, או שעוד לא יצרתם ספר';

	/// he: 'בשימוש האחרון'
	String get lastUsedBook => 'בשימוש האחרון';

	/// he: 'כבר בספר'
	String get alreadyInBook => 'כבר בספר';

	/// he: 'צפייה בלבד'
	String get viewOnlyBook => 'צפייה בלבד';

	/// he: 'הוספה לתפריט'
	String get addToPlan => 'הוספה לתפריט';

	/// he: 'תפריט'
	String get planLabel => 'תפריט';

	/// he: 'יום'
	String get dayLabel => 'יום';

	/// he: 'ארוחה'
	String get mealLabel => 'ארוחה';

	/// he: 'עוד אין תפריט להוסיף אליו. צרו אחד בלשונית התפריט'
	String get noPlanToAdd => 'עוד אין תפריט להוסיף אליו. צרו אחד בלשונית התפריט';

	/// he: 'נוסף לתפריט: $day · $meal'
	String addedToPlan({required Object day, required Object meal}) => 'נוסף לתפריט: ${day} · ${meal}';

	/// he: 'בישלתם לאחרונה'
	String get recentlyCooked => 'בישלתם לאחרונה';

	/// he: 'בישלתם הכי הרבה'
	String get mostCooked => 'בישלתם הכי הרבה';

	/// he: '(one) {בושל פעם אחת} (two) {בושל פעמיים} (other) {בושל $n פעמים}'
	String cookedTimes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'בושל פעם אחת',
		two: 'בושל פעמיים',
		other: 'בושל ${n} פעמים',
	);

	/// he: 'לכל מה שבישלתם'
	String get allCooked => 'לכל מה שבישלתם';

	/// he: 'הכנה'
	String get prepShort => 'הכנה';

	late final Translations$recipe$viewModes$he viewModes = Translations$recipe$viewModes$he.internal(_root);

	/// he: 'שיתוף משתמשים'
	String get shareWithUsers => 'שיתוף משתמשים';

	/// he: 'שיתוף בקהילה'
	String get shareToCommunity => 'שיתוף בקהילה';

	/// he: 'המתכון שותף בקהילה'
	String get sharedToCommunity => 'המתכון שותף בקהילה';

	/// he: 'המתכון כבר משותף בקהילה'
	String get alreadyInCommunity => 'המתכון כבר משותף בקהילה';

	/// he: 'גללו למעלה לבישולים האחרונים'
	String get cookedHint => 'גללו למעלה לבישולים האחרונים';

	/// he: 'בישלתם הכי הרבה ובישלתם לאחרונה'
	String get cookedLockedTitle => 'בישלתם הכי הרבה ובישלתם לאחרונה';

	/// he: 'המתכונים שאתם חוזרים אליהם, במקום אחד — זמין בפרימיום.'
	String get cookedLockedBody => 'המתכונים שאתם חוזרים אליהם, במקום אחד — זמין בפרימיום.';

	/// he: 'גללו למעלה לבישולים שלכם · פרימיום'
	String get cookedHintLocked => 'גללו למעלה לבישולים שלכם · פרימיום';

	/// he: 'שחררו כדי להציג'
	String get cookedRelease => 'שחררו כדי להציג';
}

// Path: cookMode
class Translations$cookMode$he {
	Translations$cookMode$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מצב בישול'
	String get title => 'מצב בישול';

	/// he: 'להתחיל לבשל'
	String get start => 'להתחיל לבשל';

	/// he: 'שלב $n מתוך $total'
	String stepOf({required Object n, required Object total}) => 'שלב ${n} מתוך ${total}';

	/// he: 'מצרכים'
	String get ingredients => 'מצרכים';

	/// he: 'בשלב הזה'
	String get inThisStep => 'בשלב הזה';

	/// he: 'טיימר'
	String get timer => 'טיימר';

	/// he: 'להפעיל טיימר'
	String get startTimer => 'להפעיל טיימר';

	/// he: 'השהיה'
	String get pause => 'השהיה';

	/// he: 'להמשיך'
	String get resume => 'להמשיך';

	/// he: 'איפוס'
	String get reset => 'איפוס';

	/// he: 'הזמן נגמר!'
	String get timeUp => 'הזמן נגמר!';

	/// he: 'לשלב הבא'
	String get next => 'לשלב הבא';

	/// he: 'הקודם'
	String get previous => 'הקודם';

	/// he: 'סיימתי לבשל'
	String get finish => 'סיימתי לבשל';

	/// he: 'בתיאבון!'
	String get finishedTitle => 'בתיאבון!';

	/// he: 'כל השלבים הושלמו. המסך יכול לכבות שוב.'
	String get finishedBody => 'כל השלבים הושלמו. המסך יכול לכבות שוב.';

	/// he: 'המסך נשאר דולק בזמן הבישול'
	String get screenOn => 'המסך נשאר דולק בזמן הבישול';

	/// he: 'למתכון הזה אין עדיין שלבים'
	String get noSteps => 'למתכון הזה אין עדיין שלבים';

	/// he: 'טיימר רץ בשלב $n'
	String runningOnStep({required Object n}) => 'טיימר רץ בשלב ${n}';

	/// he: 'באמצע מצב בישול'
	String get inProgress => 'באמצע מצב בישול';

	/// he: '"$recipe" · שלב $n מתוך $total'
	String inProgressBody({required Object recipe, required Object n, required Object total}) => '"${recipe}" · שלב ${n} מתוך ${total}';

	/// he: 'המשך'
	String get resumeCooking => 'המשך';

	/// he: 'סיום'
	String get endCooking => 'סיום';

	/// he: 'שלב $n'
	String stepLabel({required Object n}) => 'שלב ${n}';

	/// he: 'מסתיים ב-$time · $total · שלב $n'
	String ongoingBody({required Object time, required Object total, required Object n}) => 'מסתיים ב-${time} · ${total} · שלב ${n}';

	/// he: 'שלב $n: הזמן נגמר'
	String timeUpBody({required Object n}) => 'שלב ${n}: הזמן נגמר';

	/// he: 'טיימרים פועלים'
	String get runningTimers => 'טיימרים פועלים';

	/// he: 'מצב בישול הוא חלק מ-EasyPlate Premium'
	String get premiumOnly => 'מצב בישול הוא חלק מ-EasyPlate Premium';

	/// he: 'להפעיל פקודות קוליות'
	String get voiceOn => 'להפעיל פקודות קוליות';

	/// he: 'לכבות פקודות קוליות'
	String get voiceOff => 'לכבות פקודות קוליות';

	/// he: 'מקשיב… אמרו "הבא", "הקודם", "השמע" או "טיימר"'
	String get voiceListening => 'מקשיב… אמרו "הבא", "הקודם", "השמע" או "טיימר"';

	/// he: 'שמעתי: $command'
	String voiceHeard({required Object command}) => 'שמעתי: ${command}';

	/// he: 'כדי לשמוע פקודות צריך הרשאת מיקרופון'
	String get voiceMicDenied => 'כדי לשמוע פקודות צריך הרשאת מיקרופון';

	/// he: 'זיהוי דיבור לא זמין במכשיר הזה'
	String get voiceUnavailable => 'זיהוי דיבור לא זמין במכשיר הזה';

	/// he: 'השמע'
	String get repeat => 'השמע';

	/// he: 'בחרו כמה זמן'
	String get chooseLength => 'בחרו כמה זמן';

	/// he: '$n דק׳'
	String minutesShort({required Object n}) => '${n} דק׳';
}

// Path: nutrition
class Translations$nutrition$he {
	Translations$nutrition$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ערכים תזונתיים'
	String get title => 'ערכים תזונתיים';

	/// he: 'למנה'
	String get perServing => 'למנה';

	/// he: 'כל הערכים הם למנה אחת. השאירו ריק כדי להוריד את ההערכה.'
	String get perServingHint => 'כל הערכים הם למנה אחת. השאירו ריק כדי להוריד את ההערכה.';

	/// he: 'מנות'
	String get servings => 'מנות';

	/// he: '$count מנות'
	String servingsCount({required Object count}) => '${count} מנות';

	/// he: 'קלוריות'
	String get calories => 'קלוריות';

	/// he: 'קק״ל'
	String get kcal => 'קק״ל';

	/// he: 'חלבון'
	String get protein => 'חלבון';

	/// he: 'פחמימות'
	String get carbs => 'פחמימות';

	/// he: 'שומן'
	String get fat => 'שומן';

	/// he: 'ג׳'
	String get gramsShort => 'ג׳';

	/// he: 'הערכה עם AI'
	String get estimate => 'הערכה עם AI';

	/// he: 'מעריך ערכים תזונתיים…'
	String get estimating => 'מעריך ערכים תזונתיים…';

	/// he: 'ההערכה לא הצליחה, נסו שוב'
	String get estimateFailed => 'ההערכה לא הצליחה, נסו שוב';

	/// he: 'עוד אין ערכים תזונתיים למתכון הזה'
	String get none => 'עוד אין ערכים תזונתיים למתכון הזה';

	/// he: 'ה-AI יכול להעריך קלוריות, חלבון, פחמימות ושומן מרשימת המצרכים'
	String get noneHint => 'ה-AI יכול להעריך קלוריות, חלבון, פחמימות ושומן מרשימת המצרכים';

	/// he: 'הערכים התזונתיים עודכנו'
	String get estimated => 'הערכים התזונתיים עודכנו';

	/// he: 'מספר מנות'
	String get editorServings => 'מספר מנות';

	/// he: 'קלוריות למנה'
	String get editorCalories => 'קלוריות למנה';

	/// he: 'חלבון (גרם)'
	String get editorProtein => 'חלבון (גרם)';

	/// he: 'פחמימות (גרם)'
	String get editorCarbs => 'פחמימות (גרם)';

	/// he: 'שומן (גרם)'
	String get editorFat => 'שומן (גרם)';

	/// he: 'דאשבורד תזונה'
	String get dashboard => 'דאשבורד תזונה';

	/// he: 'השבוע'
	String get weekly => 'השבוע';

	/// he: 'היום'
	String get today => 'היום';

	/// he: 'סה״כ ליום'
	String get dayTotal => 'סה״כ ליום';

	/// he: 'סה״כ לשבוע'
	String get weekTotal => 'סה״כ לשבוע';

	/// he: 'ממוצע ליום מתוכנן'
	String get dailyAverage => 'ממוצע ליום מתוכנן';

	/// he: 'לפי ארוחה'
	String get perMeal => 'לפי ארוחה';

	/// he: 'לפי יום'
	String get perDay => 'לפי יום';

	/// he: 'עוד לא תוכננו ארוחות עם מתכונים'
	String get noPlanned => 'עוד לא תוכננו ארוחות עם מתכונים';

	/// he: '$count פריטים בלי ערכים תזונתיים'
	String missingCount({required Object count}) => '${count} פריטים בלי ערכים תזונתיים';

	/// he: 'חלוקת קלוריות'
	String get macroSplit => 'חלוקת קלוריות';

	/// he: 'קק״ל ליום'
	String get kcalPerDay => 'קק״ל ליום';

	/// he: 'דאשבורד שבועי'
	String get openDashboard => 'דאשבורד שבועי';

	/// he: 'לכל המתכון'
	String get perRecipe => 'לכל המתכון';

	/// he: '$count מנות'
	String perRecipeServings({required Object count}) => '${count} מנות';
}

// Path: community
class Translations$community$he {
	Translations$community$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'קהילה'
	String get title => 'קהילה';

	/// he: 'פורום'
	String get forum => 'פורום';

	/// he: 'מתכונים משותפים'
	String get sharedRecipes => 'מתכונים משותפים';

	/// he: 'פוסט חדש'
	String get newPost => 'פוסט חדש';

	/// he: 'כותרת'
	String get postTitle => 'כותרת';

	/// he: 'מה בא לכם לשאול או לספר?'
	String get postBody => 'מה בא לכם לשאול או לספר?';

	/// he: 'צריך כותרת לפוסט'
	String get postTitleRequired => 'צריך כותרת לפוסט';

	/// he: 'צריך תוכן לפוסט'
	String get postBodyRequired => 'צריך תוכן לפוסט';

	/// he: 'פרסום'
	String get publish => 'פרסום';

	/// he: '$count תגובות'
	String replies({required Object count}) => '${count} תגובות';

	/// he: 'עדיין אין תגובות'
	String get noReplies => 'עדיין אין תגובות';

	/// he: 'תגובה אחת'
	String get oneReply => 'תגובה אחת';

	/// he: 'כתבו תגובה...'
	String get writeReply => 'כתבו תגובה...';

	/// he: 'שליחה'
	String get send => 'שליחה';

	/// he: 'אין עדיין פוסטים. תהיו הראשונים!'
	String get noPosts => 'אין עדיין פוסטים. תהיו הראשונים!';

	/// he: 'עדיין לא שותפו מתכונים. שתפו את הראשון!'
	String get noSharedRecipes => 'עדיין לא שותפו מתכונים. שתפו את הראשון!';

	/// he: 'שיתוף מתכון'
	String get shareRecipe => 'שיתוף מתכון';

	/// he: 'איזה מתכון לשתף?'
	String get pickRecipeToShare => 'איזה מתכון לשתף?';

	/// he: 'שמירה למתכונים שלי'
	String get saveToMyRecipes => 'שמירה למתכונים שלי';

	/// he: 'המתכון נשמר אצלכם'
	String get savedToMyRecipes => 'המתכון נשמר אצלכם';

	/// he: 'מחיקת פוסט'
	String get deletePost => 'מחיקת פוסט';

	/// he: 'הפוסט והתגובות שלו יימחקו לצמיתות.'
	String get deletePostConfirm => 'הפוסט והתגובות שלו יימחקו לצמיתות.';

	/// he: 'הסרת השיתוף'
	String get unshare => 'הסרת השיתוף';

	/// he: 'המתכון יוסר מהפיד המשותף.'
	String get unshareConfirm => 'המתכון יוסר מהפיד המשותף.';

	/// he: 'מאת $name'
	String byAuthor({required Object name}) => 'מאת ${name}';

	/// he: 'לא הצלחנו לטעון את התוכן'
	String get loadFailed => 'לא הצלחנו לטעון את התוכן';

	/// he: 'כל המתכונים'
	String get allRecipes => 'כל המתכונים';

	/// he: 'המתכונים שלי'
	String get myRecipes => 'המתכונים שלי';

	/// he: 'עריכת המתכון המשותף'
	String get editShared => 'עריכת המתכון המשותף';

	/// he: 'המתכון המשותף עודכן'
	String get sharedUpdated => 'המתכון המשותף עודכן';

	/// he: 'עדיין לא שיתפתם מתכונים'
	String get noneOfMine => 'עדיין לא שיתפתם מתכונים';

	/// he: 'חיפוש'
	String get search => 'חיפוש';

	/// he: 'שם מתכון או שם מפרסם'
	String get searchHint => 'שם מתכון או שם מפרסם';

	/// he: 'ששמרתי'
	String get savedOnly => 'ששמרתי';

	/// he: 'לא נמצאו תוצאות'
	String get noResults => 'לא נמצאו תוצאות';

	/// he: 'צירוף מתכון'
	String get attachRecipe => 'צירוף מתכון';

	/// he: 'פתיחת המתכון'
	String get openRecipe => 'פתיחת המתכון';

	/// he: 'המתכון הזה כבר לא זמין'
	String get recipeUnavailable => 'המתכון הזה כבר לא זמין';

	/// he: 'מיון וסינון'
	String get sortAndFilter => 'מיון וסינון';

	/// he: 'מיון'
	String get sort => 'מיון';

	/// he: 'החדשים ביותר'
	String get sortNewest => 'החדשים ביותר';

	/// he: 'הישנים ביותר'
	String get sortOldest => 'הישנים ביותר';

	/// he: 'הכי אהובים'
	String get sortMostLiked => 'הכי אהובים';

	/// he: 'נושאים'
	String get topics => 'נושאים';

	/// he: 'לייקים'
	String get likes => 'לייקים';

	/// he: 'כל כמות'
	String get anyLikes => 'כל כמות';

	/// he: '$count ומעלה'
	String atLeastLikes({required Object count}) => '${count} ומעלה';

	/// he: 'זמן הכנה כולל'
	String get totalTime => 'זמן הכנה כולל';

	/// he: 'כל זמן'
	String get anyTime => 'כל זמן';

	/// he: 'עד $duration'
	String upTo({required Object duration}) => 'עד ${duration}';

	/// he: 'ניקוי סינונים'
	String get clearFilters => 'ניקוי סינונים';

	/// he: 'הצגת התוצאות'
	String get applyFilters => 'הצגת התוצאות';

	/// he: '$count+'
	String likesPlus({required Object count}) => '${count}+';

	/// he: '$duration+'
	String durationPlus({required Object duration}) => '${duration}+';

	/// he: 'פיצול להכנה ובישול'
	String get splitTimes => 'פיצול להכנה ובישול';

	/// he: 'המתכון כבר שמור אצלכם'
	String get alreadySaved => 'המתכון כבר שמור אצלכם';

	/// he: 'שמור אצלכם'
	String get savedTag => 'שמור אצלכם';

	/// he: 'הסרה מהמתכונים ששמרתי'
	String get removeSaved => 'הסרה מהמתכונים ששמרתי';

	/// he: 'המתכון יוסר מהמתכונים ששמרתם. אפשר לשמור אותו שוב מהקהילה.'
	String get removeSavedConfirm => 'המתכון יוסר מהמתכונים ששמרתם. אפשר לשמור אותו שוב מהקהילה.';

	/// he: 'פוסט חדש אחד'
	String get oneNewPost => 'פוסט חדש אחד';

	/// he: '$count פוסטים חדשים'
	String newPosts({required Object count}) => '${count} פוסטים חדשים';

	/// he: 'לא הצלחנו לשלוח את התגובה'
	String get replyFailed => 'לא הצלחנו לשלוח את התגובה';

	/// he: 'לא הצלחנו לפרסם את הפוסט'
	String get postFailed => 'לא הצלחנו לפרסם את הפוסט';

	/// he: 'לא הצלחנו למחוק את הפוסט'
	String get deletePostFailed => 'לא הצלחנו למחוק את הפוסט';

	/// he: 'לא הצלחנו לשתף את המתכון'
	String get shareFailed => 'לא הצלחנו לשתף את המתכון';

	/// he: 'לא הצלחנו לעדכן את המתכון המשותף'
	String get updateFailed => 'לא הצלחנו לעדכן את המתכון המשותף';

	/// he: 'לא הצלחנו להסיר את המתכון מהפיד'
	String get unshareFailed => 'לא הצלחנו להסיר את המתכון מהפיד';

	/// he: 'לא הצלחנו לשמור את המתכון'
	String get importFailed => 'לא הצלחנו לשמור את המתכון';

	/// he: '$n דק׳'
	String ageMinutes({required Object n}) => '${n} דק׳';

	/// he: '$n שע׳'
	String ageHours({required Object n}) => '${n} שע׳';

	/// he: '$n ימ׳'
	String ageDays({required Object n}) => '${n} ימ׳';

	/// he: 'אי אפשר לפרסם קללות או מילים פוגעניות. נא לנסח מחדש.'
	String get offensiveText => 'אי אפשר לפרסם קללות או מילים פוגעניות. נא לנסח מחדש.';
}

// Path: sharing
class Translations$sharing$he {
	Translations$sharing$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שיתוף מתכון'
	String get title => 'שיתוף מתכון';

	/// he: 'אימייל או טלפון של השותף/ה'
	String get contactLabel => 'אימייל או טלפון של השותף/ה';

	/// he: 'name@example.com או 05…'
	String get contactHint => 'name@example.com או 05…';

	/// he: 'הרשאה'
	String get roleTitle => 'הרשאה';

	/// he: 'צפייה בלבד'
	String get roleViewer => 'צפייה בלבד';

	/// he: 'רואה את המתכון, לא יכול/ה לשנות אותו'
	String get roleViewerHint => 'רואה את המתכון, לא יכול/ה לשנות אותו';

	/// he: 'עריכה'
	String get roleEditor => 'עריכה';

	/// he: 'שינויים שלו/ה יופיעו גם אצלכם'
	String get roleEditorHint => 'שינויים שלו/ה יופיעו גם אצלכם';

	/// he: 'שליחת הזמנה'
	String get send => 'שליחת הזמנה';

	/// he: 'ההזמנה נשלחה'
	String get sent => 'ההזמנה נשלחה';

	/// he: 'יש להזין אימייל תקין, או מספר טלפון (עם קידומת מדינה +… למספר מחוץ לישראל)'
	String get invalidContact => 'יש להזין אימייל תקין, או מספר טלפון (עם קידומת מדינה +… למספר מחוץ לישראל)';

	/// he: 'לא נמצא חשבון עם הפרטים האלה. ודאו שהאימייל או הטלפון מקושרים לחשבון שלו/ה, ושהאפליקציה נפתחה אצלו/ה לאחרונה.'
	String get notFound => 'לא נמצא חשבון עם הפרטים האלה. ודאו שהאימייל או הטלפון מקושרים לחשבון שלו/ה, ושהאפליקציה נפתחה אצלו/ה לאחרונה.';

	/// he: 'אי אפשר לשתף עם עצמכם'
	String get self => 'אי אפשר לשתף עם עצמכם';

	/// he: 'השיתוף נכשל, נסו שוב'
	String get failed => 'השיתוף נכשל, נסו שוב';

	/// he: 'הזמנות ממתינות'
	String get pendingInvites => 'הזמנות ממתינות';

	/// he: 'אין הזמנות ממתינות'
	String get noPendingInvites => 'אין הזמנות ממתינות';

	/// he: 'מה ששיתפתי'
	String get sharedByMe => 'מה ששיתפתי';

	/// he: 'מה ששותף איתי'
	String get sharedWithMe => 'מה ששותף איתי';

	/// he: 'עדיין לא שיתפתם כלום'
	String get nothingSharedByMe => 'עדיין לא שיתפתם כלום';

	/// he: 'עדיין לא שותף איתכם כלום'
	String get nothingSharedWithMe => 'עדיין לא שותף איתכם כלום';

	/// he: 'אישור'
	String get accept => 'אישור';

	/// he: 'ביטול'
	String get decline => 'ביטול';

	/// he: 'המתכון נוסף למתכונים שלכם'
	String get accepted => 'המתכון נוסף למתכונים שלכם';

	/// he: 'ההזמנה נדחתה'
	String get declined => 'ההזמנה נדחתה';

	/// he: 'האישור נכשל, נסו שוב'
	String get acceptFailed => 'האישור נכשל, נסו שוב';

	/// he: 'אין חיבור כרגע. ההצטרפות נשמרה, והעותק יתווסף בפתיחה הבאה של האפליקציה עם חיבור.'
	String get acceptQueued => 'אין חיבור כרגע. ההצטרפות נשמרה, והעותק יתווסף בפתיחה הבאה של האפליקציה עם חיבור.';

	/// he: 'השיתוף הזה כבר לא זמין – הבעלים הסירו אותו'
	String get collabMissing => 'השיתוף הזה כבר לא זמין – הבעלים הסירו אותו';

	/// he: 'שותפים'
	String get members => 'שותפים';

	/// he: 'עדיין אין שותפים שאישרו'
	String get noMembersYet => 'עדיין אין שותפים שאישרו';

	/// he: 'הסרה'
	String get remove => 'הסרה';

	/// he: 'יציאה מהשיתוף'
	String get leave => 'יציאה מהשיתוף';

	/// he: 'השותף/ה הוסר/ה'
	String get removed => 'השותף/ה הוסר/ה';

	/// he: 'יצאתם מהשיתוף'
	String get left => 'יצאתם מהשיתוף';

	/// he: 'מאת $name'
	String invitedBy({required Object name}) => 'מאת ${name}';

	/// he: 'משותף'
	String get sharedTag => 'משותף';

	/// he: 'צפייה בלבד'
	String get viewerTag => 'צפייה בלבד';

	/// he: 'עריכה'
	String get editorTag => 'עריכה';

	/// he: 'בבעלותי'
	String get ownerTag => 'בבעלותי';

	/// he: 'לא הצלחנו לרענן את המתכון המשותף, מוצגת הגרסה השמורה'
	String get syncFailed => 'לא הצלחנו לרענן את המתכון המשותף, מוצגת הגרסה השמורה';

	/// he: 'המתכון שותף איתכם לצפייה בלבד'
	String get viewerCannotEdit => 'המתכון שותף איתכם לצפייה בלבד';

	/// he: 'שיתוף'
	String get shareAction => 'שיתוף';

	/// he: 'השיתוף עדיין לא מוגדר בשרת. נסו לצאת ולהיכנס שוב; אם זה נמשך, יש לפרוס את חוקי Firestore.'
	String get directoryUnavailable => 'השיתוף עדיין לא מוגדר בשרת. נסו לצאת ולהיכנס שוב; אם זה נמשך, יש לפרוס את חוקי Firestore.';

	/// he: 'שיתוף ספר'
	String get shareBook => 'שיתוף ספר';

	/// he: 'שיתוף תפריט'
	String get sharePlan => 'שיתוף תפריט';

	/// he: 'הספר נוסף לספרייה שלכם'
	String get acceptedBook => 'הספר נוסף לספרייה שלכם';

	/// he: 'התפריט נוסף לתפריטים שלכם'
	String get acceptedPlan => 'התפריט נוסף לתפריטים שלכם';

	/// he: 'הספר שותף איתכם לצפייה בלבד'
	String get viewerCannotEditBook => 'הספר שותף איתכם לצפייה בלבד';

	/// he: 'התפריט שותף איתכם לצפייה בלבד'
	String get viewerCannotEditPlan => 'התפריט שותף איתכם לצפייה בלבד';

	/// he: 'מתכון'
	String get kindRecipe => 'מתכון';

	/// he: 'ספר'
	String get kindBook => 'ספר';

	/// he: 'תפריט'
	String get kindPlan => 'תפריט';

	/// he: 'המתכונים שבפנים ישותפו יחד איתו'
	String get recipesTravel => 'המתכונים שבפנים ישותפו יחד איתו';

	/// he: 'שיתוף רשימת קניות'
	String get shareList => 'שיתוף רשימת קניות';

	/// he: 'הרשימה נוספה לרשימות הקניות שלכם'
	String get acceptedList => 'הרשימה נוספה לרשימות הקניות שלכם';

	/// he: 'הרשימה שותפה איתכם לצפייה בלבד'
	String get viewerCannotEditList => 'הרשימה שותפה איתכם לצפייה בלבד';

	/// he: 'רשימת קניות'
	String get kindList => 'רשימת קניות';

	/// he: '(one) {ספר משותף אחד} (other) {$n ספרים משותפים}'
	String sharedBooksCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'ספר משותף אחד',
		other: '${n} ספרים משותפים',
	);

	/// he: '(one) {רשימת קניות משותפת אחת} (other) {$n רשימות קניות משותפות}'
	String sharedListsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'רשימת קניות משותפת אחת',
		other: '${n} רשימות קניות משותפות',
	);
}

// Path: notifications
class Translations$notifications$he {
	Translations$notifications$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'התראות'
	String get title => 'התראות';

	/// he: 'אין התראות'
	String get empty => 'אין התראות';

	/// he: '$name שיתף/ה איתך את "$recipe"'
	String sharedRecipe({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את "${recipe}"';

	/// he: 'לצפייה בלבד'
	String get asViewer => 'לצפייה בלבד';

	/// he: 'לעריכה'
	String get asEditor => 'לעריכה';

	/// he: 'סימון הכל כנקרא'
	String get markAllRead => 'סימון הכל כנקרא';

	/// he: 'פתיחת המתכון'
	String get openRecipe => 'פתיחת המתכון';

	/// he: 'ההזמנה כבר טופלה'
	String get alreadyHandled => 'ההזמנה כבר טופלה';

	/// he: '$name עדכן/ה את "$recipe"'
	String recipeUpdated({required Object name, required Object recipe}) => '${name} עדכן/ה את "${recipe}"';

	/// he: 'יש גרסה חדשה של מתכון ששמרת'
	String get recipeUpdatedHint => 'יש גרסה חדשה של מתכון ששמרת';

	/// he: 'רענון לגרסה החדשה'
	String get refreshCopy => 'רענון לגרסה החדשה';

	/// he: 'שמירת העותק שלי'
	String get keepCopy => 'שמירת העותק שלי';

	/// he: 'העותק שלך עודכן לגרסה החדשה'
	String get refreshed => 'העותק שלך עודכן לגרסה החדשה';

	/// he: 'העותק שלך נשאר כמו שהוא'
	String get keptCopy => 'העותק שלך נשאר כמו שהוא';

	/// he: 'המתכון כבר לא בקהילה'
	String get recipeGone => 'המתכון כבר לא בקהילה';

	/// he: 'מחיקת כל ההתראות'
	String get deleteAll => 'מחיקת כל ההתראות';

	/// he: 'כל ההתראות יימחקו.'
	String get deleteAllBody => 'כל ההתראות יימחקו.';

	/// he: 'פתיחת ההתראות'
	String get openInbox => 'פתיחת ההתראות';

	/// he: '$name שיתף/ה איתך את הספר "$recipe"'
	String sharedBook({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את הספר "${recipe}"';

	/// he: '$name שיתף/ה איתך את התפריט "$recipe"'
	String sharedPlan({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את התפריט "${recipe}"';

	/// he: 'תשובה מצוות EasyPlate לפנייה שלך'
	String get adminReply => 'תשובה מצוות EasyPlate לפנייה שלך';

	/// he: 'פנייה חדשה מ-$name'
	String adminTicketNew({required Object name}) => 'פנייה חדשה מ-${name}';

	/// he: '$name כתב/ה בפנייה'
	String adminTicketFollowUp({required Object name}) => '${name} כתב/ה בפנייה';

	/// he: 'הפנייה שלך: "$excerpt"'
	String adminReplyQuote({required Object excerpt}) => 'הפנייה שלך: "${excerpt}"';

	/// he: 'הודעה מ-EasyPlate'
	String get adminMessage => 'הודעה מ-EasyPlate';

	/// he: '$name הגיב/ה לפוסט שלך "$post"'
	String forumReplyOnMyPost({required Object name, required Object post}) => '${name} הגיב/ה לפוסט שלך "${post}"';

	/// he: '$name הגיב/ה בדיון "$post"'
	String forumReplyOnThread({required Object name, required Object post}) => '${name} הגיב/ה בדיון "${post}"';

	/// he: 'פתיחת הדיון'
	String get openThread => 'פתיחת הדיון';

	/// he: 'הדיון הזה נמחק'
	String get threadGone => 'הדיון הזה נמחק';

	/// he: 'הגדרות'
	String get settings => 'הגדרות';

	/// he: '$name שיתף/ה איתך את רשימת הקניות "$recipe"'
	String sharedList({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את רשימת הקניות "${recipe}"';

	/// he: 'לפרטים על פרימיום'
	String get actionPaywall => 'לפרטים על פרימיום';

	/// he: 'לפתיחה'
	String get actionScreen => 'לפתיחה';

	/// he: 'לפתיחת הקישור'
	String get actionUrl => 'לפתיחת הקישור';
}

// Path: editor
class Translations$editor$he {
	Translations$editor$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'עריכת מתכון'
	String get title => 'עריכת מתכון';

	/// he: 'שם המתכון'
	String get recipeTitle => 'שם המתכון';

	/// he: 'לדוגמה: שקשוקה ירושלמית'
	String get titleHint => 'לדוגמה: שקשוקה ירושלמית';

	/// he: 'נושאים'
	String get topics => 'נושאים';

	/// he: 'חובה להזין שם למתכון'
	String get titleRequired => 'חובה להזין שם למתכון';

	/// he: 'זמן הכנה (דק׳)'
	String get prepMinutes => 'זמן הכנה (דק׳)';

	/// he: 'זמן בישול (דק׳)'
	String get cookMinutes => 'זמן בישול (דק׳)';

	/// he: 'כמות'
	String get amount => 'כמות';

	/// he: 'יחידה'
	String get unit => 'יחידה';

	/// he: 'שם המצרך'
	String get ingredientName => 'שם המצרך';

	/// he: 'תארו את השלב'
	String get stepHint => 'תארו את השלב';

	/// he: 'הוספת מצרך'
	String get addIngredient => 'הוספת מצרך';

	/// he: 'הוספת שלב'
	String get addStep => 'הוספת שלב';

	/// he: 'הסרת מצרך'
	String get removeIngredient => 'הסרת מצרך';

	/// he: 'הסרת שלב'
	String get removeStep => 'הסרת שלב';

	/// he: 'שינוי סדר השלב'
	String get reorderStep => 'שינוי סדר השלב';

	/// he: 'תיקון שגיאות כתיב'
	String get fixSpelling => 'תיקון שגיאות כתיב';

	/// he: 'מתקן את המתכון...'
	String get refining => 'מתקן את המתכון...';

	/// he: 'לא הצלחנו לתקן את המתכון'
	String get refineError => 'לא הצלחנו לתקן את המתכון';

	/// he: 'המתכון תוקן'
	String get spellingFixed => 'המתכון תוקן';

	/// he: 'לא נמצאו שגיאות כתיב'
	String get noChanges => 'לא נמצאו שגיאות כתיב';

	/// he: 'הזמנים באופן ההכנה עודכנו לפי הזמנים החדשים'
	String get timesSynced => 'הזמנים באופן ההכנה עודכנו לפי הזמנים החדשים';

	/// he: 'לבטל את השינויים?'
	String get discardTitle => 'לבטל את השינויים?';

	/// he: 'השינויים שביצעתם לא יישמרו.'
	String get discardBody => 'השינויים שביצעתם לא יישמרו.';

	/// he: 'בטל שינויים'
	String get discard => 'בטל שינויים';

	/// he: 'איך לשמור?'
	String get saveOptionsTitle => 'איך לשמור?';

	/// he: 'שמירת השינויים כפי שהם, ללא המתנה'
	String get savePlainHint => 'שמירת השינויים כפי שהם, ללא המתנה';

	/// he: 'שמירה עם עיבוד AI'
	String get saveWithAi => 'שמירה עם עיבוד AI';

	/// he: 'תיקון שגיאות כתיב והתאמת הזמנים שבשלבי ההכנה'
	String get saveWithAiHint => 'תיקון שגיאות כתיב והתאמת הזמנים שבשלבי ההכנה';
}

// Path: bulkImport
class Translations$bulkImport$he {
	Translations$bulkImport$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ייבוא כמה מתכונים'
	String get title => 'ייבוא כמה מתכונים';

	/// he: 'ייבוא כמה מתכונים בבת אחת'
	String get entry => 'ייבוא כמה מתכונים בבת אחת';

	/// he: 'הדביקו רשימת קישורים, או בחרו ייצוא של צ'אט מוואטסאפ'
	String get entryHint => 'הדביקו רשימת קישורים, או בחרו ייצוא של צ\'אט מוואטסאפ';

	/// he: 'הדביקו כאן קישורים או מתכונים — כל אחד בשורה או בפסקה משלו'
	String get pasteHint => 'הדביקו כאן קישורים או מתכונים — כל אחד בשורה או בפסקה משלו';

	/// he: 'חיפוש מתכונים בטקסט'
	String get findInText => 'חיפוש מתכונים בטקסט';

	/// he: 'בחירת ייצוא צ'אט (txt או zip)'
	String get pickExport => 'בחירת ייצוא צ\'אט (txt או zip)';

	/// he: 'בוואטסאפ: פותחים את הצ'אט ← עוד ← ייצוא צ'אט ← בלי מדיה, ומשתפים ל-EasyPlate או שומרים בקבצים.'
	String get exportHelp => 'בוואטסאפ: פותחים את הצ\'אט ← עוד ← ייצוא צ\'אט ← בלי מדיה, ומשתפים ל-EasyPlate או שומרים בקבצים.';

	/// he: 'נשלח רק תוכן ההודעות שתסמנו — בלי שמות, בלי מספרים ובלי תאריכים.'
	String get privacyNote => 'נשלח רק תוכן ההודעות שתסמנו — בלי שמות, בלי מספרים ובלי תאריכים.';

	/// he: 'לא מצאנו כאן קישורים או מתכונים'
	String get noneFound => 'לא מצאנו כאן קישורים או מתכונים';

	/// he: 'לא הצלחנו לקרוא את הקובץ הזה'
	String get fileUnreadable => 'לא הצלחנו לקרוא את הקובץ הזה';

	/// he: 'נמצאו: $count'
	String foundCount({required Object count}) => 'נמצאו: ${count}';

	/// he: 'כל מתכון נספר במכסה היומית, בדיוק כמו ייבוא רגיל.'
	String get quotaNote => 'כל מתכון נספר במכסה היומית, בדיוק כמו ייבוא רגיל.';

	/// he: 'סימון הכול'
	String get selectAll => 'סימון הכול';

	/// he: 'ביטול הסימון'
	String get selectNone => 'ביטול הסימון';

	/// he: 'ייבוא $count'
	String importCount({required Object count}) => 'ייבוא ${count}';

	/// he: 'עצירה'
	String get stop => 'עצירה';

	/// he: 'סיום'
	String get done => 'סיום';

	/// he: 'הייבוא עוד רץ. לעצור ולצאת? מה שכבר נשמר יישאר.'
	String get leaveWhileRunning => 'הייבוא עוד רץ. לעצור ולצאת? מה שכבר נשמר יישאר.';

	/// he: 'דף מתכון'
	String get kindPage => 'דף מתכון';

	/// he: 'סרטון'
	String get kindVideo => 'סרטון';

	/// he: 'מתכון כתוב'
	String get kindText => 'מתכון כתוב';

	/// he: 'ממתין'
	String get statusWaiting => 'ממתין';

	/// he: 'מייבאים…'
	String get statusRunning => 'מייבאים…';

	/// he: 'נשמר'
	String get statusDone => 'נשמר';

	/// he: 'לא הצליח'
	String get statusFailed => 'לא הצליח';

	/// he: 'דולג'
	String get statusSkipped => 'דולג';

	/// he: 'המכסה היומית נגמרה, אז עצרנו. $done מתכונים נשמרו — את השאר אפשר לייבא מחר.'
	String quotaStopped({required Object done}) => 'המכסה היומית נגמרה, אז עצרנו. ${done} מתכונים נשמרו — את השאר אפשר לייבא מחר.';

	/// he: 'עצרנו: החשבון לא יכול לנתח מתכונים כרגע. $done מתכונים נשמרו.'
	String refusedStopped({required Object done}) => 'עצרנו: החשבון לא יכול לנתח מתכונים כרגע. ${done} מתכונים נשמרו.';

	/// he: 'עצרנו. $done מתכונים נשמרו.'
	String stopped({required Object done}) => 'עצרנו. ${done} מתכונים נשמרו.';

	/// he: 'סיימנו! $done מתכונים נשמרו.'
	String finished({required Object done}) => 'סיימנו! ${done} מתכונים נשמרו.';

	/// he: 'סיימנו: $done נשמרו, $failed לא הצליחו.'
	String finishedWithFailures({required Object done, required Object failed}) => 'סיימנו: ${done} נשמרו, ${failed} לא הצליחו.';
}

// Path: clipboardPrompt
class Translations$clipboardPrompt$he {
	Translations$clipboardPrompt$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'יש קישור בלוח'
	String get title => 'יש קישור בלוח';

	/// he: 'להוסיף אותו כמתכון?'
	String get message => 'להוסיף אותו כמתכון?';

	/// he: 'הוספה'
	String get add => 'הוספה';

	/// he: 'לא עכשיו'
	String get dismiss => 'לא עכשיו';

	/// he: 'בלוח כבר אין קישור'
	String get noLink => 'בלוח כבר אין קישור';
}

// Path: ingestion
class Translations$ingestion$he {
	Translations$ingestion$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הוספת מתכון'
	String get title => 'הוספת מתכון';

	/// he: 'הדבקת טקסט'
	String get pasteText => 'הדבקת טקסט';

	/// he: 'הדביקו כאן מתכון מוואטסאפ או מכל מקור אחר'
	String get pasteHint => 'הדביקו כאן מתכון מוואטסאפ או מכל מקור אחר';

	/// he: 'חיפוש באינטרנט'
	String get webSearch => 'חיפוש באינטרנט';

	/// he: 'קישור לאתר'
	String get urlScrape => 'קישור לאתר';

	/// he: 'סרטון מהרשתות'
	String get socialVideo => 'סרטון מהרשתות';

	/// he: 'הדביקו קישור לסרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק'
	String get socialVideoHint => 'הדביקו קישור לסרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק';

	/// he: 'לא הצלחנו לקרוא את הסרטון. ייתכן שהחשבון פרטי או שהפלטפורמה חסמה את הגישה. אפשר להעתיק את הטקסט מתיאור הסרטון ולהדביק אותו כטקסט.'
	String get socialUnreadable => 'לא הצלחנו לקרוא את הסרטון. ייתכן שהחשבון פרטי או שהפלטפורמה חסמה את הגישה. אפשר להעתיק את הטקסט מתיאור הסרטון ולהדביק אותו כטקסט.';

	/// he: 'בקשת מתכון'
	String get aiRequest => 'בקשת מתכון';

	/// he: 'תארו מה בא לכם להכין. לדוגמה: מתכון לדייסת סולת לתינוקת בת שנה עם פירות'
	String get aiRequestHint => 'תארו מה בא לכם להכין. לדוגמה: מתכון לדייסת סולת לתינוקת בת שנה עם פירות';

	/// he: 'נתח מתכון'
	String get parse => 'נתח מתכון';

	/// he: 'מנתח את המתכון...'
	String get parsing => 'מנתח את המתכון...';

	/// he: 'מחפש מתכונים...'
	String get searching => 'מחפש מתכונים...';

	/// he: 'לא הצלחנו לנתח את המתכון'
	String get parseError => 'לא הצלחנו לנתח את המתכון';

	/// he: 'בדקו לפני שמירה'
	String get reviewTitle => 'בדקו לפני שמירה';

	/// he: 'התכונה הזו דורשת חיבור לשירות חיצוני שטרם הוגדר'
	String get notConfigured => 'התכונה הזו דורשת חיבור לשירות חיצוני שטרם הוגדר';

	/// he: 'איך לפתוח את המתכון?'
	String get openOptionsTitle => 'איך לפתוח את המתכון?';

	/// he: 'הצגת המתכון המקורי'
	String get viewOriginal => 'הצגת המתכון המקורי';

	/// he: 'הטקסט כפי שמופיע באתר, ללא עיבוד — נטען מיד'
	String get viewOriginalHint => 'הטקסט כפי שמופיע באתר, ללא עיבוד — נטען מיד';

	/// he: 'יצירת מתכון מובנה'
	String get generateStructured => 'יצירת מתכון מובנה';

	/// he: 'ניתוח אוטומטי למצרכים, לכמויות ולשלבי ההכנה'
	String get generateStructuredHint => 'ניתוח אוטומטי למצרכים, לכמויות ולשלבי ההכנה';

	/// he: 'המתכון המקורי'
	String get originalTitle => 'המתכון המקורי';

	/// he: 'לא הצלחנו לטעון את העמוד'
	String get fetchFailed => 'לא הצלחנו לטעון את העמוד';

	/// he: 'טוען את העמוד...'
	String get loadingOriginal => 'טוען את העמוד...';

	/// he: 'המתכון נקרא ישירות מהנתונים המובנים של האתר, ללא עיבוד AI'
	String get structuredFromSite => 'המתכון נקרא ישירות מהנתונים המובנים של האתר, ללא עיבוד AI';

	/// he: 'המשך למתכון המובנה'
	String get useStructured => 'המשך למתכון המובנה';

	/// he: 'עיבוד באמצעות AI במקום'
	String get preferAi => 'עיבוד באמצעות AI במקום';

	/// he: 'הניתוח לא הושלם בזמן'
	String get analysisTimedOut => 'הניתוח לא הושלם בזמן';

	/// he: 'הניתוח נכשל'
	String get analysisFailed => 'הניתוח נכשל';

	/// he: 'הטקסט נשמר כפי שהוא. אפשר לנסות שוב, לערוך ידנית, או לשמור ולנתח מאוחר יותר.'
	String get unparsedHint => 'הטקסט נשמר כפי שהוא. אפשר לנסות שוב, לערוך ידנית, או לשמור ולנתח מאוחר יותר.';

	/// he: 'ניסיון נוסף'
	String get retryAnalysis => 'ניסיון נוסף';

	/// he: 'עריכה ידנית'
	String get editManually => 'עריכה ידנית';

	/// he: 'שמירה לניתוח מאוחר יותר'
	String get saveForLater => 'שמירה לניתוח מאוחר יותר';

	/// he: 'מתכון ללא שם'
	String get untitledRecipe => 'מתכון ללא שם';

	/// he: 'כתיבה ידנית'
	String get manual => 'כתיבה ידנית';

	/// he: 'מילוי המתכון בעצמכם בפורמט המובנה — ללא ניתוח AI וללא המתנה.'
	String get manualHint => 'מילוי המתכון בעצמכם בפורמט המובנה — ללא ניתוח AI וללא המתנה.';

	/// he: 'פתיחת עורך ריק'
	String get openBlankEditor => 'פתיחת עורך ריק';

	/// he: 'יצירת מתכון'
	String get generate => 'יצירת מתכון';

	/// he: 'כותב לכם מתכון...'
	String get generating => 'כותב לכם מתכון...';

	/// he: 'הקלטה / PDF'
	String get file => 'הקלטה / PDF';

	/// he: 'אפשר גם לשתף הקלטה או PDF ישירות מכל אפליקציה אל Easy Plate, דרך כפתור השיתוף הרגיל.'
	String get fileHint => 'אפשר גם לשתף הקלטה או PDF ישירות מכל אפליקציה אל Easy Plate, דרך כפתור השיתוף הרגיל.';

	/// he: 'בחירת קובץ'
	String get chooseFile => 'בחירת קובץ';

	/// he: 'קובץ אחר'
	String get replaceFile => 'קובץ אחר';

	/// he: 'הקבצים גדולים מדי. הגבול הכולל הוא 10MB — כעשר דקות של הקלטה.'
	String get fileTooLarge => 'הקבצים גדולים מדי. הגבול הכולל הוא 10MB — כעשר דקות של הקלטה.';

	/// he: 'הטקסט ארוך מדי — עד $max תווים.'
	String textTooLong({required Object max}) => 'הטקסט ארוך מדי — עד ${max} תווים.';

	/// he: 'אפשר לנתח רק קובצי אודיו ו‑PDF.'
	String get fileUnsupported => 'אפשר לנתח רק קובצי אודיו ו‑PDF.';

	/// he: 'הגיע מ‑$app'
	String sharedIn({required Object app}) => 'הגיע מ‑${app}';

	/// he: 'הוספת קובץ'
	String get addFile => 'הוספת קובץ';

	/// he: '$count קבצים — ינותחו יחד כמתכון אחד, לפי הסדר'
	String filesAsOne({required Object count}) => '${count} קבצים — ינותחו יחד כמתכון אחד, לפי הסדר';

	/// he: 'אפשר לחזור לוואטסאפ ולשתף עוד הקלטה — היא תצטרף לרשימה כאן.'
	String get shareMoreHint => 'אפשר לחזור לוואטסאפ ולשתף עוד הקלטה — היא תצטרף לרשימה כאן.';

	/// he: 'מאיפה מגיע המתכון?'
	String get chooseSource => 'מאיפה מגיע המתכון?';

	/// he: 'הדביקו קישור או מתכון, או כתבו מה בא לכם — נזהה לבד מה זה'
	String get autoHint => 'הדביקו קישור או מתכון, או כתבו מה בא לכם — נזהה לבד מה זה';

	/// he: 'הקטגוריה נבחרה אוטומטית לפי הטקסט · אפשר לבחור אחרת'
	String get autoPicked => 'הקטגוריה נבחרה אוטומטית לפי הטקסט · אפשר לבחור אחרת';

	/// he: 'הקטגוריה תיבחר אוטומטית לפי מה שתכתבו'
	String get autoWaiting => 'הקטגוריה תיבחר אוטומטית לפי מה שתכתבו';

	/// he: 'לחיצה על קטגוריה מציגה הסבר'
	String get tapForInfo => 'לחיצה על קטגוריה מציגה הסבר';

	/// he: 'הטקסט ששותף נוסף לסוף'
	String get sharedAppended => 'הטקסט ששותף נוסף לסוף';

	/// he: 'מתחיל לנתח בעוד $seconds…'
	String autoRunIn({required Object seconds}) => 'מתחיל לנתח בעוד ${seconds}…';

	/// he: 'מנתחים את המתכון ששיתפתם'
	String get autoRunTitle => 'מנתחים את המתכון ששיתפתם';

	/// he: 'הקישור ינותח אוטומטית. אפשר לבטל ולהשאיר אותו בתיבה.'
	String get autoRunBody => 'הקישור ינותח אוטומטית. אפשר לבטל ולהשאיר אותו בתיבה.';

	/// he: 'להתחיל עכשיו'
	String get autoRunNow => 'להתחיל עכשיו';

	/// he: 'אחרונים'
	String get recentTitle => 'אחרונים';

	/// he: 'הקלדה בקול'
	String get voiceStart => 'הקלדה בקול';

	/// he: 'עצירת ההקלטה'
	String get voiceStop => 'עצירת ההקלטה';

	/// he: 'זיהוי דיבור לא זמין במכשיר הזה'
	String get voiceUnavailable => 'זיהוי דיבור לא זמין במכשיר הזה';

	/// he: 'להוסיף את המתכון לספר?'
	String get addToBookTitle => 'להוסיף את המתכון לספר?';

	/// he: 'לא עכשיו'
	String get addToBookSkip => 'לא עכשיו';

	/// he: 'המתכון נוסף לספר „$book”'
	String addedToBook({required Object book}) => 'המתכון נוסף לספר „${book}”';

	/// he: 'קיבלתם מתכון בוואטסאפ, העתקתם מאתר או מהודעה? הדביקו כאן את הטקסט כמו שהוא. המודל יזהה את שם המנה, המצרכים עם הכמויות ושלבי ההכנה, ויסדר הכול בפורמט אחיד. בלי מגבלה יומית.'
	String get pasteTextDescription => 'קיבלתם מתכון בוואטסאפ, העתקתם מאתר או מהודעה? הדביקו כאן את הטקסט כמו שהוא. המודל יזהה את שם המנה, המצרכים עם הכמויות ושלבי ההכנה, ויסדר הכול בפורמט אחיד. בלי מגבלה יומית.';

	/// he: 'כתבו מה בא לכם להכין, ונחפש בשבילכם מתכונים ברחבי האינטרנט. מתוך התוצאות תוכלו לקרוא את המתכון המקורי כפי שהוא, או לייבא אותו לפורמט המובנה של האפליקציה.'
	String get webSearchDescription => 'כתבו מה בא לכם להכין, ונחפש בשבילכם מתכונים ברחבי האינטרנט. מתוך התוצאות תוכלו לקרוא את המתכון המקורי כפי שהוא, או לייבא אותו לפורמט המובנה של האפליקציה.';

	/// he: 'לדוגמה: קובה סלק, שקשוקה, עוגת גבינה'
	String get webSearchHint => 'לדוגמה: קובה סלק, שקשוקה, עוגת גבינה';

	/// he: 'הדביקו קישור לעמוד מתכון באתר או בבלוג. נקרא את העמוד, נתעלם מהפרסומות ומהסיפורים שמסביב, ונחלץ רק את המתכון: מצרכים, כמויות ושלבים. באתרים רבים זה אפילו לא צורך מהמכסה היומית.'
	String get urlScrapeDescription => 'הדביקו קישור לעמוד מתכון באתר או בבלוג. נקרא את העמוד, נתעלם מהפרסומות ומהסיפורים שמסביב, ונחלץ רק את המתכון: מצרכים, כמויות ושלבים. באתרים רבים זה אפילו לא צורך מהמכסה היומית.';

	/// he: 'https://www.example.co.il/recipe/...'
	String get urlScrapeHint => 'https://www.example.co.il/recipe/...';

	/// he: 'זה לא קישור תקין. הדביקו כתובת מלאה שמתחילה ב-http:// או https://'
	String get invalidUrl => 'זה לא קישור תקין. הדביקו כתובת מלאה שמתחילה ב-http:// או https://';

	/// he: 'הדביקו קישור לסרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק. נצפה בסרטון בשבילכם, נקשיב למה שנאמר ונקרא את הכתוביות והתיאור, ונהפוך את זה למתכון כתוב ומסודר. זה לוקח כדקה.'
	String get socialVideoDescription => 'הדביקו קישור לסרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק. נצפה בסרטון בשבילכם, נקשיב למה שנאמר ונקרא את הכתוביות והתיאור, ונהפוך את זה למתכון כתוב ומסודר. זה לוקח כדקה.';

	/// he: 'אין לכם מתכון, רק רעיון? תארו את המנה, למי היא מיועדת ומה חשוב לכם, והמודל יכתוב לכם מתכון מלא בהתאם להעדפות התזונתיות שהגדרתם.'
	String get aiRequestDescription => 'אין לכם מתכון, רק רעיון? תארו את המנה, למי היא מיועדת ומה חשוב לכם, והמודל יכתוב לכם מתכון מלא בהתאם להעדפות התזונתיות שהגדרתם.';

	/// he: 'כותבים את המתכון בעצמכם, ישירות בעורך המובנה: שם, מצרכים עם כמויות ויחידות, ושלבי הכנה. בלי AI ובלי המתנה. מתאים למתכון של סבתא שאתם יודעים בעל פה.'
	String get manualDescription => 'כותבים את המתכון בעצמכם, ישירות בעורך המובנה: שם, מצרכים עם כמויות ויחידות, ושלבי הכנה. בלי AI ובלי המתנה. מתאים למתכון של סבתא שאתם יודעים בעל פה.';

	/// he: 'בחרו קובץ אודיו שבו מישהו מקריא או מספר את המתכון, הודעה קולית מוואטסאפ, או PDF של מתכון. נתמלל ונקרא את הכול ונחלץ ממנו מתכון מסודר. אפשר לצרף כמה קבצים, והם ינותחו יחד כמתכון אחד.'
	String get fileDescription => 'בחרו קובץ אודיו שבו מישהו מקריא או מספר את המתכון, הודעה קולית מוואטסאפ, או PDF של מתכון. נתמלל ונקרא את הכול ונחלץ ממנו מתכון מסודר. אפשר לצרף כמה קבצים, והם ינותחו יחד כמתכון אחד.';

	/// he: 'לא הצלחנו לשמור את המתכון. נסו שוב.'
	String get saveFailed => 'לא הצלחנו לשמור את המתכון. נסו שוב.';

	/// he: 'הקלטה'
	String get recordingTag => 'הקלטה';

	/// he: 'קובץ / תמונה'
	String get filePhoto => 'קובץ / תמונה';

	/// he: 'צלמו דף מספר בישול או מתכון בכתב יד, בחרו מהגלריה צילום מסך (למשל של פוסט באינסטגרם), או צרפו הקלטה, הודעה קולית מוואטסאפ או PDF. נקרא את הכול ונחלץ מתכון מסודר. כמה תמונות או קבצים ינותחו יחד כמתכון אחד — למשל מתכון שנמשך על שני עמודים.'
	String get filePhotoDescription => 'צלמו דף מספר בישול או מתכון בכתב יד, בחרו מהגלריה צילום מסך (למשל של פוסט באינסטגרם), או צרפו הקלטה, הודעה קולית מוואטסאפ או PDF. נקרא את הכול ונחלץ מתכון מסודר. כמה תמונות או קבצים ינותחו יחד כמתכון אחד — למשל מתכון שנמשך על שני עמודים.';

	/// he: 'אפשר גם לשתף תמונה, צילום מסך, הקלטה או PDF ישירות מכל אפליקציה אל Easy Plate, דרך כפתור השיתוף הרגיל.'
	String get filePhotoHint => 'אפשר גם לשתף תמונה, צילום מסך, הקלטה או PDF ישירות מכל אפליקציה אל Easy Plate, דרך כפתור השיתוף הרגיל.';

	/// he: 'צילום'
	String get takePhoto => 'צילום';

	/// he: 'מהגלריה'
	String get fromGallery => 'מהגלריה';

	/// he: 'תמונה'
	String get photoTag => 'תמונה';

	/// he: 'אפשר לנתח רק תמונות, קובצי אודיו ו‑PDF.'
	String get filePhotoUnsupported => 'אפשר לנתח רק תמונות, קובצי אודיו ו‑PDF.';

	/// he: '$n KB'
	String sizeKb({required Object n}) => '${n} KB';

	/// he: '$n MB'
	String sizeMb({required Object n}) => '${n} MB';

	/// he: 'תמונה מהסרטון'
	String get videoPhotoTitle => 'תמונה מהסרטון';

	/// he: 'בחרו את התמונה שתייצג את המתכון. אפשר לשנות אותה גם אחר כך.'
	String get videoPhotoHint => 'בחרו את התמונה שתייצג את המתכון. אפשר לשנות אותה גם אחר כך.';

	/// he: 'תמונת הפוסט'
	String get videoPhotoCover => 'תמונת הפוסט';

	/// he: 'בלי תמונה'
	String get videoPhotoNone => 'בלי תמונה';

	/// he: 'לא הצלחנו לשמור את התמונה, נסו אחרת'
	String get videoPhotoFailed => 'לא הצלחנו לשמור את התמונה, נסו אחרת';

	/// he: 'הצעות לפי ההעדפות שלי'
	String get suggestForMe => 'הצעות לפי ההעדפות שלי';

	/// he: 'כתבו מה בא לכם (למשל קינוחים) או השאירו ריק, ותקבלו עד 10 מתכונים מהרשת לפי ההעדפות שלכם. בוחרים אחד, מנתחים ושומרים, וחוזרים לבחור את הבא.'
	String get suggestForMeHint => 'כתבו מה בא לכם (למשל קינוחים) או השאירו ריק, ותקבלו עד 10 מתכונים מהרשת לפי ההעדפות שלכם. בוחרים אחד, מנתחים ושומרים, וחוזרים לבחור את הבא.';

	/// he: 'מחפש מתכונים בשבילך…'
	String get suggesting => 'מחפש מתכונים בשבילך…';

	/// he: 'הצעות בשבילך'
	String get suggestionsTitle => 'הצעות בשבילך';

	/// he: 'בחר מתכון לניתוח. אחרי השמירה חוזרים לכאן לבחור את הבא.'
	String get suggestionsHint => 'בחר מתכון לניתוח. אחרי השמירה חוזרים לכאן לבחור את הבא.';

	/// he: 'המתכון נשמר. אפשר לבחור את הבא'
	String get savedFromList => 'המתכון נשמר. אפשר לבחור את הבא';

	/// he: 'נשמר'
	String get savedTag => 'נשמר';

	/// he: 'סיום'
	String get suggestionsDone => 'סיום';

	/// he: 'חזרה לרשימה'
	String get backToResults => 'חזרה לרשימה';

	/// he: 'לא נמצאו הצעות כרגע. נסה שוב בעוד רגע.'
	String get suggestionsEmpty => 'לא נמצאו הצעות כרגע. נסה שוב בעוד רגע.';

	/// he: 'מה בא לך? (לא חובה)'
	String get suggestTopicLabel => 'מה בא לך? (לא חובה)';

	/// he: 'לדוגמה: קינוחים, ארוחת ערב מהירה, מרקים'
	String get suggestTopicHint => 'לדוגמה: קינוחים, ארוחת ערב מהירה, מרקים';

	/// he: 'התאמה תזונתית לחיפוש הזה'
	String get suggestDietLabel => 'התאמה תזונתית לחיפוש הזה';

	/// he: 'מתחיל מההעדפות שלך. שינוי כאן לא משנה את ההגדרות.'
	String get suggestDietNote => 'מתחיל מההעדפות שלך. שינוי כאן לא משנה את ההגדרות.';

	/// he: 'חזרה להעדפות שלי'
	String get suggestDietReset => 'חזרה להעדפות שלי';

	/// he: 'חפש הצעות'
	String get suggestSearch => 'חפש הצעות';
}

// Path: mealPlanner
class Translations$mealPlanner$he {
	Translations$mealPlanner$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'תכנון ארוחות'
	String get title => 'תכנון ארוחות';

	/// he: 'מלאו לי את השבוע'
	String get fillWeek => 'מלאו לי את השבוע';

	/// he: 'ממלא את הארוחות הריקות מהמתכונים שלכם, בלי חזרות'
	String get fillWeekHint => 'ממלא את הארוחות הריקות מהמתכונים שלכם, בלי חזרות';

	/// he: 'מילאנו $count ארוחות מהמתכונים שלכם'
	String fillWeekDone({required Object count}) => 'מילאנו ${count} ארוחות מהמתכונים שלכם';

	/// he: 'מילאנו $filled מתוך $total ארוחות — אין מספיק מתכונים מתאימים לשאר'
	String fillWeekPartial({required Object filled, required Object total}) => 'מילאנו ${filled} מתוך ${total} ארוחות — אין מספיק מתכונים מתאימים לשאר';

	/// he: 'אין ארוחות ריקות למלא'
	String get fillWeekNothing => 'אין ארוחות ריקות למלא';

	/// he: 'אין מתכונים שמורים שמתאימים לארוחות הריקות'
	String get fillWeekNoRecipes => 'אין מתכונים שמורים שמתאימים לארוחות הריקות';

	/// he: 'העתקת השבוע הקודם'
	String get copyWeek => 'העתקת השבוע הקודם';

	/// he: 'מעתיק מנות מתפריט קודם לארוחות הריקות'
	String get copyWeekHint => 'מעתיק מנות מתפריט קודם לארוחות הריקות';

	/// he: 'מאיזה תפריט להעתיק?'
	String get copyWeekPick => 'מאיזה תפריט להעתיק?';

	/// he: 'הועתקו $count ארוחות מ„$name”'
	String copyWeekDone({required Object count, required Object name}) => 'הועתקו ${count} ארוחות מ„${name}”';

	/// he: 'אין ארוחות ריקות שמתאימות להעתקה'
	String get copyWeekNothing => 'אין ארוחות ריקות שמתאימות להעתקה';

	/// he: 'אין תפריט קודם עם מנות להעתקה'
	String get copyWeekNoSource => 'אין תפריט קודם עם מנות להעתקה';

	/// he: 'ניקוי היום'
	String get clearDay => 'ניקוי היום';

	/// he: 'המנות של היום נוקו'
	String get dayCleared => 'המנות של היום נוקו';

	/// he: 'הארוחה נמחקה'
	String get mealRemoved => 'הארוחה נמחקה';

	/// he: 'המנה הוסרה'
	String get dishRemoved => 'המנה הוסרה';

	/// he: 'השבוע עדיין ריק'
	String get emptyWeek => 'השבוע עדיין ריק';

	/// he: 'אפשר למלא אותו מהמתכונים שלכם בלחיצה, או להעתיק את השבוע הקודם'
	String get emptyWeekHint => 'אפשר למלא אותו מהמתכונים שלכם בלחיצה, או להעתיק את השבוע הקודם';

	/// he: 'תפריט חדש'
	String get newPlan => 'תפריט חדש';

	/// he: 'שם התפריט'
	String get planName => 'שם התפריט';

	/// he: 'הוספת ארוחה'
	String get addMeal => 'הוספת ארוחה';

	/// he: 'שם הארוחה'
	String get mealName => 'שם הארוחה';

	/// he: 'הוספת פריט'
	String get addItem => 'הוספת פריט';

	/// he: 'בחירת מתכון'
	String get pickRecipe => 'בחירת מתכון';

	/// he: 'פריט מהיר'
	String get quickEntry => 'פריט מהיר';

	/// he: 'עדיין אין תפריטים. צרו את התפריט הראשון שלכם!'
	String get noPlans => 'עדיין אין תפריטים. צרו את התפריט הראשון שלכם!';

	/// he: 'בחרו מתכון או הוסיפו פריט מהיר'
	String get addMealHint => 'בחרו מתכון או הוסיפו פריט מהיר';

	/// he: 'בוקר'
	String get breakfast => 'בוקר';

	/// he: 'צהריים'
	String get lunch => 'צהריים';

	/// he: 'ערב'
	String get dinner => 'ערב';

	/// he: 'ביניים בוקר'
	String get morningSnack => 'ביניים בוקר';

	/// he: 'ביניים צהריים'
	String get afternoonSnack => 'ביניים צהריים';

	/// he: 'ביניים ערב'
	String get eveningSnack => 'ביניים ערב';

	/// he: 'תבנית התחלתית'
	String get template => 'תבנית התחלתית';

	/// he: 'בחירה חופשית'
	String get templateFree => 'בחירה חופשית';

	/// he: '3 ארוחות'
	String get templateThree => '3 ארוחות';

	/// he: '6 ארוחות'
	String get templateSix => '6 ארוחות';

	/// he: 'תפריט ריק — הוסיפו ארוחות בעצמכם'
	String get templateFreeHint => 'תפריט ריק — הוסיפו ארוחות בעצמכם';

	/// he: 'בוקר, צהריים וערב בכל ימות השבוע'
	String get templateThreeHint => 'בוקר, צהריים וערב בכל ימות השבוע';

	/// he: '3 ארוחות עיקריות + ארוחות ביניים בכל ימות השבוע'
	String get templateSixHint => '3 ארוחות עיקריות + ארוחות ביניים בכל ימות השבוע';

	/// he: 'צריך לתת שם לתפריט'
	String get nameRequired => 'צריך לתת שם לתפריט';

	/// he: 'מוצרים'
	String get products => 'מוצרים';

	/// he: 'הוספת מוצר'
	String get addProduct => 'הוספת מוצר';

	/// he: 'שם המוצר'
	String get productName => 'שם המוצר';

	/// he: 'בלי מוצרים הפריט ייכנס לרשימת הקניות כשורה אחת בשמו'
	String get noProducts => 'בלי מוצרים הפריט ייכנס לרשימת הקניות כשורה אחת בשמו';

	/// he: 'שם הפריט'
	String get itemName => 'שם הפריט';

	/// he: 'עריכת פריט'
	String get editItem => 'עריכת פריט';

	/// he: 'אפשרויות תפריט'
	String get planOptions => 'אפשרויות תפריט';

	/// he: 'מחיקת התפריט'
	String get deletePlan => 'מחיקת התפריט';

	/// he: 'למחוק את התפריט "$name"? הארוחות שבו יימחקו.'
	String deletePlanConfirm({required Object name}) => 'למחוק את התפריט "${name}"? הארוחות שבו יימחקו.';

	/// he: 'לצאת מהשיתוף של התפריט "$name"? הוא יוסר מהרשימה שלך.'
	String leavePlanConfirm({required Object name}) => 'לצאת מהשיתוף של התפריט "${name}"? הוא יוסר מהרשימה שלך.';

	/// he: 'התפריט נמחק'
	String get planDeleted => 'התפריט נמחק';
}

// Path: groceryList
class Translations$groceryList$he {
	Translations$groceryList$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'רשימת קניות'
	String get title => 'רשימת קניות';

	/// he: 'הכתבה בקול'
	String get voiceAdd => 'הכתבה בקול';

	/// he: 'מקשיבים… למשל: חלב, ביצים ושתי חבילות לחם'
	String get voiceListening => 'מקשיבים… למשל: חלב, ביצים ושתי חבילות לחם';

	/// he: 'שמענו $count פריטים — אפשר להסיר לפני ההוספה'
	String voiceHeard({required Object count}) => 'שמענו ${count} פריטים — אפשר להסיר לפני ההוספה';

	/// he: 'הוספת $count פריטים'
	String voiceAddAll({required Object count}) => 'הוספת ${count} פריטים';

	/// he: 'לא קלטנו פריטים, נסו שוב'
	String get voiceNothing => 'לא קלטנו פריטים, נסו שוב';

	/// he: 'זיהוי דיבור לא זמין במכשיר הזה'
	String get voiceUnavailable => 'זיהוי דיבור לא זמין במכשיר הזה';

	/// he: 'נוספו $count פריטים'
	String itemsAdded({required Object count}) => 'נוספו ${count} פריטים';

	/// he: 'קניתי הכל'
	String get boughtAll => 'קניתי הכל';

	/// he: 'סומנו $count פריטים כנקנו'
	String boughtAllDone({required Object count}) => 'סומנו ${count} פריטים כנקנו';

	/// he: 'הפריט נמחק'
	String get itemRemoved => 'הפריט נמחק';

	/// he: 'נמחקו $count פריטים'
	String checkedDeleted({required Object count}) => 'נמחקו ${count} פריטים';

	/// he: 'הרשימה „$name” נמחקה'
	String listDeletedUndo({required Object name}) => 'הרשימה „${name}” נמחקה';

	/// he: 'לפי מחלקות'
	String get aisleSort => 'לפי מחלקות';

	/// he: 'פירות וירקות'
	String get aisleProduce => 'פירות וירקות';

	/// he: 'מוצרי חלב וביצים'
	String get aisleDairy => 'מוצרי חלב וביצים';

	/// he: 'מאפייה'
	String get aisleBakery => 'מאפייה';

	/// he: 'בשר ודגים'
	String get aisleMeat => 'בשר ודגים';

	/// he: 'מזווה'
	String get aisleDryGoods => 'מזווה';

	/// he: 'קפואים'
	String get aisleFrozen => 'קפואים';

	/// he: 'ניקיון ובית'
	String get aisleCleaning => 'ניקיון ובית';

	/// he: 'שונות'
	String get aisleOther => 'שונות';

	/// he: 'מרוכז מכל התפריטים הפעילים'
	String get aggregated => 'מרוכז מכל התפריטים הפעילים';

	/// he: 'פריט חדש'
	String get addItem => 'פריט חדש';

	/// he: 'קטגוריה'
	String get category => 'קטגוריה';

	/// he: 'מקורות הכמות'
	String get breakdownTitle => 'מקורות הכמות';

	/// he: 'התקדמות איסוף'
	String get collectionProgress => 'התקדמות איסוף';

	/// he: '$collected מתוך $total פריטים נאספו'
	String itemsCollected({required Object collected, required Object total}) => '${collected} מתוך ${total} פריטים נאספו';

	/// he: 'עדכון כמויות'
	String get adjustAmounts => 'עדכון כמויות';

	/// he: 'תוספת חופשית'
	String get buffer => 'תוספת חופשית';

	/// he: 'שיתוף רשימה'
	String get share => 'שיתוף רשימה';

	/// he: 'הרשימה ריקה כרגע'
	String get empty => 'הרשימה ריקה כרגע';

	/// he: 'פריטים לא מסומנים'
	String get uncheckedSection => 'פריטים לא מסומנים';

	/// he: 'פריטים מסומנים'
	String get checkedSection => 'פריטים מסומנים';

	/// he: 'סמן הכל'
	String get selectAll => 'סמן הכל';

	/// he: 'בטל הכל'
	String get clearAll => 'בטל הכל';

	/// he: 'מחק מסומנים'
	String get deleteChecked => 'מחק מסומנים';

	/// he: 'כמות'
	String get amount => 'כמות';

	/// he: 'יחידת מידה'
	String get unit => 'יחידת מידה';

	/// he: 'חייב להישאר לפחות מקור אחד'
	String get lastSource => 'חייב להישאר לפחות מקור אחד';

	/// he: 'שם הפריט'
	String get itemName => 'שם הפריט';

	/// he: 'כל התפריטים'
	String get planFilter => 'כל התפריטים';

	/// he: 'בחר תפריטים'
	String get choosePlans => 'בחר תפריטים';

	/// he: '$count תפריטים נבחרו'
	String plansSelected({required Object count}) => '${count} תפריטים נבחרו';

	/// he: 'תפריט אחד נבחר'
	String get onePlanSelected => 'תפריט אחד נבחר';

	/// he: 'עדיין אין תפריטים לבחור מהם'
	String get noPlansToPick => 'עדיין אין תפריטים לבחור מהם';

	/// he: 'הרשימה מרוכזת מכל התפריטים'
	String get allPlansHint => 'הרשימה מרוכזת מכל התפריטים';

	/// he: 'אילו תפריטים ייכנסו לרשימה?'
	String get selectPlansTitle => 'אילו תפריטים ייכנסו לרשימה?';

	/// he: 'עדכון הרשימה'
	String get applySelection => 'עדכון הרשימה';

	/// he: 'כל התפריטים'
	String get selectAllPlans => 'כל התפריטים';

	/// he: 'הרשימות שלי'
	String get myLists => 'הרשימות שלי';

	/// he: '$count רשימות'
	String listsCount({required Object count}) => '${count} רשימות';

	/// he: 'רשימה אחת'
	String get oneList => 'רשימה אחת';

	/// he: 'רשימה חדשה'
	String get newList => 'רשימה חדשה';

	/// he: 'רשימת קניות חדשה'
	String get newListTitle => 'רשימת קניות חדשה';

	/// he: 'שם הרשימה'
	String get listName => 'שם הרשימה';

	/// he: 'רשימת קניות'
	String get defaultListName => 'רשימת קניות';

	/// he: 'מהתפריטים'
	String get fromPlans => 'מהתפריטים';

	/// he: 'מרכזת את המתכונים שבתפריטים שלך'
	String get fromPlansHint => 'מרכזת את המתכונים שבתפריטים שלך';

	/// he: 'ממתכון'
	String get fromRecipe => 'ממתכון';

	/// he: 'המצרכים של מתכון אחד'
	String get fromRecipeHint => 'המצרכים של מתכון אחד';

	/// he: 'רשימה ריקה'
	String get emptyList => 'רשימה ריקה';

	/// he: 'מוסיפים את הפריטים ידנית'
	String get emptyListHint => 'מוסיפים את הפריטים ידנית';

	/// he: 'מהתפריטים'
	String get sourcePlans => 'מהתפריטים';

	/// he: 'מהמתכון "$title"'
	String sourceRecipe({required Object title}) => 'מהמתכון "${title}"';

	/// he: 'רשימה ידנית'
	String get sourceManual => 'רשימה ידנית';

	/// he: 'שינוי שם הרשימה'
	String get renameList => 'שינוי שם הרשימה';

	/// he: 'מחיקת הרשימה'
	String get deleteList => 'מחיקת הרשימה';

	/// he: '"$name" וכל הפריטים שבה יימחקו.'
	String deleteListConfirm({required Object name}) => '"${name}" וכל הפריטים שבה יימחקו.';

	/// he: '$checked/$total'
	String progress({required Object checked, required Object total}) => '${checked}/${total}';

	/// he: 'מנות'
	String get servings => 'מנות';

	/// he: 'כמות'
	String get timesOver => 'כמות';

	/// he: '×$value'
	String scaleValue({required Object value}) => '×${value}';

	/// he: 'בנייה מחדש מהמתכון'
	String get rebuildFromRecipe => 'בנייה מחדש מהמתכון';

	/// he: 'יצירת רשימת קניות'
	String get createFromRecipe => 'יצירת רשימת קניות';

	/// he: 'יצירת הרשימה'
	String get createList => 'יצירת הרשימה';

	/// he: 'רשימת קניות ממתכון'
	String get recipeListTitle => 'רשימת קניות ממתכון';

	/// he: 'המצרכים של המתכון, לפי הכמות שמכינים'
	String get recipeListHint => 'המצרכים של המתכון, לפי הכמות שמכינים';

	/// he: 'הרשימה "$name" נוצרה'
	String listCreated({required Object name}) => 'הרשימה "${name}" נוצרה';

	/// he: 'פתיחת הרשימה'
	String get openList => 'פתיחת הרשימה';

	/// he: 'להישאר כאן'
	String get stayHere => 'להישאר כאן';

	/// he: 'אין במתכון הזה מצרכים לקנות'
	String get noIngredients => 'אין במתכון הזה מצרכים לקנות';

	/// he: 'הוספת פריט'
	String get addFirstItem => 'הוספת פריט';

	/// he: 'לצאת מהשיתוף של הרשימה "$name"? היא תוסר מהרשימות שלך.'
	String leaveListConfirm({required Object name}) => 'לצאת מהשיתוף של הרשימה "${name}"? היא תוסר מהרשימות שלך.';
}

// Path: receipt
class Translations$receipt$he {
	Translations$receipt$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'סריקת קבלה'
	String get title => 'סריקת קבלה';

	/// he: 'צלמו קבלה או העלו PDF, והמחירים יישמרו לרשימת הקניות'
	String get subtitle => 'צלמו קבלה או העלו PDF, והמחירים יישמרו לרשימת הקניות';

	/// he: 'צילום קבלה'
	String get camera => 'צילום קבלה';

	/// he: 'קבלה ארוכה? צלמו כמה תמונות, נאחד אותן'
	String get cameraHint => 'קבלה ארוכה? צלמו כמה תמונות, נאחד אותן';

	/// he: 'בחירה מהגלריה'
	String get gallery => 'בחירה מהגלריה';

	/// he: 'קובץ PDF'
	String get pdf => 'קובץ PDF';

	/// he: 'תמונה נוספת'
	String get addPhoto => 'תמונה נוספת';

	/// he: 'סרוק'
	String get scan => 'סרוק';

	/// he: 'קורא את הקבלה…'
	String get scanning => 'קורא את הקבלה…';

	/// he: '$count תמונות'
	String pagesCount({required Object count}) => '${count} תמונות';

	/// he: 'לא הצלחנו לקרוא את הקבלה. נסו תמונה חדה יותר או PDF.'
	String get scanFailed => 'לא הצלחנו לקרוא את הקבלה. נסו תמונה חדה יותר או PDF.';

	/// he: 'לא הצלחנו למחוק. בדקו את החיבור ונסו שוב.'
	String get deleteFailed => 'לא הצלחנו למחוק. בדקו את החיבור ונסו שוב.';

	/// he: 'לא הצלחנו לשנות את שם החנות. בדקו את החיבור ונסו שוב.'
	String get renameFailed => 'לא הצלחנו לשנות את שם החנות. בדקו את החיבור ונסו שוב.';

	/// he: 'מה נקלט'
	String get reviewTitle => 'מה נקלט';

	/// he: 'אפשר לתקן שמות ומחירים לפני השמירה'
	String get reviewSubtitle => 'אפשר לתקן שמות ומחירים לפני השמירה';

	/// he: 'חנות'
	String get store => 'חנות';

	/// he: 'תאריך'
	String get date => 'תאריך';

	/// he: 'סה״כ בקבלה'
	String get receiptTotal => 'סה״כ בקבלה';

	/// he: 'סה״כ מוצרים שנקלטו'
	String get itemsTotal => 'סה״כ מוצרים שנקלטו';

	/// he: 'מוצרים שנקלטו'
	String get captured => 'מוצרים שנקלטו';

	/// he: '$count מוצרים'
	String capturedCount({required Object count}) => '${count} מוצרים';

	/// he: 'לא הצלחנו לקלוט'
	String get unreadable => 'לא הצלחנו לקלוט';

	/// he: 'הערות על שורות שלא הצלחנו לקרוא. אפשר להוסיף אותן ידנית למטה.'
	String get unreadableHint => 'הערות על שורות שלא הצלחנו לקרוא. אפשר להוסיף אותן ידנית למטה.';

	/// he: 'הוספת מוצר'
	String get addLine => 'הוספת מוצר';

	/// he: 'שם המוצר'
	String get itemName => 'שם המוצר';

	/// he: 'מחיר ליחידה'
	String get price => 'מחיר ליחידה';

	/// he: 'כמות'
	String get quantity => 'כמות';

	/// he: 'הסרת שורה'
	String get removeLine => 'הסרת שורה';

	/// he: 'שיתוף המחירים עם הקהילה'
	String get shareToggle => 'שיתוף המחירים עם הקהילה';

	/// he: 'רק שמות מוצרים ומחירים. בלי החנות, התאריך או מי קנה.'
	String get shareHint => 'רק שמות מוצרים ומחירים. בלי החנות, התאריך או מי קנה.';

	/// he: 'שמירת המחירים'
	String get save => 'שמירת המחירים';

	/// he: '$count מחירים נשמרו'
	String saved({required Object count}) => '${count} מחירים נשמרו';

	/// he: '$count מחירים נשמרו ושותפו'
	String savedShared({required Object count}) => '${count} מחירים נשמרו ושותפו';

	/// he: '$count מחירים נשמרו. הגעת למכסת השיתוף היומית, ולכן הם לא שותפו'
	String savedShareQuota({required Object count}) => '${count} מחירים נשמרו. הגעת למכסת השיתוף היומית, ולכן הם לא שותפו';

	/// he: '$count מחירים נשמרו. השיתוף עם הקהילה נכשל'
	String savedShareFailed({required Object count}) => '${count} מחירים נשמרו. השיתוף עם הקהילה נכשל';

	/// he: 'קובץ ה-PDF גדול מדי. המגבלה היא 10MB.'
	String get pdfTooLarge => 'קובץ ה-PDF גדול מדי. המגבלה היא 10MB.';

	/// he: 'אין מוצרים לשמירה'
	String get nothingToSave => 'אין מוצרים לשמירה';

	/// he: 'משוער לפי נתוני עבר'
	String get estimated => 'משוער לפי נתוני עבר';

	/// he: 'עלות משוערת'
	String get estimatedTotal => 'עלות משוערת';

	/// he: 'אין נתונים'
	String get noData => 'אין נתונים';

	/// he: 'מהקבלה שלך'
	String get fromReceipt => 'מהקבלה שלך';

	/// he: 'ממוצע המשתמשים'
	String get fromCommunity => 'ממוצע המשתמשים';

	/// he: '$count פריטים בלי מחיר'
	String unpriced({required Object count}) => '${count} פריטים בלי מחיר';

	/// he: 'המחירים שלי'
	String get priceBook => 'המחירים שלי';

	/// he: 'עוד לא נסרקו קבלות. סרקו את הראשונה כדי לראות כמה עולה הקנייה.'
	String get priceBookEmpty => 'עוד לא נסרקו קבלות. סרקו את הראשונה כדי לראות כמה עולה הקנייה.';

	/// he: 'מחיקת מחיר'
	String get deleteRecord => 'מחיקת מחיר';

	/// he: 'הכניסו את הקבלה למלבן'
	String get cameraGuide => 'הכניסו את הקבלה למלבן';

	/// he: 'החזיקו יציב…'
	String get cameraHold => 'החזיקו יציב…';

	/// he: 'נקלט!'
	String get cameraCaptured => 'נקלט!';

	/// he: 'אין גישה למצלמה'
	String get cameraUnavailable => 'אין גישה למצלמה';

	/// he: 'ליח׳'
	String get perUnit => 'ליח׳';

	/// he: 'לק״ג'
	String get perKg => 'לק״ג';

	/// he: 'לליטר'
	String get perLiter => 'לליטר';

	/// he: 'מודפס: $name'
	String printedAs({required Object name}) => 'מודפס: ${name}';

	/// he: 'קבלות'
	String get receipts => 'קבלות';

	/// he: 'מחירים'
	String get prices => 'מחירים';

	/// he: 'מיון'
	String get sortBy => 'מיון';

	/// he: 'תאריך'
	String get sortDate => 'תאריך';

	/// he: 'חנות'
	String get sortStore => 'חנות';

	/// he: 'סכום'
	String get sortTotal => 'סכום';

	/// he: 'שם'
	String get sortName => 'שם';

	/// he: 'עוד אין קבלות שמורות'
	String get noReceipts => 'עוד אין קבלות שמורות';

	/// he: 'עוד אין מחירים שמורים'
	String get noPrices => 'עוד אין מחירים שמורים';

	/// he: 'מחיקת הקבלה'
	String get deleteReceipt => 'מחיקת הקבלה';

	/// he: 'הקבלה וכל המחירים שנקלטו ממנה יימחקו.'
	String get deleteReceiptBody => 'הקבלה וכל המחירים שנקלטו ממנה יימחקו.';

	/// he: 'הוספת מחיר'
	String get addPrice => 'הוספת מחיר';

	/// he: 'בלי קבלה: מחיר ששילמתם או שאתם יודעים'
	String get addPriceHint => 'בלי קבלה: מחיר ששילמתם או שאתם יודעים';

	/// he: 'הוזן ידנית'
	String get manualSource => 'הוזן ידנית';

	/// he: 'שולם לאחרונה'
	String get lastPaid => 'שולם לאחרונה';

	/// he: 'המחיר נשמר'
	String get priceSaved => 'המחיר נשמר';

	/// he: '$count מוצרים'
	String itemsInReceipt({required Object count}) => '${count} מוצרים';

	/// he: 'חיפוש מוצר'
	String get search => 'חיפוש מוצר';

	/// he: 'תמונת הקבלה'
	String get viewImage => 'תמונת הקבלה';

	/// he: 'לא נשמרה תמונה לקבלה הזו'
	String get noImage => 'לא נשמרה תמונה לקבלה הזו';

	/// he: 'קבלה מקובץ PDF'
	String get pdfFile => 'קבלה מקובץ PDF';

	/// he: 'סינון'
	String get filter => 'סינון';

	/// he: 'הכל'
	String get filterAll => 'הכל';

	/// he: 'כל התקופה'
	String get periodAll => 'כל התקופה';

	/// he: '30 יום'
	String get period30 => '30 יום';

	/// he: '90 יום'
	String get period90 => '90 יום';

	/// he: 'מקבלות'
	String get sourceReceipt => 'מקבלות';

	/// he: 'הוזנו ידנית'
	String get sourceManual => 'הוזנו ידנית';

	/// he: 'מחיקת המוצר'
	String get deleteProduct => 'מחיקת המוצר';

	/// he: 'כל המחירים שנשמרו למוצר הזה יימחקו.'
	String get deleteProductBody => 'כל המחירים שנשמרו למוצר הזה יימחקו.';

	/// he: 'בחירה מהמחירים שלי'
	String get pickFromPrices => 'בחירה מהמחירים שלי';

	/// he: 'המוצרים שלי'
	String get pickerTitle => 'המוצרים שלי';

	/// he: 'כבר קיים: $price'
	String existingPrice({required Object price}) => 'כבר קיים: ${price}';

	/// he: 'המחיר החדש'
	String get keepNew => 'המחיר החדש';

	/// he: 'המחיר הישן'
	String get keepOld => 'המחיר הישן';

	/// he: 'ממוצע'
	String get keepAverage => 'ממוצע';

	/// he: 'מחיקת הקבלה בלבד'
	String get deleteReceiptOnly => 'מחיקת הקבלה בלבד';

	/// he: 'המחירים שנקלטו ממנה נשארים'
	String get deleteReceiptOnlyHint => 'המחירים שנקלטו ממנה נשארים';

	/// he: 'מחיקת הקבלה והמחירים שלה'
	String get deleteReceiptAndPrices => 'מחיקת הקבלה והמחירים שלה';

	/// he: 'מחיקת כל המחירים'
	String get deleteAll => 'מחיקת כל המחירים';

	/// he: 'כל המחירים, הקבלות והבחירות יימחקו. אי אפשר לבטל.'
	String get deleteAllBody => 'כל המחירים, הקבלות והבחירות יימחקו. אי אפשר לבטל.';

	/// he: 'איזה מחיר להשתמש בו'
	String get pricingTitle => 'איזה מחיר להשתמש בו';

	/// he: 'האחרון'
	String get pricingLatest => 'האחרון';

	/// he: 'ממוצע של הכל'
	String get pricingAverage => 'ממוצע של הכל';

	/// he: 'לפי סופר'
	String get pricingStore => 'לפי סופר';

	/// he: 'קבלות נבחרות'
	String get pricingReceipts => 'קבלות נבחרות';

	/// he: 'בשימוש: $price'
	String pricingActive({required Object price}) => 'בשימוש: ${price}';

	/// he: 'היסטוריית מחירים'
	String get history => 'היסטוריית מחירים';

	/// he: 'ללא חנות'
	String get noStore => 'ללא חנות';

	/// he: 'הבחירה נשמרה'
	String get pricingSaved => 'הבחירה נשמרה';

	/// he: 'שינוי שם החנות'
	String get renameStore => 'שינוי שם החנות';

	/// he: 'שם החנות'
	String get storeName => 'שם החנות';

	/// he: 'כל החנויות'
	String get allStores => 'כל החנויות';

	/// he: 'החל סינון'
	String get applyFilters => 'החל סינון';

	/// he: 'ניקוי'
	String get clearFilters => 'ניקוי';
}

// Path: unit
class Translations$unit$he {
	Translations$unit$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'גרם'
	String get gram => 'גרם';

	/// he: 'ק"ג'
	String get kilogram => 'ק"ג';

	/// he: 'מ"ל'
	String get milliliter => 'מ"ל';

	/// he: 'ליטר'
	String get liter => 'ליטר';

	/// he: 'כפית'
	String get teaspoon => 'כפית';

	/// he: 'כף'
	String get tablespoon => 'כף';

	/// he: 'כוס'
	String get cup => 'כוס';

	/// he: 'יחידה'
	String get unit => 'יחידה';

	/// he: 'קורט'
	String get pinch => 'קורט';

	/// he: '—'
	String get unspecified => '—';
}

// Path: image
class Translations$image$he {
	Translations$image$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הוספת תמונה'
	String get add => 'הוספת תמונה';

	/// he: 'שינוי תמונה'
	String get change => 'שינוי תמונה';

	/// he: 'בחירה מהגלריה'
	String get gallery => 'בחירה מהגלריה';

	/// he: 'צילום תמונה'
	String get camera => 'צילום תמונה';

	/// he: 'הסרת התמונה'
	String get remove => 'הסרת התמונה';

	/// he: 'צור תמונה ב-AI'
	String get generate => 'צור תמונה ב-AI';

	/// he: 'יוצר תמונה… זה לוקח כמה שניות'
	String get generating => 'יוצר תמונה… זה לוקח כמה שניות';

	/// he: 'יצירת התמונה נכשלה, נסו שוב'
	String get generateFailed => 'יצירת התמונה נכשלה, נסו שוב';

	/// he: 'איזו כריכה ליצור?'
	String get coverTitle => 'איזו כריכה ליצור?';

	/// he: 'בחרו קטגוריה, כתבו משהו, או שניהם'
	String get coverHint => 'בחרו קטגוריה, כתבו משהו, או שניהם';

	/// he: 'טקסט חופשי, למשל: המבורגר'
	String get coverFreeText => 'טקסט חופשי, למשל: המבורגר';

	/// he: 'צריך לבחור קטגוריה או לכתוב משהו'
	String get coverRequired => 'צריך לבחור קטגוריה או לכתוב משהו';

	/// he: 'צור כריכה'
	String get coverGenerate => 'צור כריכה';

	/// he: 'ילדים'
	String get themeKids => 'ילדים';

	/// he: 'בריא'
	String get themeHealthy => 'בריא';

	/// he: 'שחיתות'
	String get themeIndulgent => 'שחיתות';

	/// he: 'מתוקים ואפייה'
	String get themeSweets => 'מתוקים ואפייה';

	/// he: 'בשרים וגריל'
	String get themeMeat => 'בשרים וגריל';

	/// he: 'טבעוני'
	String get themeVegan => 'טבעוני';

	/// he: 'חגים'
	String get themeHolidays => 'חגים';

	/// he: 'מהיר ופשוט'
	String get themeQuick => 'מהיר ופשוט';

	/// he: 'חיפוש תמונה בגוגל'
	String get webSearch => 'חיפוש תמונה בגוגל';

	/// he: 'חיפוש תמונה'
	String get webSearchTitle => 'חיפוש תמונה';

	/// he: 'מה לחפש? למשל: קובה סלק'
	String get webSearchHint => 'מה לחפש? למשל: קובה סלק';

	/// he: 'לא נמצאו תמונות, נסו ניסוח אחר'
	String get webSearchEmpty => 'לא נמצאו תמונות, נסו ניסוח אחר';

	/// he: 'החיפוש נכשל, נסו שוב'
	String get webSearchFailed => 'החיפוש נכשל, נסו שוב';

	/// he: 'הגעתם למכסת חיפושי התמונות להיום. נסו שוב מחר'
	String get webSearchQuota => 'הגעתם למכסת חיפושי התמונות להיום. נסו שוב מחר';

	/// he: 'חיפוש התמונות לא זמין כרגע'
	String get webSearchUnavailable => 'חיפוש התמונות לא זמין כרגע';

	/// he: 'אלה כל התוצאות'
	String get webSearchEnd => 'אלה כל התוצאות';

	/// he: 'לא הצלחנו להוריד את התמונה, נסו אחרת'
	String get webSearchDownloadFailed => 'לא הצלחנו להוריד את התמונה, נסו אחרת';
}

// Path: nav
class Translations$nav$he {
	Translations$nav$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ספרייה'
	String get library => 'ספרייה';

	/// he: 'מתכונים'
	String get recipes => 'מתכונים';

	/// he: 'תפריטים'
	String get mealPlan => 'תפריטים';

	/// he: 'קניות'
	String get groceries => 'קניות';

	/// he: 'הגדרות'
	String get settings => 'הגדרות';

	/// he: 'קהילה'
	String get community => 'קהילה';
}

// Path: update
class Translations$update$he {
	Translations$update$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'נדרש עדכון'
	String get forcedTitle => 'נדרש עדכון';

	/// he: 'הגרסה הזו של EasyPlate כבר לא נתמכת. עדכנו את האפליקציה כדי להמשיך.'
	String get forcedBody => 'הגרסה הזו של EasyPlate כבר לא נתמכת. עדכנו את האפליקציה כדי להמשיך.';

	/// he: 'יש גרסה חדשה'
	String get optionalTitle => 'יש גרסה חדשה';

	/// he: 'עדכנו כדי לקבל את השיפורים האחרונים.'
	String get optionalBody => 'עדכנו כדי לקבל את השיפורים האחרונים.';

	/// he: 'עדכון עכשיו'
	String get updateNow => 'עדכון עכשיו';

	/// he: 'דלג'
	String get later => 'דלג';
}

// Path: ads
class Translations$ads$he {
	Translations$ads$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מודעה'
	String get badge => 'מודעה';

	/// he: '(one) {נשאר לך מתכון חופשי אחד להיום} (other) {נשארו לך $count מתכונים חופשיים להיום}'
	String freeViewsLeft({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(count,
		one: 'נשאר לך מתכון חופשי אחד להיום',
		other: 'נשארו לך ${count} מתכונים חופשיים להיום',
	);

	/// he: '(one) {נותרה פתיחה אחת עם סרטון קצר להיום} (other) {נותרו $count פתיחות עם סרטון קצר להיום}'
	String rewardedViewsLeft({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(count,
		one: 'נותרה פתיחה אחת עם סרטון קצר להיום',
		other: 'נותרו ${count} פתיחות עם סרטון קצר להיום',
	);

	/// he: 'הגעת למכסה היומית של מתכונים משותפים. המכסה תתאפס מחר!'
	String get sharedQuotaReached => 'הגעת למכסה היומית של מתכונים משותפים. המכסה תתאפס מחר!';

	/// he: 'פתיחת מתכון משותף'
	String get unlockRecipeTitle => 'פתיחת מתכון משותף';

	/// he: 'צפה בסרטון קצר כדי לפתוח מתכון זה (נשארו עוד $count להיום)'
	String unlockRecipeMessage({required Object count}) => 'צפה בסרטון קצר כדי לפתוח מתכון זה (נשארו עוד ${count} להיום)';

	/// he: 'נשארו לך $remaining/$total חילוצי AI להיום'
	String aiQuotaLeft({required Object remaining, required Object total}) => 'נשארו לך ${remaining}/${total} חילוצי AI להיום';

	/// he: 'הגעת למכסה היומית של חילוצי AI. האפשרות תיפתח מחר!'
	String get aiQuotaReached => 'הגעת למכסה היומית של חילוצי AI. האפשרות תיפתח מחר!';

	/// he: 'השבוע: $remaining/$total'
	String aiQuotaWeekLeft({required Object remaining, required Object total}) => 'השבוע: ${remaining}/${total}';

	/// he: 'הגעת למכסה השבועית של $n חילוצי AI. היא מתחדשת ביום ראשון. בפרימיום אין מכסה שבועית.'
	String aiWeeklyQuotaReached({required Object n}) => 'הגעת למכסה השבועית של ${n} חילוצי AI. היא מתחדשת ביום ראשון. בפרימיום אין מכסה שבועית.';

	/// he: 'חילוץ מקישור דורש צפייה בסרטון קצר'
	String get aiLockedHint => 'חילוץ מקישור דורש צפייה בסרטון קצר';

	/// he: 'חילוץ מתכון עם AI'
	String get unlockAiTitle => 'חילוץ מתכון עם AI';

	/// he: 'צפה בסרטון קצר כדי לחלץ את המתכון מהקישור (נשארו עוד $count להיום)'
	String unlockAiMessage({required Object count}) => 'צפה בסרטון קצר כדי לחלץ את המתכון מהקישור (נשארו עוד ${count} להיום)';

	/// he: 'צפייה בסרטון'
	String get watchVideo => 'צפייה בסרטון';

	/// he: 'צפייה בסרטון וניתוח'
	String get parseWithVideo => 'צפייה בסרטון וניתוח';

	/// he: 'נחסם להיום'
	String get blockedForToday => 'נחסם להיום';

	/// he: 'טוען סרטון...'
	String get loadingVideo => 'טוען סרטון...';

	/// he: 'הסרטון לא הושלם, המתכון נשאר נעול'
	String get videoNotCompleted => 'הסרטון לא הושלם, המתכון נשאר נעול';

	/// he: 'אין סרטון זמין כרגע, נסו שוב בעוד רגע'
	String get videoUnavailable => 'אין סרטון זמין כרגע, נסו שוב בעוד רגע';
}

// Path: premium
class Translations$premium$he {
	Translations$premium$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'איזי-פלייט פרימיום'
	String get title => 'איזי-פלייט פרימיום';

	/// he: 'בלי מודעות, יותר AI'
	String get headline => 'בלי מודעות, יותר AI';

	/// he: 'כל מה שאיזי-פלייט יודעת לעשות, עם הרבה יותר AI בכל יום.'
	String get subtitle => 'כל מה שאיזי-פלייט יודעת לעשות, עם הרבה יותר AI בכל יום.';

	/// he: 'בלי מודעות בפידים של הקהילה'
	String get benefitNoAds => 'בלי מודעות בפידים של הקהילה';

	/// he: 'מתכונים משותפים ללא הגבלה יומית'
	String get benefitShared => 'מתכונים משותפים ללא הגבלה יומית';

	/// he: 'חילוץ מתכונים עם AI מכל קישור, עד $count ביום'
	String benefitAi({required Object count}) => 'חילוץ מתכונים עם AI מכל קישור, עד ${count} ביום';

	/// he: 'שבועי'
	String get periodWeekly => 'שבועי';

	/// he: 'חודשי'
	String get periodMonthly => 'חודשי';

	/// he: 'דו-חודשי'
	String get periodTwoMonth => 'דו-חודשי';

	/// he: 'רבעוני'
	String get periodThreeMonth => 'רבעוני';

	/// he: 'חצי-שנתי'
	String get periodSixMonth => 'חצי-שנתי';

	/// he: 'שנתי'
	String get periodAnnual => 'שנתי';

	/// he: 'לכל החיים'
	String get periodLifetime => 'לכל החיים';

	/// he: 'הכי משתלם'
	String get bestValue => 'הכי משתלם';

	/// he: 'הרשמה למנוי ב-$price'
	String subscribeFor({required Object price}) => 'הרשמה למנוי ב-${price}';

	/// he: 'רכישה ב-$price'
	String buyFor({required Object price}) => 'רכישה ב-${price}';

	/// he: 'שחזור רכישות'
	String get restore => 'שחזור רכישות';

	/// he: 'המנוי שוחזר בהצלחה'
	String get restored => 'המנוי שוחזר בהצלחה';

	/// he: 'לא נמצאו רכישות לשחזור'
	String get nothingToRestore => 'לא נמצאו רכישות לשחזור';

	/// he: 'פרימיום פעיל'
	String get activeTitle => 'פרימיום פעיל';

	/// he: 'תודה! המודעות והמכסות היומיות כבויות בחשבון הזה.'
	String get activeBody => 'תודה! המודעות והמכסות היומיות כבויות בחשבון הזה.';

	/// he: 'ניהול המנוי'
	String get manage => 'ניהול המנוי';

	/// he: 'ביטול המנוי'
	String get cancel => 'ביטול המנוי';

	/// he: 'הביטול מפסיק את החידוש האוטומטי. הפרימיום נשאר פעיל עד סוף התקופה ששולמה, ללא החזר כספי.'
	String get cancelNote => 'הביטול מפסיק את החידוש האוטומטי. הפרימיום נשאר פעיל עד סוף התקופה ששולמה, ללא החזר כספי.';

	/// he: 'המנוי אינו זמין כרגע. נסו שוב מאוחר יותר.'
	String get unavailable => 'המנוי אינו זמין כרגע. נסו שוב מאוחר יותר.';

	/// he: 'הרכישה לא הושלמה'
	String get purchaseFailed => 'הרכישה לא הושלמה';

	/// he: 'ברוכים הבאים לפרימיום!'
	String get purchased => 'ברוכים הבאים לפרימיום!';

	/// he: 'המנוי מתחדש אוטומטית בסוף כל תקופה, אלא אם בוטל לפחות 24 שעות לפני סיומה. החיוב מתבצע דרך חשבון החנות שלך, וניתן לנהל או לבטל אותו בהגדרות החנות.'
	String get legal => 'המנוי מתחדש אוטומטית בסוף כל תקופה, אלא אם בוטל לפחות 24 שעות לפני סיומה. החיוב מתבצע דרך חשבון החנות שלך, וניתן לנהל או לבטל אותו בהגדרות החנות.';

	/// he: 'תנאי שימוש'
	String get terms => 'תנאי שימוש';

	/// he: 'מדיניות פרטיות'
	String get privacy => 'מדיניות פרטיות';

	/// he: 'מתחילים ב-$price'
	String startFor({required Object price}) => 'מתחילים ב-${price}';

	/// he: 'מתחילים בחינם'
	String get startFree => 'מתחילים בחינם';

	/// he: 'חינם'
	String get free => 'חינם';

	/// he: '(one) {ליום הראשון} (other) {ל-$n הימים הראשונים}'
	String introDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'ליום הראשון',
		other: 'ל-${n} הימים הראשונים',
	);

	/// he: '(one) {לשבוע הראשון} (other) {ל-$n השבועות הראשונים}'
	String introWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'לשבוע הראשון',
		other: 'ל-${n} השבועות הראשונים',
	);

	/// he: '(one) {לחודש הראשון} (other) {ל-$n החודשים הראשונים}'
	String introMonths({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'לחודש הראשון',
		other: 'ל-${n} החודשים הראשונים',
	);

	/// he: '(one) {לשנה הראשונה} (other) {ל-$n השנים הראשונות}'
	String introYears({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'לשנה הראשונה',
		other: 'ל-${n} השנים הראשונות',
	);

	/// he: '$price $span, ולאחר מכן $then. המחיר מתעדכן אוטומטית.'
	String introPaidTerms({required Object price, required Object span, required Object then}) => '${price} ${span}, ולאחר מכן ${then}. המחיר מתעדכן אוטומטית.';

	/// he: 'חינם $span, ולאחר מכן $then. החיוב מתחיל אוטומטית.'
	String introFreeTerms({required Object span, required Object then}) => 'חינם ${span}, ולאחר מכן ${then}. החיוב מתחיל אוטומטית.';

	/// he: 'יש לי קוד קופון'
	String get redeem => 'יש לי קוד קופון';

	/// he: 'קוד קופון'
	String get redeemTitle => 'קוד קופון';

	/// he: 'הקלידו את הקוד שקיבלתם'
	String get redeemHint => 'הקלידו את הקוד שקיבלתם';

	/// he: 'מימוש בחנות'
	String get redeemConfirm => 'מימוש בחנות';

	/// he: 'לשבוע'
	String get perWeekly => 'לשבוע';

	/// he: 'לחודש'
	String get perMonthly => 'לחודש';

	/// he: 'לחודשיים'
	String get perTwoMonth => 'לחודשיים';

	/// he: 'ל-3 חודשים'
	String get perThreeMonth => 'ל-3 חודשים';

	/// he: 'ל-6 חודשים'
	String get perSixMonth => 'ל-6 חודשים';

	/// he: 'לשנה'
	String get perAnnual => 'לשנה';

	/// he: 'Pro'
	String get tierPro => 'Pro';

	/// he: 'Pro Duo'
	String get tierDuo => 'Pro Duo';

	/// he: 'Pro Family'
	String get tierFamily => 'Pro Family';

	/// he: 'חשבון אחד'
	String get tierProHint => 'חשבון אחד';

	/// he: '2 חשבונות, הכל משתקף'
	String get tierDuoHint => '2 חשבונות, הכל משתקף';

	/// he: 'עד 6 חשבונות, הכל משתקף'
	String get tierFamilyHint => 'עד 6 חשבונות, הכל משתקף';

	/// he: 'חשבון משותף ל-$n אנשים: מתכונים, תפריטים ורשימות מסונכרנים'
	String benefitHousehold({required Object n}) => 'חשבון משותף ל-${n} אנשים: מתכונים, תפריטים ורשימות מסונכרנים';

	/// he: 'מעבר בין חבילות'
	String get switchTitle => 'מעבר בין חבילות';

	/// he: 'אפשר לעבור לחבילה אחרת בכל רגע. המעבר נכנס לתוקף מיד, והזמן שנשאר בחבילה הנוכחית מזוכה.'
	String get switchHint => 'אפשר לעבור לחבילה אחרת בכל רגע. המעבר נכנס לתוקף מיד, והזמן שנשאר בחבילה הנוכחית מזוכה.';

	/// he: 'החבילה שלך מגיעה ממשק הבית. רק מי שמשלם על משק הבית יכול להחליף אותה.'
	String get switchInherited => 'החבילה שלך מגיעה ממשק הבית. רק מי שמשלם על משק הבית יכול להחליף אותה.';

	/// he: 'החבילה שלך'
	String get currentPlan => 'החבילה שלך';

	/// he: 'מעבר לחבילה ב-$price'
	String switchTo({required Object price}) => 'מעבר לחבילה ב-${price}';

	/// he: 'החבילה הוחלפה'
	String get switched => 'החבילה הוחלפה';

	/// he: 'שדרוג וניהול המנוי באתר'
	String get webRow => 'שדרוג וניהול המנוי באתר';

	/// he: 'בכרטיס אשראי, Apple Pay או Google Pay, בלי עמלת חנות'
	String get webRowHint => 'בכרטיס אשראי, Apple Pay או Google Pay, בלי עמלת חנות';

	/// he: 'המנוי שלך נרכש באתר'
	String get webManagedTitle => 'המנוי שלך נרכש באתר';

	/// he: 'שינוי חבילה, ביטול או עדכון אמצעי תשלום נעשים בחשבון שלך באתר.'
	String get webManagedBody => 'שינוי חבילה, ביטול או עדכון אמצעי תשלום נעשים בחשבון שלך באתר.';

	/// he: 'החבילה שלך נקנתה בחנות האפליקציות של מכשיר אחר (App Store או Google Play). החלפה או ביטול נעשים שם.'
	String get otherStoreBody => 'החבילה שלך נקנתה בחנות האפליקציות של מכשיר אחר (App Store או Google Play). החלפה או ביטול נעשים שם.';

	/// he: 'התשלום ממתין לאישור. הפרימיום יופעל אוטומטית כשהתשלום יעבור, אין צורך לקנות שוב.'
	String get paymentPending => 'התשלום ממתין לאישור. הפרימיום יופעל אוטומטית כשהתשלום יעבור, אין צורך לקנות שוב.';

	/// he: 'פתיחת האתר'
	String get webOpen => 'פתיחת האתר';

	/// he: 'לא הצלחנו לפתוח את האתר. נסו שוב.'
	String get webLinkFailed => 'לא הצלחנו לפתוח את האתר. נסו שוב.';
}

// Path: upsell
class Translations$upsell$he {
	Translations$upsell$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הצעות פרימיום'
	String get channelName => 'הצעות פרימיום';

	/// he: 'ניסיון חינם של פרימיום מחכה לך'
	String get nudge1Title => 'ניסיון חינם של פרימיום מחכה לך';

	/// he: 'בלי פרסומות, יותר ניתוחי AI בכל יום וכל הכלים הנעולים. ביטול בכל רגע.'
	String get nudge1Body => 'בלי פרסומות, יותר ניתוחי AI בכל יום וכל הכלים הנעולים. ביטול בכל רגע.';

	/// he: 'מה מבשלים השבוע?'
	String get nudge3Title => 'מה מבשלים השבוע?';

	/// he: 'עם פרימיום מוסיפים מתכון מכל קישור, סרטון או קובץ, בלי לחכות לסרטון פרסומת. נסו בחינם.'
	String get nudge3Body => 'עם פרימיום מוסיפים מתכון מכל קישור, סרטון או קובץ, בלי לחכות לסרטון פרסומת. נסו בחינם.';

	/// he: 'הניסיון החינמי עדיין פתוח'
	String get nudge5Title => 'הניסיון החינמי עדיין פתוח';

	/// he: 'אפשר לנסות את פרימיום בחינם, בלי התחייבות. ביטול בלחיצה בהגדרות החנות.'
	String get nudge5Body => 'אפשר לנסות את פרימיום בחינם, בלי התחייבות. ביטול בלחיצה בהגדרות החנות.';

	/// he: 'עוד מתלבטים?'
	String get abandonedTitle => 'עוד מתלבטים?';

	/// he: 'פרימיום עדיין מחכה לך: בלי פרסומות ויותר AI בכל יום. אפשר לבטל בכל רגע בהגדרות החנות.'
	String get abandonedBody => 'פרימיום עדיין מחכה לך: בלי פרסומות ויותר AI בכל יום. אפשר לבטל בכל רגע בהגדרות החנות.';

	/// he: 'פרימיום: בלי סרטונים ובלי לחכות'
	String get quotaPremium => 'פרימיום: בלי סרטונים ובלי לחכות';

	/// he: 'נגמרה המכסה להיום'
	String get quotaSpentTitle => 'נגמרה המכסה להיום';

	/// he: 'בפרימיום יש יותר בכל יום, בלי סרטונים ובלי פרסומות.'
	String get quotaSpentPitch => 'בפרימיום יש יותר בכל יום, בלי סרטונים ובלי פרסומות.';

	/// he: 'לנסות פרימיום'
	String get quotaSpentConfirm => 'לנסות פרימיום';

	/// he: 'לא עכשיו'
	String get notNow => 'לא עכשיו';

	/// he: 'לראות את פרימיום'
	String get seePlans => 'לראות את פרימיום';

	/// he: 'לנסות בחינם'
	String get tryFree => 'לנסות בחינם';

	/// he: '(one) {לנסות יום אחד בחינם} (other) {לנסות $n ימים בחינם}'
	String tryFreeDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n,
		one: 'לנסות יום אחד בחינם',
		other: 'לנסות ${n} ימים בחינם',
	);

	/// he: 'כבר $n מתכונים שמורים!'
	String momentTitle({required Object n}) => 'כבר ${n} מתכונים שמורים!';

	/// he: 'בפרימיום: עד $count ניתוחי AI ביום בלי סרטונים, בלי פרסומות, וכל הכלים שנעולים בחשבון חינמי.'
	String momentBody({required Object count}) => 'בפרימיום: עד ${count} ניתוחי AI ביום בלי סרטונים, בלי פרסומות, וכל הכלים שנעולים בחשבון חינמי.';

	/// he: 'מבשלים יותר, מחפשים פחות'
	String get headlineB => 'מבשלים יותר, מחפשים פחות';

	/// he: 'המטבח שלך, ברמה הבאה'
	String get headlineC => 'המטבח שלך, ברמה הבאה';

	/// he: 'חינם'
	String get colFree => 'חינם';

	/// he: 'פרימיום'
	String get colPremium => 'פרימיום';

	/// he: 'ניתוחי AI של מתכונים'
	String get rowAi => 'ניתוחי AI של מתכונים';

	/// he: '$n ביום, עם סרטון'
	String perDayWithVideo({required Object n}) => '${n} ביום, עם סרטון';

	/// he: '$n ביום, עד $w בשבוע, עם סרטון'
	String perDayAndWeekWithVideo({required Object n, required Object w}) => '${n} ביום, עד ${w} בשבוע, עם סרטון';

	/// he: 'עד $n ביום'
	String perDay({required Object n}) => 'עד ${n} ביום';

	/// he: '—'
	String get none => '—';

	/// he: 'פרסומות'
	String get rowAds => 'פרסומות';

	/// he: 'יש'
	String get adsYes => 'יש';

	/// he: 'אין'
	String get adsNo => 'אין';

	/// he: 'מתכונים מהקהילה'
	String get rowShared => 'מתכונים מהקהילה';

	/// he: '$n ביום + $m עם סרטון'
	String sharedFree({required Object n, required Object m}) => '${n} ביום + ${m} עם סרטון';

	/// he: 'בלי הגבלה יומית'
	String get noDailyLimit => 'בלי הגבלה יומית';

	/// he: 'בלי התחייבות. ביטול בכל רגע בהגדרות החנות.'
	String get cancelAnytime => 'בלי התחייבות. ביטול בכל רגע בהגדרות החנות.';

	/// he: 'המשך בחינם'
	String get continueFree => 'המשך בחינם';
}

// Path: walkthrough
class Translations$walkthrough$he {
	Translations$walkthrough$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הדרכה'
	String get title => 'הדרכה';

	/// he: 'הפעל הדרכה'
	String get start => 'הפעל הדרכה';

	/// he: 'סיור מודרך בכל הפעולות באפליקציה, צעד אחר צעד'
	String get startHint => 'סיור מודרך בכל הפעולות באפליקציה, צעד אחר צעד';

	/// he: 'התחל הדרכה מלאה'
	String get startFull => 'התחל הדרכה מלאה';

	/// he: 'הצג הנחיה ממוקדת'
	String get focused => 'הצג הנחיה ממוקדת';

	/// he: 'הבא'
	String get next => 'הבא';

	/// he: 'סיום'
	String get finish => 'סיום';

	/// he: 'דלג על שלב'
	String get skipStep => 'דלג על שלב';

	/// he: 'סגור הדרכה'
	String get close => 'סגור הדרכה';

	/// he: 'שלב $current מתוך $total'
	String stepOf({required Object current, required Object total}) => 'שלב ${current} מתוך ${total}';

	/// he: 'לחצו על האזור המודגש, או על ״הבא״'
	String get tapHint => 'לחצו על האזור המודגש, או על ״הבא״';

	/// he: 'מדריך EasyPlate'
	String get bookTitle => 'מדריך EasyPlate';

	/// he: 'כל מה שאפשר לעשות באפליקציה, פרק אחר פרק. הדוגמאות בספר לא נשמרות; בסיור החי עושים את הפעולות באמת, עם שדות שכבר מולאו.'
	String get bookSubtitle => 'כל מה שאפשר לעשות באפליקציה, פרק אחר פרק. הדוגמאות בספר לא נשמרות; בסיור החי עושים את הפעולות באמת, עם שדות שכבר מולאו.';

	/// he: 'תוכן עניינים'
	String get contents => 'תוכן עניינים';

	/// he: 'פרק $number'
	String chapter({required Object number}) => 'פרק ${number}';

	/// he: 'לתוכן העניינים'
	String get backToContents => 'לתוכן העניינים';

	/// he: 'השלבים'
	String get stepsTitle => 'השלבים';

	/// he: 'ברוכים הבאים ל-EasyPlate'
	String get welcomeTitle => 'ברוכים הבאים ל-EasyPlate';

	/// he: 'נעבור יחד על הפעולות העיקריות ונעשה אותן באמת: השדות כבר מולאו בשבילכם. אפשר לדלג על כל שלב, או לסגור ולהפעיל שוב ממסך התמיכה.'
	String get welcomeBody => 'נעבור יחד על הפעולות העיקריות ונעשה אותן באמת: השדות כבר מולאו בשבילכם. אפשר לדלג על כל שלב, או לסגור ולהפעיל שוב ממסך התמיכה.';

	late final Translations$walkthrough$topics$he topics = Translations$walkthrough$topics$he.internal(_root);
	late final Translations$walkthrough$demo$he demo = Translations$walkthrough$demo$he.internal(_root);

	/// he: 'מתכונים לדוגמה'
	String get demoRecipes => 'מתכונים לדוגמה';

	/// he: 'כך נראים מתכונים באפליקציה. לחצו על מתכון כדי לראות את העמוד המלא: זמנים, נושאים, אלרגנים, מצרכים ושלבים.'
	String get demoRecipesHint => 'כך נראים מתכונים באפליקציה. לחצו על מתכון כדי לראות את העמוד המלא: זמנים, נושאים, אלרגנים, מצרכים ושלבים.';

	/// he: 'ספרים לדוגמה'
	String get demoBooks => 'ספרים לדוגמה';

	/// he: 'כך נראה ספר מתכונים. לחצו על ספר כדי לפתוח אותו, לדפדף בין העמודים ולקפוץ מתוכן העניינים.'
	String get demoBooksHint => 'כך נראה ספר מתכונים. לחצו על ספר כדי לפתוח אותו, לדפדף בין העמודים ולקפוץ מתוכן העניינים.';

	/// he: 'דוגמה בלבד, לא נשמר'
	String get demoOnly => 'דוגמה בלבד, לא נשמר';
}

// Path: whatsNew
class Translations$whatsNew$he {
	Translations$whatsNew$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מה חדש ב-EasyPlate'
	String get title => 'מה חדש ב-EasyPlate';

	/// he: '$current מתוך $total'
	String pageOf({required Object current, required Object total}) => '${current} מתוך ${total}';

	/// he: 'גרסה $version'
	String releasedIn({required Object version}) => 'גרסה ${version}';

	/// he: 'הבא'
	String get next => 'הבא';

	/// he: 'הבנתי'
	String get gotIt => 'הבנתי';

	/// he: 'לנסות'
	String get tryIt => 'לנסות';

	/// he: 'סגירה'
	String get close => 'סגירה';

	/// he: 'פרימיום'
	String get premiumTag => 'פרימיום';

	/// he: 'מה חדש'
	String get supportTitle => 'מה חדש';

	/// he: 'החידושים של הגרסה האחרונה, עמוד אחרי עמוד'
	String get supportHint => 'החידושים של הגרסה האחרונה, עמוד אחרי עמוד';

	/// he: 'עדיין אין חידושים לגרסה הזו'
	String get nothingYet => 'עדיין אין חידושים לגרסה הזו';
}

// Path: feedback
class Translations$feedback$he {
	Translations$feedback$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פנייה לתמיכה'
	String get title => 'פנייה לתמיכה';

	/// he: 'תקלה, רעיון או שאלה? בחרו סיבה, כתבו לנו, ונענה כאן בצ'אט.'
	String get subtitle => 'תקלה, רעיון או שאלה? בחרו סיבה, כתבו לנו, ונענה כאן בצ\'אט.';

	/// he: 'סיבת הפנייה'
	String get reasonLabel => 'סיבת הפנייה';

	/// he: 'בחרו סיבה…'
	String get reasonHint => 'בחרו סיבה…';

	late final Translations$feedback$reasons$he reasons = Translations$feedback$reasons$he.internal(_root);

	/// he: 'תוכן ההודעה'
	String get messageLabel => 'תוכן ההודעה';

	/// he: 'ספרו לנו מה קרה או מה הייתם רוצים…'
	String get messageHint => 'ספרו לנו מה קרה או מה הייתם רוצים…';

	/// he: 'שליחה'
	String get send => 'שליחה';

	/// he: 'תודה! הפנייה נשלחה, נענה בהקדם.'
	String get sent => 'תודה! הפנייה נשלחה, נענה בהקדם.';

	/// he: 'השליחה נכשלה, נסו שוב מאוחר יותר'
	String get failed => 'השליחה נכשלה, נסו שוב מאוחר יותר';

	/// he: 'הפניות שלי'
	String get myConversations => 'הפניות שלי';

	/// he: 'עדיין אין פניות'
	String get noConversations => 'עדיין אין פניות';

	/// he: 'שיחה עם התמיכה'
	String get chatTitle => 'שיחה עם התמיכה';

	/// he: 'צוות EasyPlate'
	String get team => 'צוות EasyPlate';

	/// he: 'אתם'
	String get you => 'אתם';

	/// he: 'כתבו תשובה…'
	String get replyHint => 'כתבו תשובה…';

	/// he: 'קיבלנו את הפנייה, נחזור אליכם כאן.'
	String get waitingForReply => 'קיבלנו את הפנייה, נחזור אליכם כאן.';

	/// he: 'דרך שפי'
	String get viaShefi => 'דרך שפי';

	/// he: 'פרטי הפנייה'
	String get details => 'פרטי הפנייה';

	/// he: 'הפנייה הזו כבר לא קיימת'
	String get conversationGone => 'הפנייה הזו כבר לא קיימת';

	/// he: 'ניהול פניות'
	String get admin => 'ניהול פניות';

	/// he: 'הכל'
	String get all => 'הכל';

	/// he: 'תקלות'
	String get bugs => 'תקלות';

	/// he: 'הצעות'
	String get suggestions => 'הצעות';

	/// he: 'אין פניות עדיין'
	String get none => 'אין פניות עדיין';

	/// he: 'גרסה $version'
	String version({required Object version}) => 'גרסה ${version}';

	/// he: 'המסך הזה זמין למנהל בלבד'
	String get notAllowed => 'המסך הזה זמין למנהל בלבד';

	/// he: 'המשתמש · $date'
	String userWrote({required Object date}) => 'המשתמש · ${date}';

	/// he: 'תקלה (באג)'
	String get bug => 'תקלה (באג)';

	/// he: 'הצעה לשיפור'
	String get suggestion => 'הצעה לשיפור';

	/// he: 'הפנייה נסגרה על ידי הצוות. אפשר לקרוא אותה, אבל לא לכתוב בה. לפנייה חדשה, פתחו שיחה חדשה.'
	String get closedNotice => 'הפנייה נסגרה על ידי הצוות. אפשר לקרוא אותה, אבל לא לכתוב בה. לפנייה חדשה, פתחו שיחה חדשה.';

	/// he: 'השיחה הזו מלאה. פתחו שיחה חדשה כדי להמשיך לכתוב.'
	String get threadFull => 'השיחה הזו מלאה. פתחו שיחה חדשה כדי להמשיך לכתוב.';

	/// he: 'פניות סגורות ($n)'
	String closedConversations({required Object n}) => 'פניות סגורות (${n})';

	/// he: 'אין פניות פתוחות'
	String get noOpenConversations => 'אין פניות פתוחות';

	/// he: 'סגורה'
	String get closedTag => 'סגורה';

	/// he: 'הגעת למכסת פניות התמיכה החדשות להיום. אפשר לנסות שוב מחר, או לכתוב בפנייה שכבר פתוחה.'
	String get dailyLimit => 'הגעת למכסת פניות התמיכה החדשות להיום. אפשר לנסות שוב מחר, או לכתוב בפנייה שכבר פתוחה.';
}

// Path: adminBilling
class Translations$adminBilling$he {
	Translations$adminBilling$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'משתמשים'
	String get title => 'משתמשים';

	/// he: 'הכל'
	String get all => 'הכל';

	/// he: 'משלמים'
	String get paying => 'משלמים';

	/// he: 'בעיות'
	String get problems => 'בעיות';

	/// he: 'חיפוש לפי שם, מייל, טלפון או uid'
	String get searchHint => 'חיפוש לפי שם, מייל, טלפון או uid';

	/// he: 'אין חשבונות להצגה'
	String get none => 'אין חשבונות להצגה';

	/// he: 'פרימיום'
	String get premium => 'פרימיום';

	/// he: 'חינמי'
	String get free => 'חינמי';

	/// he: 'עד $date'
	String untilDate({required Object date}) => 'עד ${date}';

	/// he: 'הוגדר ידנית'
	String get adminLocked => 'הוגדר ידנית';

	/// he: 'מ-RevenueCat'
	String get viaRevenueCat => 'מ-RevenueCat';

	/// he: 'Sandbox'
	String get sandbox => 'Sandbox';

	/// he: '$type · $date'
	String lastEvent({required Object type, required Object date}) => '${type} · ${date}';

	/// he: 'מוצר: $id'
	String product({required Object id}) => 'מוצר: ${id}';

	/// he: '$count אירועים'
	String eventsCount({required Object count}) => '${count} אירועים';

	/// he: 'תן פרימיום'
	String get grant => 'תן פרימיום';

	/// he: 'בטל פרימיום'
	String get revoke => 'בטל פרימיום';

	/// he: 'החזר ל-RevenueCat'
	String get release => 'החזר ל-RevenueCat';

	/// he: 'הוגדר ידנית: האירוע הבא מ-RevenueCat לא ישנה את החשבון עד השחרור.'
	String get releaseHint => 'הוגדר ידנית: האירוע הבא מ-RevenueCat לא ישנה את החשבון עד השחרור.';

	/// he: 'ניתן פרימיום'
	String get granted => 'ניתן פרימיום';

	/// he: 'הפרימיום בוטל'
	String get revoked => 'הפרימיום בוטל';

	/// he: 'החשבון חזר לשליטת RevenueCat'
	String get released => 'החשבון חזר לשליטת RevenueCat';

	/// he: 'לבטל את הפרימיום של $name?'
	String revokeConfirm({required Object name}) => 'לבטל את הפרימיום של ${name}?';

	/// he: 'שילם, אבל החשבון לא פרימיום'
	String get problemPaidNotPremium => 'שילם, אבל החשבון לא פרימיום';

	/// he: 'הגיעה רכישה בלי ה-entitlement (המוצר לא מחובר ב-RevenueCat)'
	String get problemNoEntitlement => 'הגיעה רכישה בלי ה-entitlement (המוצר לא מחובר ב-RevenueCat)';

	/// he: 'רכישות בלי חשבון'
	String get orphanTitle => 'רכישות בלי חשבון';

	/// he: 'קבלות שהגיעו תחת מזהה אנונימי של RevenueCat, בלי משתמש לפתוח לו'
	String get orphanBody => 'קבלות שהגיעו תחת מזהה אנונימי של RevenueCat, בלי משתמש לפתוח לו';

	/// he: '$premium פרימיום · $problems בעיות · $total חשבונות'
	String summary({required Object premium, required Object problems, required Object total}) => '${premium} פרימיום · ${problems} בעיות · ${total} חשבונות';

	/// he: 'בלי entitlement'
	String get noEntitlementTag => 'בלי entitlement';
}

// Path: adminDashboard
class Translations$adminDashboard$he {
	Translations$adminDashboard$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'לוח בקרה'
	String get title => 'לוח בקרה';

	/// he: 'סקירה'
	String get tabDashboard => 'סקירה';

	/// he: 'משתמשים'
	String get tabSubscriptions => 'משתמשים';

	/// he: 'פניות'
	String get tabTickets => 'פניות';

	/// he: 'היום'
	String get rangeToday => 'היום';

	/// he: '30 יום'
	String get rangeMonth => '30 יום';

	/// he: 'הכל'
	String get rangeAll => 'הכל';

	/// he: 'עלות AI'
	String get aiCost => 'עלות AI';

	/// he: 'טוקנים × מחירון'
	String get aiCostHint => 'טוקנים × מחירון';

	/// he: 'הכנסות'
	String get revenue => 'הכנסות';

	/// he: 'אין תשלומים בטווח'
	String get revenueNone => 'אין תשלומים בטווח';

	/// he: '$count תשלומי sandbox לא נספרו'
	String sandboxNote({required Object count}) => '${count} תשלומי sandbox לא נספרו';

	/// he: '$count תשלומים'
	String paymentsCount({required Object count}) => '${count} תשלומים';

	/// he: 'קריאות AI'
	String get aiCalls => 'קריאות AI';

	/// he: '$count מהמטמון (חינם)'
	String cacheSaved({required Object count}) => '${count} מהמטמון (חינם)';

	/// he: '$count שגיאות'
	String errorsCount({required Object count}) => '${count} שגיאות';

	/// he: 'טוקנים'
	String get tokens => 'טוקנים';

	/// he: 'קלט $input · פלט $output'
	String tokensHint({required Object input, required Object output}) => 'קלט ${input} · פלט ${output}';

	/// he: 'משתמשים סה"כ'
	String get usersTotal => 'משתמשים סה"כ';

	/// he: '$count חדשים בטווח'
	String newUsers({required Object count}) => '${count} חדשים בטווח';

	/// he: '$count חסומים'
	String disabledCount({required Object count}) => '${count} חסומים';

	/// he: 'משלמים'
	String get premiumUsers => 'משלמים';

	/// he: '$count חינמיים'
	String freeCount({required Object count}) => '${count} חינמיים';

	/// he: 'חינמיים'
	String get freeUsers => 'חינמיים';

	/// he: 'משתמשי AI פעילים'
	String get activeUsers => 'משתמשי AI פעילים';

	/// he: 'עלות למשתמש פעיל'
	String get costPerUser => 'עלות למשתמש פעיל';

	/// he: 'פניות'
	String get tickets => 'פניות';

	/// he: '$count חדשות'
	String unreadCount({required Object count}) => '${count} חדשות';

	/// he: 'עלות AI לפי יום'
	String get chartCost => 'עלות AI לפי יום';

	/// he: 'קריאות AI לפי יום'
	String get chartCalls => 'קריאות AI לפי יום';

	/// he: 'הרשמות לפי יום'
	String get chartSignups => 'הרשמות לפי יום';

	/// he: 'משתמשים לפי פלטפורמה'
	String get chartPlatform => 'משתמשים לפי פלטפורמה';

	/// he: 'חינמי מול משלם'
	String get chartPlan => 'חינמי מול משלם';

	/// he: 'קריאות לפי פיצ'ר'
	String get chartKinds => 'קריאות לפי פיצ\'ר';

	/// he: 'עלות לפי מודל'
	String get chartModels => 'עלות לפי מודל';

	/// he: 'גרסאות אפליקציה'
	String get chartVersions => 'גרסאות אפליקציה';

	/// he: 'iOS'
	String get platformIos => 'iOS';

	/// he: 'Android'
	String get platformAndroid => 'Android';

	/// he: 'לא ידוע'
	String get platformUnknown => 'לא ידוע';

	/// he: 'אין שימוש ב-AI בטווח הזה'
	String get noAiUsage => 'אין שימוש ב-AI בטווח הזה';

	/// he: 'לא במחירון'
	String get unknownModel => 'לא במחירון';

	/// he: 'עלות לפי משתמש'
	String get usersCost => 'עלות לפי משתמש';

	/// he: '$count משתמשים'
	String usersCount({required Object count}) => '${count} משתמשים';

	/// he: 'חיפוש לפי שם, מייל או uid'
	String get searchUser => 'חיפוש לפי שם, מייל או uid';

	/// he: 'הצגת כל $count המשתמשים'
	String showAll({required Object count}) => 'הצגת כל ${count} המשתמשים';

	/// he: '$count קריאות'
	String callsCount({required Object count}) => '${count} קריאות';

	/// he: 'תוכן וקהילה'
	String get content => 'תוכן וקהילה';

	/// he: 'מתכונים משותפים'
	String get sharedRecipes => 'מתכונים משותפים';

	/// he: 'שרשורי פורום'
	String get forumPosts => 'שרשורי פורום';

	/// he: 'מכשירים עם התראות'
	String get withPush => 'מכשירים עם התראות';

	/// he: 'קישורים במטמון'
	String get cacheEntries => 'קישורים במטמון';

	/// he: 'פגיעות מטמון (קריאות שנחסכו)'
	String get cacheHits => 'פגיעות מטמון (קריאות שנחסכו)';

	/// he: 'הגדרות מרחוק'
	String get config => 'הגדרות מרחוק';

	/// he: 'סביבה'
	String get environment => 'סביבה';

	/// he: 'Production'
	String get prod => 'Production';

	/// he: 'Dev'
	String get dev => 'Dev';

	/// he: 'מודעות'
	String get adsEnabled => 'מודעות';

	/// he: 'פתיחה כשאין מודעה'
	String get adsFailOpen => 'פתיחה כשאין מודעה';

	/// he: 'פעיל'
	String get on => 'פעיל';

	/// he: 'כבוי'
	String get off => 'כבוי';

	/// he: 'מרווח מודעות בפיד'
	String get feedInterval => 'מרווח מודעות בפיד';

	/// he: 'צפיות חינם ביום'
	String get quotaSharedFree => 'צפיות חינם ביום';

	/// he: 'צפיות בווידאו ביום'
	String get quotaSharedRewarded => 'צפיות בווידאו ביום';

	/// he: 'AI בווידאו ביום'
	String get quotaAiRewarded => 'AI בווידאו ביום';

	/// he: 'AI בשבוע לחינמי'
	String get quotaAiRewardedWeekly => 'AI בשבוע לחינמי';

	/// he: 'AI לפרימיום ביום'
	String get quotaAiPremium => 'AI לפרימיום ביום';

	/// he: 'גרסה מינימלית'
	String get minVersion => 'גרסה מינימלית';

	/// he: 'גרסה בחנות'
	String get latestVersion => 'גרסה בחנות';

	/// he: 'הבנייה הזו'
	String get thisBuild => 'הבנייה הזו';

	/// he: 'מחירון טוקנים'
	String get pricing => 'מחירון טוקנים';

	/// he: 'דולר למיליון טוקנים. מחירי ברירת המחדל הם הערכה — כדאי לעדכן לפי המחירון של Google.'
	String get pricingHint => 'דולר למיליון טוקנים. מחירי ברירת המחדל הם הערכה — כדאי לעדכן לפי המחירון של Google.';

	/// he: 'עריכת מחירון'
	String get editPricing => 'עריכת מחירון';

	/// he: 'קלט'
	String get priceInput => 'קלט';

	/// he: 'פלט'
	String get priceOutput => 'פלט';

	/// he: 'קלט מהמטמון'
	String get priceCached => 'קלט מהמטמון';

	/// he: 'שער דולר/שקל'
	String get usdToIls => 'שער דולר/שקל';

	/// he: 'המחירון נשמר'
	String get pricingSaved => 'המחירון נשמר';

	/// he: 'עודכן $date'
	String loadedAt({required Object date}) => 'עודכן ${date}';

	/// he: 'טקסט'
	String get kindText => 'טקסט';

	/// he: 'קישור'
	String get kindUrl => 'קישור';

	/// he: 'רשת חברתית'
	String get kindSocial => 'רשת חברתית';

	/// he: 'וידאו (שרת)'
	String get kindSocialVideo => 'וידאו (שרת)';

	/// he: 'וידאו'
	String get kindVideo => 'וידאו';

	/// he: 'חיפוש'
	String get kindSearch => 'חיפוש';

	/// he: 'תמונה'
	String get kindImage => 'תמונה';

	/// he: 'קבלה'
	String get kindReceipt => 'קבלה';

	/// he: 'תזונה'
	String get kindNutrition => 'תזונה';

	/// he: 'ליטוש'
	String get kindRefine => 'ליטוש';

	/// he: 'יצירה'
	String get kindGenerate => 'יצירה';

	/// he: 'כל הזמן'
	String get allTime => 'כל הזמן';

	/// he: 'קריאות אחרונות'
	String get recentCalls => 'קריאות אחרונות';

	/// he: 'אין קריאות'
	String get noCalls => 'אין קריאות';

	/// he: 'מטמון'
	String get cacheHit => 'מטמון';

	/// he: 'תקין'
	String get statusOk => 'תקין';

	/// he: 'כותרת (לא חובה)'
	String get pushTitle => 'כותרת (לא חובה)';

	/// he: 'תוכן ההודעה'
	String get pushBody => 'תוכן ההודעה';

	/// he: 'שליחה'
	String get send => 'שליחה';

	/// he: 'חסומים'
	String get blocked => 'חסומים';

	/// he: 'חסימת חשבון'
	String get disable => 'חסימת חשבון';

	/// he: 'ביטול חסימה'
	String get enable => 'ביטול חסימה';

	/// he: 'מה המשתמש יראה כשינסה להתחבר'
	String get blockMessageHint => 'מה המשתמש יראה כשינסה להתחבר';

	/// he: 'החשבון נחסם'
	String get disabledDone => 'החשבון נחסם';

	/// he: 'החסימה הוסרה'
	String get enabledDone => 'החסימה הוסרה';

	/// he: 'מחיקת חשבון'
	String get deleteAccount => 'מחיקת חשבון';

	/// he: 'למחוק את $name לצמיתות? המשתמש, המתכונים, הספרים והתפריטים שלו יימחקו ואי אפשר לשחזר.'
	String deleteAccountConfirm({required Object name}) => 'למחוק את ${name} לצמיתות? המשתמש, המתכונים, הספרים והתפריטים שלו יימחקו ואי אפשר לשחזר.';

	/// he: 'החשבון נמחק'
	String get deleted => 'החשבון נמחק';

	/// he: 'שליחת התראה'
	String get sendPush => 'שליחת התראה';

	/// he: 'למכשיר הזה אין טוקן דחיפה — ההודעה תופיע רק במסך ההתראות'
	String get noPush => 'למכשיר הזה אין טוקן דחיפה — ההודעה תופיע רק במסך ההתראות';

	/// he: 'ההתראה נשלחה'
	String get pushSent => 'ההתראה נשלחה';

	/// he: 'התראה לכל המשתמשים'
	String get sendPushAll => 'התראה לכל המשתמשים';

	/// he: 'לשלוח את ההודעה לכל $count המשתמשים?'
	String broadcastConfirm({required Object count}) => 'לשלוח את ההודעה לכל ${count} המשתמשים?';

	/// he: 'נכתב ל-$items תיבות · $sent דחיפות הצליחו · $failed נכשלו'
	String broadcastDone({required Object items, required Object sent, required Object failed}) => 'נכתב ל-${items} תיבות · ${sent} דחיפות הצליחו · ${failed} נכשלו';

	/// he: '$platform · v$version'
	String platformTag({required Object platform, required Object version}) => '${platform} · v${version}';

	/// he: 'נראה לאחרונה $date'
	String lastSeen({required Object date}) => 'נראה לאחרונה ${date}';

	/// he: 'סיבת החסימה: $message'
	String disabledSince({required Object message}) => 'סיבת החסימה: ${message}';

	/// he: 'חדשות'
	String get unread => 'חדשות';

	/// he: 'קראתי הכל'
	String get markAllRead => 'קראתי הכל';

	/// he: 'כל הפניות סומנו כנקראו'
	String get allRead => 'כל הפניות סומנו כנקראו';

	/// he: 'אין פניות חדשות'
	String get noUnread => 'אין פניות חדשות';

	/// he: 'מחיקת פנייה'
	String get deleteTicket => 'מחיקת פנייה';

	/// he: 'למחוק את הפנייה של $name?'
	String deleteTicketConfirm({required Object name}) => 'למחוק את הפנייה של ${name}?';

	/// he: 'הפנייה נמחקה'
	String get ticketDeleted => 'הפנייה נמחקה';

	/// he: 'תגובה'
	String get reply => 'תגובה';

	/// he: 'התשובה תגיע למשתמש במסך ההתראות (וכדחיפה לטלפון)'
	String get replyHint => 'התשובה תגיע למשתמש במסך ההתראות (וכדחיפה לטלפון)';

	/// he: 'התשובה נשלחה'
	String get replySent => 'התשובה נשלחה';

	/// he: 'התשובה שלך · $date'
	String yourReply({required Object date}) => 'התשובה שלך · ${date}';

	/// he: 'סימון כנקרא'
	String get markRead => 'סימון כנקרא';

	/// he: 'סימון כלא נקרא'
	String get markUnread => 'סימון כלא נקרא';

	/// he: 'סנכרון מחירים מ-Google'
	String get pricingSync => 'סנכרון מחירים מ-Google';

	/// he: '$count מודלים עודכנו מהמחירון של Google Cloud Billing'
	String pricingSynced({required Object count}) => '${count} מודלים עודכנו מהמחירון של Google Cloud Billing';

	/// he: 'הסנכרון נכשל: $reason'
	String pricingSyncFailed({required Object reason}) => 'הסנכרון נכשל: ${reason}';

	/// he: 'מקור: Google Cloud Billing (מחירי מחירון אמיתיים) · $date'
	String pricingSourceCatalog({required Object date}) => 'מקור: Google Cloud Billing (מחירי מחירון אמיתיים) · ${date}';

	/// he: 'מקור: הוזן ידנית · $date'
	String pricingSourceManual({required Object date}) => 'מקור: הוזן ידנית · ${date}';

	/// he: 'הערכה בלבד — לחצו על סנכרון כדי למשוך את המחירים האמיתיים מ-Google'
	String get pricingSourceDefaults => 'הערכה בלבד — לחצו על סנכרון כדי למשוך את המחירים האמיתיים מ-Google';

	/// he: 'חיפוש Google בהארקה (דולר ל-1,000 שאילתות)'
	String get searchPrice => 'חיפוש Google בהארקה (דולר ל-1,000 שאילתות)';

	/// he: '$rate · מתעדכן אוטומטית פעם בשבוע · $date'
	String rateLine({required Object rate, required Object date}) => '${rate} · מתעדכן אוטומטית פעם בשבוע · ${date}';

	/// he: '$count חיפושים'
	String searchesCount({required Object count}) => '${count} חיפושים';

	/// he: 'בחירה'
	String get rangeCustom => 'בחירה';

	/// he: '$from – $to · לחיצה לשינוי'
	String customRange({required Object from, required Object to}) => '${from} – ${to} · לחיצה לשינוי';

	/// he: 'פלט תמונה'
	String get priceImageOutput => 'פלט תמונה';

	/// he: 'הנתונים נאספים מ-$date. חיובים קודמים בגוגל אינם רשומים כאן.'
	String dataSince({required Object date}) => 'הנתונים נאספים מ-${date}. חיובים קודמים בגוגל אינם רשומים כאן.';

	/// he: 'פרימיום ל-$name — לכמה זמן?'
	String grantTitle({required Object name}) => 'פרימיום ל-${name} — לכמה זמן?';

	/// he: 'לתמיד (עד שאבטל)'
	String get grantForever => 'לתמיד (עד שאבטל)';

	/// he: 'שבוע'
	String get grantWeek => 'שבוע';

	/// he: 'חודש'
	String get grantMonth => 'חודש';

	/// he: 'שנה'
	String get grantYear => 'שנה';

	/// he: 'טווח תאריכים מדויק'
	String get grantRange => 'טווח תאריכים מדויק';

	/// he: 'ניתן פרימיום עד $date'
	String grantedUntil({required Object date}) => 'ניתן פרימיום עד ${date}';

	/// he: 'מתחיל ב-$date'
	String grantStarts({required Object date}) => 'מתחיל ב-${date}';

	/// he: 'תצורה'
	String get tabConfig => 'תצורה';

	/// he: 'ניתוק מהמכשיר המחובר'
	String get releaseSession => 'ניתוק מהמכשיר המחובר';

	/// he: 'המכשיר נותק; המשתמש יתבקש להתחבר מחדש'
	String get releaseSessionDone => 'המכשיר נותק; המשתמש יתבקש להתחבר מחדש';

	/// he: 'סגירת פנייה'
	String get closeTicket => 'סגירת פנייה';

	/// he: 'לסגור את הפנייה של $name? המשתמש יוכל לקרוא אותה ב"פניות סגורות" אבל לא לכתוב בה.'
	String closeTicketConfirm({required Object name}) => 'לסגור את הפנייה של ${name}? המשתמש יוכל לקרוא אותה ב"פניות סגורות" אבל לא לכתוב בה.';

	/// he: 'פתיחה מחדש'
	String get reopenTicket => 'פתיחה מחדש';

	/// he: 'הפנייה נסגרה'
	String get ticketClosed => 'הפנייה נסגרה';

	/// he: 'הפנייה נפתחה מחדש'
	String get ticketReopened => 'הפנייה נפתחה מחדש';

	/// he: 'סגורות'
	String get closedTickets => 'סגורות';

	/// he: 'סגורה'
	String get closedTag => 'סגורה';

	/// he: 'נסגרה · $date'
	String closedAt({required Object date}) => 'נסגרה · ${date}';

	/// he: 'הפוך לסופר-משתמש'
	String get makeSuperuser => 'הפוך לסופר-משתמש';

	/// he: 'בטל סופר-משתמש'
	String get removeSuperuser => 'בטל סופר-משתמש';

	/// he: 'כל הפיצ'רים פתוחים, כולל פרימיום, בלי הגבלת מכשירים'
	String get superuserHint => 'כל הפיצ\'רים פתוחים, כולל פרימיום, בלי הגבלת מכשירים';

	/// he: 'הפוך למנהל'
	String get makeAdmin => 'הפוך למנהל';

	/// he: 'בטל מנהל'
	String get removeAdmin => 'בטל מנהל';

	/// he: 'ניהול מלא: קונסולה, פניות, הנתונים של כל חשבון, בלי הגבלת מכשירים'
	String get adminHint => 'ניהול מלא: קונסולה, פניות, הנתונים של כל חשבון, בלי הגבלת מכשירים';

	/// he: 'ההרשאה עודכנה'
	String get permissionDone => 'ההרשאה עודכנה';

	/// he: 'מוצגים רק $count החשבונות הראשונים'
	String cappedAccounts({required Object count}) => 'מוצגים רק ${count} החשבונות הראשונים';

	/// he: 'מוצגים רק $count אירועי הרכישה הראשונים'
	String cappedEvents({required Object count}) => 'מוצגים רק ${count} אירועי הרכישה הראשונים';

	/// he: 'מה עשו עם ה-AI'
	String get chartActions => 'מה עשו עם ה-AI';

	/// he: 'מה עשו'
	String get whatTheyDid => 'מה עשו';

	late final Translations$adminDashboard$actions$he actions = Translations$adminDashboard$actions$he.internal(_root);
	late final Translations$adminDashboard$subHistory$he subHistory = Translations$adminDashboard$subHistory$he.internal(_root);
	late final Translations$adminDashboard$osPlan$he osPlan = Translations$adminDashboard$osPlan$he.internal(_root);

	/// he: 'פרימיום מאז $date'
	String premiumSince({required Object date}) => 'פרימיום מאז ${date}';

	/// he: 'ביטל ב־$date'
	String cancelledOn({required Object date}) => 'ביטל ב־${date}';

	/// he: 'לפי תחום'
	String get chartCategories => 'לפי תחום';

	late final Translations$adminDashboard$categories$he categories = Translations$adminDashboard$categories$he.internal(_root);
}

// Path: assistant
class Translations$assistant$he {
	Translations$assistant$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שפי'
	String get title => 'שפי';

	/// he: 'הסו-שף שלך: שאלות, תכנון, קניות ובישול'
	String get subtitle => 'הסו-שף שלך: שאלות, תכנון, קניות ובישול';

	/// he: 'שאלו או אמרו לי מה לעשות…'
	String get placeholder => 'שאלו או אמרו לי מה לעשות…';

	/// he: 'שליחה'
	String get send => 'שליחה';

	/// he: 'חושב…'
	String get thinking => 'חושב…';

	/// he: 'מבצע: $tool'
	String working({required Object tool}) => 'מבצע: ${tool}';

	/// he: 'היי $name! אני יכול להוסיף לרשימת הקניות, לתכנן את השבוע, לייבא מתכונים מקישורים, להתחיל מצב בישול ועוד. מה עושים?'
	String welcome({required Object name}) => 'היי ${name}! אני יכול להוסיף לרשימת הקניות, לתכנן את השבוע, לייבא מתכונים מקישורים, להתחיל מצב בישול ועוד. מה עושים?';

	/// he: 'משהו השתבש. נסו שוב.'
	String get error => 'משהו השתבש. נסו שוב.';

	/// he: 'מכסת ה-AI להיום נגמרה. היא נפתחת מחר.'
	String get quotaReached => 'מכסת ה-AI להיום נגמרה. היא נפתחת מחר.';

	/// he: 'שפי הוא חלק מ-EasyPlate Premium'
	String get premiumOnly => 'שפי הוא חלק מ-EasyPlate Premium';

	/// he: 'לפרימיום'
	String get unlock => 'לפרימיום';

	/// he: 'שיחה חדשה'
	String get clear => 'שיחה חדשה';

	/// he: 'פתיחה'
	String get openResult => 'פתיחה';

	/// he: 'בוצע'
	String get done => 'בוצע';

	/// he: 'בוטל'
	String get undone => 'בוטל';

	/// he: 'למחוק?'
	String get confirmTitle => 'למחוק?';

	/// he: '$what יימחק.'
	String confirmBody({required Object what}) => '${what} יימחק.';

	/// he: 'לא מצאתי את "$name".'
	String notFound({required Object name}) => 'לא מצאתי את "${name}".';

	/// he: 'רשימת קניות'
	String get listTitle => 'רשימת קניות';

	/// he: 'נוספו $count פריטים'
	String addedItems({required Object count}) => 'נוספו ${count} פריטים';

	/// he: 'תוכנן ל$day · $slot'
	String plannedMeal({required Object day, required Object slot}) => 'תוכנן ל${day} · ${slot}';

	/// he: 'המתכון נשמר'
	String get recipeSaved => 'המתכון נשמר';

	/// he: 'מצב בישול הופעל'
	String get cookStarted => 'מצב בישול הופעל';

	/// he: 'טיימר הוגדר לשלב $n'
	String timerSet({required Object n}) => 'טיימר הוגדר לשלב ${n}';

	/// he: 'ההעדפה נשמרה'
	String get prefSaved => 'ההעדפה נשמרה';

	/// he: 'זה דורש EasyPlate Premium.'
	String get needsPremium => 'זה דורש EasyPlate Premium.';

	/// he: '$count תוצאות'
	String results({required Object count}) => '${count} תוצאות';

	late final Translations$assistant$suggest$he suggest = Translations$assistant$suggest$he.internal(_root);

	/// he: 'לאיזו רשימה?'
	String get whichList => 'לאיזו רשימה?';

	/// he: 'הרשימה נוצרה'
	String get listCreated => 'הרשימה נוצרה';

	/// he: 'אני כאן בשביל בישול, מתכונים, תכנון ארוחות וקניות. שאלו אותי כל דבר שקשור למטבח ואני על זה!'
	String get offTopic => 'אני כאן בשביל בישול, מתכונים, תכנון ארוחות וקניות. שאלו אותי כל דבר שקשור למטבח ואני על זה!';

	/// he: 'היי! אני יכול להוסיף לרשימת הקניות, לתכנן את השבוע, לייבא מתכונים מקישורים, להתחיל מצב בישול ועוד. מה עושים?'
	String get welcomeAnon => 'היי! אני יכול להוסיף לרשימת הקניות, לתכנן את השבוע, לייבא מתכונים מקישורים, להתחיל מצב בישול ועוד. מה עושים?';

	/// he: 'מה תרצו לדעת לגבי "$name"?'
	String scopedWelcome({required Object name}) => 'מה תרצו לדעת לגבי "${name}"?';

	/// he: 'כאן אני עוזר רק לגבי "$name". לשאלות אחרות פתחו את שפי מהתפריט.'
	String scopedOffTopic({required Object name}) => 'כאן אני עוזר רק לגבי "${name}". לשאלות אחרות פתחו את שפי מהתפריט.';

	/// he: 'שאלו את שפי על המתכון'
	String get askAboutRecipe => 'שאלו את שפי על המתכון';

	/// he: 'שאלו את שפי על התפריט'
	String get askAboutPlan => 'שאלו את שפי על התפריט';

	/// he: 'שאלו את שפי על הרשימה'
	String get askAboutList => 'שאלו את שפי על הרשימה';

	/// he: 'דברו אל שפי'
	String get listen => 'דברו אל שפי';

	/// he: 'עצירת ההאזנה'
	String get stopListening => 'עצירת ההאזנה';

	/// he: 'הקראת התשובות'
	String get speakReplies => 'הקראת התשובות';

	/// he: 'אי אפשר להשתמש במיקרופון. בדקו את הרשאת המיקרופון וזיהוי הדיבור בהגדרות המכשיר.'
	String get micUnavailable => 'אי אפשר להשתמש במיקרופון. בדקו את הרשאת המיקרופון וזיהוי הדיבור בהגדרות המכשיר.';

	late final Translations$assistant$scopedPrompts$he scopedPrompts = Translations$assistant$scopedPrompts$he.internal(_root);

	/// he: 'מקשיב…'
	String get listening => 'מקשיב…';

	/// he: 'עצירה'
	String get stop => 'עצירה';

	/// he: 'בוטל.'
	String get cancelled => 'בוטל.';

	/// he: 'לא הצלחתי לעדכן את הרשימה. נסו שוב.'
	String get toggleFailed => 'לא הצלחתי לעדכן את הרשימה. נסו שוב.';

	/// he: 'נגמרו לי הצעדים לפני שסיימתי. נסו לבקש בחלקים קטנים יותר.'
	String get roundsExhausted => 'נגמרו לי הצעדים לפני שסיימתי. נסו לבקש בחלקים קטנים יותר.';
}

// Path: shareCode
class Translations$shareCode$he {
	Translations$shareCode$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'קוד וקישור'
	String get title => 'קוד וקישור';

	/// he: 'איש קשר'
	String get tabContact => 'איש קשר';

	/// he: 'קוד או קישור'
	String get tabCode => 'קוד או קישור';

	/// he: 'כל מי שיש לו את הקוד יכול להצטרף כ$role. הקוד תקף 30 יום.'
	String explain({required Object role}) => 'כל מי שיש לו את הקוד יכול להצטרף כ${role}. הקוד תקף 30 יום.';

	/// he: 'ליצור קוד'
	String get create => 'ליצור קוד';

	/// he: 'קוד'
	String get code => 'קוד';

	/// he: 'קישור'
	String get link => 'קישור';

	/// he: 'העתקה'
	String get copy => 'העתקה';

	/// he: 'הועתק'
	String get copied => 'הועתק';

	/// he: 'שיתוף'
	String get share => 'שיתוף';

	/// he: 'להציג QR'
	String get showQr => 'להציג QR';

	/// he: 'לסרוק QR'
	String get scanQr => 'לסרוק QR';

	/// he: 'להזין קוד'
	String get enterCode => 'להזין קוד';

	/// he: 'הצטרפות'
	String get join => 'הצטרפות';

	/// he: 'הצטרפות עם קוד'
	String get joinTitle => 'הצטרפות עם קוד';

	/// he: 'הדביקו את הקוד שקיבלתם, או סרקו את ה-QR שלו.'
	String get joinHint => 'הדביקו את הקוד שקיבלתם, או סרקו את ה-QR שלו.';

	/// he: 'XXXXXXXX'
	String get joinPlaceholder => 'XXXXXXXX';

	/// he: 'הצטרפתם: $title'
	String joined({required Object title}) => 'הצטרפתם: ${title}';

	/// he: 'זה כבר אצלכם.'
	String get alreadyMember => 'זה כבר אצלכם.';

	/// he: 'הקוד לא תקין.'
	String get invalid => 'הקוד לא תקין.';

	/// he: 'תוקף הקוד פג.'
	String get expired => 'תוקף הקוד פג.';

	/// he: 'הקוד בוטל.'
	String get revoked => 'הקוד בוטל.';

	/// he: 'הקוד נוצל עד תום.'
	String get usedUp => 'הקוד נוצל עד תום.';

	/// he: 'זה הקוד שלכם.'
	String get self => 'זה הקוד שלכם.';

	/// he: 'מה שהקוד שיתף כבר לא קיים.'
	String get gone => 'מה שהקוד שיתף כבר לא קיים.';

	/// he: 'השיתוף הזה מכיל יותר מדי מתכונים להצטרפות בבת אחת. בקשו מהבעלים לפצל אותו.'
	String get tooManyRecipes => 'השיתוף הזה מכיל יותר מדי מתכונים להצטרפות בבת אחת. בקשו מהבעלים לפצל אותו.';

	/// he: 'ההצטרפות נכשלה. נסו שוב.'
	String get failed => 'ההצטרפות נכשלה. נסו שוב.';

	/// he: '$name שיתף איתך את "$title" ב-EasyPlate. קוד: $code $link'
	String messageText({required Object name, required Object title, required Object code, required Object link}) => '${name} שיתף איתך את "${title}" ב-EasyPlate. קוד: ${code}\n${link}';

	/// he: 'לבטל קוד'
	String get revoke => 'לבטל קוד';

	/// he: 'חשבון חינמי יכול לשתף עד $count מתכונים בשבוע.'
	String limitRecipes({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} מתכונים בשבוע.';

	/// he: 'חשבון חינמי יכול לשתף עד $count ספרים.'
	String limitBooks({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} ספרים.';

	/// he: 'חשבון חינמי יכול לשתף עד $count תפריטים.'
	String limitPlans({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} תפריטים.';

	/// he: 'לפרימיום'
	String get upgrade => 'לפרימיום';

	/// he: 'כוונו את המצלמה ל-QR של השיתוף'
	String get scanHint => 'כוונו את המצלמה ל-QR של השיתוף';

	/// he: '$name הזמין אתכם לחשבון המשותף שלו ב-EasyPlate. קוד: $code $link'
	String householdMessage({required Object name, required Object code, required Object link}) => '${name} הזמין אתכם לחשבון המשותף שלו ב-EasyPlate. קוד: ${code}\n${link}';

	/// he: 'חשבון חינמי יכול לשתף עד $count רשימות קניות.'
	String limitLists({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} רשימות קניות.';
}

// Path: household
class Translations$household$he {
	Translations$household$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'חשבון משותף'
	String get title => 'חשבון משותף';

	/// he: 'Pro Duo'
	String get duo => 'Pro Duo';

	/// he: 'Pro Family'
	String get family => 'Pro Family';

	/// he: '$used מתוך $total מקומות בשימוש'
	String seats({required Object used, required Object total}) => '${used} מתוך ${total} מקומות בשימוש';

	/// he: 'פתחו חשבון משותף: מתכונים, ספרים, תפריטים ורשימות משתקפים לכל מי שבו, וכולם מקבלים פרימיום יחד איתכם.'
	String get intro => 'פתחו חשבון משותף: מתכונים, ספרים, תפריטים ורשימות משתקפים לכל מי שבו, וכולם מקבלים פרימיום יחד איתכם.';

	/// he: 'לפתוח חשבון משותף'
	String get create => 'לפתוח חשבון משותף';

	/// he: 'שם, למשל משפחת כהן'
	String get nameHint => 'שם, למשל משפחת כהן';

	/// he: 'חשבון משותף מגיע עם Pro Duo (2 חשבונות) או Pro Family (עד 6 חשבונות).'
	String get notEligible => 'חשבון משותף מגיע עם Pro Duo (2 חשבונות) או Pro Family (עד 6 חשבונות).';

	/// he: 'לתוכניות'
	String get seePlans => 'לתוכניות';

	/// he: 'חברים'
	String get members => 'חברים';

	/// he: 'בעלים'
	String get owner => 'בעלים';

	/// he: 'אתם'
	String get you => 'אתם';

	/// he: 'להזמין חבר'
	String get invite => 'להזמין חבר';

	/// he: '(one) {כל מי שיש לו את הקוד מצטרף לחשבון המשותף. נותר מקום אחד.} (other) {כל מי שיש לו את הקוד מצטרף לחשבון המשותף. נותרו $free מקומות.}'
	String inviteExplain({required num free}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(free,
		one: 'כל מי שיש לו את הקוד מצטרף לחשבון המשותף. נותר מקום אחד.',
		other: 'כל מי שיש לו את הקוד מצטרף לחשבון המשותף. נותרו ${free} מקומות.',
	);

	/// he: 'כל המקומות תפוסים.'
	String get noSeats => 'כל המקומות תפוסים.';

	/// he: 'להסיר'
	String get remove => 'להסיר';

	/// he: 'להסיר את $name מהחשבון המשותף? הגישה והפרימיום שלהם יפסקו.'
	String removeConfirm({required Object name}) => 'להסיר את ${name} מהחשבון המשותף? הגישה והפרימיום שלהם יפסקו.';

	/// he: 'לעזוב את החשבון המשותף'
	String get leave => 'לעזוב את החשבון המשותף';

	/// he: 'לעזוב? מה שנשמר כאן נשאר בחשבון המשותף; החשבון שלכם חוזר למה שהיה לכם קודם.'
	String get leaveConfirm => 'לעזוב? מה שנשמר כאן נשאר בחשבון המשותף; החשבון שלכם חוזר למה שהיה לכם קודם.';

	/// he: 'לסגור את החשבון המשותף'
	String get dissolve => 'לסגור את החשבון המשותף';

	/// he: 'לסגור את החשבון המשותף? החברים יאבדו גישה ופרימיום. המידע שלכם חוזר לחשבון האישי.'
	String get dissolveConfirm => 'לסגור את החשבון המשותף? החברים יאבדו גישה ופרימיום. המידע שלכם חוזר לחשבון האישי.';

	/// he: 'ברוכים הבאים לחשבון המשותף!'
	String get joined => 'ברוכים הבאים לחשבון המשותף!';

	/// he: 'הפרימיום מגיע מהמנוי של $name.'
	String inheritedNote({required Object name}) => 'הפרימיום מגיע מהמנוי של ${name}.';

	/// he: 'זה לא הצליח. נסו שוב.'
	String get failed => 'זה לא הצליח. נסו שוב.';

	/// he: 'החשבון המשותף מלא.'
	String get full => 'החשבון המשותף מלא.';

	/// he: 'אתם כבר בחשבון משותף.'
	String get inHousehold => 'אתם כבר בחשבון משותף.';

	/// he: 'התוכנית של הבעלים כבר לא כוללת חשבון משותף.'
	String get notEligibleCode => 'התוכנית של הבעלים כבר לא כוללת חשבון משותף.';

	/// he: 'המנוי של הבעלים הסתיים; הפרימיום של החברים מושהה.'
	String get lapsed => 'המנוי של הבעלים הסתיים; הפרימיום של החברים מושהה.';
}

// Path: homeWidgets
class Translations$homeWidgets$he {
	Translations$homeWidgets$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ווידג'טים למסך הבית'
	String get title => 'ווידג\'טים למסך הבית';

	/// he: 'שפי, רשימת קניות ותפריט היום, ישר במסך הבית'
	String get hint => 'שפי, רשימת קניות ותפריט היום, ישר במסך הבית';

	/// he: 'הוסיפו ווידג'טים של EasyPlate למסך הבית: לשאול את שפי, להוסיף לרשימת הקניות, לראות את הרשימה ואת תפריט היום בלי לפתוח את האפליקציה.'
	String get intro => 'הוסיפו ווידג\'טים של EasyPlate למסך הבית: לשאול את שפי, להוסיף לרשימת הקניות, לראות את הרשימה ואת תפריט היום בלי לפתוח את האפליקציה.';

	/// he: 'לחיצה ארוכה על מקום ריק במסך הבית, לחיצה על +, חיפוש EasyPlate ובחירת ווידג'ט. אותם ווידג'טים מתאימים גם למסך הנעילה.'
	String get howToIos => 'לחיצה ארוכה על מקום ריק במסך הבית, לחיצה על +, חיפוש EasyPlate ובחירת ווידג\'ט. אותם ווידג\'טים מתאימים גם למסך הנעילה.';

	/// he: 'לחיצה ארוכה על מקום ריק במסך הבית, בחירת "ווידג'טים" ומציאת EasyPlate, או לחיצה על "הוספה למסך הבית" למטה.'
	String get howToAndroid => 'לחיצה ארוכה על מקום ריק במסך הבית, בחירת "ווידג\'טים" ומציאת EasyPlate, או לחיצה על "הוספה למסך הבית" למטה.';

	/// he: 'הוספה למסך הבית'
	String get addToHome => 'הוספה למסך הבית';

	/// he: '$count במסך הבית'
	String installed({required Object count}) => '${count} במסך הבית';

	/// he: 'המשגר לא הציע להוסיף את הווידג'ט. הוסיפו אותו מרשימת הווידג'טים של מסך הבית.'
	String get pinFailed => 'המשגר לא הציע להוסיף את הווידג\'ט. הוסיפו אותו מרשימת הווידג\'טים של מסך הבית.';

	/// he: 'ברירות מחדל לווידג'טים חדשים'
	String get defaults => 'ברירות מחדל לווידג\'טים חדשים';

	/// he: 'כל ווידג'ט אפשר לשנות אחר כך מההגדרות שלו (לחיצה ארוכה על הווידג'ט).'
	String get defaultsHint => 'כל ווידג\'ט אפשר לשנות אחר כך מההגדרות שלו (לחיצה ארוכה על הווידג\'ט).';

	/// he: 'רשימת קניות'
	String get defaultList => 'רשימת קניות';

	/// he: 'הרשימה הפתוחה'
	String get openList => 'הרשימה הפתוחה';

	/// he: 'תפריט'
	String get defaultPlan => 'תפריט';

	/// he: 'התפריט הראשון'
	String get firstPlan => 'התפריט הראשון';

	/// he: 'עדיין אין רשימת קניות'
	String get noLists => 'עדיין אין רשימת קניות';

	/// he: 'עדיין אין תפריט'
	String get noPlans => 'עדיין אין תפריט';

	/// he: 'כמו האפליקציה'
	String get followApp => 'כמו האפליקציה';

	/// he: 'שפי נפתח בהאזנה'
	String get voiceOpen => 'שפי נפתח בהאזנה';

	/// he: 'כפתור שפי מפעיל את המיקרופון מיד'
	String get voiceOpenHint => 'כפתור שפי מפעיל את המיקרופון מיד';

	/// he: 'לשאול את שפי'
	String get widgetAssistant => 'לשאול את שפי';

	/// he: 'כפתור שפותח את שפי, עם מיקרופון אם תרצו, ושאלות מהירות.'
	String get widgetAssistantHint => 'כפתור שפותח את שפי, עם מיקרופון אם תרצו, ושאלות מהירות.';

	/// he: 'הוספה מהירה לרשימה'
	String get widgetGroceryAdd => 'הוספה מהירה לרשימה';

	/// he: 'מקלידים או מכתיבים פריט ישר לרשימה שבחרתם.'
	String get widgetGroceryAddHint => 'מקלידים או מכתיבים פריט ישר לרשימה שבחרתם.';

	/// he: 'רשימת קניות'
	String get widgetGroceryList => 'רשימת קניות';

	/// he: 'מה שנשאר לקנות; מסמנים פריטים מהווידג'ט.'
	String get widgetGroceryListHint => 'מה שנשאר לקנות; מסמנים פריטים מהווידג\'ט.';

	/// he: 'התפריט של היום'
	String get widgetTodayMenu => 'התפריט של היום';

	/// he: 'הארוחות של היום מתפריט שבחרתם, כל יום.'
	String get widgetTodayMenuHint => 'הארוחות של היום מתפריט שבחרתם, כל יום.';

	/// he: 'לשאול את שפי'
	String get askShefi => 'לשאול את שפי';

	/// he: 'מה מבשלים?'
	String get tapToAsk => 'מה מבשלים?';

	/// he: 'לדבר'
	String get speak => 'לדבר';

	/// he: 'הוספה מהירה'
	String get quickAdd => 'הוספה מהירה';

	/// he: 'הוספת פריט'
	String get addItem => 'הוספת פריט';

	/// he: 'מה לקנות?'
	String get itemHint => 'מה לקנות?';

	/// he: 'הוספה'
	String get add => 'הוספה';

	/// he: 'התפריט של היום'
	String get todayMenu => 'התפריט של היום';

	/// he: 'היום'
	String get today => 'היום';

	/// he: 'אין ארוחות מתוכננות להיום'
	String get noMeals => 'אין ארוחות מתוכננות להיום';

	/// he: 'עדיין אין תפריט'
	String get noPlan => 'עדיין אין תפריט';

	/// he: 'הרשימה ריקה'
	String get emptyList => 'הרשימה ריקה';

	/// he: 'הכול נקנה'
	String get allDone => 'הכול נקנה';

	/// he: '{n} נשארו לקנות'
	String get remainingNative => '{n} נשארו לקנות';

	/// he: 'התחברו ל-EasyPlate כדי לראות את הרשימות'
	String get signIn => 'התחברו ל-EasyPlate כדי לראות את הרשימות';

	/// he: 'פתיחת EasyPlate'
	String get openApp => 'פתיחת EasyPlate';

	/// he: 'להציג גם פריטים שסומנו'
	String get showChecked => 'להציג גם פריטים שסומנו';

	/// he: 'יסונכרן כשהאפליקציה תיפתח'
	String get pendingSync => 'יסונכרן כשהאפליקציה תיפתח';

	/// he: 'הגדרות הווידג'ט'
	String get configTitle => 'הגדרות הווידג\'ט';

	/// he: 'מה לבשל היום?'
	String get prompt1 => 'מה לבשל היום?';

	/// he: 'מה חסר ברשימה?'
	String get prompt2 => 'מה חסר ברשימה?';

	/// he: 'תכנן לי את השבוע'
	String get prompt3 => 'תכנן לי את השבוע';

	/// he: 'חלב'
	String get demo1 => 'חלב';

	/// he: 'לחם'
	String get demo2 => 'לחם';

	/// he: 'ביצים'
	String get demo3 => 'ביצים';
}

// Path: feature
class Translations$feature$he {
	Translations$feature$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'בקרוב'
	String get comingSoon => 'בקרוב';

	/// he: 'הפיצ׳ר הזה יגיע בקרוב'
	String get comingSoonMessage => 'הפיצ׳ר הזה יגיע בקרוב';

	/// he: 'בתחזוקה'
	String get maintenance => 'בתחזוקה';

	/// he: 'הפיצ׳ר הזה בתחזוקה ולא זמין כרגע. נחזור בקרוב'
	String get maintenanceMessage => 'הפיצ׳ר הזה בתחזוקה ולא זמין כרגע. נחזור בקרוב';

	/// he: 'הפיצ׳ר הזה לא זמין כרגע'
	String get unavailable => 'הפיצ׳ר הזה לא זמין כרגע';

	/// he: 'לפרימיום'
	String get premiumOnly => 'לפרימיום';

	/// he: 'הפיצ׳ר הזה זמין למנויי פרימיום'
	String get premiumOnlyMessage => 'הפיצ׳ר הזה זמין למנויי פרימיום';

	/// he: 'לפרימיום בלבד'
	String get premiumOnlyTitle => 'לפרימיום בלבד';

	/// he: 'האפשרות "$name" פתוחה רק למשתמשי פרימיום'
	String premiumOnlyFor({required Object name}) => 'האפשרות "${name}" פתוחה רק למשתמשי פרימיום';

	/// he: 'עבור לפרימיום'
	String get goPremium => 'עבור לפרימיום';
}

// Path: featureName
class Translations$featureName$he {
	Translations$featureName$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ספרי מתכונים'
	String get books => 'ספרי מתכונים';

	/// he: 'תפריטים'
	String get mealPlans => 'תפריטים';

	/// he: 'רשימות קניות'
	String get groceryLists => 'רשימות קניות';

	/// he: 'קהילה'
	String get community => 'קהילה';

	/// he: 'הוספת מתכון מטקסט'
	String get ingestText => 'הוספת מתכון מטקסט';

	/// he: 'חיפוש מתכון ברשת'
	String get ingestWebSearch => 'חיפוש מתכון ברשת';

	/// he: 'הוספת מתכון מקישור'
	String get ingestLink => 'הוספת מתכון מקישור';

	/// he: 'הוספת מתכון מסרטון'
	String get ingestSocialVideo => 'הוספת מתכון מסרטון';

	/// he: 'בקשת מתכון מה-AI'
	String get ingestAiRequest => 'בקשת מתכון מה-AI';

	/// he: 'הוספת מתכון מקובץ'
	String get ingestFile => 'הוספת מתכון מקובץ';

	/// he: 'בחירת קטגוריה אוטומטית בהוספת מתכון'
	String get ingestAutoChannel => 'בחירת קטגוריה אוטומטית בהוספת מתכון';

	/// he: 'ניתוח אוטומטי של קישור שהודבק'
	String get ingestPasteAutoRun => 'ניתוח אוטומטי של קישור שהודבק';

	/// he: 'חיפושים אחרונים בהוספת מתכון'
	String get ingestRecent => 'חיפושים אחרונים בהוספת מתכון';

	/// he: 'הקלדה בקול בהוספת מתכון'
	String get ingestVoice => 'הקלדה בקול בהוספת מתכון';

	/// he: 'הצעה להוסיף לספר אחרי שמירה'
	String get saveToBookPrompt => 'הצעה להוסיף לספר אחרי שמירה';

	/// he: 'הצעה להוסיף קישור מהלוח'
	String get clipboardLinkPrompt => 'הצעה להוסיף קישור מהלוח';

	/// he: 'הוספת מתכון מתמונה'
	String get ingestPhoto => 'הוספת מתכון מתמונה';

	/// he: 'כפתור שמירה קבוע בסקירה'
	String get reviewStickySave => 'כפתור שמירה קבוע בסקירה';

	/// he: 'ייבוא כמה מתכונים יחד'
	String get bulkImport => 'ייבוא כמה מתכונים יחד';

	/// he: 'תפריט מהיר בלחיצה ארוכה'
	String get recipeQuickMenu => 'תפריט מהיר בלחיצה ארוכה';

	/// he: 'ביטול במקום אישור'
	String get undoInsteadOfConfirm => 'ביטול במקום אישור';

	/// he: 'זכירת הבחירה האחרונה'
	String get rememberLastChoices => 'זכירת הבחירה האחרונה';

	/// he: 'בישלת לאחרונה / הכי מבושלים'
	String get recentCooked => 'בישלת לאחרונה / הכי מבושלים';

	/// he: 'מלא לי את השבוע'
	String get planAutofill => 'מלא לי את השבוע';

	/// he: 'העתקת השבוע הקודם'
	String get planCopyWeek => 'העתקת השבוע הקודם';

	/// he: 'הוספה בקול לרשימת קניות'
	String get groceryVoiceAdd => 'הוספה בקול לרשימת קניות';

	/// he: 'סידור לפי מחלקות בסופר'
	String get groceryAisleSort => 'סידור לפי מחלקות בסופר';

	/// he: 'קניתי הכל'
	String get groceryCheckAll => 'קניתי הכל';

	/// he: 'גודל טקסט'
	String get textSize => 'גודל טקסט';

	/// he: '"הבא" בקול במצב בישול'
	String get cookVoiceNext => '"הבא" בקול במצב בישול';

	/// he: 'שיתוף מאפליקציה אחרת'
	String get shareIn => 'שיתוף מאפליקציה אחרת';

	/// he: 'שמירה עם AI'
	String get saveWithAi => 'שמירה עם AI';

	/// he: 'מצב בישול'
	String get cookMode => 'מצב בישול';

	/// he: 'טיימרים בבישול'
	String get cookTimers => 'טיימרים בבישול';

	/// he: 'ערכים תזונתיים'
	String get nutrition => 'ערכים תזונתיים';

	/// he: 'יצירת תמונה ב-AI'
	String get recipeImageAi => 'יצירת תמונה ב-AI';

	/// he: 'חיפוש תמונה בגוגל'
	String get recipeImageSearch => 'חיפוש תמונה בגוגל';

	/// he: 'רשימת קניות ממתכון'
	String get groceryFromRecipe => 'רשימת קניות ממתכון';

	/// he: 'מתכונים משותפים'
	String get sharedRecipes => 'מתכונים משותפים';

	/// he: 'פורום'
	String get forum => 'פורום';

	/// he: 'לייקים'
	String get likes => 'לייקים';

	/// he: 'שיתוף מתכונים'
	String get shareRecipes => 'שיתוף מתכונים';

	/// he: 'שיתוף ספרים'
	String get shareBooks => 'שיתוף ספרים';

	/// he: 'שיתוף תפריטים'
	String get sharePlans => 'שיתוף תפריטים';

	/// he: 'שיתוף רשימות קניות'
	String get shareGroceryLists => 'שיתוף רשימות קניות';

	/// he: 'שיתוף בקוד'
	String get shareCodes => 'שיתוף בקוד';

	/// he: 'משק בית'
	String get households => 'משק בית';

	/// he: 'ספר מחירים'
	String get priceBook => 'ספר מחירים';

	/// he: 'סריקת קבלה'
	String get receiptScan => 'סריקת קבלה';

	/// he: 'עלות משוערת'
	String get groceryCost => 'עלות משוערת';

	/// he: 'תזכורת קניות'
	String get shoppingReminder => 'תזכורת קניות';

	/// he: 'כמה ימי קניות'
	String get multiShoppingDays => 'כמה ימי קניות';

	/// he: 'שפי (העוזר החכם)'
	String get assistant => 'שפי (העוזר החכם)';

	/// he: 'התראות'
	String get notifications => 'התראות';

	/// he: 'תגובה לפוסט שלי'
	String get pushReplyMyPost => 'תגובה לפוסט שלי';

	/// he: 'תגובה בשרשור'
	String get pushReplyThread => 'תגובה בשרשור';

	/// he: 'הזמנה לשיתוף'
	String get pushShareInvite => 'הזמנה לשיתוף';

	/// he: 'עדכון במתכון משותף'
	String get pushSharedUpdate => 'עדכון במתכון משותף';

	/// he: 'תשובה מהתמיכה'
	String get pushAdminReply => 'תשובה מהתמיכה';

	/// he: 'הודעות יזומות'
	String get pushAnnouncements => 'הודעות יזומות';

	/// he: 'פרימיום'
	String get premium => 'פרימיום';

	/// he: 'תרגום תוכן'
	String get contentTranslation => 'תרגום תוכן';

	/// he: 'מראה'
	String get theming => 'מראה';

	/// he: 'סיור מודרך'
	String get walkthrough => 'סיור מודרך';

	/// he: 'ספר הדרכה'
	String get tutorialBook => 'ספר הדרכה';

	/// he: 'משוב'
	String get feedback => 'משוב';

	/// he: 'שפי בתוך פריט'
	String get assistantScoped => 'שפי בתוך פריט';

	/// he: 'דיבור עם שפי'
	String get assistantVoice => 'דיבור עם שפי';

	/// he: 'מכשיר אחד לחשבון'
	String get singleSession => 'מכשיר אחד לחשבון';

	/// he: 'הרשמה בלי טלפון (Google/Apple)'
	String get phoneOptional => 'הרשמה בלי טלפון (Google/Apple)';

	/// he: 'ווידג'טים למסך הבית'
	String get homeWidgets => 'ווידג\'טים למסך הבית';

	/// he: 'היי שפי'
	String get wakeWord => 'היי שפי';

	/// he: 'שפי דרך Siri ו-Gemini'
	String get voiceAssistants => 'שפי דרך Siri ו-Gemini';

	/// he: 'אייקון שפי'
	String get shefiLauncher => 'אייקון שפי';

	/// he: 'מה חדש'
	String get whatsNew => 'מה חדש';

	/// he: 'צ'אט תמיכה'
	String get supportChat => 'צ\'אט תמיכה';

	/// he: 'בקשת דירוג בחנות'
	String get storeReview => 'בקשת דירוג בחנות';

	/// he: 'קיצורי דרך באייקון'
	String get quickActions => 'קיצורי דרך באייקון';

	/// he: 'רכישה באתר'
	String get webCheckout => 'רכישה באתר';

	/// he: 'תמונה מסרטון'
	String get socialVideoPhoto => 'תמונה מסרטון';

	/// he: 'קישור למתכון המקורי'
	String get recipeSourceLink => 'קישור למתכון המקורי';

	/// he: 'מחיקת מתכון'
	String get deleteRecipe => 'מחיקת מתכון';

	/// he: 'כותרות לקבוצות מצרכים'
	String get ingredientSections => 'כותרות לקבוצות מצרכים';

	/// he: 'הצעות מתכונים לפי העדפות'
	String get recipeSuggestions => 'הצעות מתכונים לפי העדפות';

	/// he: 'רכישה באתר (ישראל)'
	String get webCheckoutIl => 'רכישה באתר (ישראל)';

	/// he: 'רכישה באתר (חו"ל)'
	String get webCheckoutIntl => 'רכישה באתר (חו"ל)';

	/// he: 'בוט וואטסאפ לרשימת קניות'
	String get whatsappBot => 'בוט וואטסאפ לרשימת קניות';

	/// he: 'סינון קללות בקהילה'
	String get profanityFilter => 'סינון קללות בקהילה';

	/// he: 'כפתור דירוג בחנות'
	String get rateApp => 'כפתור דירוג בחנות';

	/// he: 'מסך פרימיום אחרי ההרשמה'
	String get paywallFirstRun => 'מסך פרימיום אחרי ההרשמה';

	/// he: 'הצעת פרימיום ברגעים טובים'
	String get paywallMoments => 'הצעת פרימיום ברגעים טובים';

	/// he: 'הצעת פרימיום כשהמכסה נגמרת'
	String get paywallOnQuota => 'הצעת פרימיום כשהמכסה נגמרת';

	/// he: 'תזכורות לניסיון פרימיום'
	String get trialNudges => 'תזכורות לניסיון פרימיום';

	/// he: 'פעולה בלחיצה על הודעה'
	String get notificationActions => 'פעולה בלחיצה על הודעה';

	/// he: 'כפתור בישול בספר'
	String get bookCookMode => 'כפתור בישול בספר';

	/// he: 'בחירת זמן טיימר מטווח'
	String get cookTimerRange => 'בחירת זמן טיימר מטווח';

	/// he: 'הקראת השלב במעבר'
	String get cookVoiceReadStep => 'הקראת השלב במעבר';

	/// he: 'רשימת המתכונים שבישלתם הכי הרבה'
	String get mostCookedList => 'רשימת המתכונים שבישלתם הכי הרבה';

	/// he: 'בחירת תצוגת מתכונים'
	String get recipeViewModes => 'בחירת תצוגת מתכונים';

	/// he: 'סידור מתכונים בגרירה'
	String get recipeReorder => 'סידור מתכונים בגרירה';

	/// he: 'סידור ספרים בגרירה'
	String get bookReorder => 'סידור ספרים בגרירה';
}

// Path: adminConfig
class Translations$adminConfig$he {
	Translations$adminConfig$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'כל ערך כאן הוא ה-Remote Config של Firebase. שינוי מתפרסם מיד לכל המשתמשים (ערכי ברירת המחדל; תנאים בקונסול נשארים כפי שהם).'
	String get intro => 'כל ערך כאן הוא ה-Remote Config של Firebase. שינוי מתפרסם מיד לכל המשתמשים (ערכי ברירת המחדל; תנאים בקונסול נשארים כפי שהם).';

	/// he: 'לא הצלחנו לטעון את התצורה'
	String get loadFailed => 'לא הצלחנו לטעון את התצורה';

	/// he: 'הפרסום נכשל. בדקו את הערך ונסו שוב'
	String get saveFailed => 'הפרסום נכשל. בדקו את הערך ונסו שוב';

	/// he: 'שתיהן'
	String get platformBoth => 'שתיהן';

	/// he: 'כמו שתיהן'
	String get platformFollows => 'כמו שתיהן';

	/// he: '"שתיהן" קובע את הערך לשתי החנויות ומבטל ערכים נפרדים. Android או iOS לבד משנה רק את החנות הזו. נקרא גם בגרסאות שכבר בחנויות.'
	String get platformHint => '"שתיהן" קובע את הערך לשתי החנויות ומבטל ערכים נפרדים. Android או iOS לבד משנה רק את החנות הזו. נקרא גם בגרסאות שכבר בחנויות.';

	/// he: 'לחייב עדכון?'
	String get minVersionTitle => 'לחייב עדכון?';

	/// he: 'גרסה מינימלית $value גבוהה מהגרסה שמותקנת כאן ($current). כל מכשיר עם גרסה נמוכה ממנה, כולל זה, יקבל מסך עדכון בלי אפשרות לדלג. ודאו שהגרסה הזו כבר בחנויות.'
	String minVersionBody({required Object value, required Object current}) => 'גרסה מינימלית ${value} גבוהה מהגרסה שמותקנת כאן (${current}). כל מכשיר עם גרסה נמוכה ממנה, כולל זה, יקבל מסך עדכון בלי אפשרות לדלג. ודאו שהגרסה הזו כבר בחנויות.';

	/// he: 'לחייב עדכון'
	String get minVersionConfirm => 'לחייב עדכון';

	/// he: '״$name״ פורסם'
	String saved({required Object name}) => '״${name}״ פורסם';

	/// he: '$n הגדרות'
	String count({required Object n}) => '${n} הגדרות';

	/// he: 'חיפוש בכל ההגדרות'
	String get searchAll => 'חיפוש בכל ההגדרות';

	/// he: 'חיפוש ב$section'
	String searchIn({required Object section}) => 'חיפוש ב${section}';

	/// he: 'אין הגדרה שמתאימה ל״$query״'
	String noResults({required Object query}) => 'אין הגדרה שמתאימה ל״${query}״';

	/// he: 'הכל'
	String get filterAll => 'הכל';

	/// he: 'ניקוי החיפוש'
	String get clearSearch => 'ניקוי החיפוש';

	/// he: 'אין פיצ׳רים במצב הזה'
	String get noFlagsInState => 'אין פיצ׳רים במצב הזה';

	late final Translations$adminConfig$groups$he groups = Translations$adminConfig$groups$he.internal(_root);
	late final Translations$adminConfig$flag$he flag = Translations$adminConfig$flag$he.internal(_root);
	late final Translations$adminConfig$labels$he labels = Translations$adminConfig$labels$he.internal(_root);
}

// Path: wakeWord
class Translations$wakeWord$he {
	Translations$wakeWord$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'היי שפי'
	String get title => 'היי שפי';

	/// he: 'פותחים שיחה עם שפי בקול, בלי לגעת בטלפון'
	String get hint => 'פותחים שיחה עם שפי בקול, בלי לגעת בטלפון';

	/// he: 'אומרים "היי שפי" ושפי נפתח ומקשיב. אפשר גם להמשיך באותו משפט, ושפי יענה ישר.'
	String get intro => 'אומרים "היי שפי" ושפי נפתח ומקשיב. אפשר גם להמשיך באותו משפט, ושפי יענה ישר.';

	List<String> get examples => [
		'היי שפי',
		'היי שפי, מה לבשל היום?',
		'היי שפי, תוסיף חלב לרשימת הקניות',
		'היי שפי, תפעיל טיימר לעשר דקות',
	];

	/// he: 'להקשיב ל"היי שפי"'
	String get enable => 'להקשיב ל"היי שפי"';

	/// he: 'המיקרופון פתוח לזיהוי מילות ההפעלה בלבד. שום הקלטה לא נשמרת.'
	String get enableHint => 'המיקרופון פתוח לזיהוי מילות ההפעלה בלבד. שום הקלטה לא נשמרת.';

	/// he: 'כשהאפליקציה סגורה'
	String get closedTitle => 'כשהאפליקציה סגורה';

	/// he: 'גם כשהאפליקציה סגורה'
	String get background => 'גם כשהאפליקציה סגורה';

	/// he: 'ממשיכים להקשיב ברקע עם התראה קבועה, והמיקרופון מסומן כפעיל. הזיהוי נעשה בטלפון וצורך מעט סוללה. ההאזנה נעצרת כשהמסך כבוי, ואחרי הפעלה מחדש של הטלפון צריך לפתוח את האפליקציה פעם אחת.'
	String get backgroundHint => 'ממשיכים להקשיב ברקע עם התראה קבועה, והמיקרופון מסומן כפעיל. הזיהוי נעשה בטלפון וצורך מעט סוללה. ההאזנה נעצרת כשהמסך כבוי, ואחרי הפעלה מחדש של הטלפון צריך לפתוח את האפליקציה פעם אחת.';

	/// he: 'פתיחה ישירה מהרקע'
	String get openDirectly => 'פתיחה ישירה מהרקע';

	/// he: 'בלי ההרשאה "הצגה מעל אפליקציות אחרות" שפי יופיע כהתראה שצריך ללחוץ עליה. לחצו כדי לאשר.'
	String get openDirectlyHint => 'בלי ההרשאה "הצגה מעל אפליקציות אחרות" שפי יופיע כהתראה שצריך ללחוץ עליה. לחצו כדי לאשר.';

	/// he: 'מאושר: שפי נפתח מיד, גם מתוך אפליקציה אחרת'
	String get openDirectlyGranted => 'מאושר: שפי נפתח מיד, גם מתוך אפליקציה אחרת';

	/// he: 'ב-iOS אפליקציה סגורה לא יכולה להקשיב למיקרופון. כשהאפליקציה סגורה, פשוט אומרים לסירי:'
	String get siriBody => 'ב-iOS אפליקציה סגורה לא יכולה להקשיב למיקרופון. כשהאפליקציה סגורה, פשוט אומרים לסירי:';

	List<String> get siriPhrases => [
		'היי סירי, היי שפי',
		'היי סירי, לדבר עם שפי ב-Easy Plate',
	];

	/// he: 'באנדרואיד "היי שפי" מזוהה בתוך הטלפון על ידי מודל קטן, בלי אינטרנט: עד שהוא נשמע, שום שמע לא יוצא מהמכשיר. רק הבקשה שאומרים אחריו עוברת לזיהוי הדיבור של Google. EasyPlate לא מקליטה ולא שומרת שמע.'
	String get privacyAndroid => 'באנדרואיד "היי שפי" מזוהה בתוך הטלפון על ידי מודל קטן, בלי אינטרנט: עד שהוא נשמע, שום שמע לא יוצא מהמכשיר. רק הבקשה שאומרים אחריו עוברת לזיהוי הדיבור של Google. EasyPlate לא מקליטה ולא שומרת שמע.';

	/// he: 'הזיהוי נעשה במכשיר כשהוא תומך בכך, אחרת בשירות הזיהוי של Apple. EasyPlate לא מקליטה ולא שומרת שמע.'
	String get privacyIos => 'הזיהוי נעשה במכשיר כשהוא תומך בכך, אחרת בשירות הזיהוי של Apple. EasyPlate לא מקליטה ולא שומרת שמע.';

	/// he: 'צריך את המיקרופון'
	String get permissionTitle => 'צריך את המיקרופון';

	/// he: 'כדי לשמוע "היי שפי" צריך לאשר גישה למיקרופון (וב-iOS גם לזיהוי דיבור).'
	String get permissionDenied => 'כדי לשמוע "היי שפי" צריך לאשר גישה למיקרופון (וב-iOS גם לזיהוי דיבור).';

	/// he: 'לא הצלחנו לשנות את "היי שפי" כרגע. נסו שוב.'
	String get toggleFailed => 'לא הצלחנו לשנות את "היי שפי" כרגע. נסו שוב.';

	/// he: 'פתיחת ההגדרות'
	String get openSettings => 'פתיחת ההגדרות';

	/// he: 'שפי מקשיב'
	String get notificationTitle => 'שפי מקשיב';

	/// he: 'אמרו "היי שפי" כדי להתחיל שיחה'
	String get notificationBody => 'אמרו "היי שפי" כדי להתחיל שיחה';

	/// he: 'להפסיק'
	String get notificationStop => 'להפסיק';

	/// he: 'שפי כאן'
	String get heardTitle => 'שפי כאן';

	/// he: 'הקישו כדי לדבר עם שפי'
	String get heardBody => 'הקישו כדי לדבר עם שפי';

	/// he: 'האזנה ל"היי שפי"'
	String get channelListening => 'האזנה ל"היי שפי"';

	/// he: 'שפי שמע אתכם'
	String get channelHeard => 'שפי שמע אתכם';

	/// he: 'שפי מקשיב…'
	String get overlayListening => 'שפי מקשיב…';

	/// he: 'שפי חושב…'
	String get overlayThinking => 'שפי חושב…';

	/// he: 'לא שמעתי. נסו שוב.'
	String get overlayNoSpeech => 'לא שמעתי. נסו שוב.';

	/// he: 'כתבו לשפי…'
	String get overlayHint => 'כתבו לשפי…';

	/// he: 'הקישו על המיקרופון או כתבו'
	String get overlayTapToTalk => 'הקישו על המיקרופון או כתבו';
}

// Path: voiceAssistants
class Translations$voiceAssistants$he {
	Translations$voiceAssistants$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שפי דרך Siri ו-Gemini'
	String get title => 'שפי דרך Siri ו-Gemini';

	/// he: 'אפשר לבקש משפי דברים דרך העוזר של הטלפון, גם ברכב, בלי לפתוח את האפליקציה. שפי עושה את הפעולה והעוזר מקריא את התשובה.'
	String get intro => 'אפשר לבקש משפי דברים דרך העוזר של הטלפון, גם ברכב, בלי לפתוח את האפליקציה. שפי עושה את הפעולה והעוזר מקריא את התשובה.';

	/// he: 'אומרים "היי סירי, היי שפי". סירי שואלת מה לבקש, ואז אומרים את הבקשה. עובד גם ב-CarPlay בלחיצה על כפתור המיקרופון בהגה.'
	String get iosHow => 'אומרים "היי סירי, היי שפי". סירי שואלת מה לבקש, ואז אומרים את הבקשה. עובד גם ב-CarPlay בלחיצה על כפתור המיקרופון בהגה.';

	List<String> get iosExamples => [
		'תוסיף חלב וביצים לרשימת הקניות',
		'מה בתפריט היום?',
		'מה נשאר לקנות?',
		'כמה זמן מבשלים אורז?',
	];

	/// he: 'באנדרואיד, דרך Gemini: אומרים "פתח את Easy Plate" (או לוחצים על האייקון "שפי"), ושפי נפתח מוכן להקשיב. המיקרופון של EasyPlate סגור עד אז.'
	String get androidHow => 'באנדרואיד, דרך Gemini: אומרים "פתח את Easy Plate" (או לוחצים על האייקון "שפי"), ושפי נפתח מוכן להקשיב. המיקרופון של EasyPlate סגור עד אז.';

	/// he: 'בקול אי אפשר למחוק, לייבא מקישור או לפתוח מסכים. את אלה עושים באפליקציה.'
	String get limits => 'בקול אי אפשר למחוק, לייבא מקישור או לפתוח מסכים. את אלה עושים באפליקציה.';

	/// he: 'כדי לדבר עם שפי צריך קודם להתחבר לאפליקציית EasyPlate.'
	String get signedOut => 'כדי לדבר עם שפי צריך קודם להתחבר לאפליקציית EasyPlate.';

	/// he: 'לא שמעתי בקשה. נסו שוב.'
	String get empty => 'לא שמעתי בקשה. נסו שוב.';

	/// he: 'שפי זמין לחשבון פרימיום. אפשר לשדרג באפליקציה EasyPlate.'
	String get premiumOnly => 'שפי זמין לחשבון פרימיום. אפשר לשדרג באפליקציה EasyPlate.';

	/// he: 'שפי לא זמין כרגע.'
	String get unavailable => 'שפי לא זמין כרגע.';

	/// he: 'שפי לא הצליח לענות כרגע. נסו שוב בעוד רגע.'
	String get failed => 'שפי לא הצליח לענות כרגע. נסו שוב בעוד רגע.';

	/// he: 'בשמחה! אני כאן כשתצטרכו.'
	String get goodbye => 'בשמחה! אני כאן כשתצטרכו.';

	/// he: 'פתיחה דרך Gemini נכנסת לשפי'
	String get geminiOpensShefi => 'פתיחה דרך Gemini נכנסת לשפי';

	/// he: 'אומרים ל-Gemini "פתח את Easy Plate", והאפליקציה נפתחת ישר בשיחה עם שפי, מוכן להקשיב. המיקרופון של EasyPlate לא פתוח לפני כן. פתיחה רגילה מהאייקון נשארת למסך הבית.'
	String get geminiOpensShefiHint => 'אומרים ל-Gemini "פתח את Easy Plate", והאפליקציה נפתחת ישר בשיחה עם שפי, מוכן להקשיב. המיקרופון של EasyPlate לא פתוח לפני כן. פתיחה רגילה מהאייקון נשארת למסך הבית.';

	/// he: 'כחלון צף'
	String get geminiPanel => 'כחלון צף';

	/// he: 'שפי נפתח כחלון צף בתחתית המסך, מעל מה שהיה פתוח, ולא כאפליקציה. לחיצה מחוץ לחלון מחזירה אותך למה שהיית בו.'
	String get geminiPanelHint => 'שפי נפתח כחלון צף בתחתית המסך, מעל מה שהיה פתוח, ולא כאפליקציה. לחיצה מחוץ לחלון מחזירה אותך למה שהיית בו.';
}

// Path: adminUser
class Translations$adminUser$he {
	Translations$adminUser$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פרטים מלאים'
	String get open => 'פרטים מלאים';

	/// he: 'סקירה'
	String get tabOverview => 'סקירה';

	/// he: 'פעילות'
	String get tabActivity => 'פעילות';

	/// he: 'תוכן'
	String get tabContent => 'תוכן';

	/// he: 'פרסומים'
	String get tabPublished => 'פרסומים';

	/// he: 'עוד'
	String get tabMore => 'עוד';

	/// he: 'אוסף את כל המידע…'
	String get loading => 'אוסף את כל המידע…';

	/// he: 'לא הצלחנו לטעון את המשתמש'
	String get failed => 'לא הצלחנו לטעון את המשתמש';

	/// he: 'חלק מהמידע לא נטען: $names'
	String partial({required Object names}) => 'חלק מהמידע לא נטען: ${names}';

	/// he: 'העתקת uid'
	String get copyUid => 'העתקת uid';

	/// he: 'הועתק'
	String get copied => 'הועתק';

	/// he: 'מחובר עכשיו'
	String get online => 'מחובר עכשיו';

	/// he: 'חסום'
	String get blocked => 'חסום';

	/// he: 'משק בית'
	String get household => 'משק בית';

	/// he: 'פרופיל'
	String get profile => 'פרופיל';

	/// he: 'מייל'
	String get email => 'מייל';

	/// he: 'טלפון'
	String get phone => 'טלפון';

	/// he: 'uid'
	String get uid => 'uid';

	/// he: 'הרשאה'
	String get permission => 'הרשאה';

	/// he: 'מנהל'
	String get permissionAdmin => 'מנהל';

	/// he: 'משתמש'
	String get permissionUser => 'משתמש';

	/// he: 'מנהל וסופר-משתמש ניתנים מתפריט הפעולות בטאב החשבונות; לא על החשבון שלך'
	String get permissionHint => 'מנהל וסופר-משתמש ניתנים מתפריט הפעולות בטאב החשבונות; לא על החשבון שלך';

	/// he: 'הצטרף'
	String get joined => 'הצטרף';

	/// he: 'נראה לאחרונה'
	String get lastSeen => 'נראה לאחרונה';

	/// he: 'מכשיר'
	String get device => 'מכשיר';

	/// he: 'גרסה'
	String get version => 'גרסה';

	/// he: 'שפה'
	String get language => 'שפה';

	/// he: 'יום קניות'
	String get shoppingDay => 'יום קניות';

	/// he: 'העדפות תזונה'
	String get diet => 'העדפות תזונה';

	/// he: 'מנוי'
	String get plan => 'מנוי';

	/// he: 'מקור'
	String get planSource => 'מקור';

	/// he: 'בתוקף עד'
	String get planUntil => 'בתוקף עד';

	/// he: 'נעול ידנית'
	String get planLocked => 'נעול ידנית';

	/// he: 'אין'
	String get none => 'אין';

	/// he: 'חיבור למכשיר'
	String get session => 'חיבור למכשיר';

	/// he: 'מחובר מאז'
	String get sessionSince => 'מחובר מאז';

	/// he: 'עד'
	String get sessionUntil => 'עד';

	/// he: 'אין חיבור פעיל'
	String get noSession => 'אין חיבור פעיל';

	/// he: 'משק בית'
	String get householdTitle => 'משק בית';

	/// he: '$count חברים'
	String householdMembers({required Object count}) => '${count} חברים';

	/// he: 'בעלים'
	String get householdOwner => 'בעלים';

	/// he: 'הודעת החסימה'
	String get statusMessage => 'הודעת החסימה';

	/// he: 'שימוש ב-AI'
	String get ai => 'שימוש ב-AI';

	/// he: '$count קריאות'
	String aiCalls({required Object count}) => '${count} קריאות';

	/// he: '$count טוקנים'
	String aiTokens({required Object count}) => '${count} טוקנים';

	/// he: 'קריאה אחרונה'
	String get aiLast => 'קריאה אחרונה';

	/// he: 'שימוש היום'
	String get today => 'שימוש היום';

	/// he: 'אין שימוש היום'
	String get todayEmpty => 'אין שימוש היום';

	/// he: 'סיכום'
	String get counts => 'סיכום';

	/// he: 'הכל'
	String get all => 'הכל';

	/// he: 'אין פעילות להצגה'
	String get noActivity => 'אין פעילות להצגה';

	/// he: 'אין פריטים'
	String get noItems => 'אין פריטים';

	/// he: '$count פריטים'
	String items({required Object count}) => '${count} פריטים';

	late final Translations$adminUser$groups$he groups = Translations$adminUser$groups$he.internal(_root);
	late final Translations$adminUser$kinds$he kinds = Translations$adminUser$kinds$he.internal(_root);
	late final Translations$adminUser$collections$he collections = Translations$adminUser$collections$he.internal(_root);
	late final Translations$adminUser$sections$he sections = Translations$adminUser$sections$he.internal(_root);

	/// he: '$count לייקים'
	String likes({required Object count}) => '${count} לייקים';

	/// he: '$count תגובות'
	String replies({required Object count}) => '${count} תגובות';

	/// he: 'התוכן נשמר במשק הבית המשותף'
	String get householdData => 'התוכן נשמר במשק הבית המשותף';

	/// he: 'פעולות'
	String get actions => 'פעולות';

	/// he: 'שיתופים'
	String get tabShares => 'שיתופים';

	late final Translations$adminUser$shares$he shares = Translations$adminUser$shares$he.internal(_root);

	/// he: 'סופר-משתמש'
	String get permissionSuperuser => 'סופר-משתמש';
}

// Path: quickActions
class Translations$quickActions$he {
	Translations$quickActions$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'דבר עם שפי'
	String get shefi => 'דבר עם שפי';

	/// he: 'הוספה לרשימת קניות'
	String get groceryAdd => 'הוספה לרשימת קניות';

	/// he: 'הוספת קבלה'
	String get receipt => 'הוספת קבלה';

	/// he: 'פנייה לתמיכה'
	String get support => 'פנייה לתמיכה';
}

// Path: countries
class Translations$countries$he {
	Translations$countries$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ישראל'
	String get IL => 'ישראל';

	/// he: 'ארצות הברית'
	String get US => 'ארצות הברית';

	/// he: 'קנדה'
	String get CA => 'קנדה';

	/// he: 'בריטניה'
	String get GB => 'בריטניה';

	/// he: 'צרפת'
	String get FR => 'צרפת';

	/// he: 'רוסיה'
	String get RU => 'רוסיה';

	/// he: 'אוקראינה'
	String get UA => 'אוקראינה';

	/// he: 'גרמניה'
	String get DE => 'גרמניה';

	/// he: 'ספרד'
	String get ES => 'ספרד';

	/// he: 'איטליה'
	String get IT => 'איטליה';

	/// he: 'הולנד'
	String get NL => 'הולנד';

	/// he: 'בלגיה'
	String get BE => 'בלגיה';

	/// he: 'שווייץ'
	String get CH => 'שווייץ';

	/// he: 'איחוד האמירויות'
	String get AE => 'איחוד האמירויות';

	/// he: 'הרשות הפלסטינית'
	String get PS => 'הרשות הפלסטינית';

	/// he: 'ירדן'
	String get JO => 'ירדן';

	/// he: 'מצרים'
	String get EG => 'מצרים';

	/// he: 'מרוקו'
	String get MA => 'מרוקו';

	/// he: 'אתיופיה'
	String get ET => 'אתיופיה';

	/// he: 'אוסטרליה'
	String get AU => 'אוסטרליה';

	/// he: 'ברזיל'
	String get BR => 'ברזיל';
}

// Path: whatsappBot
class Translations$whatsappBot$he {
	Translations$whatsappBot$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'חיבור לוואטסאפ'
	String get title => 'חיבור לוואטסאפ';

	/// he: 'הוספת מצרכים לרשימת הקניות בהודעת וואטסאפ'
	String get hint => 'הוספת מצרכים לרשימת הקניות בהודעת וואטסאפ';

	/// he: 'וואטסאפ מחובר'
	String get connected => 'וואטסאפ מחובר';

	/// he: 'וואטסאפ לא מחובר'
	String get notConnected => 'וואטסאפ לא מחובר';

	/// he: 'כתבו לבוט של EasyPlate בוואטסאפ מה לקנות — "חלב, 2 כיכרות לחם ושמן זית" — והמצרכים נכנסים לרשימת הקניות שלכם.'
	String get intro => 'כתבו לבוט של EasyPlate בוואטסאפ מה לקנות — "חלב, 2 כיכרות לחם ושמן זית" — והמצרכים נכנסים לרשימת הקניות שלכם.';

	/// he: 'איך מחברים'
	String get howTitle => 'איך מחברים';

	/// he: 'לוחצים על "קבלת קוד חיבור" ומקבלים קוד בן 6 ספרות.'
	String get step1 => 'לוחצים על "קבלת קוד חיבור" ומקבלים קוד בן 6 ספרות.';

	/// he: 'לוחצים על "שליחת הקוד בוואטסאפ" — נפתחת שיחה עם הבוט וההודעה כבר כתובה.'
	String get step2 => 'לוחצים על "שליחת הקוד בוואטסאפ" — נפתחת שיחה עם הבוט וההודעה כבר כתובה.';

	/// he: 'שולחים את ההודעה. המספר שממנו נשלחה מתחבר לחשבון.'
	String get step3 => 'שולחים את ההודעה. המספר שממנו נשלחה מתחבר לחשבון.';

	/// he: 'קבלת קוד חיבור'
	String get getCode => 'קבלת קוד חיבור';

	/// he: 'קוד החיבור שלך'
	String get yourCode => 'קוד החיבור שלך';

	/// he: 'בתוקף עד $time'
	String validUntil({required Object time}) => 'בתוקף עד ${time}';

	/// he: 'העתקה'
	String get copy => 'העתקה';

	/// he: 'הקוד הועתק'
	String get copied => 'הקוד הועתק';

	/// he: 'שליחת הקוד בוואטסאפ'
	String get sendCode => 'שליחת הקוד בוואטסאפ';

	/// he: 'קוד החיבור שלי ל-EasyPlate: $code'
	String codeMessage({required Object code}) => 'קוד החיבור שלי ל-EasyPlate: ${code}';

	/// he: 'אחרי השליחה המסך יתעדכן לבד.'
	String get waiting => 'אחרי השליחה המסך יתעדכן לבד.';

	/// he: 'קוד חדש'
	String get newCode => 'קוד חדש';

	/// he: 'מספר מחובר'
	String get linkedNumber => 'מספר מחובר';

	/// he: 'שימוש החודש'
	String get usageTitle => 'שימוש החודש';

	/// he: '$used מתוך $limit הודעות חודשיות נוצלו'
	String usage({required Object used, required Object limit}) => '${used} מתוך ${limit} הודעות חודשיות נוצלו';

	/// he: 'פרימיום'
	String get premiumTag => 'פרימיום';

	/// he: 'במסלול החינמי יש מכסה חודשית. הודעה בלי מצרכים לא נספרת.'
	String get freeNote => 'במסלול החינמי יש מכסה חודשית. הודעה בלי מצרכים לא נספרת.';

	/// he: 'המכסה החודשית נוצלה. היא מתאפסת בתחילת החודש הבא, או בשדרוג לפרימיום.'
	String get quotaReached => 'המכסה החודשית נוצלה. היא מתאפסת בתחילת החודש הבא, או בשדרוג לפרימיום.';

	/// he: 'שדרוג לפרימיום'
	String get upgrade => 'שדרוג לפרימיום';

	/// he: 'לאיזו רשימה להוסיף'
	String get targetList => 'לאיזו רשימה להוסיף';

	/// he: 'אוטומטי (הרשימה הראשית)'
	String get targetAuto => 'אוטומטי (הרשימה הראשית)';

	/// he: 'רשימות משותפות לא מופיעות כאן — הבוט מוסיף רק לרשימות שלך.'
	String get targetHint => 'רשימות משותפות לא מופיעות כאן — הבוט מוסיף רק לרשימות שלך.';

	/// he: 'פתיחת שיחה עם הבוט'
	String get openChat => 'פתיחת שיחה עם הבוט';

	/// he: 'ניתוק המספר'
	String get unlink => 'ניתוק המספר';

	/// he: 'לנתק את המספר מהבוט? הודעות ממנו כבר לא ייכנסו לרשימת הקניות. אפשר לחבר שוב מתי שרוצים.'
	String get unlinkConfirm => 'לנתק את המספר מהבוט? הודעות ממנו כבר לא ייכנסו לרשימת הקניות. אפשר לחבר שוב מתי שרוצים.';

	/// he: 'המספר נותק'
	String get unlinked => 'המספר נותק';

	/// he: 'החיבור לוואטסאפ לא זמין כרגע.'
	String get unavailable => 'החיבור לוואטסאפ לא זמין כרגע.';

	/// he: 'הרשימה הזו כבר לא קיימת או שאי אפשר לערוך אותה.'
	String get listGone => 'הרשימה הזו כבר לא קיימת או שאי אפשר לערוך אותה.';

	/// he: 'משהו השתבש. נסו שוב.'
	String get failed => 'משהו השתבש. נסו שוב.';

	/// he: 'אין חיבור לאינטרנט. בדקו את החיבור ונסו שוב.'
	String get offline => 'אין חיבור לאינטרנט. בדקו את החיבור ונסו שוב.';

	/// he: 'הבוט עוד לא הוגדר. נסו שוב מאוחר יותר.'
	String get botNotReady => 'הבוט עוד לא הוגדר. נסו שוב מאוחר יותר.';

	/// he: 'לא הצלחנו לפתוח את וואטסאפ. ודאו שהאפליקציה מותקנת.'
	String get cannotOpen => 'לא הצלחנו לפתוח את וואטסאפ. ודאו שהאפליקציה מותקנת.';

	/// he: 'ניסיון חוזר'
	String get retry => 'ניסיון חוזר';
}

// Path: recipe.viewModes
class Translations$recipe$viewModes$he {
	Translations$recipe$viewModes$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'תצוגה'
	String get title => 'תצוגה';

	/// he: 'גדול'
	String get one => 'גדול';

	/// he: 'מתכון אחד בשורה, תמונה גדולה'
	String get oneHint => 'מתכון אחד בשורה, תמונה גדולה';

	/// he: '2 בשורה'
	String get two => '2 בשורה';

	/// he: 'שני כרטיסים בשורה (ברירת מחדל)'
	String get twoHint => 'שני כרטיסים בשורה (ברירת מחדל)';

	/// he: '4 בשורה'
	String get four => '4 בשורה';

	/// he: 'תמונות קטנות, הרבה מתכונים במבט אחד'
	String get fourHint => 'תמונות קטנות, הרבה מתכונים במבט אחד';

	/// he: 'רשימה'
	String get list => 'רשימה';

	/// he: 'תמונה קטנה, שם, זמן וקלוריות'
	String get listHint => 'תמונה קטנה, שם, זמן וקלוריות';

	/// he: 'רשימה מצומצמת'
	String get compact => 'רשימה מצומצמת';

	/// he: 'טקסט בלבד, צפוף, לאוסף גדול'
	String get compactHint => 'טקסט בלבד, צפוף, לאוסף גדול';

	/// he: 'מגזין'
	String get magazine => 'מגזין';

	/// he: 'כרטיס גדול ואחריו שניים, לסירוגין'
	String get magazineHint => 'כרטיס גדול ואחריו שניים, לסירוגין';

	/// he: 'מגזין פסיפס'
	String get mosaic => 'מגזין פסיפס';

	/// he: 'שניים קצרים לצד אחד גבוה, מתחלף בכל שורה'
	String get mosaicHint => 'שניים קצרים לצד אחד גבוה, מתחלף בכל שורה';

	/// he: 'סידור בגרירה'
	String get reorder => 'סידור בגרירה';

	/// he: 'החזיקו מתכון וגררו אותו למקום חדש'
	String get reorderHint => 'החזיקו מתכון וגררו אותו למקום חדש';

	/// he: 'חזרה לסדר המקורי'
	String get reorderReset => 'חזרה לסדר המקורי';

	/// he: 'סיום'
	String get reorderDone => 'סיום';
}

// Path: walkthrough.topics
class Translations$walkthrough$topics$he {
	Translations$walkthrough$topics$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$walkthrough$topics$addRecipe$he addRecipe = Translations$walkthrough$topics$addRecipe$he.internal(_root);
	late final Translations$walkthrough$topics$myRecipes$he myRecipes = Translations$walkthrough$topics$myRecipes$he.internal(_root);
	late final Translations$walkthrough$topics$library$he library = Translations$walkthrough$topics$library$he.internal(_root);
	late final Translations$walkthrough$topics$mealPlan$he mealPlan = Translations$walkthrough$topics$mealPlan$he.internal(_root);
	late final Translations$walkthrough$topics$groceries$he groceries = Translations$walkthrough$topics$groceries$he.internal(_root);
	late final Translations$walkthrough$topics$community$he community = Translations$walkthrough$topics$community$he.internal(_root);
	late final Translations$walkthrough$topics$account$he account = Translations$walkthrough$topics$account$he.internal(_root);
	late final Translations$walkthrough$topics$settings$he settings = Translations$walkthrough$topics$settings$he.internal(_root);
}

// Path: walkthrough.demo
class Translations$walkthrough$demo$he {
	Translations$walkthrough$demo$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הדרכה'
	String get bookTitle => 'הדרכה';

	/// he: 'תפריט הדרכה'
	String get planName => 'תפריט הדרכה';

	/// he: 'ארוחת ערב'
	String get mealName => 'ארוחת ערב';

	/// he: 'עגבניות'
	String get groceryItem => 'עגבניות';

	/// he: 'שקשוקה ירושלמית מצרכים: 400 גרם עגבניות מרוסקות 4 ביצים בצל אחד 2 כפות שמן זית כפית פפריקה מתוקה קורט מלח הכנה: 1. מחממים שמן זית במחבת ומטגנים את הבצל עד להזהבה. 2. מוסיפים את העגבניות והפפריקה ומבשלים 10 דקות על אש נמוכה. 3. שוברים את הביצים לתוך הרוטב, מכסים ומבשלים עד שהחלבון מתקשה.'
	String get recipeText => 'שקשוקה ירושלמית\n\nמצרכים:\n400 גרם עגבניות מרוסקות\n4 ביצים\nבצל אחד\n2 כפות שמן זית\nכפית פפריקה מתוקה\nקורט מלח\n\nהכנה:\n1. מחממים שמן זית במחבת ומטגנים את הבצל עד להזהבה.\n2. מוסיפים את העגבניות והפפריקה ומבשלים 10 דקות על אש נמוכה.\n3. שוברים את הביצים לתוך הרוטב, מכסים ומבשלים עד שהחלבון מתקשה.';
}

// Path: feedback.reasons
class Translations$feedback$reasons$he {
	Translations$feedback$reasons$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'תקלה (באג)'
	String get bug => 'תקלה (באג)';

	/// he: 'הצעה לשיפור'
	String get suggestion => 'הצעה לשיפור';

	/// he: 'חשבון והתחברות'
	String get account => 'חשבון והתחברות';

	/// he: 'פרימיום ותשלום'
	String get billing => 'פרימיום ותשלום';

	/// he: 'שיתוף ושותפים'
	String get sharing => 'שיתוף ושותפים';

	/// he: 'הוספת מתכונים ו-AI'
	String get recipes => 'הוספת מתכונים ו-AI';

	/// he: 'אחר'
	String get other => 'אחר';
}

// Path: adminDashboard.actions
class Translations$adminDashboard$actions$he {
	Translations$adminDashboard$actions$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'קריאת מתכון מטקסט'
	String get recipe_text => 'קריאת מתכון מטקסט';

	/// he: 'קריאת מתכון מתמונה'
	String get recipe_photo => 'קריאת מתכון מתמונה';

	/// he: 'קריאת מתכון מ־PDF'
	String get recipe_pdf => 'קריאת מתכון מ־PDF';

	/// he: 'קריאת מתכון מהקלטה'
	String get recipe_audio => 'קריאת מתכון מהקלטה';

	/// he: 'קריאת מתכון מקובץ'
	String get recipe_file => 'קריאת מתכון מקובץ';

	/// he: 'קריאת מתכון מקישור'
	String get recipe_url => 'קריאת מתכון מקישור';

	/// he: 'קריאת מתכון מסרטון'
	String get recipe_video => 'קריאת מתכון מסרטון';

	/// he: 'יצירת מתכון חדש'
	String get recipe_generate => 'יצירת מתכון חדש';

	/// he: 'שיפור מתכון'
	String get recipe_refine => 'שיפור מתכון';

	/// he: 'חיפוש מתכונים ברשת'
	String get recipe_search => 'חיפוש מתכונים ברשת';

	/// he: 'הצעות מתכונים'
	String get recipe_suggest => 'הצעות מתכונים';

	/// he: 'חישוב ערכים תזונתיים'
	String get nutrition => 'חישוב ערכים תזונתיים';

	/// he: 'סריקת קבלה'
	String get receipt_scan => 'סריקת קבלה';

	/// he: 'תמונה למתכון'
	String get image_recipe => 'תמונה למתכון';

	/// he: 'כריכה לספר'
	String get image_book_cover => 'כריכה לספר';

	/// he: 'תמונה'
	String get image_other => 'תמונה';

	/// he: 'שיחה עם שפי'
	String get assistant_chat => 'שיחה עם שפי';

	/// he: 'תרגום תוכן'
	String get translate => 'תרגום תוכן';

	/// he: 'בוט וואטסאפ'
	String get whatsapp => 'בוט וואטסאפ';

	/// he: 'תוכן מהקונסולה'
	String get admin => 'תוכן מהקונסולה';

	/// he: 'אחר'
	String get other => 'אחר';
}

// Path: adminDashboard.subHistory
class Translations$adminDashboard$subHistory$he {
	Translations$adminDashboard$subHistory$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'היסטוריית מנוי'
	String get title => 'היסטוריית מנוי';

	/// he: 'אין אירועי מנוי'
	String get empty => 'אין אירועי מנוי';

	/// he: 'הצטרף לפרימיום'
	String get joinedAt => 'הצטרף לפרימיום';

	/// he: 'ביטל לאחרונה'
	String get lastCancelledAt => 'ביטל לאחרונה';

	/// he: 'המנוי הסתיים'
	String get lastEndedAt => 'המנוי הסתיים';

	/// he: 'חידושים'
	String get renewals => 'חידושים';

	/// he: 'בדיקה'
	String get sandbox => 'בדיקה';

	/// he: 'ע״י $email'
	String by({required Object email}) => 'ע״י ${email}';

	late final Translations$adminDashboard$subHistory$steps$he steps = Translations$adminDashboard$subHistory$steps$he.internal(_root);

	/// he: 'תשלום ראשון'
	String get firstPaidAt => 'תשלום ראשון';

	/// he: 'תשלום אחרון'
	String get lastPaidAt => 'תשלום אחרון';
}

// Path: adminDashboard.osPlan
class Translations$adminDashboard$osPlan$he {
	Translations$adminDashboard$osPlan$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'משתמשים ופרימיום לפי מערכת הפעלה'
	String get title => 'משתמשים ופרימיום לפי מערכת הפעלה';

	/// he: 'מערכת'
	String get os => 'מערכת';

	/// he: 'משתמשים'
	String get users => 'משתמשים';

	/// he: 'פרימיום'
	String get premium => 'פרימיום';

	/// he: 'חינמי'
	String get free => 'חינמי';

	/// he: '% פרימיום'
	String get premiumShare => '% פרימיום';

	/// he: '% מהמשתמשים'
	String get ofUsers => '% מהמשתמשים';

	/// he: '% מהפרימיום'
	String get ofPremium => '% מהפרימיום';

	/// he: 'סה״כ'
	String get total => 'סה״כ';

	/// he: '% פרימיום = מתוך המשתמשים של אותה מערכת'
	String get hint => '% פרימיום = מתוך המשתמשים של אותה מערכת';
}

// Path: adminDashboard.categories
class Translations$adminDashboard$categories$he {
	Translations$adminDashboard$categories$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מתכונים'
	String get recipes => 'מתכונים';

	/// he: 'ספרים'
	String get books => 'ספרים';

	/// he: 'קניות'
	String get shopping => 'קניות';

	/// he: 'שפי'
	String get assistant => 'שפי';

	/// he: 'תרגום'
	String get translate => 'תרגום';

	/// he: 'קונסולה'
	String get admin => 'קונסולה';

	/// he: 'אחר'
	String get other => 'אחר';
}

// Path: assistant.suggest
class Translations$assistant$suggest$he {
	Translations$assistant$suggest$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get templates => [
		'תוסיף {food} לרשימת הקניות',
		'תוסיף {food} ו{food2} לרשימה',
		'תתכנן {dish} ל{meal} ביום {day}',
		'תתכנן משהו מהיר ל{meal} ביום {day}',
		'מה אפשר לבשל מ{food} ו{food2}?',
		'תייבא מתכון מ{site}',
		'תמצא מתכון ל{dish} ברשת',
		'תתחיל לבשל {dish}',
		'תפעיל טיימר של {n} דקות לשלב 2',
		'תכין רשימת קניות מ{dish}',
		'תיצור ספר בשם {book}',
		'אילו מהמתכונים שלי {diet}?',
		'תסמן ש{food} נקנה',
		'תוריד {food} מהרשימה',
		'תיצור תוכנית לשבוע הבא',
		'מה מתוכנן ליום {day}?',
		'תשנה את יום הקניות ל{day}',
		'תציע ארוחת ערב {diet} ליום {day}',
		'כמה זמן מבשלים ביצה קשה?',
		'במה אפשר להחליף {food} במתכון?',
		'איך שומרים {food}?',
		'כמה קלוריות יש ב{dish}?',
		'באיזו טמפרטורה אופים {dish}?',
		'איך הופכים {dish} לטבעוני?',
		'כמה זה {n} כפות בגרמים?',
		'למה ה{dish} שלי יצא יבש?',
		'מה מתאים בצד ל{dish}?',
		'אפשר להקפיא {food}?',
		'איך מסמיכים רוטב?',
		'רעיון ל{meal} {diet} מהיר?',
	];
	List<String> get food => [
		'חלב',
		'ביצים',
		'לחם',
		'עגבניות',
		'בצל',
		'שמן זית',
		'אורז',
		'עוף',
		'לימונים',
		'שום',
		'חמאה',
		'קמח',
		'גבינה',
		'יוגורט',
		'מלפפונים',
		'פסטה',
	];
	List<String> get dish => [
		'שקשוקה',
		'מרק עדשים',
		'פסטה פסטו',
		'קארי עוף',
		'סלמון',
		'מוקפץ',
		'פנקייקים',
		'חומוס',
		'ירקות בתנור',
		'לחם בננות',
	];
	List<String> get day => [
		'ראשון',
		'שני',
		'שלישי',
		'רביעי',
		'חמישי',
		'שישי',
		'שבת',
		'מחר',
	];
	List<String> get meal => [
		'ארוחת בוקר',
		'ארוחת צהריים',
		'ארוחת ערב',
	];
	List<String> get n => [
		'5',
		'8',
		'10',
		'12',
		'15',
		'20',
		'25',
		'30',
	];
	List<String> get site => [
		'טיקטוק',
		'אינסטגרם',
		'יוטיוב',
		'בלוג',
	];
	List<String> get book => [
		'ימי חול',
		'שבת',
		'ילדים',
		'קינוחים',
	];
	List<String> get diet => [
		'צמחוניים',
		'טבעוניים',
		'ללא גלוטן',
		'חלביים',
	];
}

// Path: assistant.scopedPrompts
class Translations$assistant$scopedPrompts$he {
	Translations$assistant$scopedPrompts$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get recipe => [
		'מה הערכים התזונתיים למנה?',
		'איך מכינים את זה ל-8 סועדים?',
		'במה אפשר להחליף מצרך שאין לי?',
		'הוסיפו את המתכון לתפריט של מחר',
		'צרו רשימת קניות מהמתכון',
	];
	List<String> get mealPlan => [
		'מה אוכלים היום?',
		'הוסיפו ארוחת ערב ליום שלישי',
		'מה חסר בתפריט השבוע?',
		'צרו רשימת קניות מהתפריט',
		'כמה קלוריות ביום רביעי?',
	];
	List<String> get groceryList => [
		'מה נשאר לקנות?',
		'הוסיפו חלב וביצים',
		'סמנו את העגבניות כנקנו',
		'מחקו את מה שכבר קניתי',
		'כמה זה 2 כוסות קמח בגרמים?',
	];
}

// Path: adminConfig.groups
class Translations$adminConfig$groups$he {
	Translations$adminConfig$groups$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פיצ׳רים'
	String get features => 'פיצ׳רים';

	/// he: 'פרסומות ומכסות'
	String get adsQuotas => 'פרסומות ומכסות';

	/// he: 'שיתוף בחשבון חינמי'
	String get sharing => 'שיתוף בחשבון חינמי';

	/// he: 'הקול של שפי'
	String get voice => 'הקול של שפי';

	/// he: 'גרסאות וסביבה'
	String get versions => 'גרסאות וסביבה';

	/// he: 'שרת ה-AI (דורש deploy)'
	String get gemini => 'שרת ה-AI (דורש deploy)';

	/// he: 'אחר'
	String get other => 'אחר';
}

// Path: adminConfig.flag
class Translations$adminConfig$flag$he {
	Translations$adminConfig$flag$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'לא מוצג'
	String get hidden => 'לא מוצג';

	/// he: 'בקרוב'
	String get comingSoon => 'בקרוב';

	/// he: 'חינמי'
	String get everyone => 'חינמי';

	/// he: 'פרימיום'
	String get premium => 'פרימיום';

	/// he: 'תחזוקה'
	String get maintenance => 'תחזוקה';
}

// Path: adminConfig.labels
class Translations$adminConfig$labels$he {
	Translations$adminConfig$labels$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פרסומות פעילות'
	String get ads_enabled => 'פרסומות פעילות';

	/// he: 'פתיחה כשאין סרטון'
	String get ads_fail_open => 'פתיחה כשאין סרטון';

	/// he: 'מרווח מודעות בפיד'
	String get ads_feed_interval => 'מרווח מודעות בפיד';

	/// he: 'מתכונים משותפים חינם ביום'
	String get quota_shared_free => 'מתכונים משותפים חינם ביום';

	/// he: 'מתכונים משותפים אחרי סרטון'
	String get quota_shared_rewarded => 'מתכונים משותפים אחרי סרטון';

	/// he: 'חילוצי AI אחרי סרטון ביום'
	String get quota_ai_rewarded => 'חילוצי AI אחרי סרטון ביום';

	/// he: 'חילוצי AI בשבוע לחינמי'
	String get quota_ai_rewarded_weekly => 'חילוצי AI בשבוע לחינמי';

	/// he: 'שיתופי מתכון בשבוע'
	String get share_free_recipes_weekly => 'שיתופי מתכון בשבוע';

	/// he: 'ספרים משותפים בו-זמנית'
	String get share_free_books_total => 'ספרים משותפים בו-זמנית';

	/// he: 'תפריטים משותפים בו-זמנית'
	String get share_free_plans_total => 'תפריטים משותפים בו-זמנית';

	/// he: 'רשימות קניות משותפות בו-זמנית'
	String get share_free_lists_total => 'רשימות קניות משותפות בו-זמנית';

	/// he: 'קול ענן (Google)'
	String get tts_cloud_enabled => 'קול ענן (Google)';

	/// he: 'קול בעברית'
	String get tts_voice_he => 'קול בעברית';

	/// he: 'קול באנגלית'
	String get tts_voice_en => 'קול באנגלית';

	/// he: 'קול בערבית'
	String get tts_voice_ar => 'קול בערבית';

	/// he: 'קול בצרפתית'
	String get tts_voice_fr => 'קול בצרפתית';

	/// he: 'קול ברוסית'
	String get tts_voice_ru => 'קול ברוסית';

	/// he: 'גרסת פרודקשן'
	String get isProd => 'גרסת פרודקשן';

	/// he: 'גרסה מינימלית'
	String get minimumVersion => 'גרסה מינימלית';

	/// he: 'גרסה אחרונה'
	String get latestVersion => 'גרסה אחרונה';

	/// he: 'מזהה App Store'
	String get iosAppStoreId => 'מזהה App Store';

	/// he: 'מינימום שרתים'
	String get gemini_minInstances => 'מינימום שרתים';

	/// he: 'מקסימום שרתים'
	String get gemini_maxInstances => 'מקסימום שרתים';

	/// he: 'זמן קצוב לקריאה (שניות)'
	String get gemini_timeoutSeconds => 'זמן קצוב לקריאה (שניות)';

	/// he: 'ימי התחברות למכשיר'
	String get session_days => 'ימי התחברות למכשיר';

	/// he: 'App Check בפונקציות בתשלום'
	String get app_check_mode => 'App Check בפונקציות בתשלום';

	/// he: 'דיווח נוכחות (שניות)'
	String get presence_heartbeat_seconds => 'דיווח נוכחות (שניות)';

	/// he: 'מספרים פטורים ממכשיר אחד'
	String get session_exempt_phones => 'מספרים פטורים ממכשיר אחד';

	/// he: 'מספר WhatsApp לתמיכה'
	String get support_phone => 'מספר WhatsApp לתמיכה';

	/// he: 'מייל תמיכה'
	String get support_email => 'מייל תמיכה';

	/// he: 'להציג למנהל את כל הפיצ'רים'
	String get admin_all_features => 'להציג למנהל את כל הפיצ\'רים';

	/// he: 'מכסת וואטסאפ חודשית (חינמי)'
	String get quota_whatsapp_free_monthly => 'מכסת וואטסאפ חודשית (חינמי)';

	/// he: 'מכסת וואטסאפ חודשית (פרימיום)'
	String get quota_whatsapp_premium_monthly => 'מכסת וואטסאפ חודשית (פרימיום)';

	/// he: 'כותרת מסך הפרימיום (ניסוי 0/1/2)'
	String get paywall_headline_variant => 'כותרת מסך הפרימיום (ניסוי 0/1/2)';

	/// he: 'מתי מסך הפרימיום הראשון (0 מיד, 1 אחרי מתכון)'
	String get paywall_first_run_timing => 'מתי מסך הפרימיום הראשון (0 מיד, 1 אחרי מתכון)';

	/// he: 'הצעת פרימיום אחרי מתכון מספר'
	String get upsell_recipe_moment => 'הצעת פרימיום אחרי מתכון מספר';

	/// he: 'ימים בין הצעות פרימיום'
	String get upsell_cooldown_days => 'ימים בין הצעות פרימיום';

	/// he: 'שורת אמון במסך הפרימיום'
	String get paywall_social_proof => 'שורת אמון במסך הפרימיום';
}

// Path: adminUser.groups
class Translations$adminUser$groups$he {
	Translations$adminUser$groups$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'תוכן'
	String get content => 'תוכן';

	/// he: 'קהילה'
	String get community => 'קהילה';

	/// he: 'AI'
	String get ai => 'AI';

	/// he: 'רכישות'
	String get money => 'רכישות';

	/// he: 'שיתופים'
	String get sharing => 'שיתופים';

	/// he: 'פניות והתראות'
	String get support => 'פניות והתראות';
}

// Path: adminUser.kinds
class Translations$adminUser$kinds$he {
	Translations$adminUser$kinds$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הצטרף לאפליקציה'
	String get joined => 'הצטרף לאפליקציה';

	/// he: 'נראה לאחרונה'
	String get seen => 'נראה לאחרונה';

	/// he: 'מתכון'
	String get recipe => 'מתכון';

	/// he: 'ספר מתכונים'
	String get book => 'ספר מתכונים';

	/// he: 'תפריט'
	String get mealPlan => 'תפריט';

	/// he: 'רשימת קניות'
	String get groceryList => 'רשימת קניות';

	/// he: 'קבלה'
	String get receipt => 'קבלה';

	/// he: 'פוסט בפורום'
	String get forumPost => 'פוסט בפורום';

	/// he: 'תגובה בפורום'
	String get forumReply => 'תגובה בפורום';

	/// he: 'מתכון משותף לקהילה'
	String get sharedRecipe => 'מתכון משותף לקהילה';

	/// he: 'פנייה'
	String get feedback => 'פנייה';

	/// he: 'קריאת AI'
	String get aiCall => 'קריאת AI';

	/// he: 'אירוע רכישה'
	String get purchase => 'אירוע רכישה';

	/// he: 'קוד שיתוף'
	String get shareCode => 'קוד שיתוף';

	/// he: 'הזמנה שנשלחה'
	String get inviteSent => 'הזמנה שנשלחה';

	/// he: 'הזמנה שהתקבלה'
	String get inviteReceived => 'הזמנה שהתקבלה';

	/// he: 'התראה'
	String get notification => 'התראה';

	/// he: 'שיתף פריט'
	String get sharedByMe => 'שיתף פריט';
}

// Path: adminUser.collections
class Translations$adminUser$collections$he {
	Translations$adminUser$collections$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מתכונים'
	String get recipes => 'מתכונים';

	/// he: 'ספרי מתכונים'
	String get books => 'ספרי מתכונים';

	/// he: 'תפריטים'
	String get meal_plans => 'תפריטים';

	/// he: 'רשימות קניות'
	String get grocery_lists => 'רשימות קניות';

	/// he: 'קבלות'
	String get receipts => 'קבלות';

	/// he: 'רשומות מחיר'
	String get price_records => 'רשומות מחיר';
}

// Path: adminUser.sections
class Translations$adminUser$sections$he {
	Translations$adminUser$sections$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פוסטים בפורום'
	String get forumPosts => 'פוסטים בפורום';

	/// he: 'תגובות בפורום'
	String get forumReplies => 'תגובות בפורום';

	/// he: 'מתכונים ששיתף לקהילה'
	String get sharedRecipes => 'מתכונים ששיתף לקהילה';

	/// he: 'לייקים שנתן לא נשמרים לפי משתמש, ולכן לא מוצגים.'
	String get likesNote => 'לייקים שנתן לא נשמרים לפי משתמש, ולכן לא מוצגים.';

	/// he: 'קודי שיתוף'
	String get shareCodes => 'קודי שיתוף';

	/// he: 'הזמנות שנשלחו'
	String get invitesSent => 'הזמנות שנשלחו';

	/// he: 'הזמנות שהתקבלו'
	String get invitesReceived => 'הזמנות שהתקבלו';

	/// he: 'פריטים משותפים'
	String get collabs => 'פריטים משותפים';

	/// he: 'פניות'
	String get feedback => 'פניות';

	/// he: 'התראות שקיבל'
	String get notifications => 'התראות שקיבל';

	/// he: 'אירועי רכישה'
	String get purchases => 'אירועי רכישה';

	/// he: 'קריאות AI אחרונות'
	String get aiCalls => 'קריאות AI אחרונות';
}

// Path: adminUser.shares
class Translations$adminUser$shares$he {
	Translations$adminUser$shares$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שיתף עם אחרים'
	String get sharedByMe => 'שיתף עם אחרים';

	/// he: 'שותפו איתו'
	String get sharedWithMe => 'שותפו איתו';

	/// he: 'מאת: $name'
	String from({required Object name}) => 'מאת: ${name}';

	/// he: 'עוד אף אחד לא הצטרף'
	String get nobodyYet => 'עוד אף אחד לא הצטרף';

	/// he: 'בעלים'
	String get roleOwner => 'בעלים';

	/// he: 'עורך'
	String get roleEditor => 'עורך';

	/// he: 'צופה'
	String get roleViewer => 'צופה';

	/// he: 'מתכון'
	String get kindRecipe => 'מתכון';

	/// he: 'ספר מתכונים'
	String get kindBook => 'ספר מתכונים';

	/// he: 'תפריט'
	String get kindMealPlan => 'תפריט';

	/// he: 'רשימת קניות'
	String get kindGroceryList => 'רשימת קניות';

	/// he: 'משק בית'
	String get kindHousehold => 'משק בית';

	/// he: 'עם: $names'
	String withNames({required Object names}) => 'עם: ${names}';
}

// Path: walkthrough.topics.addRecipe
class Translations$walkthrough$topics$addRecipe$he {
	Translations$walkthrough$topics$addRecipe$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הוספת מתכון'
	String get title => 'הוספת מתכון';

	/// he: 'מכניסים מתכון מכל מקור, וה-AI מסדר אותו לפורמט אחיד: מצרכים, כמויות, שלבים, תגיות, מנות וערכים תזונתיים.'
	String get summary => 'מכניסים מתכון מכל מקור, וה-AI מסדר אותו לפורמט אחיד: מצרכים, כמויות, שלבים, תגיות, מנות וערכים תזונתיים.';

	/// he: 'לחצו על כפתור הפלוס ליד הכותרת כדי להוסיף מתכון.'
	String get s1 => 'לחצו על כפתור הפלוס ליד הכותרת כדי להוסיף מתכון.';

	/// he: 'בוחרים מקור: טקסט מודבק, חיפוש באינטרנט, קישור לאתר, סרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק, בקשה חופשית מ-AI, או כתיבה ידנית.'
	String get s2 => 'בוחרים מקור: טקסט מודבק, חיפוש באינטרנט, קישור לאתר, סרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק, בקשה חופשית מ-AI, או כתיבה ידנית.';

	/// he: 'מילאנו כאן מתכון לדוגמה, כמו שמדביקים אותו. הכפתור שמתחת שולח אותו ל-AI, שמחזיר מתכון מסודר לבדיקה, עריכה ושמירה. הניתוח לוקח עד חצי דקה, אז השאירו אותו לאחרי הסיור.'
	String get s3 => 'מילאנו כאן מתכון לדוגמה, כמו שמדביקים אותו. הכפתור שמתחת שולח אותו ל-AI, שמחזיר מתכון מסודר לבדיקה, עריכה ושמירה. הניתוח לוקח עד חצי דקה, אז השאירו אותו לאחרי הסיור.';
}

// Path: walkthrough.topics.myRecipes
class Translations$walkthrough$topics$myRecipes$he {
	Translations$walkthrough$topics$myRecipes$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'המתכונים שלי ושמורים'
	String get title => 'המתכונים שלי ושמורים';

	/// he: 'המתכונים שכתבתם ואלה ששמרתם מהקהילה, עם חיפוש וסינון לפי נושאים.'
	String get summary => 'המתכונים שכתבתם ואלה ששמרתם מהקהילה, עם חיפוש וסינון לפי נושאים.';

	/// he: 'כאן עוברים בין המתכונים שכתבתם לבין מתכונים ששמרתם מהקהילה.'
	String get s1 => 'כאן עוברים בין המתכונים שכתבתם לבין מתכונים ששמרתם מהקהילה.';

	/// he: 'חיפוש לפי שם, וסינון לפי נושאים: בשרי, חלבי, צמחוני, טבעוני, כשר, ללא גלוטן ואלרגיה. בכל מתכון מסומנים גם האלרגנים שבו.'
	String get s2 => 'חיפוש לפי שם, וסינון לפי נושאים: בשרי, חלבי, צמחוני, טבעוני, כשר, ללא גלוטן ואלרגיה. בכל מתכון מסומנים גם האלרגנים שבו.';
}

// Path: walkthrough.topics.library
class Translations$walkthrough$topics$library$he {
	Translations$walkthrough$topics$library$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ספרי מתכונים'
	String get title => 'ספרי מתכונים';

	/// he: 'מסדרים מתכונים בספרים עם תוכן עניינים, כריכה ודפדוף, ומשתפים ספר שלם עם חשבון אחר.'
	String get summary => 'מסדרים מתכונים בספרים עם תוכן עניינים, כריכה ודפדוף, ומשתפים ספר שלם עם חשבון אחר.';

	/// he: 'לחצו על ״ספרייה״ כדי לעבור לספרים.'
	String get s1 => 'לחצו על ״ספרייה״ כדי לעבור לספרים.';

	/// he: 'לחצו על הפלוס כדי ליצור ספר חדש.'
	String get s2 => 'לחצו על הפלוס כדי ליצור ספר חדש.';

	/// he: 'שם הספר כבר מולא: ״הדרכה״. אפשר ללחוץ על השדה ולשנות אותו, ואז להמשיך.'
	String get s3 => 'שם הספר כבר מולא: ״הדרכה״. אפשר ללחוץ על השדה ולשנות אותו, ואז להמשיך.';

	/// he: 'לחצו ״שמור״ כדי ליצור את הספר.'
	String get s4 => 'לחצו ״שמור״ כדי ליצור את הספר.';

	/// he: 'בוחרים צבע לשדרה, שמבדיל בין הספרים על המדף, ולוחצים ״שמור״. הספר ייפתח מיד.'
	String get s5 => 'בוחרים צבע לשדרה, שמבדיל בין הספרים על המדף, ולוחצים ״שמור״. הספר ייפתח מיד.';

	/// he: 'זהו הספר שיצרתם. מכאן מוסיפים אליו מתכונים, ובספר מדפדפים בין העמודים וקופצים מתוכן העניינים. לחיצה ארוכה על ספר במדף פותחת שיתוף, כריכה, שינוי שם ומחיקה.'
	String get s6 => 'זהו הספר שיצרתם. מכאן מוסיפים אליו מתכונים, ובספר מדפדפים בין העמודים וקופצים מתוכן העניינים. לחיצה ארוכה על ספר במדף פותחת שיתוף, כריכה, שינוי שם ומחיקה.';
}

// Path: walkthrough.topics.mealPlan
class Translations$walkthrough$topics$mealPlan$he {
	Translations$walkthrough$topics$mealPlan$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'תפריט שבועי ותזונה'
	String get title => 'תפריט שבועי ותזונה';

	/// he: 'תוכנית ארוחות לכל השבוע עם סיכום תזונתי לכל יום, שמזינה את רשימת הקניות.'
	String get summary => 'תוכנית ארוחות לכל השבוע עם סיכום תזונתי לכל יום, שמזינה את רשימת הקניות.';

	/// he: 'לחצו על ״תפריטים״ לתכנון הארוחות.'
	String get s1 => 'לחצו על ״תפריטים״ לתכנון הארוחות.';

	/// he: 'לחצו כאן כדי ליצור תוכנית שבועית.'
	String get s2 => 'לחצו כאן כדי ליצור תוכנית שבועית.';

	/// he: 'שם התוכנית כבר מולא. למטה בוחרים תבנית: חופשית, שלוש ארוחות ביום או שש.'
	String get s3 => 'שם התוכנית כבר מולא. למטה בוחרים תבנית: חופשית, שלוש ארוחות ביום או שש.';

	/// he: 'לחצו ״שמור״ כדי ליצור את התוכנית.'
	String get s4 => 'לחצו ״שמור״ כדי ליצור את התוכנית.';

	/// he: 'לכל יום משבצים מתכונים בארוחות. כרטיס התזונה מסכם קלוריות, חלבון, פחמימות ושומן לפי המנות. לחצו על הגרף כדי לפתוח את הדשבורד השבועי.'
	String get s5 => 'לכל יום משבצים מתכונים בארוחות. כרטיס התזונה מסכם קלוריות, חלבון, פחמימות ושומן לפי המנות. לחצו על הגרף כדי לפתוח את הדשבורד השבועי.';

	/// he: 'הדשבורד: ממוצע יומי, סך שבועי, עמודה לכל יום וחלוקת המאקרו. הערכים מוערכים על ידי ה-AI לכל מתכון, לפי מנה.'
	String get s6 => 'הדשבורד: ממוצע יומי, סך שבועי, עמודה לכל יום וחלוקת המאקרו. הערכים מוערכים על ידי ה-AI לכל מתכון, לפי מנה.';

	/// he: 'כפתור השיתוף שולח את התוכנית לחשבון אחר, כעורך או כצופה. עריכה בצד אחד מגיעה לכולם.'
	String get s7 => 'כפתור השיתוף שולח את התוכנית לחשבון אחר, כעורך או כצופה. עריכה בצד אחד מגיעה לכולם.';
}

// Path: walkthrough.topics.groceries
class Translations$walkthrough$topics$groceries$he {
	Translations$walkthrough$topics$groceries$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'רשימת קניות ומחירים'
	String get title => 'רשימת קניות ומחירים';

	/// he: 'רשימה שנבנית מהתפריט, עם סימון מה כבר נאסף, הערכת עלות מהקבלות שלכם, ושיתוף עם מי שקונה איתכם.'
	String get summary => 'רשימה שנבנית מהתפריט, עם סימון מה כבר נאסף, הערכת עלות מהקבלות שלכם, ושיתוף עם מי שקונה איתכם.';

	/// he: 'לחצו על ״קניות״.'
	String get s1 => 'לחצו על ״קניות״.';

	/// he: 'רענון בונה מחדש את הרשימה מכל המתכונים בתפריט השבועי.'
	String get s2 => 'רענון בונה מחדש את הרשימה מכל המתכונים בתפריט השבועי.';

	/// he: 'לחצו על הפלוס כדי להוסיף פריט ביד.'
	String get s3 => 'לחצו על הפלוס כדי להוסיף פריט ביד.';

	/// he: 'שם הפריט כבר מולא. בוחרים כמות ויחידה, או מתחילים ממוצר שהקבלות שלכם כבר מכירות.'
	String get s4 => 'שם הפריט כבר מולא. בוחרים כמות ויחידה, או מתחילים ממוצר שהקבלות שלכם כבר מכירות.';

	/// he: 'לחצו ״הוסף״ והפריט ייכנס לרשימה.'
	String get s5 => 'לחצו ״הוסף״ והפריט ייכנס לרשימה.';

	/// he: 'לחצו כאן כדי לפתוח את ספר המחירים.'
	String get s6 => 'לחצו כאן כדי לפתוח את ספר המחירים.';

	/// he: 'סורקים קבלה, והמחיר של כל מוצר נשמר. מכאן רשימת הקניות מקבלת הערכת עלות, ומחירים חציוניים מהקהילה משלימים מה שעוד לא קניתם.'
	String get s7 => 'סורקים קבלה, והמחיר של כל מוצר נשמר. מכאן רשימת הקניות מקבלת הערכת עלות, ומחירים חציוניים מהקהילה משלימים מה שעוד לא קניתם.';

	/// he: 'שאלו את שפי על הרשימה הזו: מה חסר לארוחה, מה אפשר להחליף, או להוסיף פריטים בדיבור.'
	String get shefi => 'שאלו את שפי על הרשימה הזו: מה חסר לארוחה, מה אפשר להחליף, או להוסיף פריטים בדיבור.';
}

// Path: walkthrough.topics.community
class Translations$walkthrough$topics$community$he {
	Translations$walkthrough$topics$community$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'קהילה'
	String get title => 'קהילה';

	/// he: 'מתכונים משותפים של כל המשתמשים, ופורום לשאלות ותשובות.'
	String get summary => 'מתכונים משותפים של כל המשתמשים, ופורום לשאלות ותשובות.';

	/// he: 'לחצו על ״קהילה״.'
	String get s1 => 'לחצו על ״קהילה״.';

	/// he: 'מתכונים משותפים ופורום. אפשר לעשות לייק למתכון, לשרשור ולתגובה, לשמור מתכון אצלכם, ולצרף מתכון לתגובה בפורום.'
	String get s2 => 'מתכונים משותפים ופורום. אפשר לעשות לייק למתכון, לשרשור ולתגובה, לשמור מתכון אצלכם, ולצרף מתכון לתגובה בפורום.';

	/// he: 'כפתור השיתוף מפרסם מתכון משלכם לקהילה.'
	String get s3 => 'כפתור השיתוף מפרסם מתכון משלכם לקהילה.';
}

// Path: walkthrough.topics.account
class Translations$walkthrough$topics$account$he {
	Translations$walkthrough$topics$account$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'חשבון, פרימיום והגדרות'
	String get title => 'חשבון, פרימיום והגדרות';

	/// he: 'התראות על הזמנות לשיתוף, והחשבון עם פרימיום, גישה משותפת, הגדרות ומצב תצוגה.'
	String get summary => 'התראות על הזמנות לשיתוף, והחשבון עם פרימיום, גישה משותפת, הגדרות ומצב תצוגה.';

	/// he: 'התראות: הזמנות לשיתוף ספרים ותפריטים, ועדכונים.'
	String get s1 => 'התראות: הזמנות לשיתוף ספרים ותפריטים, ועדכונים.';

	/// he: 'לחצו על התמונה כדי לפתוח את החשבון.'
	String get s2 => 'לחצו על התמונה כדי לפתוח את החשבון.';

	/// he: 'פרימיום: מכסה יומית גדולה יותר של ניתוחי AI, וללא פרסומות. חשבון חינמי מקבל מכסה יומית, ואפשר להרחיב אותה בצפייה בסרטון.'
	String get s3 => 'פרימיום: מכסה יומית גדולה יותר של ניתוחי AI, וללא פרסומות. חשבון חינמי מקבל מכסה יומית, ואפשר להרחיב אותה בצפייה בסרטון.';

	/// he: 'גישה משותפת: מי חולק איתכם ספרים, תפריטים ורשימות קניות, ומה שיתפתם אתם.'
	String get s4 => 'גישה משותפת: מי חולק איתכם ספרים, תפריטים ורשימות קניות, ומה שיתפתם אתם.';

	/// he: 'לחצו על ״הגדרות״.'
	String get s5 => 'לחצו על ״הגדרות״.';

	/// he: 'מצב תצוגה: בהיר, כהה או לפי המכשיר. בהגדרות גם שפה, העדפות תזונה ואלרגנים. את ההדרכה הזו מפעילים שוב ממסך התמיכה שבחשבון.'
	String get s6 => 'מצב תצוגה: בהיר, כהה או לפי המכשיר. בהגדרות גם שפה, העדפות תזונה ואלרגנים. את ההדרכה הזו מפעילים שוב ממסך התמיכה שבחשבון.';

	/// he: 'שפי, העוזר החכם: הכפתור הצף הזה פותח שיחה. שואלים בכתב או בקול, ושפי עונה, מוסיף לתפריט, בונה רשימה או מפעיל מצב בישול. בתוך מתכון, תפריט או רשימה יש כפתור ״שאלו את שפי״ שמדבר רק על הפריט הזה.'
	String get shefi => 'שפי, העוזר החכם: הכפתור הצף הזה פותח שיחה. שואלים בכתב או בקול, ושפי עונה, מוסיף לתפריט, בונה רשימה או מפעיל מצב בישול. בתוך מתכון, תפריט או רשימה יש כפתור ״שאלו את שפי״ שמדבר רק על הפריט הזה.';
}

// Path: walkthrough.topics.settings
class Translations$walkthrough$topics$settings$he {
	Translations$walkthrough$topics$settings$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הגדרות והעדפות'
	String get title => 'הגדרות והעדפות';

	/// he: 'כל שורה בהגדרות ובהעדפות: פרופיל, שיתוף, התראות, שפה, מראה, מחיקת חשבון, יום קניות, מחירים, תזונה וספרים.'
	String get summary => 'כל שורה בהגדרות ובהעדפות: פרופיל, שיתוף, התראות, שפה, מראה, מחיקת חשבון, יום קניות, מחירים, תזונה וספרים.';

	/// he: 'לחצו על ״הגדרות״: כאן החשבון והאפליקציה.'
	String get s1 => 'לחצו על ״הגדרות״: כאן החשבון והאפליקציה.';

	/// he: 'פרופיל: השם והתמונה שהשותפים שלכם רואים, ודרכי ההתחברות המקושרות.'
	String get s2 => 'פרופיל: השם והתמונה שהשותפים שלכם רואים, ודרכי ההתחברות המקושרות.';

	/// he: 'גישה משותפת: מי חולק איתכם מתכונים, ספרים, תפריטים ורשימות, ומה שיתפתם אתם. מכאן גם מצטרפים בקוד או ב-QR.'
	String get s3 => 'גישה משותפת: מי חולק איתכם מתכונים, ספרים, תפריטים ורשימות, ומה שיתפתם אתם. מכאן גם מצטרפים בקוד או ב-QR.';

	/// he: 'לחצו על ״הגדרות התראות״.'
	String get s4 => 'לחצו על ״הגדרות התראות״.';

	/// he: 'התראות פוש: המתג הראשי. כשהוא כבוי שום דבר לא נשלח; למטה בוחרים מה כן: תגובות, הזמנות, עדכונים והודעות מהצוות.'
	String get s5 => 'התראות פוש: המתג הראשי. כשהוא כבוי שום דבר לא נשלח; למטה בוחרים מה כן: תגובות, הזמנות, עדכונים והודעות מהצוות.';

	/// he: 'תזכורות יום הקניות: מתי להזכיר לכם לפני הקנייה. מתוזמנות במכשיר, בלי קשר לפוש.'
	String get s6 => 'תזכורות יום הקניות: מתי להזכיר לכם לפני הקנייה. מתוזמנות במכשיר, בלי קשר לפוש.';

	/// he: 'שפה: החלפה מתרגמת גם את המתכונים, הספרים, התפריטים והרשימות שלכם.'
	String get s7 => 'שפה: החלפה מתרגמת גם את המתכונים, הספרים, התפריטים והרשימות שלכם.';

	/// he: 'מראה: בהיר, כהה או לפי המכשיר. הבחירה נשמרת בחשבון ועוברת איתכם למכשיר הבא.'
	String get s8 => 'מראה: בהיר, כהה או לפי המכשיר. הבחירה נשמרת בחשבון ועוברת איתכם למכשיר הבא.';

	/// he: 'מחיקת החשבון: מוחקת לצמיתות את החשבון וכל מה שבו, אחרי אישור. מנוי בחנות מבטלים בנפרד.'
	String get s9 => 'מחיקת החשבון: מוחקת לצמיתות את החשבון וכל מה שבו, אחרי אישור. מנוי בחנות מבטלים בנפרד.';

	/// he: 'חזרה לחשבון: לחצו על ״העדפות״, איך האפליקציה מתנהגת בשבילכם.'
	String get s10 => 'חזרה לחשבון: לחצו על ״העדפות״, איך האפליקציה מתנהגת בשבילכם.';

	/// he: 'יום הקניות: היום שסביבו נבנית רשימת הקניות ומתוזמנות התזכורות.'
	String get s11 => 'יום הקניות: היום שסביבו נבנית רשימת הקניות ומתוזמנות התזכורות.';

	/// he: 'מחירי קהילה: כשדולק, המחירים מהקבלות שלכם מצטרפים באופן אנונימי לממוצעים, ושורות שלא קניתם מוערכות לפיהם.'
	String get s12 => 'מחירי קהילה: כשדולק, המחירים מהקבלות שלכם מצטרפים באופן אנונימי לממוצעים, ושורות שלא קניתם מוערכות לפיהם.';

	/// he: 'העדפות תזונה ואלרגנים: מסמנים כאן, והאפליקציה מדגישה אותם במתכונים ובמתכונים משותפים.'
	String get s13 => 'העדפות תזונה ואלרגנים: מסמנים כאן, והאפליקציה מדגישה אותם במתכונים ובמתכונים משותפים.';

	/// he: 'מעבר מהיר בספר: קפיצה לעמוד רחוק מדפדפת דף אחד בלבד. בכיבוי מדפדפים דרך כל העמודים שבדרך.'
	String get s14 => 'מעבר מהיר בספר: קפיצה לעמוד רחוק מדפדפת דף אחד בלבד. בכיבוי מדפדפים דרך כל העמודים שבדרך.';

	/// he: 'צלילים: אפקטים קוליים בדפדוף ובפעולות. אפשר לכבות.'
	String get s15 => 'צלילים: אפקטים קוליים בדפדוף ובפעולות. אפשר לכבות.';
}

// Path: adminDashboard.subHistory.steps
class Translations$adminDashboard$subHistory$steps$he {
	Translations$adminDashboard$subHistory$steps$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הצטרף לפרימיום'
	String get joined => 'הצטרף לפרימיום';

	/// he: 'התחיל תקופת ניסיון'
	String get trial => 'התחיל תקופת ניסיון';

	/// he: 'חידוש'
	String get renewed => 'חידוש';

	/// he: 'ביטל · פרימיום עד $date'
	String cancelled({required Object date}) => 'ביטל · פרימיום עד ${date}';

	/// he: 'ביטל'
	String get cancelledNoDate => 'ביטל';

	/// he: 'חזר בו מהביטול'
	String get uncancelled => 'חזר בו מהביטול';

	/// he: 'המנוי הסתיים'
	String get ended => 'המנוי הסתיים';

	/// he: 'בעיית חיוב'
	String get billingIssue => 'בעיית חיוב';

	/// he: 'החליף חבילה'
	String get changedPlan => 'החליף חבילה';

	/// he: 'רכישה חד־פעמית'
	String get oneTime => 'רכישה חד־פעמית';

	/// he: 'הושהה'
	String get paused => 'הושהה';

	/// he: 'הועבר'
	String get transferred => 'הועבר';

	/// he: 'הוחזר כסף'
	String get refunded => 'הוחזר כסף';

	/// he: 'הוענק ע״י מנהל · עד $date'
	String adminGrant({required Object date}) => 'הוענק ע״י מנהל · עד ${date}';

	/// he: 'הוענק ע״י מנהל · לתמיד'
	String get adminGrantForever => 'הוענק ע״י מנהל · לתמיד';

	/// he: 'נשלל ע״י מנהל'
	String get adminRevoke => 'נשלל ע״י מנהל';

	/// he: 'אירוע: $type'
	String other({required Object type}) => 'אירוע: ${type}';
}

/// The flat map containing all translations for locale <he>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Easy Plate',
			'common.save' => 'שמירה',
			'common.cancel' => 'ביטול',
			'common.ok' => 'הבנתי',
			'common.next' => 'הבא',
			'common.back' => 'חזרה',
			'common.like' => 'לייק',
			'common.increase' => 'להגדיל',
			'common.decrease' => 'להקטין',
			'common.filters' => 'סינון',
			'common.done' => 'סיום',
			'common.add' => 'הוספה',
			'common.edit' => 'עריכה',
			'common.delete' => 'מחיקה',
			'common.search' => 'חיפוש',
			'common.retry' => 'נסה שוב',
			'common.loading' => 'טוען...',
			'common.error' => 'אירעה שגיאה',
			'common.or' => 'או',
			'common.missingInfo' => '[חסר מידע]',
			'common.networkError' => 'אין חיבור לאינטרנט',
			'common.loadFailed' => 'לא הצלחנו לטעון. בדקו את החיבור ונסו שוב',
			'common.landscapeHint' => 'מומלץ לעבוד עם מסך לרוחב',
			'common.rotateLandscape' => 'סובב לרוחב',
			'common.rotatePortrait' => 'חזרה לאורך',
			'auth.welcome' => 'ברוכים הבאים ל-EasyPlate',
			'auth.subtitle' => 'התחברו כדי לשמור את המתכונים שלכם',
			'auth.signIn' => 'התחברות',
			'auth.signUp' => 'הרשמה',
			'auth.signOut' => 'התנתקות',
			'auth.email' => 'אימייל',
			'auth.emailHint' => 'name@example.com',
			'auth.password' => 'סיסמה',
			'auth.passwordHint' => 'לפחות 6 תווים',
			'auth.continueWithGoogle' => 'כניסה עם Google',
			'auth.continueWithPhone' => 'כניסה עם טלפון',
			'auth.continueWithEmail' => 'כניסה עם אימייל',
			'auth.phoneNumber' => 'מספר טלפון',
			'auth.phoneHint' => '0501234567',
			'auth.countryCode' => 'קידומת',
			'auth.countrySearch' => 'חיפוש מדינה או קידומת',
			'auth.countryNotFound' => 'לא נמצאה מדינה',
			'auth.sendCode' => 'שליחת קוד',
			'auth.smsCode' => 'קוד מה-SMS',
			'auth.codeSentTo' => ({required Object phone}) => 'שלחנו קוד אימות אל ${phone}',
			'auth.verify' => 'אימות',
			'auth.resendCode' => 'שליחה מחדש',
			'auth.resendIn' => ({required Object seconds}) => 'שליחה מחדש בעוד ${seconds} שניות',
			'auth.forgotPassword' => 'שכחתי סיסמה',
			'auth.resetSent' => 'נשלח מייל לאיפוס הסיסמה',
			'auth.noAccount' => 'אין לכם חשבון? הרשמו',
			'auth.haveAccount' => 'יש לכם חשבון? התחברו',
			'auth.invalidEmail' => 'כתובת אימייל לא תקינה',
			'auth.passwordTooShort' => 'הסיסמה חייבת להכיל לפחות 6 תווים',
			'auth.invalidPhone' => 'מספר טלפון לא תקין',
			'auth.phoneNeedsCountryCode' => 'יש לכלול קידומת מדינה, למשל ‎+972 50 123 4567',
			'auth.codeRequired' => 'יש להזין את הקוד שקיבלתם',
			'auth.errorUnauthorized' => 'הפרטים שהוזנו שגויים',
			'auth.errorNetwork' => 'אין חיבור לאינטרנט',
			'auth.errorUnknown' => 'ההתחברות נכשלה, נסו שוב',
			'auth.signOutTitle' => 'להתנתק?',
			'auth.signOutBody' => 'תצטרכו להתחבר מחדש כדי להגיע למתכונים שלכם.',
			'auth.errorOperationNotAllowed' => 'שיטת ההתחברות הזו אינה זמינה כרגע',
			'auth.errorTooManyRequests' => 'יותר מדי ניסיונות. נסו שוב עוד כמה דקות',
			'auth.errorInvalidPhone' => 'מספר הטלפון אינו תקין',
			'auth.errorEmailInUse' => 'כתובת האימייל כבר רשומה',
			'auth.verifyEmailTitle' => 'אימות כתובת המייל',
			'auth.verifyEmailBody' => ({required Object email}) => 'שלחנו קישור אימות אל ${email}. פתחו אותו ואז חזרו לכאן.',
			'auth.resendEmail' => 'שליחת הקישור מחדש',
			'auth.emailResent' => 'הקישור נשלח שוב',
			'auth.checkVerification' => 'כבר אימתתי',
			'auth.stillNotVerified' => 'הכתובת עדיין לא אומתה',
			'auth.linkPhone' => 'אימות טלפון',
			'auth.phoneLinked' => 'הטלפון אומת',
			'auth.phoneAlreadyUsed' => 'המספר הזה כבר משויך לחשבון אחר',
			'auth.emailAlreadyLinked' => 'לחשבון כבר משויכת כתובת מייל',
			'auth.addEmailPassword' => 'הוספת מייל וסיסמה',
			'auth.verified' => 'מאומת',
			'auth.linkGoogle' => 'קישור חשבון Google',
			'auth.googleLinked' => 'מקושר',
			'auth.googleAlreadyUsed' => 'חשבון Google הזה כבר משויך למשתמש אחר',
			'auth.googleAlreadyLinked' => 'כבר מקושר חשבון Google',
			'auth.phoneGateTitle' => 'אימות מספר טלפון',
			'auth.phoneGateBody' => 'כל חשבון מאומת במספר טלפון. נשלח לכם קוד ב-SMS.',
			'auth.changeNumber' => 'שינוי המספר',
			'auth.signInTitle' => 'כניסה',
			'auth.phoneFirstHint' => 'חדשים כאן? המשיכו עם טלפון או עם Google.',
			'auth.errorAccountExistsDifferentCredential' => 'כתובת המייל הזו כבר משויכת לחשבון אחר. היכנסו בדרך שבה נרשמתם.',
			'auth.errorCredentialInUse' => 'הפרטים האלה כבר משויכים לחשבון אחר',
			'auth.continueWithApple' => 'כניסה עם Apple',
			'auth.linkApple' => 'קישור חשבון Apple',
			'auth.appleLinked' => 'מקושר',
			'auth.appleAlreadyUsed' => 'חשבון Apple הזה כבר משויך למשתמש אחר',
			'auth.appleAlreadyLinked' => 'כבר מקושר חשבון Apple',
			'auth.blockedTitle' => 'החשבון נחסם',
			'auth.blockedBody' => 'החשבון הזה נחסם על ידי מנהל האפליקציה. לפרטים אפשר לפנות אלינו במסך התמיכה.',
			'auth.phoneClaimedTitle' => 'המספר הזה שייך לחשבון קיים',
			'auth.phoneClaimedBody' => ({required Object phone}) => 'המספר ${phone} כבר מחובר לחשבון EasyPlate אחר. כדי להגיע לחשבון הזה ולמתכונים שלו, היכנסו כמו שנכנסתם אליו עד עכשיו (Google, ‏Apple או מייל), ואמתו שם את המספר מחדש.',
			'auth.phoneClaimedSignIn' => 'כניסה לחשבון הקיים שלי',
			'auth.phoneClaimedCreateNew' => 'יצירת חשבון חדש בכל זאת',
			'auth.phoneClaimedCreateNewConfirm' => 'ייפתח חשבון חדש וריק עבור המספר הזה. החשבון הקיים יישאר כמו שהוא, אבל לא יהיה אפשר להגיע אליו יותר עם המספר הזה.',
			'auth.sessionOtherDeviceTitle' => 'החשבון מחובר במכשיר אחר',
			'auth.sessionOtherDeviceBody' => ({required Object platform, required Object since}) => 'החשבון הזה פתוח כרגע ב${platform}${since}. אפשר להשתמש בו במכשיר אחד בכל פעם: התנתקו שם, ואז לחצו ״נסו שוב״.',
			'auth.sessionSince' => ({required Object date}) => ' מאז ${date}',
			'auth.sessionExpiredTitle' => 'ההתחברות פגה',
			'auth.sessionExpiredBody' => 'התחברות נמשכת עד חודש. כדי להמשיך, התחברו מחדש.',
			'auth.sessionRetry' => 'נסו שוב',
			'auth.platformIos' => 'אייפון',
			'auth.platformAndroid' => 'אנדרואיד',
			'auth.platformOther' => 'מכשיר אחר',
			'auth.sessionRequestRelease' => 'בקשת התנתקות',
			'auth.sessionRequestSent' => 'שלחנו בקשה למכשיר המחובר. ברגע שיתנתק, תיכנסו כאן לבד.',
			'auth.sessionRequestQueued' => 'לא הצלחנו לשלוח התראה למכשיר השני. הבקשה תופיע בו בפעם הבאה שהאפליקציה תיפתח שם.',
			'auth.sessionRequestFailed' => 'לא הצלחנו לשלוח את הבקשה. נסו שוב בעוד רגע.',
			'auth.sessionRequestDeclined' => 'המכשיר השני בחר להישאר מחובר.',
			'auth.sessionRequestTakeover' => ({required Object when}) => 'אם המכשיר השני לא יענה, תיכנסו כאן לבד ב-${when}, והוא יתנתק.',
			'auth.sessionTakeover' => 'אין לי גישה למכשיר השני – התחברות מכאן',
			'auth.sessionTakeoverTitle' => 'התחברות מהמכשיר הזה',
			'auth.sessionTakeoverBody' => ({required Object phone}) => 'נשלח קוד חדש ל-${phone}. אחרי האימות החשבון יעבור למכשיר הזה, והמכשיר השני יתנתק.',
			'auth.sessionTakeoverNoPhone' => 'אין מספר טלפון בחשבון, אז אי אפשר לאמת מכאן. אפשר לבקש התנתקות או לפנות לתמיכה.',
			'auth.sessionTakeoverFailed' => 'לא הצלחנו להעביר את החשבון למכשיר הזה. נסו שוב.',
			'auth.reverifyTitle' => 'אימות מחדש של הטלפון',
			'auth.reverifyBody' => ({required Object phone}) => 'לביטחונך, צריך לאמת שוב את הטלפון לפני מחיקת החשבון. נשלח קוד חדש ל-${phone}.',
			'auth.reverifyNoPhone' => 'לחשבון הזה אין מספר טלפון, אז אי אפשר לאמת אותו כאן. פנו לתמיכה כדי למחוק את החשבון.',
			'auth.socialTakeoverBody' => ({required Object provider}) => 'נאמת שוב את החשבון דרך ${provider}. אחרי האימות החשבון יעבור למכשיר הזה, והמכשיר השני יתנתק.',
			'auth.socialReverifyBody' => ({required Object provider}) => 'לביטחונך, צריך לאמת שוב את החשבון דרך ${provider} לפני מחיקתו.',
			'auth.socialReverifyButton' => ({required Object provider}) => 'אימות עם ${provider}',
			'auth.sessionReleaseTitle' => 'מכשיר אחר מבקש להתחבר',
			'auth.sessionReleaseBody' => ({required Object platform}) => 'מכשיר ${platform} מבקש להתחבר לחשבון שלך. להתנתק מהמכשיר הזה?',
			'auth.sessionReleaseConfirm' => 'להתנתק כאן',
			'auth.sessionReleaseStay' => 'להישאר מחובר',
			'auth.sessionReleasePushTitle' => 'בקשת התנתקות',
			'auth.sessionReleasePushBody' => 'מכשיר אחר מבקש להיכנס לחשבון שלך. הקישו כדי להחליט.',
			'profile.setupTitle' => 'כמה פרטים אחרונים',
			'profile.setupSubtitle' => 'כדי שנדע איך לפנות אליכם',
			'profile.fullName' => 'שם מלא',
			'profile.fullNameHint' => 'ישראל ישראלי',
			'profile.fullNameRequired' => 'יש להזין שם מלא',
			'profile.photo' => 'תמונת פרופיל',
			'profile.addPhoto' => 'הוספת תמונה',
			'profile.phoneOptional' => 'טלפון (לא חובה)',
			'profile.emailOptional' => 'אימייל (לא חובה)',
			'profile.save' => 'סיום הרשמה',
			'profile.saving' => 'שומר...',
			'profile.saveFailed' => 'לא הצלחנו לשמור את הפרופיל',
			'profile.myProfile' => 'הפרופיל שלי',
			'onboarding.lookAndLanguage' => 'מראה ושפה',
			'onboarding.welcomeTitle' => 'ברוכים הבאים ל-EasyPlate',
			'onboarding.welcomeSubtitle' => 'תכננו ארוחות, בשלו וקנו — הכל במקום אחד',
			'onboarding.shoppingDayTitle' => 'מתי יום הקניות השבועי שלכם?',
			'onboarding.dietaryTitle' => 'מהן ההעדפות התזונתיות שלכם?',
			'onboarding.dietarySubtitle' => 'אפשר לבחור יותר מאחת',
			'onboarding.finish' => 'בואו נתחיל',
			'onboarding.saveFailed' => 'לא הצלחנו לשמור את הבחירות. בדקו את החיבור ונסו שוב.',
			'dietary.meat' => 'בשרי',
			'dietary.dairy' => 'חלבי',
			'dietary.vegetarian' => 'צמחוני',
			'dietary.vegan' => 'טבעוני',
			'dietary.kosher' => 'כשר',
			'dietary.glutenFree' => 'ללא גלוטן',
			'dietary.allergy' => 'אלרגיה',
			'allergens.title' => 'אלרגנים',
			'allergens.avoid' => 'אני נמנע/ת מ:',
			'allergens.pick' => 'סימון אלרגנים',
			'allergens.contains' => 'מכיל',
			'allergens.mayContain' => 'עלול להכיל',
			'allergens.gluten' => 'גלוטן',
			'allergens.milk' => 'חלב',
			'allergens.eggs' => 'ביצים',
			'allergens.fish' => 'דגים',
			'allergens.shellfish' => 'פירות ים',
			'allergens.peanuts' => 'בוטנים',
			'allergens.treeNuts' => 'אגוזים',
			'allergens.sesame' => 'שומשום',
			'allergens.soy' => 'סויה',
			'weekday.sunday' => 'ראשון',
			'weekday.monday' => 'שני',
			'weekday.tuesday' => 'שלישי',
			'weekday.wednesday' => 'רביעי',
			'weekday.thursday' => 'חמישי',
			'weekday.friday' => 'שישי',
			'weekday.saturday' => 'שבת',
			'settings.title' => 'הגדרות',
			'settings.dietaryPreferences' => 'העדפות תזונתיות',
			'settings.shoppingDay' => 'יום קניות',
			'settings.shoppingDays' => 'ימי קניות',
			'settings.shoppingDaysHint' => 'אפשר לבחור כמה ימים בשבוע. התזכורות נשלחות לפני כל אחד מהם.',
			'settings.language' => 'שפה',
			'settings.appearance' => 'מראה',
			'settings.themeSystem' => 'לפי המכשיר',
			'settings.themeLight' => 'בהיר',
			'settings.themeDark' => 'כהה',
			'settings.textSize' => 'גודל טקסט',
			'settings.textSizeNormal' => 'רגיל',
			'settings.textSizeLarge' => 'גדול',
			'settings.textSizeExtraLarge' => 'גדול מאוד',
			'settings.textSizePreview' => 'ככה ייראה הטקסט באפליקציה',
			'settings.soundEffects' => 'אפקטי קול (דפדוף עמודים)',
			'settings.fastPageTurn' => 'מעבר מהיר בספר',
			'settings.fastPageTurnHint' => 'קפיצה מתוכן העניינים או מהניווט המהיר מדפדפת דף אחד בלבד אל היעד. בכיבוי מדפדפים דרך כל העמודים שבדרך.',
			'settings.sharedAccess' => 'ניהול שיתופים',
			'settings.noSharedAccess' => 'עדיין לא שיתפתם ספרים או רשימות',
			'settings.communityPrices' => 'מחירים לפי ממוצע המשתמשים',
			'settings.communityPricesHint' => 'כשאין לך מחיר משלך למוצר, הצג את המחיר החציוני שאנשים אחרים שיתפו',
			'settings.shoppingReminders' => 'תזכורות ליום הקניות',
			'settings.shoppingRemindersHint' => 'ההתראות נשלחות מהמכשיר, לפי יום הקניות שנבחר',
			'settings.reminderTwoDaysBefore' => 'יומיים לפני (ערב)',
			'settings.reminderDayBefore' => 'יום לפני (ערב)',
			'settings.reminderSameDayMorning' => 'ביום הקניות (בוקר)',
			'settings.reminderSameDayAfternoon' => 'ביום הקניות (אחה״צ)',
			'settings.translatingContent' => 'מתרגם את המתכונים והתפריטים שלך...',
			'settings.translatedContent' => ({required Object count}) => '${count} פריטים תורגמו',
			'settings.translationPartialTitle' => 'התרגום לא הושלם',
			'settings.translationPartial' => ({required Object count}) => '${count} פריטים נשארו בשפת המקור. אפשר לנסות שוב מאוחר יותר.',
			'settings.translationFailed' => 'התרגום נכשל. התוכן נשאר בשפת המקור.',
			'settings.saveFailed' => 'לא הצלחנו לשמור את השינוי. בדקו את החיבור ונסו שוב.',
			'settings.account' => 'חשבון',
			'settings.notifications' => 'התראות',
			'settings.notificationsHint' => 'אילו התראות מגיעות אליך, ואיך',
			'settings.settingsHint' => 'חשבון, התראות, שפה ומראה',
			'settings.dangerZone' => 'אזור מסוכן',
			'settings.deleteAccount' => 'מחיקת החשבון',
			'settings.deleteAccountHint' => 'מחיקה לצמיתות של החשבון וכל המידע שבו',
			'settings.rateApp' => 'דרגו אותנו בחנות',
			'settings.rateAppHint' => 'כמה כוכבים ומילה טובה עוזרים לאחרים למצוא אותנו',
			'settings.rateAppFailed' => 'לא הצלחנו לפתוח את החנות. נסו שוב מאוחר יותר.',
			'settings.deleteAccountTitle' => 'למחוק את החשבון לצמיתות?',
			'settings.deleteAccountBody' => 'החשבון, המתכונים, הספרים, התפריטים, רשימות הקניות, הקבלות, התמונות, הפוסטים והתגובות שלכם יימחקו לצמיתות משרתינו ומהמכשיר הזה, ואי אפשר יהיה לשחזר אותם. מה ששיתפתם יוסר גם ממי ששיתפתם איתו. מנוי פעיל אינו מתבטל אוטומטית: בטלו אותו ב-App Store או ב-Google Play.',
			'settings.deleteAccountConfirm' => 'מחיקה לצמיתות',
			'settings.deletingAccount' => 'מוחקים את החשבון…',
			'settings.deleteAccountFailed' => 'מחיקת החשבון נכשלה. נסו שוב, או כתבו ל-support@aieasyplate.app.',
			'settings.deleteAccountHousehold' => 'אתם הבעלים של משק בית משותף. סגרו אותו קודם במסך "משק בית" ואז נסו שוב.',
			'notificationSettings.title' => 'הגדרות התראות',
			'notificationSettings.push' => 'התראות דחיפה',
			'notificationSettings.pushHint' => 'התראות במכשיר הזה. בכיבוי, שום דבר לא נשלח לטלפון; תיבת ההתראות ממשיכה להתמלא.',
			'notificationSettings.pushDenied' => 'ההתראות של EasyPlate חסומות בהגדרות המכשיר. כדי לקבל התראות, יש לאפשר אותן שם.',
			'notificationSettings.community' => 'קהילה',
			'notificationSettings.repliesOnMyPosts' => 'תגובות לפוסטים שלי',
			'notificationSettings.repliesOnMyPostsHint' => 'מישהו ענה בדיון שפתחת',
			'notificationSettings.repliesOnThreads' => 'תגובות בדיונים שהשתתפתי בהם',
			'notificationSettings.repliesOnThreadsHint' => 'תגובה חדשה בדיון שהגבת בו',
			'notificationSettings.sharing' => 'שיתוף',
			'notificationSettings.shareInvites' => 'הזמנות לשיתוף',
			'notificationSettings.shareInvitesHint' => 'מישהו שיתף איתך מתכון, ספר או תפריט. ההזמנה תמיד מגיעה לתיבה; כאן נקבע רק אם תישלח התראה.',
			'notificationSettings.sharedRecipeUpdates' => 'עדכונים למתכונים ששמרתי',
			'notificationSettings.sharedRecipeUpdatesHint' => 'הכותב/ת שינה/תה מתכון מהקהילה ששמרת',
			'notificationSettings.easyPlate' => 'מ-EasyPlate',
			'notificationSettings.adminReplies' => 'תשובות לפניות שלי לתמיכה',
			'notificationSettings.announcements' => 'הודעות מהצוות',
			'notificationSettings.announcementsHint' => 'חדשות ועדכונים מצוות EasyPlate',
			'notificationSettings.inApp' => 'כשהאפליקציה פתוחה',
			'notificationSettings.foregroundPopups' => 'הצגת התראות כחלונית',
			'notificationSettings.foregroundPopupsHint' => 'התראה שמגיעה בזמן שהאפליקציה פתוחה נפתחת בכרטיס קטן. בכיבוי, היא מגיעה רק לתיבת ההתראות.',
			'notificationSettings.reminders' => 'תזכורות קניות',
			'shoppingReminder.twoDaysBefore' => 'יום הקניות מתקרב — כדאי להתחיל לתכנן את התפריט',
			'shoppingReminder.dayBefore' => 'מחר יום הקניות — בדקו שהתפריט שלכם מעודכן',
			'shoppingReminder.sameDayMorning' => 'היום יום הקניות — סיימו את התפריט כדי לקבל רשימה מדויקת',
			'shoppingReminder.sameDayAfternoon' => 'תזכורת אחרונה לפני הקניות — רשימת הקניות מחכה לכם',
			'preferences.title' => 'העדפות',
			'preferences.hint' => 'קניות, העדפות תזונתיות והתנהגות הספרים',
			'preferences.shopping' => 'קניות',
			'preferences.books' => 'ספרי מתכונים',
			'more.title' => 'עוד',
			'more.settings' => 'הגדרות',
			'more.profile' => 'פרופיל אישי',
			'more.support' => 'תמיכה',
			'more.supportTitle' => 'איך אפשר לעזור?',
			'more.supportBody' => 'כתבו לנו ונחזור אליכם בהקדם.',
			'more.whatsapp' => 'שליחת הודעה בוואטסאפ',
			'more.email' => 'שליחת מייל',
			'more.supportUnavailable' => 'לא הצלחנו לפתוח את האפליקציה',
			'more.appVersion' => ({required Object version}) => 'גרסה ${version}',
			'more.signatureTitle' => 'פרטים לצוות התמיכה',
			'more.signatureName' => 'שם',
			'more.signatureEmail' => 'אימייל',
			'more.signaturePhone' => 'טלפון',
			'more.signatureId' => 'מזהה חשבון',
			'more.signatureVersion' => 'גרסה',
			'more.preferences' => 'העדפות',
			'more.help' => 'תמיכה ומידע',
			'more.helpHint' => 'תמיכה, מדיניות פרטיות ותנאי שימוש',
			'more.legal' => 'מידע משפטי',
			'language.hebrew' => 'עברית',
			'language.english' => 'English',
			'language.arabic' => 'العربية',
			'language.french' => 'Français',
			'language.russian' => 'Русский',
			'books.myLibrary' => 'הספרייה שלי',
			'books.myRecipes' => 'המתכונים שלי',
			'books.librarySubtitle' => 'כל ספרי המתכונים שלכם במקום אחד',
			'books.recipesSubtitle' => 'חפשו וסננו את כל המתכונים שאספתם',
			'books.collection' => 'אוסף',
			'books.recipesCount' => ({required Object count}) => '${count} מתכונים',
			'books.newBook' => 'ספר חדש',
			'books.newBookTitle' => 'שם הספר',
			'books.tableOfContents' => 'תוכן עניינים',
			'books.emptyLibrary' => 'עדיין אין לכם ספרים. צרו את הספר הראשון שלכם!',
			'books.emptyBook' => 'הספר הזה ריק. הוסיפו מתכון ראשון',
			'books.quickNav' => 'ניווט מהיר',
			'books.share' => 'שיתוף ספר',
			'books.viewer' => 'צופה',
			'books.editor' => 'עורך',
			'books.reorderHint' => 'גררו כדי לשנות את סדר המתכונים',
			'books.coverImage' => 'תמונת כריכה',
			'books.bookOptions' => 'אפשרויות ספר',
			'books.renameBook' => 'עריכת שם הספר',
			'books.spineColor' => 'צבע הפס',
			'books.deleteConfirm' => ({required Object title}) => 'למחוק את "${title}"? המתכונים שבו נשארים בספרייה שלך.',
			'books.deleteSharedConfirm' => ({required Object title}) => 'למחוק את "${title}"? הוא ייעלם גם אצל כל מי ששיתפת איתו. המתכונים נשארים בספרייה שלך.',
			'books.leaveConfirm' => ({required Object title}) => 'לעזוב את "${title}"? הוא לא יופיע יותר על המדף שלך.',
			'recipe.prepTime' => 'זמן הכנה',
			'recipe.cookTime' => 'זמן בישול',
			'recipe.ingredients' => 'מצרכים',
			'recipe.ingredientsCount' => ({required Object count}) => '${count} מצרכים',
			'recipe.minutes' => ({required Object count}) => '${count} דק׳',
			'recipe.hours' => ({required Object count}) => '${count} שע׳',
			'recipe.hoursAndMinutes' => ({required Object hours, required Object minutes}) => '${hours} שע׳ ו${minutes} דק׳',
			'recipe.instructions' => 'אופן ההכנה',
			'recipe.addToBook' => 'הוסף לספר',
			'recipe.removeFromBook' => 'הסר מהספר',
			'recipe.deleteRecipe' => 'מחיקת מתכון',
			'recipe.photo' => 'תמונת המתכון',
			'recipe.mine' => 'המתכונים שלי',
			'recipe.saved' => 'מתכונים ששמרתי',
			'recipe.noneMine' => 'עדיין לא יצרתם מתכונים',
			'recipe.noneSaved' => 'עדיין לא שמרתם מתכונים מהקהילה',
			'recipe.pendingAnalysis' => 'ממתין לניתוח',
			'recipe.pendingAnalysisHint' => 'המתכון נשמר כטקסט גולמי. אפשר לנתח אותו עכשיו או לערוך ידנית.',
			'recipe.analyzeNow' => 'ניתוח באמצעות AI עכשיו',
			'recipe.analyzing' => 'מנתח את המתכון...',
			'recipe.analyzeFailed' => 'הניתוח נכשל, אפשר לנסות שוב מאוחר יותר',
			'recipe.communityUpdateTitle' => 'המתכון משותף בקהילה',
			'recipe.communityUpdateBody' => 'לעדכן גם את העותק בקהילה, או רק אצלך?',
			'recipe.communityUpdateBoth' => 'גם בקהילה',
			'recipe.communityUpdateLocal' => 'רק אצלי',
			'recipe.communityUpdated' => 'העותק בקהילה עודכן',
			'recipe.communityGone' => 'המתכון כבר לא בקהילה, נשמר רק אצלך',
			'recipe.communityUpdateFailed' => 'נשמר אצלך. הפוסט בקהילה לא עודכן, נסו שוב מאוחר יותר.',
			'recipe.sourceLink' => 'למתכון המקורי',
			'recipe.sourceLinkHint' => 'פתיחת המקור שממנו יובא המתכון',
			'recipe.sourceOpenFailed' => 'לא הצלחנו לפתוח את הקישור',
			'recipe.delete' => 'מחיקת מתכון',
			'recipe.deleteConfirm' => 'המתכון יימחק לצמיתות. אי אפשר לבטל את הפעולה.',
			'recipe.deleteSharedConfirm' => 'המתכון יוסר רק אצלך. שאר המשתתפים בשיתוף ימשיכו לראות אותו.',
			'recipe.deleted' => 'המתכון נמחק',
			'recipe.undo' => 'ביטול',
			'recipe.savedRemoved' => 'הוסר מהמתכונים השמורים',
			'recipe.bookDeleted' => ({required Object title}) => 'הספר „${title}” נמחק',
			'recipe.removedFromBook' => 'הוסר מהספר',
			'recipe.noBookToAdd' => 'אין ספר להוסיף אליו — המתכון כבר בכל הספרים, או שעוד לא יצרתם ספר',
			'recipe.lastUsedBook' => 'בשימוש האחרון',
			'recipe.alreadyInBook' => 'כבר בספר',
			'recipe.viewOnlyBook' => 'צפייה בלבד',
			'recipe.addToPlan' => 'הוספה לתפריט',
			'recipe.planLabel' => 'תפריט',
			'recipe.dayLabel' => 'יום',
			'recipe.mealLabel' => 'ארוחה',
			'recipe.noPlanToAdd' => 'עוד אין תפריט להוסיף אליו. צרו אחד בלשונית התפריט',
			'recipe.addedToPlan' => ({required Object day, required Object meal}) => 'נוסף לתפריט: ${day} · ${meal}',
			'recipe.recentlyCooked' => 'בישלתם לאחרונה',
			'recipe.mostCooked' => 'בישלתם הכי הרבה',
			'recipe.cookedTimes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'בושל פעם אחת', two: 'בושל פעמיים', other: 'בושל ${n} פעמים', ), 
			'recipe.allCooked' => 'לכל מה שבישלתם',
			'recipe.prepShort' => 'הכנה',
			'recipe.viewModes.title' => 'תצוגה',
			'recipe.viewModes.one' => 'גדול',
			'recipe.viewModes.oneHint' => 'מתכון אחד בשורה, תמונה גדולה',
			'recipe.viewModes.two' => '2 בשורה',
			'recipe.viewModes.twoHint' => 'שני כרטיסים בשורה (ברירת מחדל)',
			'recipe.viewModes.four' => '4 בשורה',
			'recipe.viewModes.fourHint' => 'תמונות קטנות, הרבה מתכונים במבט אחד',
			'recipe.viewModes.list' => 'רשימה',
			'recipe.viewModes.listHint' => 'תמונה קטנה, שם, זמן וקלוריות',
			'recipe.viewModes.compact' => 'רשימה מצומצמת',
			'recipe.viewModes.compactHint' => 'טקסט בלבד, צפוף, לאוסף גדול',
			'recipe.viewModes.magazine' => 'מגזין',
			'recipe.viewModes.magazineHint' => 'כרטיס גדול ואחריו שניים, לסירוגין',
			'recipe.viewModes.mosaic' => 'מגזין פסיפס',
			'recipe.viewModes.mosaicHint' => 'שניים קצרים לצד אחד גבוה, מתחלף בכל שורה',
			'recipe.viewModes.reorder' => 'סידור בגרירה',
			'recipe.viewModes.reorderHint' => 'החזיקו מתכון וגררו אותו למקום חדש',
			'recipe.viewModes.reorderReset' => 'חזרה לסדר המקורי',
			'recipe.viewModes.reorderDone' => 'סיום',
			'recipe.shareWithUsers' => 'שיתוף משתמשים',
			'recipe.shareToCommunity' => 'שיתוף בקהילה',
			'recipe.sharedToCommunity' => 'המתכון שותף בקהילה',
			'recipe.alreadyInCommunity' => 'המתכון כבר משותף בקהילה',
			'recipe.cookedHint' => 'גללו למעלה לבישולים האחרונים',
			'recipe.cookedLockedTitle' => 'בישלתם הכי הרבה ובישלתם לאחרונה',
			'recipe.cookedLockedBody' => 'המתכונים שאתם חוזרים אליהם, במקום אחד — זמין בפרימיום.',
			'recipe.cookedHintLocked' => 'גללו למעלה לבישולים שלכם · פרימיום',
			'recipe.cookedRelease' => 'שחררו כדי להציג',
			'cookMode.title' => 'מצב בישול',
			'cookMode.start' => 'להתחיל לבשל',
			'cookMode.stepOf' => ({required Object n, required Object total}) => 'שלב ${n} מתוך ${total}',
			'cookMode.ingredients' => 'מצרכים',
			'cookMode.inThisStep' => 'בשלב הזה',
			'cookMode.timer' => 'טיימר',
			'cookMode.startTimer' => 'להפעיל טיימר',
			'cookMode.pause' => 'השהיה',
			'cookMode.resume' => 'להמשיך',
			'cookMode.reset' => 'איפוס',
			'cookMode.timeUp' => 'הזמן נגמר!',
			'cookMode.next' => 'לשלב הבא',
			'cookMode.previous' => 'הקודם',
			'cookMode.finish' => 'סיימתי לבשל',
			'cookMode.finishedTitle' => 'בתיאבון!',
			'cookMode.finishedBody' => 'כל השלבים הושלמו. המסך יכול לכבות שוב.',
			'cookMode.screenOn' => 'המסך נשאר דולק בזמן הבישול',
			'cookMode.noSteps' => 'למתכון הזה אין עדיין שלבים',
			'cookMode.runningOnStep' => ({required Object n}) => 'טיימר רץ בשלב ${n}',
			'cookMode.inProgress' => 'באמצע מצב בישול',
			'cookMode.inProgressBody' => ({required Object recipe, required Object n, required Object total}) => '"${recipe}" · שלב ${n} מתוך ${total}',
			'cookMode.resumeCooking' => 'המשך',
			'cookMode.endCooking' => 'סיום',
			'cookMode.stepLabel' => ({required Object n}) => 'שלב ${n}',
			'cookMode.ongoingBody' => ({required Object time, required Object total, required Object n}) => 'מסתיים ב-${time} · ${total} · שלב ${n}',
			'cookMode.timeUpBody' => ({required Object n}) => 'שלב ${n}: הזמן נגמר',
			'cookMode.runningTimers' => 'טיימרים פועלים',
			'cookMode.premiumOnly' => 'מצב בישול הוא חלק מ-EasyPlate Premium',
			'cookMode.voiceOn' => 'להפעיל פקודות קוליות',
			'cookMode.voiceOff' => 'לכבות פקודות קוליות',
			'cookMode.voiceListening' => 'מקשיב… אמרו "הבא", "הקודם", "השמע" או "טיימר"',
			'cookMode.voiceHeard' => ({required Object command}) => 'שמעתי: ${command}',
			'cookMode.voiceMicDenied' => 'כדי לשמוע פקודות צריך הרשאת מיקרופון',
			'cookMode.voiceUnavailable' => 'זיהוי דיבור לא זמין במכשיר הזה',
			'cookMode.repeat' => 'השמע',
			'cookMode.chooseLength' => 'בחרו כמה זמן',
			'cookMode.minutesShort' => ({required Object n}) => '${n} דק׳',
			'nutrition.title' => 'ערכים תזונתיים',
			'nutrition.perServing' => 'למנה',
			'nutrition.perServingHint' => 'כל הערכים הם למנה אחת. השאירו ריק כדי להוריד את ההערכה.',
			'nutrition.servings' => 'מנות',
			'nutrition.servingsCount' => ({required Object count}) => '${count} מנות',
			'nutrition.calories' => 'קלוריות',
			'nutrition.kcal' => 'קק״ל',
			'nutrition.protein' => 'חלבון',
			'nutrition.carbs' => 'פחמימות',
			'nutrition.fat' => 'שומן',
			'nutrition.gramsShort' => 'ג׳',
			'nutrition.estimate' => 'הערכה עם AI',
			'nutrition.estimating' => 'מעריך ערכים תזונתיים…',
			'nutrition.estimateFailed' => 'ההערכה לא הצליחה, נסו שוב',
			'nutrition.none' => 'עוד אין ערכים תזונתיים למתכון הזה',
			'nutrition.noneHint' => 'ה-AI יכול להעריך קלוריות, חלבון, פחמימות ושומן מרשימת המצרכים',
			'nutrition.estimated' => 'הערכים התזונתיים עודכנו',
			'nutrition.editorServings' => 'מספר מנות',
			'nutrition.editorCalories' => 'קלוריות למנה',
			'nutrition.editorProtein' => 'חלבון (גרם)',
			'nutrition.editorCarbs' => 'פחמימות (גרם)',
			'nutrition.editorFat' => 'שומן (גרם)',
			'nutrition.dashboard' => 'דאשבורד תזונה',
			'nutrition.weekly' => 'השבוע',
			'nutrition.today' => 'היום',
			'nutrition.dayTotal' => 'סה״כ ליום',
			'nutrition.weekTotal' => 'סה״כ לשבוע',
			'nutrition.dailyAverage' => 'ממוצע ליום מתוכנן',
			'nutrition.perMeal' => 'לפי ארוחה',
			'nutrition.perDay' => 'לפי יום',
			'nutrition.noPlanned' => 'עוד לא תוכננו ארוחות עם מתכונים',
			'nutrition.missingCount' => ({required Object count}) => '${count} פריטים בלי ערכים תזונתיים',
			'nutrition.macroSplit' => 'חלוקת קלוריות',
			'nutrition.kcalPerDay' => 'קק״ל ליום',
			'nutrition.openDashboard' => 'דאשבורד שבועי',
			'nutrition.perRecipe' => 'לכל המתכון',
			'nutrition.perRecipeServings' => ({required Object count}) => '${count} מנות',
			'community.title' => 'קהילה',
			'community.forum' => 'פורום',
			'community.sharedRecipes' => 'מתכונים משותפים',
			'community.newPost' => 'פוסט חדש',
			'community.postTitle' => 'כותרת',
			'community.postBody' => 'מה בא לכם לשאול או לספר?',
			'community.postTitleRequired' => 'צריך כותרת לפוסט',
			'community.postBodyRequired' => 'צריך תוכן לפוסט',
			'community.publish' => 'פרסום',
			'community.replies' => ({required Object count}) => '${count} תגובות',
			'community.noReplies' => 'עדיין אין תגובות',
			'community.oneReply' => 'תגובה אחת',
			'community.writeReply' => 'כתבו תגובה...',
			'community.send' => 'שליחה',
			'community.noPosts' => 'אין עדיין פוסטים. תהיו הראשונים!',
			'community.noSharedRecipes' => 'עדיין לא שותפו מתכונים. שתפו את הראשון!',
			'community.shareRecipe' => 'שיתוף מתכון',
			'community.pickRecipeToShare' => 'איזה מתכון לשתף?',
			'community.saveToMyRecipes' => 'שמירה למתכונים שלי',
			'community.savedToMyRecipes' => 'המתכון נשמר אצלכם',
			'community.deletePost' => 'מחיקת פוסט',
			'community.deletePostConfirm' => 'הפוסט והתגובות שלו יימחקו לצמיתות.',
			'community.unshare' => 'הסרת השיתוף',
			'community.unshareConfirm' => 'המתכון יוסר מהפיד המשותף.',
			'community.byAuthor' => ({required Object name}) => 'מאת ${name}',
			'community.loadFailed' => 'לא הצלחנו לטעון את התוכן',
			'community.allRecipes' => 'כל המתכונים',
			'community.myRecipes' => 'המתכונים שלי',
			'community.editShared' => 'עריכת המתכון המשותף',
			'community.sharedUpdated' => 'המתכון המשותף עודכן',
			'community.noneOfMine' => 'עדיין לא שיתפתם מתכונים',
			'community.search' => 'חיפוש',
			'community.searchHint' => 'שם מתכון או שם מפרסם',
			'community.savedOnly' => 'ששמרתי',
			'community.noResults' => 'לא נמצאו תוצאות',
			'community.attachRecipe' => 'צירוף מתכון',
			'community.openRecipe' => 'פתיחת המתכון',
			'community.recipeUnavailable' => 'המתכון הזה כבר לא זמין',
			'community.sortAndFilter' => 'מיון וסינון',
			'community.sort' => 'מיון',
			'community.sortNewest' => 'החדשים ביותר',
			'community.sortOldest' => 'הישנים ביותר',
			'community.sortMostLiked' => 'הכי אהובים',
			'community.topics' => 'נושאים',
			'community.likes' => 'לייקים',
			'community.anyLikes' => 'כל כמות',
			_ => null,
		} ?? switch (path) {
			'community.atLeastLikes' => ({required Object count}) => '${count} ומעלה',
			'community.totalTime' => 'זמן הכנה כולל',
			'community.anyTime' => 'כל זמן',
			'community.upTo' => ({required Object duration}) => 'עד ${duration}',
			'community.clearFilters' => 'ניקוי סינונים',
			'community.applyFilters' => 'הצגת התוצאות',
			'community.likesPlus' => ({required Object count}) => '${count}+',
			'community.durationPlus' => ({required Object duration}) => '${duration}+',
			'community.splitTimes' => 'פיצול להכנה ובישול',
			'community.alreadySaved' => 'המתכון כבר שמור אצלכם',
			'community.savedTag' => 'שמור אצלכם',
			'community.removeSaved' => 'הסרה מהמתכונים ששמרתי',
			'community.removeSavedConfirm' => 'המתכון יוסר מהמתכונים ששמרתם. אפשר לשמור אותו שוב מהקהילה.',
			'community.oneNewPost' => 'פוסט חדש אחד',
			'community.newPosts' => ({required Object count}) => '${count} פוסטים חדשים',
			'community.replyFailed' => 'לא הצלחנו לשלוח את התגובה',
			'community.postFailed' => 'לא הצלחנו לפרסם את הפוסט',
			'community.deletePostFailed' => 'לא הצלחנו למחוק את הפוסט',
			'community.shareFailed' => 'לא הצלחנו לשתף את המתכון',
			'community.updateFailed' => 'לא הצלחנו לעדכן את המתכון המשותף',
			'community.unshareFailed' => 'לא הצלחנו להסיר את המתכון מהפיד',
			'community.importFailed' => 'לא הצלחנו לשמור את המתכון',
			'community.ageMinutes' => ({required Object n}) => '${n} דק׳',
			'community.ageHours' => ({required Object n}) => '${n} שע׳',
			'community.ageDays' => ({required Object n}) => '${n} ימ׳',
			'community.offensiveText' => 'אי אפשר לפרסם קללות או מילים פוגעניות. נא לנסח מחדש.',
			'sharing.title' => 'שיתוף מתכון',
			'sharing.contactLabel' => 'אימייל או טלפון של השותף/ה',
			'sharing.contactHint' => 'name@example.com או 05…',
			'sharing.roleTitle' => 'הרשאה',
			'sharing.roleViewer' => 'צפייה בלבד',
			'sharing.roleViewerHint' => 'רואה את המתכון, לא יכול/ה לשנות אותו',
			'sharing.roleEditor' => 'עריכה',
			'sharing.roleEditorHint' => 'שינויים שלו/ה יופיעו גם אצלכם',
			'sharing.send' => 'שליחת הזמנה',
			'sharing.sent' => 'ההזמנה נשלחה',
			'sharing.invalidContact' => 'יש להזין אימייל תקין, או מספר טלפון (עם קידומת מדינה +… למספר מחוץ לישראל)',
			'sharing.notFound' => 'לא נמצא חשבון עם הפרטים האלה. ודאו שהאימייל או הטלפון מקושרים לחשבון שלו/ה, ושהאפליקציה נפתחה אצלו/ה לאחרונה.',
			'sharing.self' => 'אי אפשר לשתף עם עצמכם',
			'sharing.failed' => 'השיתוף נכשל, נסו שוב',
			'sharing.pendingInvites' => 'הזמנות ממתינות',
			'sharing.noPendingInvites' => 'אין הזמנות ממתינות',
			'sharing.sharedByMe' => 'מה ששיתפתי',
			'sharing.sharedWithMe' => 'מה ששותף איתי',
			'sharing.nothingSharedByMe' => 'עדיין לא שיתפתם כלום',
			'sharing.nothingSharedWithMe' => 'עדיין לא שותף איתכם כלום',
			'sharing.accept' => 'אישור',
			'sharing.decline' => 'ביטול',
			'sharing.accepted' => 'המתכון נוסף למתכונים שלכם',
			'sharing.declined' => 'ההזמנה נדחתה',
			'sharing.acceptFailed' => 'האישור נכשל, נסו שוב',
			'sharing.acceptQueued' => 'אין חיבור כרגע. ההצטרפות נשמרה, והעותק יתווסף בפתיחה הבאה של האפליקציה עם חיבור.',
			'sharing.collabMissing' => 'השיתוף הזה כבר לא זמין – הבעלים הסירו אותו',
			'sharing.members' => 'שותפים',
			'sharing.noMembersYet' => 'עדיין אין שותפים שאישרו',
			'sharing.remove' => 'הסרה',
			'sharing.leave' => 'יציאה מהשיתוף',
			'sharing.removed' => 'השותף/ה הוסר/ה',
			'sharing.left' => 'יצאתם מהשיתוף',
			'sharing.invitedBy' => ({required Object name}) => 'מאת ${name}',
			'sharing.sharedTag' => 'משותף',
			'sharing.viewerTag' => 'צפייה בלבד',
			'sharing.editorTag' => 'עריכה',
			'sharing.ownerTag' => 'בבעלותי',
			'sharing.syncFailed' => 'לא הצלחנו לרענן את המתכון המשותף, מוצגת הגרסה השמורה',
			'sharing.viewerCannotEdit' => 'המתכון שותף איתכם לצפייה בלבד',
			'sharing.shareAction' => 'שיתוף',
			'sharing.directoryUnavailable' => 'השיתוף עדיין לא מוגדר בשרת. נסו לצאת ולהיכנס שוב; אם זה נמשך, יש לפרוס את חוקי Firestore.',
			'sharing.shareBook' => 'שיתוף ספר',
			'sharing.sharePlan' => 'שיתוף תפריט',
			'sharing.acceptedBook' => 'הספר נוסף לספרייה שלכם',
			'sharing.acceptedPlan' => 'התפריט נוסף לתפריטים שלכם',
			'sharing.viewerCannotEditBook' => 'הספר שותף איתכם לצפייה בלבד',
			'sharing.viewerCannotEditPlan' => 'התפריט שותף איתכם לצפייה בלבד',
			'sharing.kindRecipe' => 'מתכון',
			'sharing.kindBook' => 'ספר',
			'sharing.kindPlan' => 'תפריט',
			'sharing.recipesTravel' => 'המתכונים שבפנים ישותפו יחד איתו',
			'sharing.shareList' => 'שיתוף רשימת קניות',
			'sharing.acceptedList' => 'הרשימה נוספה לרשימות הקניות שלכם',
			'sharing.viewerCannotEditList' => 'הרשימה שותפה איתכם לצפייה בלבד',
			'sharing.kindList' => 'רשימת קניות',
			'sharing.sharedBooksCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'ספר משותף אחד', other: '${n} ספרים משותפים', ), 
			'sharing.sharedListsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'רשימת קניות משותפת אחת', other: '${n} רשימות קניות משותפות', ), 
			'notifications.title' => 'התראות',
			'notifications.empty' => 'אין התראות',
			'notifications.sharedRecipe' => ({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את "${recipe}"',
			'notifications.asViewer' => 'לצפייה בלבד',
			'notifications.asEditor' => 'לעריכה',
			'notifications.markAllRead' => 'סימון הכל כנקרא',
			'notifications.openRecipe' => 'פתיחת המתכון',
			'notifications.alreadyHandled' => 'ההזמנה כבר טופלה',
			'notifications.recipeUpdated' => ({required Object name, required Object recipe}) => '${name} עדכן/ה את "${recipe}"',
			'notifications.recipeUpdatedHint' => 'יש גרסה חדשה של מתכון ששמרת',
			'notifications.refreshCopy' => 'רענון לגרסה החדשה',
			'notifications.keepCopy' => 'שמירת העותק שלי',
			'notifications.refreshed' => 'העותק שלך עודכן לגרסה החדשה',
			'notifications.keptCopy' => 'העותק שלך נשאר כמו שהוא',
			'notifications.recipeGone' => 'המתכון כבר לא בקהילה',
			'notifications.deleteAll' => 'מחיקת כל ההתראות',
			'notifications.deleteAllBody' => 'כל ההתראות יימחקו.',
			'notifications.openInbox' => 'פתיחת ההתראות',
			'notifications.sharedBook' => ({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את הספר "${recipe}"',
			'notifications.sharedPlan' => ({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את התפריט "${recipe}"',
			'notifications.adminReply' => 'תשובה מצוות EasyPlate לפנייה שלך',
			'notifications.adminTicketNew' => ({required Object name}) => 'פנייה חדשה מ-${name}',
			'notifications.adminTicketFollowUp' => ({required Object name}) => '${name} כתב/ה בפנייה',
			'notifications.adminReplyQuote' => ({required Object excerpt}) => 'הפנייה שלך: "${excerpt}"',
			'notifications.adminMessage' => 'הודעה מ-EasyPlate',
			'notifications.forumReplyOnMyPost' => ({required Object name, required Object post}) => '${name} הגיב/ה לפוסט שלך "${post}"',
			'notifications.forumReplyOnThread' => ({required Object name, required Object post}) => '${name} הגיב/ה בדיון "${post}"',
			'notifications.openThread' => 'פתיחת הדיון',
			'notifications.threadGone' => 'הדיון הזה נמחק',
			'notifications.settings' => 'הגדרות',
			'notifications.sharedList' => ({required Object name, required Object recipe}) => '${name} שיתף/ה איתך את רשימת הקניות "${recipe}"',
			'notifications.actionPaywall' => 'לפרטים על פרימיום',
			'notifications.actionScreen' => 'לפתיחה',
			'notifications.actionUrl' => 'לפתיחת הקישור',
			'editor.title' => 'עריכת מתכון',
			'editor.recipeTitle' => 'שם המתכון',
			'editor.titleHint' => 'לדוגמה: שקשוקה ירושלמית',
			'editor.topics' => 'נושאים',
			'editor.titleRequired' => 'חובה להזין שם למתכון',
			'editor.prepMinutes' => 'זמן הכנה (דק׳)',
			'editor.cookMinutes' => 'זמן בישול (דק׳)',
			'editor.amount' => 'כמות',
			'editor.unit' => 'יחידה',
			'editor.ingredientName' => 'שם המצרך',
			'editor.stepHint' => 'תארו את השלב',
			'editor.addIngredient' => 'הוספת מצרך',
			'editor.addStep' => 'הוספת שלב',
			'editor.removeIngredient' => 'הסרת מצרך',
			'editor.removeStep' => 'הסרת שלב',
			'editor.reorderStep' => 'שינוי סדר השלב',
			'editor.fixSpelling' => 'תיקון שגיאות כתיב',
			'editor.refining' => 'מתקן את המתכון...',
			'editor.refineError' => 'לא הצלחנו לתקן את המתכון',
			'editor.spellingFixed' => 'המתכון תוקן',
			'editor.noChanges' => 'לא נמצאו שגיאות כתיב',
			'editor.timesSynced' => 'הזמנים באופן ההכנה עודכנו לפי הזמנים החדשים',
			'editor.discardTitle' => 'לבטל את השינויים?',
			'editor.discardBody' => 'השינויים שביצעתם לא יישמרו.',
			'editor.discard' => 'בטל שינויים',
			'editor.saveOptionsTitle' => 'איך לשמור?',
			'editor.savePlainHint' => 'שמירת השינויים כפי שהם, ללא המתנה',
			'editor.saveWithAi' => 'שמירה עם עיבוד AI',
			'editor.saveWithAiHint' => 'תיקון שגיאות כתיב והתאמת הזמנים שבשלבי ההכנה',
			'bulkImport.title' => 'ייבוא כמה מתכונים',
			'bulkImport.entry' => 'ייבוא כמה מתכונים בבת אחת',
			'bulkImport.entryHint' => 'הדביקו רשימת קישורים, או בחרו ייצוא של צ\'אט מוואטסאפ',
			'bulkImport.pasteHint' => 'הדביקו כאן קישורים או מתכונים — כל אחד בשורה או בפסקה משלו',
			'bulkImport.findInText' => 'חיפוש מתכונים בטקסט',
			'bulkImport.pickExport' => 'בחירת ייצוא צ\'אט (txt או zip)',
			'bulkImport.exportHelp' => 'בוואטסאפ: פותחים את הצ\'אט ← עוד ← ייצוא צ\'אט ← בלי מדיה, ומשתפים ל-EasyPlate או שומרים בקבצים.',
			'bulkImport.privacyNote' => 'נשלח רק תוכן ההודעות שתסמנו — בלי שמות, בלי מספרים ובלי תאריכים.',
			'bulkImport.noneFound' => 'לא מצאנו כאן קישורים או מתכונים',
			'bulkImport.fileUnreadable' => 'לא הצלחנו לקרוא את הקובץ הזה',
			'bulkImport.foundCount' => ({required Object count}) => 'נמצאו: ${count}',
			'bulkImport.quotaNote' => 'כל מתכון נספר במכסה היומית, בדיוק כמו ייבוא רגיל.',
			'bulkImport.selectAll' => 'סימון הכול',
			'bulkImport.selectNone' => 'ביטול הסימון',
			'bulkImport.importCount' => ({required Object count}) => 'ייבוא ${count}',
			'bulkImport.stop' => 'עצירה',
			'bulkImport.done' => 'סיום',
			'bulkImport.leaveWhileRunning' => 'הייבוא עוד רץ. לעצור ולצאת? מה שכבר נשמר יישאר.',
			'bulkImport.kindPage' => 'דף מתכון',
			'bulkImport.kindVideo' => 'סרטון',
			'bulkImport.kindText' => 'מתכון כתוב',
			'bulkImport.statusWaiting' => 'ממתין',
			'bulkImport.statusRunning' => 'מייבאים…',
			'bulkImport.statusDone' => 'נשמר',
			'bulkImport.statusFailed' => 'לא הצליח',
			'bulkImport.statusSkipped' => 'דולג',
			'bulkImport.quotaStopped' => ({required Object done}) => 'המכסה היומית נגמרה, אז עצרנו. ${done} מתכונים נשמרו — את השאר אפשר לייבא מחר.',
			'bulkImport.refusedStopped' => ({required Object done}) => 'עצרנו: החשבון לא יכול לנתח מתכונים כרגע. ${done} מתכונים נשמרו.',
			'bulkImport.stopped' => ({required Object done}) => 'עצרנו. ${done} מתכונים נשמרו.',
			'bulkImport.finished' => ({required Object done}) => 'סיימנו! ${done} מתכונים נשמרו.',
			'bulkImport.finishedWithFailures' => ({required Object done, required Object failed}) => 'סיימנו: ${done} נשמרו, ${failed} לא הצליחו.',
			'clipboardPrompt.title' => 'יש קישור בלוח',
			'clipboardPrompt.message' => 'להוסיף אותו כמתכון?',
			'clipboardPrompt.add' => 'הוספה',
			'clipboardPrompt.dismiss' => 'לא עכשיו',
			'clipboardPrompt.noLink' => 'בלוח כבר אין קישור',
			'ingestion.title' => 'הוספת מתכון',
			'ingestion.pasteText' => 'הדבקת טקסט',
			'ingestion.pasteHint' => 'הדביקו כאן מתכון מוואטסאפ או מכל מקור אחר',
			'ingestion.webSearch' => 'חיפוש באינטרנט',
			'ingestion.urlScrape' => 'קישור לאתר',
			'ingestion.socialVideo' => 'סרטון מהרשתות',
			'ingestion.socialVideoHint' => 'הדביקו קישור לסרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק',
			'ingestion.socialUnreadable' => 'לא הצלחנו לקרוא את הסרטון. ייתכן שהחשבון פרטי או שהפלטפורמה חסמה את הגישה. אפשר להעתיק את הטקסט מתיאור הסרטון ולהדביק אותו כטקסט.',
			'ingestion.aiRequest' => 'בקשת מתכון',
			'ingestion.aiRequestHint' => 'תארו מה בא לכם להכין. לדוגמה: מתכון לדייסת סולת לתינוקת בת שנה עם פירות',
			'ingestion.parse' => 'נתח מתכון',
			'ingestion.parsing' => 'מנתח את המתכון...',
			'ingestion.searching' => 'מחפש מתכונים...',
			'ingestion.parseError' => 'לא הצלחנו לנתח את המתכון',
			'ingestion.reviewTitle' => 'בדקו לפני שמירה',
			'ingestion.notConfigured' => 'התכונה הזו דורשת חיבור לשירות חיצוני שטרם הוגדר',
			'ingestion.openOptionsTitle' => 'איך לפתוח את המתכון?',
			'ingestion.viewOriginal' => 'הצגת המתכון המקורי',
			'ingestion.viewOriginalHint' => 'הטקסט כפי שמופיע באתר, ללא עיבוד — נטען מיד',
			'ingestion.generateStructured' => 'יצירת מתכון מובנה',
			'ingestion.generateStructuredHint' => 'ניתוח אוטומטי למצרכים, לכמויות ולשלבי ההכנה',
			'ingestion.originalTitle' => 'המתכון המקורי',
			'ingestion.fetchFailed' => 'לא הצלחנו לטעון את העמוד',
			'ingestion.loadingOriginal' => 'טוען את העמוד...',
			'ingestion.structuredFromSite' => 'המתכון נקרא ישירות מהנתונים המובנים של האתר, ללא עיבוד AI',
			'ingestion.useStructured' => 'המשך למתכון המובנה',
			'ingestion.preferAi' => 'עיבוד באמצעות AI במקום',
			'ingestion.analysisTimedOut' => 'הניתוח לא הושלם בזמן',
			'ingestion.analysisFailed' => 'הניתוח נכשל',
			'ingestion.unparsedHint' => 'הטקסט נשמר כפי שהוא. אפשר לנסות שוב, לערוך ידנית, או לשמור ולנתח מאוחר יותר.',
			'ingestion.retryAnalysis' => 'ניסיון נוסף',
			'ingestion.editManually' => 'עריכה ידנית',
			'ingestion.saveForLater' => 'שמירה לניתוח מאוחר יותר',
			'ingestion.untitledRecipe' => 'מתכון ללא שם',
			'ingestion.manual' => 'כתיבה ידנית',
			'ingestion.manualHint' => 'מילוי המתכון בעצמכם בפורמט המובנה — ללא ניתוח AI וללא המתנה.',
			'ingestion.openBlankEditor' => 'פתיחת עורך ריק',
			'ingestion.generate' => 'יצירת מתכון',
			'ingestion.generating' => 'כותב לכם מתכון...',
			'ingestion.file' => 'הקלטה / PDF',
			'ingestion.fileHint' => 'אפשר גם לשתף הקלטה או PDF ישירות מכל אפליקציה אל Easy Plate, דרך כפתור השיתוף הרגיל.',
			'ingestion.chooseFile' => 'בחירת קובץ',
			'ingestion.replaceFile' => 'קובץ אחר',
			'ingestion.fileTooLarge' => 'הקבצים גדולים מדי. הגבול הכולל הוא 10MB — כעשר דקות של הקלטה.',
			'ingestion.textTooLong' => ({required Object max}) => 'הטקסט ארוך מדי — עד ${max} תווים.',
			'ingestion.fileUnsupported' => 'אפשר לנתח רק קובצי אודיו ו‑PDF.',
			'ingestion.sharedIn' => ({required Object app}) => 'הגיע מ‑${app}',
			'ingestion.addFile' => 'הוספת קובץ',
			'ingestion.filesAsOne' => ({required Object count}) => '${count} קבצים — ינותחו יחד כמתכון אחד, לפי הסדר',
			'ingestion.shareMoreHint' => 'אפשר לחזור לוואטסאפ ולשתף עוד הקלטה — היא תצטרף לרשימה כאן.',
			'ingestion.chooseSource' => 'מאיפה מגיע המתכון?',
			'ingestion.autoHint' => 'הדביקו קישור או מתכון, או כתבו מה בא לכם — נזהה לבד מה זה',
			'ingestion.autoPicked' => 'הקטגוריה נבחרה אוטומטית לפי הטקסט · אפשר לבחור אחרת',
			'ingestion.autoWaiting' => 'הקטגוריה תיבחר אוטומטית לפי מה שתכתבו',
			'ingestion.tapForInfo' => 'לחיצה על קטגוריה מציגה הסבר',
			'ingestion.sharedAppended' => 'הטקסט ששותף נוסף לסוף',
			'ingestion.autoRunIn' => ({required Object seconds}) => 'מתחיל לנתח בעוד ${seconds}…',
			'ingestion.autoRunTitle' => 'מנתחים את המתכון ששיתפתם',
			'ingestion.autoRunBody' => 'הקישור ינותח אוטומטית. אפשר לבטל ולהשאיר אותו בתיבה.',
			'ingestion.autoRunNow' => 'להתחיל עכשיו',
			'ingestion.recentTitle' => 'אחרונים',
			'ingestion.voiceStart' => 'הקלדה בקול',
			'ingestion.voiceStop' => 'עצירת ההקלטה',
			'ingestion.voiceUnavailable' => 'זיהוי דיבור לא זמין במכשיר הזה',
			'ingestion.addToBookTitle' => 'להוסיף את המתכון לספר?',
			'ingestion.addToBookSkip' => 'לא עכשיו',
			'ingestion.addedToBook' => ({required Object book}) => 'המתכון נוסף לספר „${book}”',
			'ingestion.pasteTextDescription' => 'קיבלתם מתכון בוואטסאפ, העתקתם מאתר או מהודעה? הדביקו כאן את הטקסט כמו שהוא. המודל יזהה את שם המנה, המצרכים עם הכמויות ושלבי ההכנה, ויסדר הכול בפורמט אחיד. בלי מגבלה יומית.',
			'ingestion.webSearchDescription' => 'כתבו מה בא לכם להכין, ונחפש בשבילכם מתכונים ברחבי האינטרנט. מתוך התוצאות תוכלו לקרוא את המתכון המקורי כפי שהוא, או לייבא אותו לפורמט המובנה של האפליקציה.',
			'ingestion.webSearchHint' => 'לדוגמה: קובה סלק, שקשוקה, עוגת גבינה',
			'ingestion.urlScrapeDescription' => 'הדביקו קישור לעמוד מתכון באתר או בבלוג. נקרא את העמוד, נתעלם מהפרסומות ומהסיפורים שמסביב, ונחלץ רק את המתכון: מצרכים, כמויות ושלבים. באתרים רבים זה אפילו לא צורך מהמכסה היומית.',
			'ingestion.urlScrapeHint' => 'https://www.example.co.il/recipe/...',
			'ingestion.invalidUrl' => 'זה לא קישור תקין. הדביקו כתובת מלאה שמתחילה ב-http:// או https://',
			'ingestion.socialVideoDescription' => 'הדביקו קישור לסרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק. נצפה בסרטון בשבילכם, נקשיב למה שנאמר ונקרא את הכתוביות והתיאור, ונהפוך את זה למתכון כתוב ומסודר. זה לוקח כדקה.',
			'ingestion.aiRequestDescription' => 'אין לכם מתכון, רק רעיון? תארו את המנה, למי היא מיועדת ומה חשוב לכם, והמודל יכתוב לכם מתכון מלא בהתאם להעדפות התזונתיות שהגדרתם.',
			'ingestion.manualDescription' => 'כותבים את המתכון בעצמכם, ישירות בעורך המובנה: שם, מצרכים עם כמויות ויחידות, ושלבי הכנה. בלי AI ובלי המתנה. מתאים למתכון של סבתא שאתם יודעים בעל פה.',
			'ingestion.fileDescription' => 'בחרו קובץ אודיו שבו מישהו מקריא או מספר את המתכון, הודעה קולית מוואטסאפ, או PDF של מתכון. נתמלל ונקרא את הכול ונחלץ ממנו מתכון מסודר. אפשר לצרף כמה קבצים, והם ינותחו יחד כמתכון אחד.',
			'ingestion.saveFailed' => 'לא הצלחנו לשמור את המתכון. נסו שוב.',
			'ingestion.recordingTag' => 'הקלטה',
			'ingestion.filePhoto' => 'קובץ / תמונה',
			'ingestion.filePhotoDescription' => 'צלמו דף מספר בישול או מתכון בכתב יד, בחרו מהגלריה צילום מסך (למשל של פוסט באינסטגרם), או צרפו הקלטה, הודעה קולית מוואטסאפ או PDF. נקרא את הכול ונחלץ מתכון מסודר. כמה תמונות או קבצים ינותחו יחד כמתכון אחד — למשל מתכון שנמשך על שני עמודים.',
			'ingestion.filePhotoHint' => 'אפשר גם לשתף תמונה, צילום מסך, הקלטה או PDF ישירות מכל אפליקציה אל Easy Plate, דרך כפתור השיתוף הרגיל.',
			'ingestion.takePhoto' => 'צילום',
			'ingestion.fromGallery' => 'מהגלריה',
			'ingestion.photoTag' => 'תמונה',
			'ingestion.filePhotoUnsupported' => 'אפשר לנתח רק תמונות, קובצי אודיו ו‑PDF.',
			'ingestion.sizeKb' => ({required Object n}) => '${n} KB',
			'ingestion.sizeMb' => ({required Object n}) => '${n} MB',
			'ingestion.videoPhotoTitle' => 'תמונה מהסרטון',
			'ingestion.videoPhotoHint' => 'בחרו את התמונה שתייצג את המתכון. אפשר לשנות אותה גם אחר כך.',
			'ingestion.videoPhotoCover' => 'תמונת הפוסט',
			'ingestion.videoPhotoNone' => 'בלי תמונה',
			'ingestion.videoPhotoFailed' => 'לא הצלחנו לשמור את התמונה, נסו אחרת',
			'ingestion.suggestForMe' => 'הצעות לפי ההעדפות שלי',
			'ingestion.suggestForMeHint' => 'כתבו מה בא לכם (למשל קינוחים) או השאירו ריק, ותקבלו עד 10 מתכונים מהרשת לפי ההעדפות שלכם. בוחרים אחד, מנתחים ושומרים, וחוזרים לבחור את הבא.',
			'ingestion.suggesting' => 'מחפש מתכונים בשבילך…',
			'ingestion.suggestionsTitle' => 'הצעות בשבילך',
			'ingestion.suggestionsHint' => 'בחר מתכון לניתוח. אחרי השמירה חוזרים לכאן לבחור את הבא.',
			'ingestion.savedFromList' => 'המתכון נשמר. אפשר לבחור את הבא',
			'ingestion.savedTag' => 'נשמר',
			'ingestion.suggestionsDone' => 'סיום',
			'ingestion.backToResults' => 'חזרה לרשימה',
			'ingestion.suggestionsEmpty' => 'לא נמצאו הצעות כרגע. נסה שוב בעוד רגע.',
			'ingestion.suggestTopicLabel' => 'מה בא לך? (לא חובה)',
			'ingestion.suggestTopicHint' => 'לדוגמה: קינוחים, ארוחת ערב מהירה, מרקים',
			'ingestion.suggestDietLabel' => 'התאמה תזונתית לחיפוש הזה',
			'ingestion.suggestDietNote' => 'מתחיל מההעדפות שלך. שינוי כאן לא משנה את ההגדרות.',
			'ingestion.suggestDietReset' => 'חזרה להעדפות שלי',
			'ingestion.suggestSearch' => 'חפש הצעות',
			'mealPlanner.title' => 'תכנון ארוחות',
			'mealPlanner.fillWeek' => 'מלאו לי את השבוע',
			'mealPlanner.fillWeekHint' => 'ממלא את הארוחות הריקות מהמתכונים שלכם, בלי חזרות',
			'mealPlanner.fillWeekDone' => ({required Object count}) => 'מילאנו ${count} ארוחות מהמתכונים שלכם',
			'mealPlanner.fillWeekPartial' => ({required Object filled, required Object total}) => 'מילאנו ${filled} מתוך ${total} ארוחות — אין מספיק מתכונים מתאימים לשאר',
			'mealPlanner.fillWeekNothing' => 'אין ארוחות ריקות למלא',
			'mealPlanner.fillWeekNoRecipes' => 'אין מתכונים שמורים שמתאימים לארוחות הריקות',
			'mealPlanner.copyWeek' => 'העתקת השבוע הקודם',
			'mealPlanner.copyWeekHint' => 'מעתיק מנות מתפריט קודם לארוחות הריקות',
			'mealPlanner.copyWeekPick' => 'מאיזה תפריט להעתיק?',
			'mealPlanner.copyWeekDone' => ({required Object count, required Object name}) => 'הועתקו ${count} ארוחות מ„${name}”',
			'mealPlanner.copyWeekNothing' => 'אין ארוחות ריקות שמתאימות להעתקה',
			'mealPlanner.copyWeekNoSource' => 'אין תפריט קודם עם מנות להעתקה',
			'mealPlanner.clearDay' => 'ניקוי היום',
			'mealPlanner.dayCleared' => 'המנות של היום נוקו',
			'mealPlanner.mealRemoved' => 'הארוחה נמחקה',
			'mealPlanner.dishRemoved' => 'המנה הוסרה',
			'mealPlanner.emptyWeek' => 'השבוע עדיין ריק',
			'mealPlanner.emptyWeekHint' => 'אפשר למלא אותו מהמתכונים שלכם בלחיצה, או להעתיק את השבוע הקודם',
			'mealPlanner.newPlan' => 'תפריט חדש',
			'mealPlanner.planName' => 'שם התפריט',
			'mealPlanner.addMeal' => 'הוספת ארוחה',
			'mealPlanner.mealName' => 'שם הארוחה',
			'mealPlanner.addItem' => 'הוספת פריט',
			'mealPlanner.pickRecipe' => 'בחירת מתכון',
			'mealPlanner.quickEntry' => 'פריט מהיר',
			'mealPlanner.noPlans' => 'עדיין אין תפריטים. צרו את התפריט הראשון שלכם!',
			'mealPlanner.addMealHint' => 'בחרו מתכון או הוסיפו פריט מהיר',
			'mealPlanner.breakfast' => 'בוקר',
			'mealPlanner.lunch' => 'צהריים',
			'mealPlanner.dinner' => 'ערב',
			'mealPlanner.morningSnack' => 'ביניים בוקר',
			'mealPlanner.afternoonSnack' => 'ביניים צהריים',
			'mealPlanner.eveningSnack' => 'ביניים ערב',
			'mealPlanner.template' => 'תבנית התחלתית',
			'mealPlanner.templateFree' => 'בחירה חופשית',
			'mealPlanner.templateThree' => '3 ארוחות',
			'mealPlanner.templateSix' => '6 ארוחות',
			'mealPlanner.templateFreeHint' => 'תפריט ריק — הוסיפו ארוחות בעצמכם',
			'mealPlanner.templateThreeHint' => 'בוקר, צהריים וערב בכל ימות השבוע',
			'mealPlanner.templateSixHint' => '3 ארוחות עיקריות + ארוחות ביניים בכל ימות השבוע',
			'mealPlanner.nameRequired' => 'צריך לתת שם לתפריט',
			'mealPlanner.products' => 'מוצרים',
			'mealPlanner.addProduct' => 'הוספת מוצר',
			'mealPlanner.productName' => 'שם המוצר',
			'mealPlanner.noProducts' => 'בלי מוצרים הפריט ייכנס לרשימת הקניות כשורה אחת בשמו',
			'mealPlanner.itemName' => 'שם הפריט',
			'mealPlanner.editItem' => 'עריכת פריט',
			'mealPlanner.planOptions' => 'אפשרויות תפריט',
			'mealPlanner.deletePlan' => 'מחיקת התפריט',
			'mealPlanner.deletePlanConfirm' => ({required Object name}) => 'למחוק את התפריט "${name}"? הארוחות שבו יימחקו.',
			'mealPlanner.leavePlanConfirm' => ({required Object name}) => 'לצאת מהשיתוף של התפריט "${name}"? הוא יוסר מהרשימה שלך.',
			'mealPlanner.planDeleted' => 'התפריט נמחק',
			'groceryList.title' => 'רשימת קניות',
			'groceryList.voiceAdd' => 'הכתבה בקול',
			'groceryList.voiceListening' => 'מקשיבים… למשל: חלב, ביצים ושתי חבילות לחם',
			'groceryList.voiceHeard' => ({required Object count}) => 'שמענו ${count} פריטים — אפשר להסיר לפני ההוספה',
			'groceryList.voiceAddAll' => ({required Object count}) => 'הוספת ${count} פריטים',
			'groceryList.voiceNothing' => 'לא קלטנו פריטים, נסו שוב',
			'groceryList.voiceUnavailable' => 'זיהוי דיבור לא זמין במכשיר הזה',
			'groceryList.itemsAdded' => ({required Object count}) => 'נוספו ${count} פריטים',
			'groceryList.boughtAll' => 'קניתי הכל',
			'groceryList.boughtAllDone' => ({required Object count}) => 'סומנו ${count} פריטים כנקנו',
			'groceryList.itemRemoved' => 'הפריט נמחק',
			'groceryList.checkedDeleted' => ({required Object count}) => 'נמחקו ${count} פריטים',
			'groceryList.listDeletedUndo' => ({required Object name}) => 'הרשימה „${name}” נמחקה',
			'groceryList.aisleSort' => 'לפי מחלקות',
			'groceryList.aisleProduce' => 'פירות וירקות',
			'groceryList.aisleDairy' => 'מוצרי חלב וביצים',
			'groceryList.aisleBakery' => 'מאפייה',
			'groceryList.aisleMeat' => 'בשר ודגים',
			'groceryList.aisleDryGoods' => 'מזווה',
			'groceryList.aisleFrozen' => 'קפואים',
			'groceryList.aisleCleaning' => 'ניקיון ובית',
			'groceryList.aisleOther' => 'שונות',
			'groceryList.aggregated' => 'מרוכז מכל התפריטים הפעילים',
			'groceryList.addItem' => 'פריט חדש',
			'groceryList.category' => 'קטגוריה',
			'groceryList.breakdownTitle' => 'מקורות הכמות',
			'groceryList.collectionProgress' => 'התקדמות איסוף',
			'groceryList.itemsCollected' => ({required Object collected, required Object total}) => '${collected} מתוך ${total} פריטים נאספו',
			'groceryList.adjustAmounts' => 'עדכון כמויות',
			'groceryList.buffer' => 'תוספת חופשית',
			'groceryList.share' => 'שיתוף רשימה',
			'groceryList.empty' => 'הרשימה ריקה כרגע',
			'groceryList.uncheckedSection' => 'פריטים לא מסומנים',
			'groceryList.checkedSection' => 'פריטים מסומנים',
			'groceryList.selectAll' => 'סמן הכל',
			'groceryList.clearAll' => 'בטל הכל',
			'groceryList.deleteChecked' => 'מחק מסומנים',
			'groceryList.amount' => 'כמות',
			'groceryList.unit' => 'יחידת מידה',
			'groceryList.lastSource' => 'חייב להישאר לפחות מקור אחד',
			'groceryList.itemName' => 'שם הפריט',
			'groceryList.planFilter' => 'כל התפריטים',
			'groceryList.choosePlans' => 'בחר תפריטים',
			'groceryList.plansSelected' => ({required Object count}) => '${count} תפריטים נבחרו',
			'groceryList.onePlanSelected' => 'תפריט אחד נבחר',
			'groceryList.noPlansToPick' => 'עדיין אין תפריטים לבחור מהם',
			'groceryList.allPlansHint' => 'הרשימה מרוכזת מכל התפריטים',
			'groceryList.selectPlansTitle' => 'אילו תפריטים ייכנסו לרשימה?',
			'groceryList.applySelection' => 'עדכון הרשימה',
			'groceryList.selectAllPlans' => 'כל התפריטים',
			'groceryList.myLists' => 'הרשימות שלי',
			'groceryList.listsCount' => ({required Object count}) => '${count} רשימות',
			'groceryList.oneList' => 'רשימה אחת',
			'groceryList.newList' => 'רשימה חדשה',
			'groceryList.newListTitle' => 'רשימת קניות חדשה',
			'groceryList.listName' => 'שם הרשימה',
			'groceryList.defaultListName' => 'רשימת קניות',
			'groceryList.fromPlans' => 'מהתפריטים',
			'groceryList.fromPlansHint' => 'מרכזת את המתכונים שבתפריטים שלך',
			'groceryList.fromRecipe' => 'ממתכון',
			'groceryList.fromRecipeHint' => 'המצרכים של מתכון אחד',
			'groceryList.emptyList' => 'רשימה ריקה',
			'groceryList.emptyListHint' => 'מוסיפים את הפריטים ידנית',
			'groceryList.sourcePlans' => 'מהתפריטים',
			'groceryList.sourceRecipe' => ({required Object title}) => 'מהמתכון "${title}"',
			'groceryList.sourceManual' => 'רשימה ידנית',
			'groceryList.renameList' => 'שינוי שם הרשימה',
			'groceryList.deleteList' => 'מחיקת הרשימה',
			'groceryList.deleteListConfirm' => ({required Object name}) => '"${name}" וכל הפריטים שבה יימחקו.',
			'groceryList.progress' => ({required Object checked, required Object total}) => '${checked}/${total}',
			'groceryList.servings' => 'מנות',
			'groceryList.timesOver' => 'כמות',
			'groceryList.scaleValue' => ({required Object value}) => '×${value}',
			'groceryList.rebuildFromRecipe' => 'בנייה מחדש מהמתכון',
			'groceryList.createFromRecipe' => 'יצירת רשימת קניות',
			'groceryList.createList' => 'יצירת הרשימה',
			'groceryList.recipeListTitle' => 'רשימת קניות ממתכון',
			'groceryList.recipeListHint' => 'המצרכים של המתכון, לפי הכמות שמכינים',
			'groceryList.listCreated' => ({required Object name}) => 'הרשימה "${name}" נוצרה',
			'groceryList.openList' => 'פתיחת הרשימה',
			'groceryList.stayHere' => 'להישאר כאן',
			'groceryList.noIngredients' => 'אין במתכון הזה מצרכים לקנות',
			'groceryList.addFirstItem' => 'הוספת פריט',
			'groceryList.leaveListConfirm' => ({required Object name}) => 'לצאת מהשיתוף של הרשימה "${name}"? היא תוסר מהרשימות שלך.',
			'receipt.title' => 'סריקת קבלה',
			'receipt.subtitle' => 'צלמו קבלה או העלו PDF, והמחירים יישמרו לרשימת הקניות',
			'receipt.camera' => 'צילום קבלה',
			'receipt.cameraHint' => 'קבלה ארוכה? צלמו כמה תמונות, נאחד אותן',
			'receipt.gallery' => 'בחירה מהגלריה',
			'receipt.pdf' => 'קובץ PDF',
			'receipt.addPhoto' => 'תמונה נוספת',
			'receipt.scan' => 'סרוק',
			'receipt.scanning' => 'קורא את הקבלה…',
			'receipt.pagesCount' => ({required Object count}) => '${count} תמונות',
			'receipt.scanFailed' => 'לא הצלחנו לקרוא את הקבלה. נסו תמונה חדה יותר או PDF.',
			'receipt.deleteFailed' => 'לא הצלחנו למחוק. בדקו את החיבור ונסו שוב.',
			'receipt.renameFailed' => 'לא הצלחנו לשנות את שם החנות. בדקו את החיבור ונסו שוב.',
			'receipt.reviewTitle' => 'מה נקלט',
			'receipt.reviewSubtitle' => 'אפשר לתקן שמות ומחירים לפני השמירה',
			'receipt.store' => 'חנות',
			'receipt.date' => 'תאריך',
			'receipt.receiptTotal' => 'סה״כ בקבלה',
			'receipt.itemsTotal' => 'סה״כ מוצרים שנקלטו',
			'receipt.captured' => 'מוצרים שנקלטו',
			'receipt.capturedCount' => ({required Object count}) => '${count} מוצרים',
			'receipt.unreadable' => 'לא הצלחנו לקלוט',
			'receipt.unreadableHint' => 'הערות על שורות שלא הצלחנו לקרוא. אפשר להוסיף אותן ידנית למטה.',
			'receipt.addLine' => 'הוספת מוצר',
			'receipt.itemName' => 'שם המוצר',
			'receipt.price' => 'מחיר ליחידה',
			'receipt.quantity' => 'כמות',
			'receipt.removeLine' => 'הסרת שורה',
			'receipt.shareToggle' => 'שיתוף המחירים עם הקהילה',
			'receipt.shareHint' => 'רק שמות מוצרים ומחירים. בלי החנות, התאריך או מי קנה.',
			'receipt.save' => 'שמירת המחירים',
			'receipt.saved' => ({required Object count}) => '${count} מחירים נשמרו',
			'receipt.savedShared' => ({required Object count}) => '${count} מחירים נשמרו ושותפו',
			'receipt.savedShareQuota' => ({required Object count}) => '${count} מחירים נשמרו. הגעת למכסת השיתוף היומית, ולכן הם לא שותפו',
			'receipt.savedShareFailed' => ({required Object count}) => '${count} מחירים נשמרו. השיתוף עם הקהילה נכשל',
			'receipt.pdfTooLarge' => 'קובץ ה-PDF גדול מדי. המגבלה היא 10MB.',
			'receipt.nothingToSave' => 'אין מוצרים לשמירה',
			'receipt.estimated' => 'משוער לפי נתוני עבר',
			'receipt.estimatedTotal' => 'עלות משוערת',
			'receipt.noData' => 'אין נתונים',
			'receipt.fromReceipt' => 'מהקבלה שלך',
			'receipt.fromCommunity' => 'ממוצע המשתמשים',
			'receipt.unpriced' => ({required Object count}) => '${count} פריטים בלי מחיר',
			'receipt.priceBook' => 'המחירים שלי',
			'receipt.priceBookEmpty' => 'עוד לא נסרקו קבלות. סרקו את הראשונה כדי לראות כמה עולה הקנייה.',
			'receipt.deleteRecord' => 'מחיקת מחיר',
			'receipt.cameraGuide' => 'הכניסו את הקבלה למלבן',
			'receipt.cameraHold' => 'החזיקו יציב…',
			'receipt.cameraCaptured' => 'נקלט!',
			'receipt.cameraUnavailable' => 'אין גישה למצלמה',
			'receipt.perUnit' => 'ליח׳',
			'receipt.perKg' => 'לק״ג',
			'receipt.perLiter' => 'לליטר',
			'receipt.printedAs' => ({required Object name}) => 'מודפס: ${name}',
			'receipt.receipts' => 'קבלות',
			'receipt.prices' => 'מחירים',
			'receipt.sortBy' => 'מיון',
			'receipt.sortDate' => 'תאריך',
			'receipt.sortStore' => 'חנות',
			'receipt.sortTotal' => 'סכום',
			'receipt.sortName' => 'שם',
			'receipt.noReceipts' => 'עוד אין קבלות שמורות',
			'receipt.noPrices' => 'עוד אין מחירים שמורים',
			'receipt.deleteReceipt' => 'מחיקת הקבלה',
			'receipt.deleteReceiptBody' => 'הקבלה וכל המחירים שנקלטו ממנה יימחקו.',
			'receipt.addPrice' => 'הוספת מחיר',
			'receipt.addPriceHint' => 'בלי קבלה: מחיר ששילמתם או שאתם יודעים',
			'receipt.manualSource' => 'הוזן ידנית',
			'receipt.lastPaid' => 'שולם לאחרונה',
			'receipt.priceSaved' => 'המחיר נשמר',
			'receipt.itemsInReceipt' => ({required Object count}) => '${count} מוצרים',
			'receipt.search' => 'חיפוש מוצר',
			'receipt.viewImage' => 'תמונת הקבלה',
			'receipt.noImage' => 'לא נשמרה תמונה לקבלה הזו',
			'receipt.pdfFile' => 'קבלה מקובץ PDF',
			'receipt.filter' => 'סינון',
			'receipt.filterAll' => 'הכל',
			'receipt.periodAll' => 'כל התקופה',
			'receipt.period30' => '30 יום',
			'receipt.period90' => '90 יום',
			'receipt.sourceReceipt' => 'מקבלות',
			'receipt.sourceManual' => 'הוזנו ידנית',
			'receipt.deleteProduct' => 'מחיקת המוצר',
			_ => null,
		} ?? switch (path) {
			'receipt.deleteProductBody' => 'כל המחירים שנשמרו למוצר הזה יימחקו.',
			'receipt.pickFromPrices' => 'בחירה מהמחירים שלי',
			'receipt.pickerTitle' => 'המוצרים שלי',
			'receipt.existingPrice' => ({required Object price}) => 'כבר קיים: ${price}',
			'receipt.keepNew' => 'המחיר החדש',
			'receipt.keepOld' => 'המחיר הישן',
			'receipt.keepAverage' => 'ממוצע',
			'receipt.deleteReceiptOnly' => 'מחיקת הקבלה בלבד',
			'receipt.deleteReceiptOnlyHint' => 'המחירים שנקלטו ממנה נשארים',
			'receipt.deleteReceiptAndPrices' => 'מחיקת הקבלה והמחירים שלה',
			'receipt.deleteAll' => 'מחיקת כל המחירים',
			'receipt.deleteAllBody' => 'כל המחירים, הקבלות והבחירות יימחקו. אי אפשר לבטל.',
			'receipt.pricingTitle' => 'איזה מחיר להשתמש בו',
			'receipt.pricingLatest' => 'האחרון',
			'receipt.pricingAverage' => 'ממוצע של הכל',
			'receipt.pricingStore' => 'לפי סופר',
			'receipt.pricingReceipts' => 'קבלות נבחרות',
			'receipt.pricingActive' => ({required Object price}) => 'בשימוש: ${price}',
			'receipt.history' => 'היסטוריית מחירים',
			'receipt.noStore' => 'ללא חנות',
			'receipt.pricingSaved' => 'הבחירה נשמרה',
			'receipt.renameStore' => 'שינוי שם החנות',
			'receipt.storeName' => 'שם החנות',
			'receipt.allStores' => 'כל החנויות',
			'receipt.applyFilters' => 'החל סינון',
			'receipt.clearFilters' => 'ניקוי',
			'unit.gram' => 'גרם',
			'unit.kilogram' => 'ק"ג',
			'unit.milliliter' => 'מ"ל',
			'unit.liter' => 'ליטר',
			'unit.teaspoon' => 'כפית',
			'unit.tablespoon' => 'כף',
			'unit.cup' => 'כוס',
			'unit.unit' => 'יחידה',
			'unit.pinch' => 'קורט',
			'unit.unspecified' => '—',
			'image.add' => 'הוספת תמונה',
			'image.change' => 'שינוי תמונה',
			'image.gallery' => 'בחירה מהגלריה',
			'image.camera' => 'צילום תמונה',
			'image.remove' => 'הסרת התמונה',
			'image.generate' => 'צור תמונה ב-AI',
			'image.generating' => 'יוצר תמונה… זה לוקח כמה שניות',
			'image.generateFailed' => 'יצירת התמונה נכשלה, נסו שוב',
			'image.coverTitle' => 'איזו כריכה ליצור?',
			'image.coverHint' => 'בחרו קטגוריה, כתבו משהו, או שניהם',
			'image.coverFreeText' => 'טקסט חופשי, למשל: המבורגר',
			'image.coverRequired' => 'צריך לבחור קטגוריה או לכתוב משהו',
			'image.coverGenerate' => 'צור כריכה',
			'image.themeKids' => 'ילדים',
			'image.themeHealthy' => 'בריא',
			'image.themeIndulgent' => 'שחיתות',
			'image.themeSweets' => 'מתוקים ואפייה',
			'image.themeMeat' => 'בשרים וגריל',
			'image.themeVegan' => 'טבעוני',
			'image.themeHolidays' => 'חגים',
			'image.themeQuick' => 'מהיר ופשוט',
			'image.webSearch' => 'חיפוש תמונה בגוגל',
			'image.webSearchTitle' => 'חיפוש תמונה',
			'image.webSearchHint' => 'מה לחפש? למשל: קובה סלק',
			'image.webSearchEmpty' => 'לא נמצאו תמונות, נסו ניסוח אחר',
			'image.webSearchFailed' => 'החיפוש נכשל, נסו שוב',
			'image.webSearchQuota' => 'הגעתם למכסת חיפושי התמונות להיום. נסו שוב מחר',
			'image.webSearchUnavailable' => 'חיפוש התמונות לא זמין כרגע',
			'image.webSearchEnd' => 'אלה כל התוצאות',
			'image.webSearchDownloadFailed' => 'לא הצלחנו להוריד את התמונה, נסו אחרת',
			'nav.library' => 'ספרייה',
			'nav.recipes' => 'מתכונים',
			'nav.mealPlan' => 'תפריטים',
			'nav.groceries' => 'קניות',
			'nav.settings' => 'הגדרות',
			'nav.community' => 'קהילה',
			'update.forcedTitle' => 'נדרש עדכון',
			'update.forcedBody' => 'הגרסה הזו של EasyPlate כבר לא נתמכת. עדכנו את האפליקציה כדי להמשיך.',
			'update.optionalTitle' => 'יש גרסה חדשה',
			'update.optionalBody' => 'עדכנו כדי לקבל את השיפורים האחרונים.',
			'update.updateNow' => 'עדכון עכשיו',
			'update.later' => 'דלג',
			'ads.badge' => 'מודעה',
			'ads.freeViewsLeft' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(count, one: 'נשאר לך מתכון חופשי אחד להיום', other: 'נשארו לך ${count} מתכונים חופשיים להיום', ), 
			'ads.rewardedViewsLeft' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(count, one: 'נותרה פתיחה אחת עם סרטון קצר להיום', other: 'נותרו ${count} פתיחות עם סרטון קצר להיום', ), 
			'ads.sharedQuotaReached' => 'הגעת למכסה היומית של מתכונים משותפים. המכסה תתאפס מחר!',
			'ads.unlockRecipeTitle' => 'פתיחת מתכון משותף',
			'ads.unlockRecipeMessage' => ({required Object count}) => 'צפה בסרטון קצר כדי לפתוח מתכון זה (נשארו עוד ${count} להיום)',
			'ads.aiQuotaLeft' => ({required Object remaining, required Object total}) => 'נשארו לך ${remaining}/${total} חילוצי AI להיום',
			'ads.aiQuotaReached' => 'הגעת למכסה היומית של חילוצי AI. האפשרות תיפתח מחר!',
			'ads.aiQuotaWeekLeft' => ({required Object remaining, required Object total}) => 'השבוע: ${remaining}/${total}',
			'ads.aiWeeklyQuotaReached' => ({required Object n}) => 'הגעת למכסה השבועית של ${n} חילוצי AI. היא מתחדשת ביום ראשון. בפרימיום אין מכסה שבועית.',
			'ads.aiLockedHint' => 'חילוץ מקישור דורש צפייה בסרטון קצר',
			'ads.unlockAiTitle' => 'חילוץ מתכון עם AI',
			'ads.unlockAiMessage' => ({required Object count}) => 'צפה בסרטון קצר כדי לחלץ את המתכון מהקישור (נשארו עוד ${count} להיום)',
			'ads.watchVideo' => 'צפייה בסרטון',
			'ads.parseWithVideo' => 'צפייה בסרטון וניתוח',
			'ads.blockedForToday' => 'נחסם להיום',
			'ads.loadingVideo' => 'טוען סרטון...',
			'ads.videoNotCompleted' => 'הסרטון לא הושלם, המתכון נשאר נעול',
			'ads.videoUnavailable' => 'אין סרטון זמין כרגע, נסו שוב בעוד רגע',
			'premium.title' => 'איזי-פלייט פרימיום',
			'premium.headline' => 'בלי מודעות, יותר AI',
			'premium.subtitle' => 'כל מה שאיזי-פלייט יודעת לעשות, עם הרבה יותר AI בכל יום.',
			'premium.benefitNoAds' => 'בלי מודעות בפידים של הקהילה',
			'premium.benefitShared' => 'מתכונים משותפים ללא הגבלה יומית',
			'premium.benefitAi' => ({required Object count}) => 'חילוץ מתכונים עם AI מכל קישור, עד ${count} ביום',
			'premium.periodWeekly' => 'שבועי',
			'premium.periodMonthly' => 'חודשי',
			'premium.periodTwoMonth' => 'דו-חודשי',
			'premium.periodThreeMonth' => 'רבעוני',
			'premium.periodSixMonth' => 'חצי-שנתי',
			'premium.periodAnnual' => 'שנתי',
			'premium.periodLifetime' => 'לכל החיים',
			'premium.bestValue' => 'הכי משתלם',
			'premium.subscribeFor' => ({required Object price}) => 'הרשמה למנוי ב-${price}',
			'premium.buyFor' => ({required Object price}) => 'רכישה ב-${price}',
			'premium.restore' => 'שחזור רכישות',
			'premium.restored' => 'המנוי שוחזר בהצלחה',
			'premium.nothingToRestore' => 'לא נמצאו רכישות לשחזור',
			'premium.activeTitle' => 'פרימיום פעיל',
			'premium.activeBody' => 'תודה! המודעות והמכסות היומיות כבויות בחשבון הזה.',
			'premium.manage' => 'ניהול המנוי',
			'premium.cancel' => 'ביטול המנוי',
			'premium.cancelNote' => 'הביטול מפסיק את החידוש האוטומטי. הפרימיום נשאר פעיל עד סוף התקופה ששולמה, ללא החזר כספי.',
			'premium.unavailable' => 'המנוי אינו זמין כרגע. נסו שוב מאוחר יותר.',
			'premium.purchaseFailed' => 'הרכישה לא הושלמה',
			'premium.purchased' => 'ברוכים הבאים לפרימיום!',
			'premium.legal' => 'המנוי מתחדש אוטומטית בסוף כל תקופה, אלא אם בוטל לפחות 24 שעות לפני סיומה. החיוב מתבצע דרך חשבון החנות שלך, וניתן לנהל או לבטל אותו בהגדרות החנות.',
			'premium.terms' => 'תנאי שימוש',
			'premium.privacy' => 'מדיניות פרטיות',
			'premium.startFor' => ({required Object price}) => 'מתחילים ב-${price}',
			'premium.startFree' => 'מתחילים בחינם',
			'premium.free' => 'חינם',
			'premium.introDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'ליום הראשון', other: 'ל-${n} הימים הראשונים', ), 
			'premium.introWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'לשבוע הראשון', other: 'ל-${n} השבועות הראשונים', ), 
			'premium.introMonths' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'לחודש הראשון', other: 'ל-${n} החודשים הראשונים', ), 
			'premium.introYears' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'לשנה הראשונה', other: 'ל-${n} השנים הראשונות', ), 
			'premium.introPaidTerms' => ({required Object price, required Object span, required Object then}) => '${price} ${span}, ולאחר מכן ${then}. המחיר מתעדכן אוטומטית.',
			'premium.introFreeTerms' => ({required Object span, required Object then}) => 'חינם ${span}, ולאחר מכן ${then}. החיוב מתחיל אוטומטית.',
			'premium.redeem' => 'יש לי קוד קופון',
			'premium.redeemTitle' => 'קוד קופון',
			'premium.redeemHint' => 'הקלידו את הקוד שקיבלתם',
			'premium.redeemConfirm' => 'מימוש בחנות',
			'premium.perWeekly' => 'לשבוע',
			'premium.perMonthly' => 'לחודש',
			'premium.perTwoMonth' => 'לחודשיים',
			'premium.perThreeMonth' => 'ל-3 חודשים',
			'premium.perSixMonth' => 'ל-6 חודשים',
			'premium.perAnnual' => 'לשנה',
			'premium.tierPro' => 'Pro',
			'premium.tierDuo' => 'Pro Duo',
			'premium.tierFamily' => 'Pro Family',
			'premium.tierProHint' => 'חשבון אחד',
			'premium.tierDuoHint' => '2 חשבונות, הכל משתקף',
			'premium.tierFamilyHint' => 'עד 6 חשבונות, הכל משתקף',
			'premium.benefitHousehold' => ({required Object n}) => 'חשבון משותף ל-${n} אנשים: מתכונים, תפריטים ורשימות מסונכרנים',
			'premium.switchTitle' => 'מעבר בין חבילות',
			'premium.switchHint' => 'אפשר לעבור לחבילה אחרת בכל רגע. המעבר נכנס לתוקף מיד, והזמן שנשאר בחבילה הנוכחית מזוכה.',
			'premium.switchInherited' => 'החבילה שלך מגיעה ממשק הבית. רק מי שמשלם על משק הבית יכול להחליף אותה.',
			'premium.currentPlan' => 'החבילה שלך',
			'premium.switchTo' => ({required Object price}) => 'מעבר לחבילה ב-${price}',
			'premium.switched' => 'החבילה הוחלפה',
			'premium.webRow' => 'שדרוג וניהול המנוי באתר',
			'premium.webRowHint' => 'בכרטיס אשראי, Apple Pay או Google Pay, בלי עמלת חנות',
			'premium.webManagedTitle' => 'המנוי שלך נרכש באתר',
			'premium.webManagedBody' => 'שינוי חבילה, ביטול או עדכון אמצעי תשלום נעשים בחשבון שלך באתר.',
			'premium.otherStoreBody' => 'החבילה שלך נקנתה בחנות האפליקציות של מכשיר אחר (App Store או Google Play). החלפה או ביטול נעשים שם.',
			'premium.paymentPending' => 'התשלום ממתין לאישור. הפרימיום יופעל אוטומטית כשהתשלום יעבור, אין צורך לקנות שוב.',
			'premium.webOpen' => 'פתיחת האתר',
			'premium.webLinkFailed' => 'לא הצלחנו לפתוח את האתר. נסו שוב.',
			'upsell.channelName' => 'הצעות פרימיום',
			'upsell.nudge1Title' => 'ניסיון חינם של פרימיום מחכה לך',
			'upsell.nudge1Body' => 'בלי פרסומות, יותר ניתוחי AI בכל יום וכל הכלים הנעולים. ביטול בכל רגע.',
			'upsell.nudge3Title' => 'מה מבשלים השבוע?',
			'upsell.nudge3Body' => 'עם פרימיום מוסיפים מתכון מכל קישור, סרטון או קובץ, בלי לחכות לסרטון פרסומת. נסו בחינם.',
			'upsell.nudge5Title' => 'הניסיון החינמי עדיין פתוח',
			'upsell.nudge5Body' => 'אפשר לנסות את פרימיום בחינם, בלי התחייבות. ביטול בלחיצה בהגדרות החנות.',
			'upsell.abandonedTitle' => 'עוד מתלבטים?',
			'upsell.abandonedBody' => 'פרימיום עדיין מחכה לך: בלי פרסומות ויותר AI בכל יום. אפשר לבטל בכל רגע בהגדרות החנות.',
			'upsell.quotaPremium' => 'פרימיום: בלי סרטונים ובלי לחכות',
			'upsell.quotaSpentTitle' => 'נגמרה המכסה להיום',
			'upsell.quotaSpentPitch' => 'בפרימיום יש יותר בכל יום, בלי סרטונים ובלי פרסומות.',
			'upsell.quotaSpentConfirm' => 'לנסות פרימיום',
			'upsell.notNow' => 'לא עכשיו',
			'upsell.seePlans' => 'לראות את פרימיום',
			'upsell.tryFree' => 'לנסות בחינם',
			'upsell.tryFreeDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(n, one: 'לנסות יום אחד בחינם', other: 'לנסות ${n} ימים בחינם', ), 
			'upsell.momentTitle' => ({required Object n}) => 'כבר ${n} מתכונים שמורים!',
			'upsell.momentBody' => ({required Object count}) => 'בפרימיום: עד ${count} ניתוחי AI ביום בלי סרטונים, בלי פרסומות, וכל הכלים שנעולים בחשבון חינמי.',
			'upsell.headlineB' => 'מבשלים יותר, מחפשים פחות',
			'upsell.headlineC' => 'המטבח שלך, ברמה הבאה',
			'upsell.colFree' => 'חינם',
			'upsell.colPremium' => 'פרימיום',
			'upsell.rowAi' => 'ניתוחי AI של מתכונים',
			'upsell.perDayWithVideo' => ({required Object n}) => '${n} ביום, עם סרטון',
			'upsell.perDayAndWeekWithVideo' => ({required Object n, required Object w}) => '${n} ביום, עד ${w} בשבוע, עם סרטון',
			'upsell.perDay' => ({required Object n}) => 'עד ${n} ביום',
			'upsell.none' => '—',
			'upsell.rowAds' => 'פרסומות',
			'upsell.adsYes' => 'יש',
			'upsell.adsNo' => 'אין',
			'upsell.rowShared' => 'מתכונים מהקהילה',
			'upsell.sharedFree' => ({required Object n, required Object m}) => '${n} ביום + ${m} עם סרטון',
			'upsell.noDailyLimit' => 'בלי הגבלה יומית',
			'upsell.cancelAnytime' => 'בלי התחייבות. ביטול בכל רגע בהגדרות החנות.',
			'upsell.continueFree' => 'המשך בחינם',
			'walkthrough.title' => 'הדרכה',
			'walkthrough.start' => 'הפעל הדרכה',
			'walkthrough.startHint' => 'סיור מודרך בכל הפעולות באפליקציה, צעד אחר צעד',
			'walkthrough.startFull' => 'התחל הדרכה מלאה',
			'walkthrough.focused' => 'הצג הנחיה ממוקדת',
			'walkthrough.next' => 'הבא',
			'walkthrough.finish' => 'סיום',
			'walkthrough.skipStep' => 'דלג על שלב',
			'walkthrough.close' => 'סגור הדרכה',
			'walkthrough.stepOf' => ({required Object current, required Object total}) => 'שלב ${current} מתוך ${total}',
			'walkthrough.tapHint' => 'לחצו על האזור המודגש, או על ״הבא״',
			'walkthrough.bookTitle' => 'מדריך EasyPlate',
			'walkthrough.bookSubtitle' => 'כל מה שאפשר לעשות באפליקציה, פרק אחר פרק. הדוגמאות בספר לא נשמרות; בסיור החי עושים את הפעולות באמת, עם שדות שכבר מולאו.',
			'walkthrough.contents' => 'תוכן עניינים',
			'walkthrough.chapter' => ({required Object number}) => 'פרק ${number}',
			'walkthrough.backToContents' => 'לתוכן העניינים',
			'walkthrough.stepsTitle' => 'השלבים',
			'walkthrough.welcomeTitle' => 'ברוכים הבאים ל-EasyPlate',
			'walkthrough.welcomeBody' => 'נעבור יחד על הפעולות העיקריות ונעשה אותן באמת: השדות כבר מולאו בשבילכם. אפשר לדלג על כל שלב, או לסגור ולהפעיל שוב ממסך התמיכה.',
			'walkthrough.topics.addRecipe.title' => 'הוספת מתכון',
			'walkthrough.topics.addRecipe.summary' => 'מכניסים מתכון מכל מקור, וה-AI מסדר אותו לפורמט אחיד: מצרכים, כמויות, שלבים, תגיות, מנות וערכים תזונתיים.',
			'walkthrough.topics.addRecipe.s1' => 'לחצו על כפתור הפלוס ליד הכותרת כדי להוסיף מתכון.',
			'walkthrough.topics.addRecipe.s2' => 'בוחרים מקור: טקסט מודבק, חיפוש באינטרנט, קישור לאתר, סרטון מטיקטוק, אינסטגרם, יוטיוב או פייסבוק, בקשה חופשית מ-AI, או כתיבה ידנית.',
			'walkthrough.topics.addRecipe.s3' => 'מילאנו כאן מתכון לדוגמה, כמו שמדביקים אותו. הכפתור שמתחת שולח אותו ל-AI, שמחזיר מתכון מסודר לבדיקה, עריכה ושמירה. הניתוח לוקח עד חצי דקה, אז השאירו אותו לאחרי הסיור.',
			'walkthrough.topics.myRecipes.title' => 'המתכונים שלי ושמורים',
			'walkthrough.topics.myRecipes.summary' => 'המתכונים שכתבתם ואלה ששמרתם מהקהילה, עם חיפוש וסינון לפי נושאים.',
			'walkthrough.topics.myRecipes.s1' => 'כאן עוברים בין המתכונים שכתבתם לבין מתכונים ששמרתם מהקהילה.',
			'walkthrough.topics.myRecipes.s2' => 'חיפוש לפי שם, וסינון לפי נושאים: בשרי, חלבי, צמחוני, טבעוני, כשר, ללא גלוטן ואלרגיה. בכל מתכון מסומנים גם האלרגנים שבו.',
			'walkthrough.topics.library.title' => 'ספרי מתכונים',
			'walkthrough.topics.library.summary' => 'מסדרים מתכונים בספרים עם תוכן עניינים, כריכה ודפדוף, ומשתפים ספר שלם עם חשבון אחר.',
			'walkthrough.topics.library.s1' => 'לחצו על ״ספרייה״ כדי לעבור לספרים.',
			'walkthrough.topics.library.s2' => 'לחצו על הפלוס כדי ליצור ספר חדש.',
			'walkthrough.topics.library.s3' => 'שם הספר כבר מולא: ״הדרכה״. אפשר ללחוץ על השדה ולשנות אותו, ואז להמשיך.',
			'walkthrough.topics.library.s4' => 'לחצו ״שמור״ כדי ליצור את הספר.',
			'walkthrough.topics.library.s5' => 'בוחרים צבע לשדרה, שמבדיל בין הספרים על המדף, ולוחצים ״שמור״. הספר ייפתח מיד.',
			'walkthrough.topics.library.s6' => 'זהו הספר שיצרתם. מכאן מוסיפים אליו מתכונים, ובספר מדפדפים בין העמודים וקופצים מתוכן העניינים. לחיצה ארוכה על ספר במדף פותחת שיתוף, כריכה, שינוי שם ומחיקה.',
			'walkthrough.topics.mealPlan.title' => 'תפריט שבועי ותזונה',
			'walkthrough.topics.mealPlan.summary' => 'תוכנית ארוחות לכל השבוע עם סיכום תזונתי לכל יום, שמזינה את רשימת הקניות.',
			'walkthrough.topics.mealPlan.s1' => 'לחצו על ״תפריטים״ לתכנון הארוחות.',
			'walkthrough.topics.mealPlan.s2' => 'לחצו כאן כדי ליצור תוכנית שבועית.',
			'walkthrough.topics.mealPlan.s3' => 'שם התוכנית כבר מולא. למטה בוחרים תבנית: חופשית, שלוש ארוחות ביום או שש.',
			'walkthrough.topics.mealPlan.s4' => 'לחצו ״שמור״ כדי ליצור את התוכנית.',
			'walkthrough.topics.mealPlan.s5' => 'לכל יום משבצים מתכונים בארוחות. כרטיס התזונה מסכם קלוריות, חלבון, פחמימות ושומן לפי המנות. לחצו על הגרף כדי לפתוח את הדשבורד השבועי.',
			'walkthrough.topics.mealPlan.s6' => 'הדשבורד: ממוצע יומי, סך שבועי, עמודה לכל יום וחלוקת המאקרו. הערכים מוערכים על ידי ה-AI לכל מתכון, לפי מנה.',
			'walkthrough.topics.mealPlan.s7' => 'כפתור השיתוף שולח את התוכנית לחשבון אחר, כעורך או כצופה. עריכה בצד אחד מגיעה לכולם.',
			'walkthrough.topics.groceries.title' => 'רשימת קניות ומחירים',
			'walkthrough.topics.groceries.summary' => 'רשימה שנבנית מהתפריט, עם סימון מה כבר נאסף, הערכת עלות מהקבלות שלכם, ושיתוף עם מי שקונה איתכם.',
			'walkthrough.topics.groceries.s1' => 'לחצו על ״קניות״.',
			'walkthrough.topics.groceries.s2' => 'רענון בונה מחדש את הרשימה מכל המתכונים בתפריט השבועי.',
			'walkthrough.topics.groceries.s3' => 'לחצו על הפלוס כדי להוסיף פריט ביד.',
			'walkthrough.topics.groceries.s4' => 'שם הפריט כבר מולא. בוחרים כמות ויחידה, או מתחילים ממוצר שהקבלות שלכם כבר מכירות.',
			'walkthrough.topics.groceries.s5' => 'לחצו ״הוסף״ והפריט ייכנס לרשימה.',
			'walkthrough.topics.groceries.s6' => 'לחצו כאן כדי לפתוח את ספר המחירים.',
			'walkthrough.topics.groceries.s7' => 'סורקים קבלה, והמחיר של כל מוצר נשמר. מכאן רשימת הקניות מקבלת הערכת עלות, ומחירים חציוניים מהקהילה משלימים מה שעוד לא קניתם.',
			'walkthrough.topics.groceries.shefi' => 'שאלו את שפי על הרשימה הזו: מה חסר לארוחה, מה אפשר להחליף, או להוסיף פריטים בדיבור.',
			'walkthrough.topics.community.title' => 'קהילה',
			'walkthrough.topics.community.summary' => 'מתכונים משותפים של כל המשתמשים, ופורום לשאלות ותשובות.',
			'walkthrough.topics.community.s1' => 'לחצו על ״קהילה״.',
			'walkthrough.topics.community.s2' => 'מתכונים משותפים ופורום. אפשר לעשות לייק למתכון, לשרשור ולתגובה, לשמור מתכון אצלכם, ולצרף מתכון לתגובה בפורום.',
			'walkthrough.topics.community.s3' => 'כפתור השיתוף מפרסם מתכון משלכם לקהילה.',
			'walkthrough.topics.account.title' => 'חשבון, פרימיום והגדרות',
			'walkthrough.topics.account.summary' => 'התראות על הזמנות לשיתוף, והחשבון עם פרימיום, גישה משותפת, הגדרות ומצב תצוגה.',
			'walkthrough.topics.account.s1' => 'התראות: הזמנות לשיתוף ספרים ותפריטים, ועדכונים.',
			'walkthrough.topics.account.s2' => 'לחצו על התמונה כדי לפתוח את החשבון.',
			'walkthrough.topics.account.s3' => 'פרימיום: מכסה יומית גדולה יותר של ניתוחי AI, וללא פרסומות. חשבון חינמי מקבל מכסה יומית, ואפשר להרחיב אותה בצפייה בסרטון.',
			'walkthrough.topics.account.s4' => 'גישה משותפת: מי חולק איתכם ספרים, תפריטים ורשימות קניות, ומה שיתפתם אתם.',
			'walkthrough.topics.account.s5' => 'לחצו על ״הגדרות״.',
			'walkthrough.topics.account.s6' => 'מצב תצוגה: בהיר, כהה או לפי המכשיר. בהגדרות גם שפה, העדפות תזונה ואלרגנים. את ההדרכה הזו מפעילים שוב ממסך התמיכה שבחשבון.',
			'walkthrough.topics.account.shefi' => 'שפי, העוזר החכם: הכפתור הצף הזה פותח שיחה. שואלים בכתב או בקול, ושפי עונה, מוסיף לתפריט, בונה רשימה או מפעיל מצב בישול. בתוך מתכון, תפריט או רשימה יש כפתור ״שאלו את שפי״ שמדבר רק על הפריט הזה.',
			'walkthrough.topics.settings.title' => 'הגדרות והעדפות',
			'walkthrough.topics.settings.summary' => 'כל שורה בהגדרות ובהעדפות: פרופיל, שיתוף, התראות, שפה, מראה, מחיקת חשבון, יום קניות, מחירים, תזונה וספרים.',
			'walkthrough.topics.settings.s1' => 'לחצו על ״הגדרות״: כאן החשבון והאפליקציה.',
			'walkthrough.topics.settings.s2' => 'פרופיל: השם והתמונה שהשותפים שלכם רואים, ודרכי ההתחברות המקושרות.',
			'walkthrough.topics.settings.s3' => 'גישה משותפת: מי חולק איתכם מתכונים, ספרים, תפריטים ורשימות, ומה שיתפתם אתם. מכאן גם מצטרפים בקוד או ב-QR.',
			'walkthrough.topics.settings.s4' => 'לחצו על ״הגדרות התראות״.',
			'walkthrough.topics.settings.s5' => 'התראות פוש: המתג הראשי. כשהוא כבוי שום דבר לא נשלח; למטה בוחרים מה כן: תגובות, הזמנות, עדכונים והודעות מהצוות.',
			'walkthrough.topics.settings.s6' => 'תזכורות יום הקניות: מתי להזכיר לכם לפני הקנייה. מתוזמנות במכשיר, בלי קשר לפוש.',
			'walkthrough.topics.settings.s7' => 'שפה: החלפה מתרגמת גם את המתכונים, הספרים, התפריטים והרשימות שלכם.',
			'walkthrough.topics.settings.s8' => 'מראה: בהיר, כהה או לפי המכשיר. הבחירה נשמרת בחשבון ועוברת איתכם למכשיר הבא.',
			'walkthrough.topics.settings.s9' => 'מחיקת החשבון: מוחקת לצמיתות את החשבון וכל מה שבו, אחרי אישור. מנוי בחנות מבטלים בנפרד.',
			'walkthrough.topics.settings.s10' => 'חזרה לחשבון: לחצו על ״העדפות״, איך האפליקציה מתנהגת בשבילכם.',
			'walkthrough.topics.settings.s11' => 'יום הקניות: היום שסביבו נבנית רשימת הקניות ומתוזמנות התזכורות.',
			'walkthrough.topics.settings.s12' => 'מחירי קהילה: כשדולק, המחירים מהקבלות שלכם מצטרפים באופן אנונימי לממוצעים, ושורות שלא קניתם מוערכות לפיהם.',
			'walkthrough.topics.settings.s13' => 'העדפות תזונה ואלרגנים: מסמנים כאן, והאפליקציה מדגישה אותם במתכונים ובמתכונים משותפים.',
			'walkthrough.topics.settings.s14' => 'מעבר מהיר בספר: קפיצה לעמוד רחוק מדפדפת דף אחד בלבד. בכיבוי מדפדפים דרך כל העמודים שבדרך.',
			'walkthrough.topics.settings.s15' => 'צלילים: אפקטים קוליים בדפדוף ובפעולות. אפשר לכבות.',
			'walkthrough.demo.bookTitle' => 'הדרכה',
			'walkthrough.demo.planName' => 'תפריט הדרכה',
			'walkthrough.demo.mealName' => 'ארוחת ערב',
			'walkthrough.demo.groceryItem' => 'עגבניות',
			'walkthrough.demo.recipeText' => 'שקשוקה ירושלמית\n\nמצרכים:\n400 גרם עגבניות מרוסקות\n4 ביצים\nבצל אחד\n2 כפות שמן זית\nכפית פפריקה מתוקה\nקורט מלח\n\nהכנה:\n1. מחממים שמן זית במחבת ומטגנים את הבצל עד להזהבה.\n2. מוסיפים את העגבניות והפפריקה ומבשלים 10 דקות על אש נמוכה.\n3. שוברים את הביצים לתוך הרוטב, מכסים ומבשלים עד שהחלבון מתקשה.',
			'walkthrough.demoRecipes' => 'מתכונים לדוגמה',
			'walkthrough.demoRecipesHint' => 'כך נראים מתכונים באפליקציה. לחצו על מתכון כדי לראות את העמוד המלא: זמנים, נושאים, אלרגנים, מצרכים ושלבים.',
			'walkthrough.demoBooks' => 'ספרים לדוגמה',
			'walkthrough.demoBooksHint' => 'כך נראה ספר מתכונים. לחצו על ספר כדי לפתוח אותו, לדפדף בין העמודים ולקפוץ מתוכן העניינים.',
			'walkthrough.demoOnly' => 'דוגמה בלבד, לא נשמר',
			'whatsNew.title' => 'מה חדש ב-EasyPlate',
			'whatsNew.pageOf' => ({required Object current, required Object total}) => '${current} מתוך ${total}',
			'whatsNew.releasedIn' => ({required Object version}) => 'גרסה ${version}',
			'whatsNew.next' => 'הבא',
			'whatsNew.gotIt' => 'הבנתי',
			'whatsNew.tryIt' => 'לנסות',
			'whatsNew.close' => 'סגירה',
			'whatsNew.premiumTag' => 'פרימיום',
			'whatsNew.supportTitle' => 'מה חדש',
			'whatsNew.supportHint' => 'החידושים של הגרסה האחרונה, עמוד אחרי עמוד',
			'whatsNew.nothingYet' => 'עדיין אין חידושים לגרסה הזו',
			'feedback.title' => 'פנייה לתמיכה',
			'feedback.subtitle' => 'תקלה, רעיון או שאלה? בחרו סיבה, כתבו לנו, ונענה כאן בצ\'אט.',
			'feedback.reasonLabel' => 'סיבת הפנייה',
			'feedback.reasonHint' => 'בחרו סיבה…',
			'feedback.reasons.bug' => 'תקלה (באג)',
			'feedback.reasons.suggestion' => 'הצעה לשיפור',
			'feedback.reasons.account' => 'חשבון והתחברות',
			'feedback.reasons.billing' => 'פרימיום ותשלום',
			'feedback.reasons.sharing' => 'שיתוף ושותפים',
			'feedback.reasons.recipes' => 'הוספת מתכונים ו-AI',
			'feedback.reasons.other' => 'אחר',
			'feedback.messageLabel' => 'תוכן ההודעה',
			'feedback.messageHint' => 'ספרו לנו מה קרה או מה הייתם רוצים…',
			'feedback.send' => 'שליחה',
			'feedback.sent' => 'תודה! הפנייה נשלחה, נענה בהקדם.',
			'feedback.failed' => 'השליחה נכשלה, נסו שוב מאוחר יותר',
			'feedback.myConversations' => 'הפניות שלי',
			'feedback.noConversations' => 'עדיין אין פניות',
			'feedback.chatTitle' => 'שיחה עם התמיכה',
			'feedback.team' => 'צוות EasyPlate',
			'feedback.you' => 'אתם',
			'feedback.replyHint' => 'כתבו תשובה…',
			'feedback.waitingForReply' => 'קיבלנו את הפנייה, נחזור אליכם כאן.',
			'feedback.viaShefi' => 'דרך שפי',
			'feedback.details' => 'פרטי הפנייה',
			'feedback.conversationGone' => 'הפנייה הזו כבר לא קיימת',
			'feedback.admin' => 'ניהול פניות',
			'feedback.all' => 'הכל',
			'feedback.bugs' => 'תקלות',
			'feedback.suggestions' => 'הצעות',
			'feedback.none' => 'אין פניות עדיין',
			'feedback.version' => ({required Object version}) => 'גרסה ${version}',
			'feedback.notAllowed' => 'המסך הזה זמין למנהל בלבד',
			'feedback.userWrote' => ({required Object date}) => 'המשתמש · ${date}',
			'feedback.bug' => 'תקלה (באג)',
			'feedback.suggestion' => 'הצעה לשיפור',
			'feedback.closedNotice' => 'הפנייה נסגרה על ידי הצוות. אפשר לקרוא אותה, אבל לא לכתוב בה. לפנייה חדשה, פתחו שיחה חדשה.',
			'feedback.threadFull' => 'השיחה הזו מלאה. פתחו שיחה חדשה כדי להמשיך לכתוב.',
			'feedback.closedConversations' => ({required Object n}) => 'פניות סגורות (${n})',
			'feedback.noOpenConversations' => 'אין פניות פתוחות',
			'feedback.closedTag' => 'סגורה',
			'feedback.dailyLimit' => 'הגעת למכסת פניות התמיכה החדשות להיום. אפשר לנסות שוב מחר, או לכתוב בפנייה שכבר פתוחה.',
			'adminBilling.title' => 'משתמשים',
			'adminBilling.all' => 'הכל',
			'adminBilling.paying' => 'משלמים',
			'adminBilling.problems' => 'בעיות',
			'adminBilling.searchHint' => 'חיפוש לפי שם, מייל, טלפון או uid',
			'adminBilling.none' => 'אין חשבונות להצגה',
			'adminBilling.premium' => 'פרימיום',
			'adminBilling.free' => 'חינמי',
			'adminBilling.untilDate' => ({required Object date}) => 'עד ${date}',
			'adminBilling.adminLocked' => 'הוגדר ידנית',
			'adminBilling.viaRevenueCat' => 'מ-RevenueCat',
			'adminBilling.sandbox' => 'Sandbox',
			'adminBilling.lastEvent' => ({required Object type, required Object date}) => '${type} · ${date}',
			'adminBilling.product' => ({required Object id}) => 'מוצר: ${id}',
			'adminBilling.eventsCount' => ({required Object count}) => '${count} אירועים',
			'adminBilling.grant' => 'תן פרימיום',
			'adminBilling.revoke' => 'בטל פרימיום',
			'adminBilling.release' => 'החזר ל-RevenueCat',
			'adminBilling.releaseHint' => 'הוגדר ידנית: האירוע הבא מ-RevenueCat לא ישנה את החשבון עד השחרור.',
			'adminBilling.granted' => 'ניתן פרימיום',
			'adminBilling.revoked' => 'הפרימיום בוטל',
			'adminBilling.released' => 'החשבון חזר לשליטת RevenueCat',
			'adminBilling.revokeConfirm' => ({required Object name}) => 'לבטל את הפרימיום של ${name}?',
			'adminBilling.problemPaidNotPremium' => 'שילם, אבל החשבון לא פרימיום',
			'adminBilling.problemNoEntitlement' => 'הגיעה רכישה בלי ה-entitlement (המוצר לא מחובר ב-RevenueCat)',
			'adminBilling.orphanTitle' => 'רכישות בלי חשבון',
			'adminBilling.orphanBody' => 'קבלות שהגיעו תחת מזהה אנונימי של RevenueCat, בלי משתמש לפתוח לו',
			'adminBilling.summary' => ({required Object premium, required Object problems, required Object total}) => '${premium} פרימיום · ${problems} בעיות · ${total} חשבונות',
			'adminBilling.noEntitlementTag' => 'בלי entitlement',
			'adminDashboard.title' => 'לוח בקרה',
			'adminDashboard.tabDashboard' => 'סקירה',
			'adminDashboard.tabSubscriptions' => 'משתמשים',
			'adminDashboard.tabTickets' => 'פניות',
			'adminDashboard.rangeToday' => 'היום',
			'adminDashboard.rangeMonth' => '30 יום',
			'adminDashboard.rangeAll' => 'הכל',
			'adminDashboard.aiCost' => 'עלות AI',
			'adminDashboard.aiCostHint' => 'טוקנים × מחירון',
			'adminDashboard.revenue' => 'הכנסות',
			'adminDashboard.revenueNone' => 'אין תשלומים בטווח',
			'adminDashboard.sandboxNote' => ({required Object count}) => '${count} תשלומי sandbox לא נספרו',
			'adminDashboard.paymentsCount' => ({required Object count}) => '${count} תשלומים',
			'adminDashboard.aiCalls' => 'קריאות AI',
			'adminDashboard.cacheSaved' => ({required Object count}) => '${count} מהמטמון (חינם)',
			'adminDashboard.errorsCount' => ({required Object count}) => '${count} שגיאות',
			'adminDashboard.tokens' => 'טוקנים',
			'adminDashboard.tokensHint' => ({required Object input, required Object output}) => 'קלט ${input} · פלט ${output}',
			'adminDashboard.usersTotal' => 'משתמשים סה"כ',
			'adminDashboard.newUsers' => ({required Object count}) => '${count} חדשים בטווח',
			'adminDashboard.disabledCount' => ({required Object count}) => '${count} חסומים',
			'adminDashboard.premiumUsers' => 'משלמים',
			'adminDashboard.freeCount' => ({required Object count}) => '${count} חינמיים',
			'adminDashboard.freeUsers' => 'חינמיים',
			'adminDashboard.activeUsers' => 'משתמשי AI פעילים',
			'adminDashboard.costPerUser' => 'עלות למשתמש פעיל',
			'adminDashboard.tickets' => 'פניות',
			'adminDashboard.unreadCount' => ({required Object count}) => '${count} חדשות',
			'adminDashboard.chartCost' => 'עלות AI לפי יום',
			'adminDashboard.chartCalls' => 'קריאות AI לפי יום',
			'adminDashboard.chartSignups' => 'הרשמות לפי יום',
			'adminDashboard.chartPlatform' => 'משתמשים לפי פלטפורמה',
			'adminDashboard.chartPlan' => 'חינמי מול משלם',
			'adminDashboard.chartKinds' => 'קריאות לפי פיצ\'ר',
			'adminDashboard.chartModels' => 'עלות לפי מודל',
			'adminDashboard.chartVersions' => 'גרסאות אפליקציה',
			'adminDashboard.platformIos' => 'iOS',
			'adminDashboard.platformAndroid' => 'Android',
			'adminDashboard.platformUnknown' => 'לא ידוע',
			'adminDashboard.noAiUsage' => 'אין שימוש ב-AI בטווח הזה',
			'adminDashboard.unknownModel' => 'לא במחירון',
			'adminDashboard.usersCost' => 'עלות לפי משתמש',
			'adminDashboard.usersCount' => ({required Object count}) => '${count} משתמשים',
			'adminDashboard.searchUser' => 'חיפוש לפי שם, מייל או uid',
			'adminDashboard.showAll' => ({required Object count}) => 'הצגת כל ${count} המשתמשים',
			'adminDashboard.callsCount' => ({required Object count}) => '${count} קריאות',
			'adminDashboard.content' => 'תוכן וקהילה',
			'adminDashboard.sharedRecipes' => 'מתכונים משותפים',
			'adminDashboard.forumPosts' => 'שרשורי פורום',
			'adminDashboard.withPush' => 'מכשירים עם התראות',
			'adminDashboard.cacheEntries' => 'קישורים במטמון',
			'adminDashboard.cacheHits' => 'פגיעות מטמון (קריאות שנחסכו)',
			'adminDashboard.config' => 'הגדרות מרחוק',
			'adminDashboard.environment' => 'סביבה',
			'adminDashboard.prod' => 'Production',
			'adminDashboard.dev' => 'Dev',
			'adminDashboard.adsEnabled' => 'מודעות',
			'adminDashboard.adsFailOpen' => 'פתיחה כשאין מודעה',
			'adminDashboard.on' => 'פעיל',
			'adminDashboard.off' => 'כבוי',
			'adminDashboard.feedInterval' => 'מרווח מודעות בפיד',
			'adminDashboard.quotaSharedFree' => 'צפיות חינם ביום',
			'adminDashboard.quotaSharedRewarded' => 'צפיות בווידאו ביום',
			'adminDashboard.quotaAiRewarded' => 'AI בווידאו ביום',
			'adminDashboard.quotaAiRewardedWeekly' => 'AI בשבוע לחינמי',
			'adminDashboard.quotaAiPremium' => 'AI לפרימיום ביום',
			'adminDashboard.minVersion' => 'גרסה מינימלית',
			'adminDashboard.latestVersion' => 'גרסה בחנות',
			'adminDashboard.thisBuild' => 'הבנייה הזו',
			'adminDashboard.pricing' => 'מחירון טוקנים',
			'adminDashboard.pricingHint' => 'דולר למיליון טוקנים. מחירי ברירת המחדל הם הערכה — כדאי לעדכן לפי המחירון של Google.',
			'adminDashboard.editPricing' => 'עריכת מחירון',
			'adminDashboard.priceInput' => 'קלט',
			'adminDashboard.priceOutput' => 'פלט',
			'adminDashboard.priceCached' => 'קלט מהמטמון',
			'adminDashboard.usdToIls' => 'שער דולר/שקל',
			'adminDashboard.pricingSaved' => 'המחירון נשמר',
			'adminDashboard.loadedAt' => ({required Object date}) => 'עודכן ${date}',
			'adminDashboard.kindText' => 'טקסט',
			'adminDashboard.kindUrl' => 'קישור',
			'adminDashboard.kindSocial' => 'רשת חברתית',
			'adminDashboard.kindSocialVideo' => 'וידאו (שרת)',
			'adminDashboard.kindVideo' => 'וידאו',
			'adminDashboard.kindSearch' => 'חיפוש',
			'adminDashboard.kindImage' => 'תמונה',
			'adminDashboard.kindReceipt' => 'קבלה',
			'adminDashboard.kindNutrition' => 'תזונה',
			'adminDashboard.kindRefine' => 'ליטוש',
			'adminDashboard.kindGenerate' => 'יצירה',
			'adminDashboard.allTime' => 'כל הזמן',
			'adminDashboard.recentCalls' => 'קריאות אחרונות',
			'adminDashboard.noCalls' => 'אין קריאות',
			'adminDashboard.cacheHit' => 'מטמון',
			'adminDashboard.statusOk' => 'תקין',
			'adminDashboard.pushTitle' => 'כותרת (לא חובה)',
			'adminDashboard.pushBody' => 'תוכן ההודעה',
			'adminDashboard.send' => 'שליחה',
			'adminDashboard.blocked' => 'חסומים',
			'adminDashboard.disable' => 'חסימת חשבון',
			'adminDashboard.enable' => 'ביטול חסימה',
			'adminDashboard.blockMessageHint' => 'מה המשתמש יראה כשינסה להתחבר',
			'adminDashboard.disabledDone' => 'החשבון נחסם',
			'adminDashboard.enabledDone' => 'החסימה הוסרה',
			'adminDashboard.deleteAccount' => 'מחיקת חשבון',
			'adminDashboard.deleteAccountConfirm' => ({required Object name}) => 'למחוק את ${name} לצמיתות? המשתמש, המתכונים, הספרים והתפריטים שלו יימחקו ואי אפשר לשחזר.',
			'adminDashboard.deleted' => 'החשבון נמחק',
			'adminDashboard.sendPush' => 'שליחת התראה',
			'adminDashboard.noPush' => 'למכשיר הזה אין טוקן דחיפה — ההודעה תופיע רק במסך ההתראות',
			'adminDashboard.pushSent' => 'ההתראה נשלחה',
			'adminDashboard.sendPushAll' => 'התראה לכל המשתמשים',
			'adminDashboard.broadcastConfirm' => ({required Object count}) => 'לשלוח את ההודעה לכל ${count} המשתמשים?',
			'adminDashboard.broadcastDone' => ({required Object items, required Object sent, required Object failed}) => 'נכתב ל-${items} תיבות · ${sent} דחיפות הצליחו · ${failed} נכשלו',
			'adminDashboard.platformTag' => ({required Object platform, required Object version}) => '${platform} · v${version}',
			'adminDashboard.lastSeen' => ({required Object date}) => 'נראה לאחרונה ${date}',
			'adminDashboard.disabledSince' => ({required Object message}) => 'סיבת החסימה: ${message}',
			'adminDashboard.unread' => 'חדשות',
			'adminDashboard.markAllRead' => 'קראתי הכל',
			'adminDashboard.allRead' => 'כל הפניות סומנו כנקראו',
			'adminDashboard.noUnread' => 'אין פניות חדשות',
			'adminDashboard.deleteTicket' => 'מחיקת פנייה',
			'adminDashboard.deleteTicketConfirm' => ({required Object name}) => 'למחוק את הפנייה של ${name}?',
			'adminDashboard.ticketDeleted' => 'הפנייה נמחקה',
			'adminDashboard.reply' => 'תגובה',
			'adminDashboard.replyHint' => 'התשובה תגיע למשתמש במסך ההתראות (וכדחיפה לטלפון)',
			'adminDashboard.replySent' => 'התשובה נשלחה',
			'adminDashboard.yourReply' => ({required Object date}) => 'התשובה שלך · ${date}',
			'adminDashboard.markRead' => 'סימון כנקרא',
			'adminDashboard.markUnread' => 'סימון כלא נקרא',
			'adminDashboard.pricingSync' => 'סנכרון מחירים מ-Google',
			'adminDashboard.pricingSynced' => ({required Object count}) => '${count} מודלים עודכנו מהמחירון של Google Cloud Billing',
			'adminDashboard.pricingSyncFailed' => ({required Object reason}) => 'הסנכרון נכשל: ${reason}',
			_ => null,
		} ?? switch (path) {
			'adminDashboard.pricingSourceCatalog' => ({required Object date}) => 'מקור: Google Cloud Billing (מחירי מחירון אמיתיים) · ${date}',
			'adminDashboard.pricingSourceManual' => ({required Object date}) => 'מקור: הוזן ידנית · ${date}',
			'adminDashboard.pricingSourceDefaults' => 'הערכה בלבד — לחצו על סנכרון כדי למשוך את המחירים האמיתיים מ-Google',
			'adminDashboard.searchPrice' => 'חיפוש Google בהארקה (דולר ל-1,000 שאילתות)',
			'adminDashboard.rateLine' => ({required Object rate, required Object date}) => '${rate} · מתעדכן אוטומטית פעם בשבוע · ${date}',
			'adminDashboard.searchesCount' => ({required Object count}) => '${count} חיפושים',
			'adminDashboard.rangeCustom' => 'בחירה',
			'adminDashboard.customRange' => ({required Object from, required Object to}) => '${from} – ${to} · לחיצה לשינוי',
			'adminDashboard.priceImageOutput' => 'פלט תמונה',
			'adminDashboard.dataSince' => ({required Object date}) => 'הנתונים נאספים מ-${date}. חיובים קודמים בגוגל אינם רשומים כאן.',
			'adminDashboard.grantTitle' => ({required Object name}) => 'פרימיום ל-${name} — לכמה זמן?',
			'adminDashboard.grantForever' => 'לתמיד (עד שאבטל)',
			'adminDashboard.grantWeek' => 'שבוע',
			'adminDashboard.grantMonth' => 'חודש',
			'adminDashboard.grantYear' => 'שנה',
			'adminDashboard.grantRange' => 'טווח תאריכים מדויק',
			'adminDashboard.grantedUntil' => ({required Object date}) => 'ניתן פרימיום עד ${date}',
			'adminDashboard.grantStarts' => ({required Object date}) => 'מתחיל ב-${date}',
			'adminDashboard.tabConfig' => 'תצורה',
			'adminDashboard.releaseSession' => 'ניתוק מהמכשיר המחובר',
			'adminDashboard.releaseSessionDone' => 'המכשיר נותק; המשתמש יתבקש להתחבר מחדש',
			'adminDashboard.closeTicket' => 'סגירת פנייה',
			'adminDashboard.closeTicketConfirm' => ({required Object name}) => 'לסגור את הפנייה של ${name}? המשתמש יוכל לקרוא אותה ב"פניות סגורות" אבל לא לכתוב בה.',
			'adminDashboard.reopenTicket' => 'פתיחה מחדש',
			'adminDashboard.ticketClosed' => 'הפנייה נסגרה',
			'adminDashboard.ticketReopened' => 'הפנייה נפתחה מחדש',
			'adminDashboard.closedTickets' => 'סגורות',
			'adminDashboard.closedTag' => 'סגורה',
			'adminDashboard.closedAt' => ({required Object date}) => 'נסגרה · ${date}',
			'adminDashboard.makeSuperuser' => 'הפוך לסופר-משתמש',
			'adminDashboard.removeSuperuser' => 'בטל סופר-משתמש',
			'adminDashboard.superuserHint' => 'כל הפיצ\'רים פתוחים, כולל פרימיום, בלי הגבלת מכשירים',
			'adminDashboard.makeAdmin' => 'הפוך למנהל',
			'adminDashboard.removeAdmin' => 'בטל מנהל',
			'adminDashboard.adminHint' => 'ניהול מלא: קונסולה, פניות, הנתונים של כל חשבון, בלי הגבלת מכשירים',
			'adminDashboard.permissionDone' => 'ההרשאה עודכנה',
			'adminDashboard.cappedAccounts' => ({required Object count}) => 'מוצגים רק ${count} החשבונות הראשונים',
			'adminDashboard.cappedEvents' => ({required Object count}) => 'מוצגים רק ${count} אירועי הרכישה הראשונים',
			'adminDashboard.chartActions' => 'מה עשו עם ה-AI',
			'adminDashboard.whatTheyDid' => 'מה עשו',
			'adminDashboard.actions.recipe_text' => 'קריאת מתכון מטקסט',
			'adminDashboard.actions.recipe_photo' => 'קריאת מתכון מתמונה',
			'adminDashboard.actions.recipe_pdf' => 'קריאת מתכון מ־PDF',
			'adminDashboard.actions.recipe_audio' => 'קריאת מתכון מהקלטה',
			'adminDashboard.actions.recipe_file' => 'קריאת מתכון מקובץ',
			'adminDashboard.actions.recipe_url' => 'קריאת מתכון מקישור',
			'adminDashboard.actions.recipe_video' => 'קריאת מתכון מסרטון',
			'adminDashboard.actions.recipe_generate' => 'יצירת מתכון חדש',
			'adminDashboard.actions.recipe_refine' => 'שיפור מתכון',
			'adminDashboard.actions.recipe_search' => 'חיפוש מתכונים ברשת',
			'adminDashboard.actions.recipe_suggest' => 'הצעות מתכונים',
			'adminDashboard.actions.nutrition' => 'חישוב ערכים תזונתיים',
			'adminDashboard.actions.receipt_scan' => 'סריקת קבלה',
			'adminDashboard.actions.image_recipe' => 'תמונה למתכון',
			'adminDashboard.actions.image_book_cover' => 'כריכה לספר',
			'adminDashboard.actions.image_other' => 'תמונה',
			'adminDashboard.actions.assistant_chat' => 'שיחה עם שפי',
			'adminDashboard.actions.translate' => 'תרגום תוכן',
			'adminDashboard.actions.whatsapp' => 'בוט וואטסאפ',
			'adminDashboard.actions.admin' => 'תוכן מהקונסולה',
			'adminDashboard.actions.other' => 'אחר',
			'adminDashboard.subHistory.title' => 'היסטוריית מנוי',
			'adminDashboard.subHistory.empty' => 'אין אירועי מנוי',
			'adminDashboard.subHistory.joinedAt' => 'הצטרף לפרימיום',
			'adminDashboard.subHistory.lastCancelledAt' => 'ביטל לאחרונה',
			'adminDashboard.subHistory.lastEndedAt' => 'המנוי הסתיים',
			'adminDashboard.subHistory.renewals' => 'חידושים',
			'adminDashboard.subHistory.sandbox' => 'בדיקה',
			'adminDashboard.subHistory.by' => ({required Object email}) => 'ע״י ${email}',
			'adminDashboard.subHistory.steps.joined' => 'הצטרף לפרימיום',
			'adminDashboard.subHistory.steps.trial' => 'התחיל תקופת ניסיון',
			'adminDashboard.subHistory.steps.renewed' => 'חידוש',
			'adminDashboard.subHistory.steps.cancelled' => ({required Object date}) => 'ביטל · פרימיום עד ${date}',
			'adminDashboard.subHistory.steps.cancelledNoDate' => 'ביטל',
			'adminDashboard.subHistory.steps.uncancelled' => 'חזר בו מהביטול',
			'adminDashboard.subHistory.steps.ended' => 'המנוי הסתיים',
			'adminDashboard.subHistory.steps.billingIssue' => 'בעיית חיוב',
			'adminDashboard.subHistory.steps.changedPlan' => 'החליף חבילה',
			'adminDashboard.subHistory.steps.oneTime' => 'רכישה חד־פעמית',
			'adminDashboard.subHistory.steps.paused' => 'הושהה',
			'adminDashboard.subHistory.steps.transferred' => 'הועבר',
			'adminDashboard.subHistory.steps.refunded' => 'הוחזר כסף',
			'adminDashboard.subHistory.steps.adminGrant' => ({required Object date}) => 'הוענק ע״י מנהל · עד ${date}',
			'adminDashboard.subHistory.steps.adminGrantForever' => 'הוענק ע״י מנהל · לתמיד',
			'adminDashboard.subHistory.steps.adminRevoke' => 'נשלל ע״י מנהל',
			'adminDashboard.subHistory.steps.other' => ({required Object type}) => 'אירוע: ${type}',
			'adminDashboard.subHistory.firstPaidAt' => 'תשלום ראשון',
			'adminDashboard.subHistory.lastPaidAt' => 'תשלום אחרון',
			'adminDashboard.osPlan.title' => 'משתמשים ופרימיום לפי מערכת הפעלה',
			'adminDashboard.osPlan.os' => 'מערכת',
			'adminDashboard.osPlan.users' => 'משתמשים',
			'adminDashboard.osPlan.premium' => 'פרימיום',
			'adminDashboard.osPlan.free' => 'חינמי',
			'adminDashboard.osPlan.premiumShare' => '% פרימיום',
			'adminDashboard.osPlan.ofUsers' => '% מהמשתמשים',
			'adminDashboard.osPlan.ofPremium' => '% מהפרימיום',
			'adminDashboard.osPlan.total' => 'סה״כ',
			'adminDashboard.osPlan.hint' => '% פרימיום = מתוך המשתמשים של אותה מערכת',
			'adminDashboard.premiumSince' => ({required Object date}) => 'פרימיום מאז ${date}',
			'adminDashboard.cancelledOn' => ({required Object date}) => 'ביטל ב־${date}',
			'adminDashboard.chartCategories' => 'לפי תחום',
			'adminDashboard.categories.recipes' => 'מתכונים',
			'adminDashboard.categories.books' => 'ספרים',
			'adminDashboard.categories.shopping' => 'קניות',
			'adminDashboard.categories.assistant' => 'שפי',
			'adminDashboard.categories.translate' => 'תרגום',
			'adminDashboard.categories.admin' => 'קונסולה',
			'adminDashboard.categories.other' => 'אחר',
			'assistant.title' => 'שפי',
			'assistant.subtitle' => 'הסו-שף שלך: שאלות, תכנון, קניות ובישול',
			'assistant.placeholder' => 'שאלו או אמרו לי מה לעשות…',
			'assistant.send' => 'שליחה',
			'assistant.thinking' => 'חושב…',
			'assistant.working' => ({required Object tool}) => 'מבצע: ${tool}',
			'assistant.welcome' => ({required Object name}) => 'היי ${name}! אני יכול להוסיף לרשימת הקניות, לתכנן את השבוע, לייבא מתכונים מקישורים, להתחיל מצב בישול ועוד. מה עושים?',
			'assistant.error' => 'משהו השתבש. נסו שוב.',
			'assistant.quotaReached' => 'מכסת ה-AI להיום נגמרה. היא נפתחת מחר.',
			'assistant.premiumOnly' => 'שפי הוא חלק מ-EasyPlate Premium',
			'assistant.unlock' => 'לפרימיום',
			'assistant.clear' => 'שיחה חדשה',
			'assistant.openResult' => 'פתיחה',
			'assistant.done' => 'בוצע',
			'assistant.undone' => 'בוטל',
			'assistant.confirmTitle' => 'למחוק?',
			'assistant.confirmBody' => ({required Object what}) => '${what} יימחק.',
			'assistant.notFound' => ({required Object name}) => 'לא מצאתי את "${name}".',
			'assistant.listTitle' => 'רשימת קניות',
			'assistant.addedItems' => ({required Object count}) => 'נוספו ${count} פריטים',
			'assistant.plannedMeal' => ({required Object day, required Object slot}) => 'תוכנן ל${day} · ${slot}',
			'assistant.recipeSaved' => 'המתכון נשמר',
			'assistant.cookStarted' => 'מצב בישול הופעל',
			'assistant.timerSet' => ({required Object n}) => 'טיימר הוגדר לשלב ${n}',
			'assistant.prefSaved' => 'ההעדפה נשמרה',
			'assistant.needsPremium' => 'זה דורש EasyPlate Premium.',
			'assistant.results' => ({required Object count}) => '${count} תוצאות',
			'assistant.suggest.templates.0' => 'תוסיף {food} לרשימת הקניות',
			'assistant.suggest.templates.1' => 'תוסיף {food} ו{food2} לרשימה',
			'assistant.suggest.templates.2' => 'תתכנן {dish} ל{meal} ביום {day}',
			'assistant.suggest.templates.3' => 'תתכנן משהו מהיר ל{meal} ביום {day}',
			'assistant.suggest.templates.4' => 'מה אפשר לבשל מ{food} ו{food2}?',
			'assistant.suggest.templates.5' => 'תייבא מתכון מ{site}',
			'assistant.suggest.templates.6' => 'תמצא מתכון ל{dish} ברשת',
			'assistant.suggest.templates.7' => 'תתחיל לבשל {dish}',
			'assistant.suggest.templates.8' => 'תפעיל טיימר של {n} דקות לשלב 2',
			'assistant.suggest.templates.9' => 'תכין רשימת קניות מ{dish}',
			'assistant.suggest.templates.10' => 'תיצור ספר בשם {book}',
			'assistant.suggest.templates.11' => 'אילו מהמתכונים שלי {diet}?',
			'assistant.suggest.templates.12' => 'תסמן ש{food} נקנה',
			'assistant.suggest.templates.13' => 'תוריד {food} מהרשימה',
			'assistant.suggest.templates.14' => 'תיצור תוכנית לשבוע הבא',
			'assistant.suggest.templates.15' => 'מה מתוכנן ליום {day}?',
			'assistant.suggest.templates.16' => 'תשנה את יום הקניות ל{day}',
			'assistant.suggest.templates.17' => 'תציע ארוחת ערב {diet} ליום {day}',
			'assistant.suggest.templates.18' => 'כמה זמן מבשלים ביצה קשה?',
			'assistant.suggest.templates.19' => 'במה אפשר להחליף {food} במתכון?',
			'assistant.suggest.templates.20' => 'איך שומרים {food}?',
			'assistant.suggest.templates.21' => 'כמה קלוריות יש ב{dish}?',
			'assistant.suggest.templates.22' => 'באיזו טמפרטורה אופים {dish}?',
			'assistant.suggest.templates.23' => 'איך הופכים {dish} לטבעוני?',
			'assistant.suggest.templates.24' => 'כמה זה {n} כפות בגרמים?',
			'assistant.suggest.templates.25' => 'למה ה{dish} שלי יצא יבש?',
			'assistant.suggest.templates.26' => 'מה מתאים בצד ל{dish}?',
			'assistant.suggest.templates.27' => 'אפשר להקפיא {food}?',
			'assistant.suggest.templates.28' => 'איך מסמיכים רוטב?',
			'assistant.suggest.templates.29' => 'רעיון ל{meal} {diet} מהיר?',
			'assistant.suggest.food.0' => 'חלב',
			'assistant.suggest.food.1' => 'ביצים',
			'assistant.suggest.food.2' => 'לחם',
			'assistant.suggest.food.3' => 'עגבניות',
			'assistant.suggest.food.4' => 'בצל',
			'assistant.suggest.food.5' => 'שמן זית',
			'assistant.suggest.food.6' => 'אורז',
			'assistant.suggest.food.7' => 'עוף',
			'assistant.suggest.food.8' => 'לימונים',
			'assistant.suggest.food.9' => 'שום',
			'assistant.suggest.food.10' => 'חמאה',
			'assistant.suggest.food.11' => 'קמח',
			'assistant.suggest.food.12' => 'גבינה',
			'assistant.suggest.food.13' => 'יוגורט',
			'assistant.suggest.food.14' => 'מלפפונים',
			'assistant.suggest.food.15' => 'פסטה',
			'assistant.suggest.dish.0' => 'שקשוקה',
			'assistant.suggest.dish.1' => 'מרק עדשים',
			'assistant.suggest.dish.2' => 'פסטה פסטו',
			'assistant.suggest.dish.3' => 'קארי עוף',
			'assistant.suggest.dish.4' => 'סלמון',
			'assistant.suggest.dish.5' => 'מוקפץ',
			'assistant.suggest.dish.6' => 'פנקייקים',
			'assistant.suggest.dish.7' => 'חומוס',
			'assistant.suggest.dish.8' => 'ירקות בתנור',
			'assistant.suggest.dish.9' => 'לחם בננות',
			'assistant.suggest.day.0' => 'ראשון',
			'assistant.suggest.day.1' => 'שני',
			'assistant.suggest.day.2' => 'שלישי',
			'assistant.suggest.day.3' => 'רביעי',
			'assistant.suggest.day.4' => 'חמישי',
			'assistant.suggest.day.5' => 'שישי',
			'assistant.suggest.day.6' => 'שבת',
			'assistant.suggest.day.7' => 'מחר',
			'assistant.suggest.meal.0' => 'ארוחת בוקר',
			'assistant.suggest.meal.1' => 'ארוחת צהריים',
			'assistant.suggest.meal.2' => 'ארוחת ערב',
			'assistant.suggest.n.0' => '5',
			'assistant.suggest.n.1' => '8',
			'assistant.suggest.n.2' => '10',
			'assistant.suggest.n.3' => '12',
			'assistant.suggest.n.4' => '15',
			'assistant.suggest.n.5' => '20',
			'assistant.suggest.n.6' => '25',
			'assistant.suggest.n.7' => '30',
			'assistant.suggest.site.0' => 'טיקטוק',
			'assistant.suggest.site.1' => 'אינסטגרם',
			'assistant.suggest.site.2' => 'יוטיוב',
			'assistant.suggest.site.3' => 'בלוג',
			'assistant.suggest.book.0' => 'ימי חול',
			'assistant.suggest.book.1' => 'שבת',
			'assistant.suggest.book.2' => 'ילדים',
			'assistant.suggest.book.3' => 'קינוחים',
			'assistant.suggest.diet.0' => 'צמחוניים',
			'assistant.suggest.diet.1' => 'טבעוניים',
			'assistant.suggest.diet.2' => 'ללא גלוטן',
			'assistant.suggest.diet.3' => 'חלביים',
			'assistant.whichList' => 'לאיזו רשימה?',
			'assistant.listCreated' => 'הרשימה נוצרה',
			'assistant.offTopic' => 'אני כאן בשביל בישול, מתכונים, תכנון ארוחות וקניות. שאלו אותי כל דבר שקשור למטבח ואני על זה!',
			'assistant.welcomeAnon' => 'היי! אני יכול להוסיף לרשימת הקניות, לתכנן את השבוע, לייבא מתכונים מקישורים, להתחיל מצב בישול ועוד. מה עושים?',
			'assistant.scopedWelcome' => ({required Object name}) => 'מה תרצו לדעת לגבי "${name}"?',
			'assistant.scopedOffTopic' => ({required Object name}) => 'כאן אני עוזר רק לגבי "${name}". לשאלות אחרות פתחו את שפי מהתפריט.',
			'assistant.askAboutRecipe' => 'שאלו את שפי על המתכון',
			'assistant.askAboutPlan' => 'שאלו את שפי על התפריט',
			'assistant.askAboutList' => 'שאלו את שפי על הרשימה',
			'assistant.listen' => 'דברו אל שפי',
			'assistant.stopListening' => 'עצירת ההאזנה',
			'assistant.speakReplies' => 'הקראת התשובות',
			'assistant.micUnavailable' => 'אי אפשר להשתמש במיקרופון. בדקו את הרשאת המיקרופון וזיהוי הדיבור בהגדרות המכשיר.',
			'assistant.scopedPrompts.recipe.0' => 'מה הערכים התזונתיים למנה?',
			'assistant.scopedPrompts.recipe.1' => 'איך מכינים את זה ל-8 סועדים?',
			'assistant.scopedPrompts.recipe.2' => 'במה אפשר להחליף מצרך שאין לי?',
			'assistant.scopedPrompts.recipe.3' => 'הוסיפו את המתכון לתפריט של מחר',
			'assistant.scopedPrompts.recipe.4' => 'צרו רשימת קניות מהמתכון',
			'assistant.scopedPrompts.mealPlan.0' => 'מה אוכלים היום?',
			'assistant.scopedPrompts.mealPlan.1' => 'הוסיפו ארוחת ערב ליום שלישי',
			'assistant.scopedPrompts.mealPlan.2' => 'מה חסר בתפריט השבוע?',
			'assistant.scopedPrompts.mealPlan.3' => 'צרו רשימת קניות מהתפריט',
			'assistant.scopedPrompts.mealPlan.4' => 'כמה קלוריות ביום רביעי?',
			'assistant.scopedPrompts.groceryList.0' => 'מה נשאר לקנות?',
			'assistant.scopedPrompts.groceryList.1' => 'הוסיפו חלב וביצים',
			'assistant.scopedPrompts.groceryList.2' => 'סמנו את העגבניות כנקנו',
			'assistant.scopedPrompts.groceryList.3' => 'מחקו את מה שכבר קניתי',
			'assistant.scopedPrompts.groceryList.4' => 'כמה זה 2 כוסות קמח בגרמים?',
			'assistant.listening' => 'מקשיב…',
			'assistant.stop' => 'עצירה',
			'assistant.cancelled' => 'בוטל.',
			'assistant.toggleFailed' => 'לא הצלחתי לעדכן את הרשימה. נסו שוב.',
			'assistant.roundsExhausted' => 'נגמרו לי הצעדים לפני שסיימתי. נסו לבקש בחלקים קטנים יותר.',
			'shareCode.title' => 'קוד וקישור',
			'shareCode.tabContact' => 'איש קשר',
			'shareCode.tabCode' => 'קוד או קישור',
			'shareCode.explain' => ({required Object role}) => 'כל מי שיש לו את הקוד יכול להצטרף כ${role}. הקוד תקף 30 יום.',
			'shareCode.create' => 'ליצור קוד',
			'shareCode.code' => 'קוד',
			'shareCode.link' => 'קישור',
			'shareCode.copy' => 'העתקה',
			'shareCode.copied' => 'הועתק',
			'shareCode.share' => 'שיתוף',
			'shareCode.showQr' => 'להציג QR',
			'shareCode.scanQr' => 'לסרוק QR',
			'shareCode.enterCode' => 'להזין קוד',
			'shareCode.join' => 'הצטרפות',
			'shareCode.joinTitle' => 'הצטרפות עם קוד',
			'shareCode.joinHint' => 'הדביקו את הקוד שקיבלתם, או סרקו את ה-QR שלו.',
			'shareCode.joinPlaceholder' => 'XXXXXXXX',
			'shareCode.joined' => ({required Object title}) => 'הצטרפתם: ${title}',
			'shareCode.alreadyMember' => 'זה כבר אצלכם.',
			'shareCode.invalid' => 'הקוד לא תקין.',
			'shareCode.expired' => 'תוקף הקוד פג.',
			'shareCode.revoked' => 'הקוד בוטל.',
			'shareCode.usedUp' => 'הקוד נוצל עד תום.',
			'shareCode.self' => 'זה הקוד שלכם.',
			'shareCode.gone' => 'מה שהקוד שיתף כבר לא קיים.',
			'shareCode.tooManyRecipes' => 'השיתוף הזה מכיל יותר מדי מתכונים להצטרפות בבת אחת. בקשו מהבעלים לפצל אותו.',
			'shareCode.failed' => 'ההצטרפות נכשלה. נסו שוב.',
			'shareCode.messageText' => ({required Object name, required Object title, required Object code, required Object link}) => '${name} שיתף איתך את "${title}" ב-EasyPlate. קוד: ${code}\n${link}',
			'shareCode.revoke' => 'לבטל קוד',
			'shareCode.limitRecipes' => ({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} מתכונים בשבוע.',
			'shareCode.limitBooks' => ({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} ספרים.',
			'shareCode.limitPlans' => ({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} תפריטים.',
			'shareCode.upgrade' => 'לפרימיום',
			'shareCode.scanHint' => 'כוונו את המצלמה ל-QR של השיתוף',
			'shareCode.householdMessage' => ({required Object name, required Object code, required Object link}) => '${name} הזמין אתכם לחשבון המשותף שלו ב-EasyPlate. קוד: ${code}\n${link}',
			'shareCode.limitLists' => ({required Object count}) => 'חשבון חינמי יכול לשתף עד ${count} רשימות קניות.',
			'household.title' => 'חשבון משותף',
			'household.duo' => 'Pro Duo',
			'household.family' => 'Pro Family',
			'household.seats' => ({required Object used, required Object total}) => '${used} מתוך ${total} מקומות בשימוש',
			'household.intro' => 'פתחו חשבון משותף: מתכונים, ספרים, תפריטים ורשימות משתקפים לכל מי שבו, וכולם מקבלים פרימיום יחד איתכם.',
			'household.create' => 'לפתוח חשבון משותף',
			'household.nameHint' => 'שם, למשל משפחת כהן',
			'household.notEligible' => 'חשבון משותף מגיע עם Pro Duo (2 חשבונות) או Pro Family (עד 6 חשבונות).',
			'household.seePlans' => 'לתוכניות',
			'household.members' => 'חברים',
			'household.owner' => 'בעלים',
			'household.you' => 'אתם',
			'household.invite' => 'להזמין חבר',
			'household.inviteExplain' => ({required num free}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('he'))(free, one: 'כל מי שיש לו את הקוד מצטרף לחשבון המשותף. נותר מקום אחד.', other: 'כל מי שיש לו את הקוד מצטרף לחשבון המשותף. נותרו ${free} מקומות.', ), 
			'household.noSeats' => 'כל המקומות תפוסים.',
			'household.remove' => 'להסיר',
			'household.removeConfirm' => ({required Object name}) => 'להסיר את ${name} מהחשבון המשותף? הגישה והפרימיום שלהם יפסקו.',
			'household.leave' => 'לעזוב את החשבון המשותף',
			'household.leaveConfirm' => 'לעזוב? מה שנשמר כאן נשאר בחשבון המשותף; החשבון שלכם חוזר למה שהיה לכם קודם.',
			'household.dissolve' => 'לסגור את החשבון המשותף',
			'household.dissolveConfirm' => 'לסגור את החשבון המשותף? החברים יאבדו גישה ופרימיום. המידע שלכם חוזר לחשבון האישי.',
			'household.joined' => 'ברוכים הבאים לחשבון המשותף!',
			'household.inheritedNote' => ({required Object name}) => 'הפרימיום מגיע מהמנוי של ${name}.',
			'household.failed' => 'זה לא הצליח. נסו שוב.',
			'household.full' => 'החשבון המשותף מלא.',
			'household.inHousehold' => 'אתם כבר בחשבון משותף.',
			'household.notEligibleCode' => 'התוכנית של הבעלים כבר לא כוללת חשבון משותף.',
			'household.lapsed' => 'המנוי של הבעלים הסתיים; הפרימיום של החברים מושהה.',
			'homeWidgets.title' => 'ווידג\'טים למסך הבית',
			'homeWidgets.hint' => 'שפי, רשימת קניות ותפריט היום, ישר במסך הבית',
			'homeWidgets.intro' => 'הוסיפו ווידג\'טים של EasyPlate למסך הבית: לשאול את שפי, להוסיף לרשימת הקניות, לראות את הרשימה ואת תפריט היום בלי לפתוח את האפליקציה.',
			'homeWidgets.howToIos' => 'לחיצה ארוכה על מקום ריק במסך הבית, לחיצה על +, חיפוש EasyPlate ובחירת ווידג\'ט. אותם ווידג\'טים מתאימים גם למסך הנעילה.',
			'homeWidgets.howToAndroid' => 'לחיצה ארוכה על מקום ריק במסך הבית, בחירת "ווידג\'טים" ומציאת EasyPlate, או לחיצה על "הוספה למסך הבית" למטה.',
			'homeWidgets.addToHome' => 'הוספה למסך הבית',
			'homeWidgets.installed' => ({required Object count}) => '${count} במסך הבית',
			'homeWidgets.pinFailed' => 'המשגר לא הציע להוסיף את הווידג\'ט. הוסיפו אותו מרשימת הווידג\'טים של מסך הבית.',
			'homeWidgets.defaults' => 'ברירות מחדל לווידג\'טים חדשים',
			'homeWidgets.defaultsHint' => 'כל ווידג\'ט אפשר לשנות אחר כך מההגדרות שלו (לחיצה ארוכה על הווידג\'ט).',
			'homeWidgets.defaultList' => 'רשימת קניות',
			'homeWidgets.openList' => 'הרשימה הפתוחה',
			'homeWidgets.defaultPlan' => 'תפריט',
			'homeWidgets.firstPlan' => 'התפריט הראשון',
			'homeWidgets.noLists' => 'עדיין אין רשימת קניות',
			'homeWidgets.noPlans' => 'עדיין אין תפריט',
			'homeWidgets.followApp' => 'כמו האפליקציה',
			'homeWidgets.voiceOpen' => 'שפי נפתח בהאזנה',
			'homeWidgets.voiceOpenHint' => 'כפתור שפי מפעיל את המיקרופון מיד',
			'homeWidgets.widgetAssistant' => 'לשאול את שפי',
			'homeWidgets.widgetAssistantHint' => 'כפתור שפותח את שפי, עם מיקרופון אם תרצו, ושאלות מהירות.',
			'homeWidgets.widgetGroceryAdd' => 'הוספה מהירה לרשימה',
			'homeWidgets.widgetGroceryAddHint' => 'מקלידים או מכתיבים פריט ישר לרשימה שבחרתם.',
			'homeWidgets.widgetGroceryList' => 'רשימת קניות',
			'homeWidgets.widgetGroceryListHint' => 'מה שנשאר לקנות; מסמנים פריטים מהווידג\'ט.',
			'homeWidgets.widgetTodayMenu' => 'התפריט של היום',
			'homeWidgets.widgetTodayMenuHint' => 'הארוחות של היום מתפריט שבחרתם, כל יום.',
			'homeWidgets.askShefi' => 'לשאול את שפי',
			'homeWidgets.tapToAsk' => 'מה מבשלים?',
			'homeWidgets.speak' => 'לדבר',
			'homeWidgets.quickAdd' => 'הוספה מהירה',
			'homeWidgets.addItem' => 'הוספת פריט',
			'homeWidgets.itemHint' => 'מה לקנות?',
			'homeWidgets.add' => 'הוספה',
			'homeWidgets.todayMenu' => 'התפריט של היום',
			'homeWidgets.today' => 'היום',
			'homeWidgets.noMeals' => 'אין ארוחות מתוכננות להיום',
			'homeWidgets.noPlan' => 'עדיין אין תפריט',
			'homeWidgets.emptyList' => 'הרשימה ריקה',
			'homeWidgets.allDone' => 'הכול נקנה',
			'homeWidgets.remainingNative' => '{n} נשארו לקנות',
			'homeWidgets.signIn' => 'התחברו ל-EasyPlate כדי לראות את הרשימות',
			'homeWidgets.openApp' => 'פתיחת EasyPlate',
			'homeWidgets.showChecked' => 'להציג גם פריטים שסומנו',
			'homeWidgets.pendingSync' => 'יסונכרן כשהאפליקציה תיפתח',
			'homeWidgets.configTitle' => 'הגדרות הווידג\'ט',
			'homeWidgets.prompt1' => 'מה לבשל היום?',
			'homeWidgets.prompt2' => 'מה חסר ברשימה?',
			'homeWidgets.prompt3' => 'תכנן לי את השבוע',
			'homeWidgets.demo1' => 'חלב',
			'homeWidgets.demo2' => 'לחם',
			'homeWidgets.demo3' => 'ביצים',
			'feature.comingSoon' => 'בקרוב',
			'feature.comingSoonMessage' => 'הפיצ׳ר הזה יגיע בקרוב',
			'feature.maintenance' => 'בתחזוקה',
			'feature.maintenanceMessage' => 'הפיצ׳ר הזה בתחזוקה ולא זמין כרגע. נחזור בקרוב',
			'feature.unavailable' => 'הפיצ׳ר הזה לא זמין כרגע',
			'feature.premiumOnly' => 'לפרימיום',
			'feature.premiumOnlyMessage' => 'הפיצ׳ר הזה זמין למנויי פרימיום',
			'feature.premiumOnlyTitle' => 'לפרימיום בלבד',
			'feature.premiumOnlyFor' => ({required Object name}) => 'האפשרות "${name}" פתוחה רק למשתמשי פרימיום',
			'feature.goPremium' => 'עבור לפרימיום',
			'featureName.books' => 'ספרי מתכונים',
			'featureName.mealPlans' => 'תפריטים',
			'featureName.groceryLists' => 'רשימות קניות',
			'featureName.community' => 'קהילה',
			'featureName.ingestText' => 'הוספת מתכון מטקסט',
			'featureName.ingestWebSearch' => 'חיפוש מתכון ברשת',
			'featureName.ingestLink' => 'הוספת מתכון מקישור',
			'featureName.ingestSocialVideo' => 'הוספת מתכון מסרטון',
			'featureName.ingestAiRequest' => 'בקשת מתכון מה-AI',
			'featureName.ingestFile' => 'הוספת מתכון מקובץ',
			'featureName.ingestAutoChannel' => 'בחירת קטגוריה אוטומטית בהוספת מתכון',
			'featureName.ingestPasteAutoRun' => 'ניתוח אוטומטי של קישור שהודבק',
			'featureName.ingestRecent' => 'חיפושים אחרונים בהוספת מתכון',
			'featureName.ingestVoice' => 'הקלדה בקול בהוספת מתכון',
			'featureName.saveToBookPrompt' => 'הצעה להוסיף לספר אחרי שמירה',
			'featureName.clipboardLinkPrompt' => 'הצעה להוסיף קישור מהלוח',
			'featureName.ingestPhoto' => 'הוספת מתכון מתמונה',
			'featureName.reviewStickySave' => 'כפתור שמירה קבוע בסקירה',
			'featureName.bulkImport' => 'ייבוא כמה מתכונים יחד',
			'featureName.recipeQuickMenu' => 'תפריט מהיר בלחיצה ארוכה',
			'featureName.undoInsteadOfConfirm' => 'ביטול במקום אישור',
			'featureName.rememberLastChoices' => 'זכירת הבחירה האחרונה',
			'featureName.recentCooked' => 'בישלת לאחרונה / הכי מבושלים',
			'featureName.planAutofill' => 'מלא לי את השבוע',
			'featureName.planCopyWeek' => 'העתקת השבוע הקודם',
			'featureName.groceryVoiceAdd' => 'הוספה בקול לרשימת קניות',
			'featureName.groceryAisleSort' => 'סידור לפי מחלקות בסופר',
			'featureName.groceryCheckAll' => 'קניתי הכל',
			'featureName.textSize' => 'גודל טקסט',
			'featureName.cookVoiceNext' => '"הבא" בקול במצב בישול',
			'featureName.shareIn' => 'שיתוף מאפליקציה אחרת',
			'featureName.saveWithAi' => 'שמירה עם AI',
			'featureName.cookMode' => 'מצב בישול',
			'featureName.cookTimers' => 'טיימרים בבישול',
			'featureName.nutrition' => 'ערכים תזונתיים',
			'featureName.recipeImageAi' => 'יצירת תמונה ב-AI',
			'featureName.recipeImageSearch' => 'חיפוש תמונה בגוגל',
			'featureName.groceryFromRecipe' => 'רשימת קניות ממתכון',
			'featureName.sharedRecipes' => 'מתכונים משותפים',
			'featureName.forum' => 'פורום',
			'featureName.likes' => 'לייקים',
			'featureName.shareRecipes' => 'שיתוף מתכונים',
			'featureName.shareBooks' => 'שיתוף ספרים',
			'featureName.sharePlans' => 'שיתוף תפריטים',
			'featureName.shareGroceryLists' => 'שיתוף רשימות קניות',
			'featureName.shareCodes' => 'שיתוף בקוד',
			'featureName.households' => 'משק בית',
			'featureName.priceBook' => 'ספר מחירים',
			'featureName.receiptScan' => 'סריקת קבלה',
			'featureName.groceryCost' => 'עלות משוערת',
			'featureName.shoppingReminder' => 'תזכורת קניות',
			'featureName.multiShoppingDays' => 'כמה ימי קניות',
			'featureName.assistant' => 'שפי (העוזר החכם)',
			'featureName.notifications' => 'התראות',
			'featureName.pushReplyMyPost' => 'תגובה לפוסט שלי',
			'featureName.pushReplyThread' => 'תגובה בשרשור',
			'featureName.pushShareInvite' => 'הזמנה לשיתוף',
			'featureName.pushSharedUpdate' => 'עדכון במתכון משותף',
			'featureName.pushAdminReply' => 'תשובה מהתמיכה',
			'featureName.pushAnnouncements' => 'הודעות יזומות',
			'featureName.premium' => 'פרימיום',
			'featureName.contentTranslation' => 'תרגום תוכן',
			'featureName.theming' => 'מראה',
			'featureName.walkthrough' => 'סיור מודרך',
			'featureName.tutorialBook' => 'ספר הדרכה',
			'featureName.feedback' => 'משוב',
			'featureName.assistantScoped' => 'שפי בתוך פריט',
			'featureName.assistantVoice' => 'דיבור עם שפי',
			'featureName.singleSession' => 'מכשיר אחד לחשבון',
			'featureName.phoneOptional' => 'הרשמה בלי טלפון (Google/Apple)',
			'featureName.homeWidgets' => 'ווידג\'טים למסך הבית',
			'featureName.wakeWord' => 'היי שפי',
			'featureName.voiceAssistants' => 'שפי דרך Siri ו-Gemini',
			'featureName.shefiLauncher' => 'אייקון שפי',
			'featureName.whatsNew' => 'מה חדש',
			'featureName.supportChat' => 'צ\'אט תמיכה',
			'featureName.storeReview' => 'בקשת דירוג בחנות',
			'featureName.quickActions' => 'קיצורי דרך באייקון',
			'featureName.webCheckout' => 'רכישה באתר',
			'featureName.socialVideoPhoto' => 'תמונה מסרטון',
			'featureName.recipeSourceLink' => 'קישור למתכון המקורי',
			'featureName.deleteRecipe' => 'מחיקת מתכון',
			'featureName.ingredientSections' => 'כותרות לקבוצות מצרכים',
			'featureName.recipeSuggestions' => 'הצעות מתכונים לפי העדפות',
			'featureName.webCheckoutIl' => 'רכישה באתר (ישראל)',
			'featureName.webCheckoutIntl' => 'רכישה באתר (חו"ל)',
			'featureName.whatsappBot' => 'בוט וואטסאפ לרשימת קניות',
			'featureName.profanityFilter' => 'סינון קללות בקהילה',
			'featureName.rateApp' => 'כפתור דירוג בחנות',
			'featureName.paywallFirstRun' => 'מסך פרימיום אחרי ההרשמה',
			'featureName.paywallMoments' => 'הצעת פרימיום ברגעים טובים',
			'featureName.paywallOnQuota' => 'הצעת פרימיום כשהמכסה נגמרת',
			'featureName.trialNudges' => 'תזכורות לניסיון פרימיום',
			'featureName.notificationActions' => 'פעולה בלחיצה על הודעה',
			'featureName.bookCookMode' => 'כפתור בישול בספר',
			'featureName.cookTimerRange' => 'בחירת זמן טיימר מטווח',
			'featureName.cookVoiceReadStep' => 'הקראת השלב במעבר',
			'featureName.mostCookedList' => 'רשימת המתכונים שבישלתם הכי הרבה',
			'featureName.recipeViewModes' => 'בחירת תצוגת מתכונים',
			'featureName.recipeReorder' => 'סידור מתכונים בגרירה',
			'featureName.bookReorder' => 'סידור ספרים בגרירה',
			'adminConfig.intro' => 'כל ערך כאן הוא ה-Remote Config של Firebase. שינוי מתפרסם מיד לכל המשתמשים (ערכי ברירת המחדל; תנאים בקונסול נשארים כפי שהם).',
			'adminConfig.loadFailed' => 'לא הצלחנו לטעון את התצורה',
			'adminConfig.saveFailed' => 'הפרסום נכשל. בדקו את הערך ונסו שוב',
			'adminConfig.platformBoth' => 'שתיהן',
			'adminConfig.platformFollows' => 'כמו שתיהן',
			'adminConfig.platformHint' => '"שתיהן" קובע את הערך לשתי החנויות ומבטל ערכים נפרדים. Android או iOS לבד משנה רק את החנות הזו. נקרא גם בגרסאות שכבר בחנויות.',
			'adminConfig.minVersionTitle' => 'לחייב עדכון?',
			'adminConfig.minVersionBody' => ({required Object value, required Object current}) => 'גרסה מינימלית ${value} גבוהה מהגרסה שמותקנת כאן (${current}). כל מכשיר עם גרסה נמוכה ממנה, כולל זה, יקבל מסך עדכון בלי אפשרות לדלג. ודאו שהגרסה הזו כבר בחנויות.',
			'adminConfig.minVersionConfirm' => 'לחייב עדכון',
			'adminConfig.saved' => ({required Object name}) => '״${name}״ פורסם',
			'adminConfig.count' => ({required Object n}) => '${n} הגדרות',
			'adminConfig.searchAll' => 'חיפוש בכל ההגדרות',
			'adminConfig.searchIn' => ({required Object section}) => 'חיפוש ב${section}',
			'adminConfig.noResults' => ({required Object query}) => 'אין הגדרה שמתאימה ל״${query}״',
			'adminConfig.filterAll' => 'הכל',
			'adminConfig.clearSearch' => 'ניקוי החיפוש',
			'adminConfig.noFlagsInState' => 'אין פיצ׳רים במצב הזה',
			'adminConfig.groups.features' => 'פיצ׳רים',
			'adminConfig.groups.adsQuotas' => 'פרסומות ומכסות',
			'adminConfig.groups.sharing' => 'שיתוף בחשבון חינמי',
			'adminConfig.groups.voice' => 'הקול של שפי',
			'adminConfig.groups.versions' => 'גרסאות וסביבה',
			'adminConfig.groups.gemini' => 'שרת ה-AI (דורש deploy)',
			'adminConfig.groups.other' => 'אחר',
			'adminConfig.flag.hidden' => 'לא מוצג',
			'adminConfig.flag.comingSoon' => 'בקרוב',
			'adminConfig.flag.everyone' => 'חינמי',
			'adminConfig.flag.premium' => 'פרימיום',
			'adminConfig.flag.maintenance' => 'תחזוקה',
			'adminConfig.labels.ads_enabled' => 'פרסומות פעילות',
			_ => null,
		} ?? switch (path) {
			'adminConfig.labels.ads_fail_open' => 'פתיחה כשאין סרטון',
			'adminConfig.labels.ads_feed_interval' => 'מרווח מודעות בפיד',
			'adminConfig.labels.quota_shared_free' => 'מתכונים משותפים חינם ביום',
			'adminConfig.labels.quota_shared_rewarded' => 'מתכונים משותפים אחרי סרטון',
			'adminConfig.labels.quota_ai_rewarded' => 'חילוצי AI אחרי סרטון ביום',
			'adminConfig.labels.quota_ai_rewarded_weekly' => 'חילוצי AI בשבוע לחינמי',
			'adminConfig.labels.share_free_recipes_weekly' => 'שיתופי מתכון בשבוע',
			'adminConfig.labels.share_free_books_total' => 'ספרים משותפים בו-זמנית',
			'adminConfig.labels.share_free_plans_total' => 'תפריטים משותפים בו-זמנית',
			'adminConfig.labels.share_free_lists_total' => 'רשימות קניות משותפות בו-זמנית',
			'adminConfig.labels.tts_cloud_enabled' => 'קול ענן (Google)',
			'adminConfig.labels.tts_voice_he' => 'קול בעברית',
			'adminConfig.labels.tts_voice_en' => 'קול באנגלית',
			'adminConfig.labels.tts_voice_ar' => 'קול בערבית',
			'adminConfig.labels.tts_voice_fr' => 'קול בצרפתית',
			'adminConfig.labels.tts_voice_ru' => 'קול ברוסית',
			'adminConfig.labels.isProd' => 'גרסת פרודקשן',
			'adminConfig.labels.minimumVersion' => 'גרסה מינימלית',
			'adminConfig.labels.latestVersion' => 'גרסה אחרונה',
			'adminConfig.labels.iosAppStoreId' => 'מזהה App Store',
			'adminConfig.labels.gemini_minInstances' => 'מינימום שרתים',
			'adminConfig.labels.gemini_maxInstances' => 'מקסימום שרתים',
			'adminConfig.labels.gemini_timeoutSeconds' => 'זמן קצוב לקריאה (שניות)',
			'adminConfig.labels.session_days' => 'ימי התחברות למכשיר',
			'adminConfig.labels.app_check_mode' => 'App Check בפונקציות בתשלום',
			'adminConfig.labels.presence_heartbeat_seconds' => 'דיווח נוכחות (שניות)',
			'adminConfig.labels.session_exempt_phones' => 'מספרים פטורים ממכשיר אחד',
			'adminConfig.labels.support_phone' => 'מספר WhatsApp לתמיכה',
			'adminConfig.labels.support_email' => 'מייל תמיכה',
			'adminConfig.labels.admin_all_features' => 'להציג למנהל את כל הפיצ\'רים',
			'adminConfig.labels.quota_whatsapp_free_monthly' => 'מכסת וואטסאפ חודשית (חינמי)',
			'adminConfig.labels.quota_whatsapp_premium_monthly' => 'מכסת וואטסאפ חודשית (פרימיום)',
			'adminConfig.labels.paywall_headline_variant' => 'כותרת מסך הפרימיום (ניסוי 0/1/2)',
			'adminConfig.labels.paywall_first_run_timing' => 'מתי מסך הפרימיום הראשון (0 מיד, 1 אחרי מתכון)',
			'adminConfig.labels.upsell_recipe_moment' => 'הצעת פרימיום אחרי מתכון מספר',
			'adminConfig.labels.upsell_cooldown_days' => 'ימים בין הצעות פרימיום',
			'adminConfig.labels.paywall_social_proof' => 'שורת אמון במסך הפרימיום',
			'wakeWord.title' => 'היי שפי',
			'wakeWord.hint' => 'פותחים שיחה עם שפי בקול, בלי לגעת בטלפון',
			'wakeWord.intro' => 'אומרים "היי שפי" ושפי נפתח ומקשיב. אפשר גם להמשיך באותו משפט, ושפי יענה ישר.',
			'wakeWord.examples.0' => 'היי שפי',
			'wakeWord.examples.1' => 'היי שפי, מה לבשל היום?',
			'wakeWord.examples.2' => 'היי שפי, תוסיף חלב לרשימת הקניות',
			'wakeWord.examples.3' => 'היי שפי, תפעיל טיימר לעשר דקות',
			'wakeWord.enable' => 'להקשיב ל"היי שפי"',
			'wakeWord.enableHint' => 'המיקרופון פתוח לזיהוי מילות ההפעלה בלבד. שום הקלטה לא נשמרת.',
			'wakeWord.closedTitle' => 'כשהאפליקציה סגורה',
			'wakeWord.background' => 'גם כשהאפליקציה סגורה',
			'wakeWord.backgroundHint' => 'ממשיכים להקשיב ברקע עם התראה קבועה, והמיקרופון מסומן כפעיל. הזיהוי נעשה בטלפון וצורך מעט סוללה. ההאזנה נעצרת כשהמסך כבוי, ואחרי הפעלה מחדש של הטלפון צריך לפתוח את האפליקציה פעם אחת.',
			'wakeWord.openDirectly' => 'פתיחה ישירה מהרקע',
			'wakeWord.openDirectlyHint' => 'בלי ההרשאה "הצגה מעל אפליקציות אחרות" שפי יופיע כהתראה שצריך ללחוץ עליה. לחצו כדי לאשר.',
			'wakeWord.openDirectlyGranted' => 'מאושר: שפי נפתח מיד, גם מתוך אפליקציה אחרת',
			'wakeWord.siriBody' => 'ב-iOS אפליקציה סגורה לא יכולה להקשיב למיקרופון. כשהאפליקציה סגורה, פשוט אומרים לסירי:',
			'wakeWord.siriPhrases.0' => 'היי סירי, היי שפי',
			'wakeWord.siriPhrases.1' => 'היי סירי, לדבר עם שפי ב-Easy Plate',
			'wakeWord.privacyAndroid' => 'באנדרואיד "היי שפי" מזוהה בתוך הטלפון על ידי מודל קטן, בלי אינטרנט: עד שהוא נשמע, שום שמע לא יוצא מהמכשיר. רק הבקשה שאומרים אחריו עוברת לזיהוי הדיבור של Google. EasyPlate לא מקליטה ולא שומרת שמע.',
			'wakeWord.privacyIos' => 'הזיהוי נעשה במכשיר כשהוא תומך בכך, אחרת בשירות הזיהוי של Apple. EasyPlate לא מקליטה ולא שומרת שמע.',
			'wakeWord.permissionTitle' => 'צריך את המיקרופון',
			'wakeWord.permissionDenied' => 'כדי לשמוע "היי שפי" צריך לאשר גישה למיקרופון (וב-iOS גם לזיהוי דיבור).',
			'wakeWord.toggleFailed' => 'לא הצלחנו לשנות את "היי שפי" כרגע. נסו שוב.',
			'wakeWord.openSettings' => 'פתיחת ההגדרות',
			'wakeWord.notificationTitle' => 'שפי מקשיב',
			'wakeWord.notificationBody' => 'אמרו "היי שפי" כדי להתחיל שיחה',
			'wakeWord.notificationStop' => 'להפסיק',
			'wakeWord.heardTitle' => 'שפי כאן',
			'wakeWord.heardBody' => 'הקישו כדי לדבר עם שפי',
			'wakeWord.channelListening' => 'האזנה ל"היי שפי"',
			'wakeWord.channelHeard' => 'שפי שמע אתכם',
			'wakeWord.overlayListening' => 'שפי מקשיב…',
			'wakeWord.overlayThinking' => 'שפי חושב…',
			'wakeWord.overlayNoSpeech' => 'לא שמעתי. נסו שוב.',
			'wakeWord.overlayHint' => 'כתבו לשפי…',
			'wakeWord.overlayTapToTalk' => 'הקישו על המיקרופון או כתבו',
			'voiceAssistants.title' => 'שפי דרך Siri ו-Gemini',
			'voiceAssistants.intro' => 'אפשר לבקש משפי דברים דרך העוזר של הטלפון, גם ברכב, בלי לפתוח את האפליקציה. שפי עושה את הפעולה והעוזר מקריא את התשובה.',
			'voiceAssistants.iosHow' => 'אומרים "היי סירי, היי שפי". סירי שואלת מה לבקש, ואז אומרים את הבקשה. עובד גם ב-CarPlay בלחיצה על כפתור המיקרופון בהגה.',
			'voiceAssistants.iosExamples.0' => 'תוסיף חלב וביצים לרשימת הקניות',
			'voiceAssistants.iosExamples.1' => 'מה בתפריט היום?',
			'voiceAssistants.iosExamples.2' => 'מה נשאר לקנות?',
			'voiceAssistants.iosExamples.3' => 'כמה זמן מבשלים אורז?',
			'voiceAssistants.androidHow' => 'באנדרואיד, דרך Gemini: אומרים "פתח את Easy Plate" (או לוחצים על האייקון "שפי"), ושפי נפתח מוכן להקשיב. המיקרופון של EasyPlate סגור עד אז.',
			'voiceAssistants.limits' => 'בקול אי אפשר למחוק, לייבא מקישור או לפתוח מסכים. את אלה עושים באפליקציה.',
			'voiceAssistants.signedOut' => 'כדי לדבר עם שפי צריך קודם להתחבר לאפליקציית EasyPlate.',
			'voiceAssistants.empty' => 'לא שמעתי בקשה. נסו שוב.',
			'voiceAssistants.premiumOnly' => 'שפי זמין לחשבון פרימיום. אפשר לשדרג באפליקציה EasyPlate.',
			'voiceAssistants.unavailable' => 'שפי לא זמין כרגע.',
			'voiceAssistants.failed' => 'שפי לא הצליח לענות כרגע. נסו שוב בעוד רגע.',
			'voiceAssistants.goodbye' => 'בשמחה! אני כאן כשתצטרכו.',
			'voiceAssistants.geminiOpensShefi' => 'פתיחה דרך Gemini נכנסת לשפי',
			'voiceAssistants.geminiOpensShefiHint' => 'אומרים ל-Gemini "פתח את Easy Plate", והאפליקציה נפתחת ישר בשיחה עם שפי, מוכן להקשיב. המיקרופון של EasyPlate לא פתוח לפני כן. פתיחה רגילה מהאייקון נשארת למסך הבית.',
			'voiceAssistants.geminiPanel' => 'כחלון צף',
			'voiceAssistants.geminiPanelHint' => 'שפי נפתח כחלון צף בתחתית המסך, מעל מה שהיה פתוח, ולא כאפליקציה. לחיצה מחוץ לחלון מחזירה אותך למה שהיית בו.',
			'adminUser.open' => 'פרטים מלאים',
			'adminUser.tabOverview' => 'סקירה',
			'adminUser.tabActivity' => 'פעילות',
			'adminUser.tabContent' => 'תוכן',
			'adminUser.tabPublished' => 'פרסומים',
			'adminUser.tabMore' => 'עוד',
			'adminUser.loading' => 'אוסף את כל המידע…',
			'adminUser.failed' => 'לא הצלחנו לטעון את המשתמש',
			'adminUser.partial' => ({required Object names}) => 'חלק מהמידע לא נטען: ${names}',
			'adminUser.copyUid' => 'העתקת uid',
			'adminUser.copied' => 'הועתק',
			'adminUser.online' => 'מחובר עכשיו',
			'adminUser.blocked' => 'חסום',
			'adminUser.household' => 'משק בית',
			'adminUser.profile' => 'פרופיל',
			'adminUser.email' => 'מייל',
			'adminUser.phone' => 'טלפון',
			'adminUser.uid' => 'uid',
			'adminUser.permission' => 'הרשאה',
			'adminUser.permissionAdmin' => 'מנהל',
			'adminUser.permissionUser' => 'משתמש',
			'adminUser.permissionHint' => 'מנהל וסופר-משתמש ניתנים מתפריט הפעולות בטאב החשבונות; לא על החשבון שלך',
			'adminUser.joined' => 'הצטרף',
			'adminUser.lastSeen' => 'נראה לאחרונה',
			'adminUser.device' => 'מכשיר',
			'adminUser.version' => 'גרסה',
			'adminUser.language' => 'שפה',
			'adminUser.shoppingDay' => 'יום קניות',
			'adminUser.diet' => 'העדפות תזונה',
			'adminUser.plan' => 'מנוי',
			'adminUser.planSource' => 'מקור',
			'adminUser.planUntil' => 'בתוקף עד',
			'adminUser.planLocked' => 'נעול ידנית',
			'adminUser.none' => 'אין',
			'adminUser.session' => 'חיבור למכשיר',
			'adminUser.sessionSince' => 'מחובר מאז',
			'adminUser.sessionUntil' => 'עד',
			'adminUser.noSession' => 'אין חיבור פעיל',
			'adminUser.householdTitle' => 'משק בית',
			'adminUser.householdMembers' => ({required Object count}) => '${count} חברים',
			'adminUser.householdOwner' => 'בעלים',
			'adminUser.statusMessage' => 'הודעת החסימה',
			'adminUser.ai' => 'שימוש ב-AI',
			'adminUser.aiCalls' => ({required Object count}) => '${count} קריאות',
			'adminUser.aiTokens' => ({required Object count}) => '${count} טוקנים',
			'adminUser.aiLast' => 'קריאה אחרונה',
			'adminUser.today' => 'שימוש היום',
			'adminUser.todayEmpty' => 'אין שימוש היום',
			'adminUser.counts' => 'סיכום',
			'adminUser.all' => 'הכל',
			'adminUser.noActivity' => 'אין פעילות להצגה',
			'adminUser.noItems' => 'אין פריטים',
			'adminUser.items' => ({required Object count}) => '${count} פריטים',
			'adminUser.groups.content' => 'תוכן',
			'adminUser.groups.community' => 'קהילה',
			'adminUser.groups.ai' => 'AI',
			'adminUser.groups.money' => 'רכישות',
			'adminUser.groups.sharing' => 'שיתופים',
			'adminUser.groups.support' => 'פניות והתראות',
			'adminUser.kinds.joined' => 'הצטרף לאפליקציה',
			'adminUser.kinds.seen' => 'נראה לאחרונה',
			'adminUser.kinds.recipe' => 'מתכון',
			'adminUser.kinds.book' => 'ספר מתכונים',
			'adminUser.kinds.mealPlan' => 'תפריט',
			'adminUser.kinds.groceryList' => 'רשימת קניות',
			'adminUser.kinds.receipt' => 'קבלה',
			'adminUser.kinds.forumPost' => 'פוסט בפורום',
			'adminUser.kinds.forumReply' => 'תגובה בפורום',
			'adminUser.kinds.sharedRecipe' => 'מתכון משותף לקהילה',
			'adminUser.kinds.feedback' => 'פנייה',
			'adminUser.kinds.aiCall' => 'קריאת AI',
			'adminUser.kinds.purchase' => 'אירוע רכישה',
			'adminUser.kinds.shareCode' => 'קוד שיתוף',
			'adminUser.kinds.inviteSent' => 'הזמנה שנשלחה',
			'adminUser.kinds.inviteReceived' => 'הזמנה שהתקבלה',
			'adminUser.kinds.notification' => 'התראה',
			'adminUser.kinds.sharedByMe' => 'שיתף פריט',
			'adminUser.collections.recipes' => 'מתכונים',
			'adminUser.collections.books' => 'ספרי מתכונים',
			'adminUser.collections.meal_plans' => 'תפריטים',
			'adminUser.collections.grocery_lists' => 'רשימות קניות',
			'adminUser.collections.receipts' => 'קבלות',
			'adminUser.collections.price_records' => 'רשומות מחיר',
			'adminUser.sections.forumPosts' => 'פוסטים בפורום',
			'adminUser.sections.forumReplies' => 'תגובות בפורום',
			'adminUser.sections.sharedRecipes' => 'מתכונים ששיתף לקהילה',
			'adminUser.sections.likesNote' => 'לייקים שנתן לא נשמרים לפי משתמש, ולכן לא מוצגים.',
			'adminUser.sections.shareCodes' => 'קודי שיתוף',
			'adminUser.sections.invitesSent' => 'הזמנות שנשלחו',
			'adminUser.sections.invitesReceived' => 'הזמנות שהתקבלו',
			'adminUser.sections.collabs' => 'פריטים משותפים',
			'adminUser.sections.feedback' => 'פניות',
			'adminUser.sections.notifications' => 'התראות שקיבל',
			'adminUser.sections.purchases' => 'אירועי רכישה',
			'adminUser.sections.aiCalls' => 'קריאות AI אחרונות',
			'adminUser.likes' => ({required Object count}) => '${count} לייקים',
			'adminUser.replies' => ({required Object count}) => '${count} תגובות',
			'adminUser.householdData' => 'התוכן נשמר במשק הבית המשותף',
			'adminUser.actions' => 'פעולות',
			'adminUser.tabShares' => 'שיתופים',
			'adminUser.shares.sharedByMe' => 'שיתף עם אחרים',
			'adminUser.shares.sharedWithMe' => 'שותפו איתו',
			'adminUser.shares.from' => ({required Object name}) => 'מאת: ${name}',
			'adminUser.shares.nobodyYet' => 'עוד אף אחד לא הצטרף',
			'adminUser.shares.roleOwner' => 'בעלים',
			'adminUser.shares.roleEditor' => 'עורך',
			'adminUser.shares.roleViewer' => 'צופה',
			'adminUser.shares.kindRecipe' => 'מתכון',
			'adminUser.shares.kindBook' => 'ספר מתכונים',
			'adminUser.shares.kindMealPlan' => 'תפריט',
			'adminUser.shares.kindGroceryList' => 'רשימת קניות',
			'adminUser.shares.kindHousehold' => 'משק בית',
			'adminUser.shares.withNames' => ({required Object names}) => 'עם: ${names}',
			'adminUser.permissionSuperuser' => 'סופר-משתמש',
			'quickActions.shefi' => 'דבר עם שפי',
			'quickActions.groceryAdd' => 'הוספה לרשימת קניות',
			'quickActions.receipt' => 'הוספת קבלה',
			'quickActions.support' => 'פנייה לתמיכה',
			'countries.IL' => 'ישראל',
			'countries.US' => 'ארצות הברית',
			'countries.CA' => 'קנדה',
			'countries.GB' => 'בריטניה',
			'countries.FR' => 'צרפת',
			'countries.RU' => 'רוסיה',
			'countries.UA' => 'אוקראינה',
			'countries.DE' => 'גרמניה',
			'countries.ES' => 'ספרד',
			'countries.IT' => 'איטליה',
			'countries.NL' => 'הולנד',
			'countries.BE' => 'בלגיה',
			'countries.CH' => 'שווייץ',
			'countries.AE' => 'איחוד האמירויות',
			'countries.PS' => 'הרשות הפלסטינית',
			'countries.JO' => 'ירדן',
			'countries.EG' => 'מצרים',
			'countries.MA' => 'מרוקו',
			'countries.ET' => 'אתיופיה',
			'countries.AU' => 'אוסטרליה',
			'countries.BR' => 'ברזיל',
			'whatsappBot.title' => 'חיבור לוואטסאפ',
			'whatsappBot.hint' => 'הוספת מצרכים לרשימת הקניות בהודעת וואטסאפ',
			'whatsappBot.connected' => 'וואטסאפ מחובר',
			'whatsappBot.notConnected' => 'וואטסאפ לא מחובר',
			'whatsappBot.intro' => 'כתבו לבוט של EasyPlate בוואטסאפ מה לקנות — "חלב, 2 כיכרות לחם ושמן זית" — והמצרכים נכנסים לרשימת הקניות שלכם.',
			'whatsappBot.howTitle' => 'איך מחברים',
			'whatsappBot.step1' => 'לוחצים על "קבלת קוד חיבור" ומקבלים קוד בן 6 ספרות.',
			'whatsappBot.step2' => 'לוחצים על "שליחת הקוד בוואטסאפ" — נפתחת שיחה עם הבוט וההודעה כבר כתובה.',
			'whatsappBot.step3' => 'שולחים את ההודעה. המספר שממנו נשלחה מתחבר לחשבון.',
			'whatsappBot.getCode' => 'קבלת קוד חיבור',
			'whatsappBot.yourCode' => 'קוד החיבור שלך',
			'whatsappBot.validUntil' => ({required Object time}) => 'בתוקף עד ${time}',
			'whatsappBot.copy' => 'העתקה',
			'whatsappBot.copied' => 'הקוד הועתק',
			'whatsappBot.sendCode' => 'שליחת הקוד בוואטסאפ',
			'whatsappBot.codeMessage' => ({required Object code}) => 'קוד החיבור שלי ל-EasyPlate: ${code}',
			'whatsappBot.waiting' => 'אחרי השליחה המסך יתעדכן לבד.',
			'whatsappBot.newCode' => 'קוד חדש',
			'whatsappBot.linkedNumber' => 'מספר מחובר',
			'whatsappBot.usageTitle' => 'שימוש החודש',
			'whatsappBot.usage' => ({required Object used, required Object limit}) => '${used} מתוך ${limit} הודעות חודשיות נוצלו',
			'whatsappBot.premiumTag' => 'פרימיום',
			'whatsappBot.freeNote' => 'במסלול החינמי יש מכסה חודשית. הודעה בלי מצרכים לא נספרת.',
			'whatsappBot.quotaReached' => 'המכסה החודשית נוצלה. היא מתאפסת בתחילת החודש הבא, או בשדרוג לפרימיום.',
			'whatsappBot.upgrade' => 'שדרוג לפרימיום',
			'whatsappBot.targetList' => 'לאיזו רשימה להוסיף',
			'whatsappBot.targetAuto' => 'אוטומטי (הרשימה הראשית)',
			'whatsappBot.targetHint' => 'רשימות משותפות לא מופיעות כאן — הבוט מוסיף רק לרשימות שלך.',
			'whatsappBot.openChat' => 'פתיחת שיחה עם הבוט',
			'whatsappBot.unlink' => 'ניתוק המספר',
			'whatsappBot.unlinkConfirm' => 'לנתק את המספר מהבוט? הודעות ממנו כבר לא ייכנסו לרשימת הקניות. אפשר לחבר שוב מתי שרוצים.',
			'whatsappBot.unlinked' => 'המספר נותק',
			'whatsappBot.unavailable' => 'החיבור לוואטסאפ לא זמין כרגע.',
			'whatsappBot.listGone' => 'הרשימה הזו כבר לא קיימת או שאי אפשר לערוך אותה.',
			'whatsappBot.failed' => 'משהו השתבש. נסו שוב.',
			'whatsappBot.offline' => 'אין חיבור לאינטרנט. בדקו את החיבור ונסו שוב.',
			'whatsappBot.botNotReady' => 'הבוט עוד לא הוגדר. נסו שוב מאוחר יותר.',
			'whatsappBot.cannotOpen' => 'לא הצלחנו לפתוח את וואטסאפ. ודאו שהאפליקציה מותקנת.',
			'whatsappBot.retry' => 'ניסיון חוזר',
			_ => null,
		};
	}
}
