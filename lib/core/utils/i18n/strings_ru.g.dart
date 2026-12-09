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
class TranslationsRu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsRu _root = this; // ignore: unused_field

	@override 
	TranslationsRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRu(meta: meta ?? this.$meta);

	// Translations
	@override String get appName => 'Easy Plate';
	@override late final _Translations$common$ru common = _Translations$common$ru._(_root);
	@override late final _Translations$auth$ru auth = _Translations$auth$ru._(_root);
	@override late final _Translations$profile$ru profile = _Translations$profile$ru._(_root);
	@override late final _Translations$onboarding$ru onboarding = _Translations$onboarding$ru._(_root);
	@override late final _Translations$dietary$ru dietary = _Translations$dietary$ru._(_root);
	@override late final _Translations$allergens$ru allergens = _Translations$allergens$ru._(_root);
	@override late final _Translations$weekday$ru weekday = _Translations$weekday$ru._(_root);
	@override late final _Translations$settings$ru settings = _Translations$settings$ru._(_root);
	@override late final _Translations$notificationSettings$ru notificationSettings = _Translations$notificationSettings$ru._(_root);
	@override late final _Translations$shoppingReminder$ru shoppingReminder = _Translations$shoppingReminder$ru._(_root);
	@override late final _Translations$preferences$ru preferences = _Translations$preferences$ru._(_root);
	@override late final _Translations$more$ru more = _Translations$more$ru._(_root);
	@override late final _Translations$language$ru language = _Translations$language$ru._(_root);
	@override late final _Translations$books$ru books = _Translations$books$ru._(_root);
	@override late final _Translations$recipe$ru recipe = _Translations$recipe$ru._(_root);
	@override late final _Translations$cookMode$ru cookMode = _Translations$cookMode$ru._(_root);
	@override late final _Translations$nutrition$ru nutrition = _Translations$nutrition$ru._(_root);
	@override late final _Translations$community$ru community = _Translations$community$ru._(_root);
	@override late final _Translations$sharing$ru sharing = _Translations$sharing$ru._(_root);
	@override late final _Translations$notifications$ru notifications = _Translations$notifications$ru._(_root);
	@override late final _Translations$editor$ru editor = _Translations$editor$ru._(_root);
	@override late final _Translations$bulkImport$ru bulkImport = _Translations$bulkImport$ru._(_root);
	@override late final _Translations$clipboardPrompt$ru clipboardPrompt = _Translations$clipboardPrompt$ru._(_root);
	@override late final _Translations$ingestion$ru ingestion = _Translations$ingestion$ru._(_root);
	@override late final _Translations$mealPlanner$ru mealPlanner = _Translations$mealPlanner$ru._(_root);
	@override late final _Translations$groceryList$ru groceryList = _Translations$groceryList$ru._(_root);
	@override late final _Translations$receipt$ru receipt = _Translations$receipt$ru._(_root);
	@override late final _Translations$unit$ru unit = _Translations$unit$ru._(_root);
	@override late final _Translations$image$ru image = _Translations$image$ru._(_root);
	@override late final _Translations$nav$ru nav = _Translations$nav$ru._(_root);
	@override late final _Translations$update$ru update = _Translations$update$ru._(_root);
	@override late final _Translations$ads$ru ads = _Translations$ads$ru._(_root);
	@override late final _Translations$premium$ru premium = _Translations$premium$ru._(_root);
	@override late final _Translations$upsell$ru upsell = _Translations$upsell$ru._(_root);
	@override late final _Translations$walkthrough$ru walkthrough = _Translations$walkthrough$ru._(_root);
	@override late final _Translations$whatsNew$ru whatsNew = _Translations$whatsNew$ru._(_root);
	@override late final _Translations$feedback$ru feedback = _Translations$feedback$ru._(_root);
	@override late final _Translations$adminBilling$ru adminBilling = _Translations$adminBilling$ru._(_root);
	@override late final _Translations$adminDashboard$ru adminDashboard = _Translations$adminDashboard$ru._(_root);
	@override late final _Translations$assistant$ru assistant = _Translations$assistant$ru._(_root);
	@override late final _Translations$shareCode$ru shareCode = _Translations$shareCode$ru._(_root);
	@override late final _Translations$household$ru household = _Translations$household$ru._(_root);
	@override late final _Translations$homeWidgets$ru homeWidgets = _Translations$homeWidgets$ru._(_root);
	@override late final _Translations$feature$ru feature = _Translations$feature$ru._(_root);
	@override late final _Translations$featureName$ru featureName = _Translations$featureName$ru._(_root);
	@override late final _Translations$wakeWord$ru wakeWord = _Translations$wakeWord$ru._(_root);
	@override late final _Translations$voiceAssistants$ru voiceAssistants = _Translations$voiceAssistants$ru._(_root);
	@override late final _Translations$adminConfig$ru adminConfig = _Translations$adminConfig$ru._(_root);
	@override late final _Translations$quickActions$ru quickActions = _Translations$quickActions$ru._(_root);
	@override late final _Translations$countries$ru countries = _Translations$countries$ru._(_root);
	@override late final _Translations$whatsappBot$ru whatsappBot = _Translations$whatsappBot$ru._(_root);
}

// Path: common
class _Translations$common$ru extends Translations$common$he {
	_Translations$common$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get save => 'Сохранить';
	@override String get cancel => 'Отмена';
	@override String get ok => 'ОК';
	@override String get next => 'Далее';
	@override String get back => 'Назад';
	@override String get like => 'Нравится';
	@override String get increase => 'Увеличить';
	@override String get decrease => 'Уменьшить';
	@override String get filters => 'Фильтры';
	@override String get done => 'Готово';
	@override String get add => 'Добавить';
	@override String get edit => 'Изменить';
	@override String get delete => 'Удалить';
	@override String get search => 'Поиск';
	@override String get retry => 'Повторить';
	@override String get loading => 'Загрузка...';
	@override String get error => 'Произошла ошибка';
	@override String get or => 'или';
	@override String get missingInfo => '[нет данных]';
	@override String get networkError => 'Нет подключения к интернету';
	@override String get loadFailed => 'Не удалось загрузить. Проверьте подключение и попробуйте снова';
	@override String get landscapeHint => 'Удобнее в горизонтальном режиме';
	@override String get rotateLandscape => 'Повернуть';
	@override String get rotatePortrait => 'Вернуть портрет';
}

// Path: auth
class _Translations$auth$ru extends Translations$auth$he {
	_Translations$auth$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get welcome => 'Добро пожаловать в EasyPlate';
	@override String get subtitle => 'Войдите, чтобы сохранять рецепты';
	@override String get signIn => 'Вход';
	@override String get signUp => 'Регистрация';
	@override String get signOut => 'Выйти';
	@override String get email => 'Эл. почта';
	@override String get emailHint => 'name@example.com';
	@override String get password => 'Пароль';
	@override String get passwordHint => 'Минимум 6 символов';
	@override String get continueWithGoogle => 'Войти через Google';
	@override String get continueWithPhone => 'Войти по телефону';
	@override String get continueWithEmail => 'Войти по почте';
	@override String get phoneNumber => 'Номер телефона';
	@override String get phoneHint => '0501234567';
	@override String get countryCode => 'Код';
	@override String get countrySearch => 'Поиск страны или кода';
	@override String get countryNotFound => 'Страна не найдена';
	@override String get sendCode => 'Отправить код';
	@override String get smsCode => 'Код из SMS';
	@override String codeSentTo({required Object phone}) => 'Мы отправили код на ${phone}';
	@override String get verify => 'Подтвердить';
	@override String get resendCode => 'Отправить снова';
	@override String resendIn({required Object seconds}) => 'Отправить снова через ${seconds} с';
	@override String get forgotPassword => 'Забыли пароль';
	@override String get resetSent => 'Письмо для сброса отправлено';
	@override String get noAccount => 'Нет аккаунта? Зарегистрируйтесь';
	@override String get haveAccount => 'Есть аккаунт? Войдите';
	@override String get invalidEmail => 'Неверный адрес эл. почты';
	@override String get passwordTooShort => 'Пароль должен содержать минимум 6 символов';
	@override String get invalidPhone => 'Неверный номер телефона';
	@override String get phoneNeedsCountryCode => 'Укажите код страны, например +7 912 345 67 89';
	@override String get codeRequired => 'Введите полученный код';
	@override String get errorUnauthorized => 'Введённые данные неверны';
	@override String get errorNetwork => 'Нет подключения к интернету';
	@override String get errorUnknown => 'Не удалось войти, попробуйте снова';
	@override String get signOutTitle => 'Выйти?';
	@override String get signOutBody => 'Чтобы вернуться к рецептам, нужно будет войти снова.';
	@override String get errorOperationNotAllowed => 'Этот способ входа сейчас недоступен';
	@override String get errorTooManyRequests => 'Слишком много попыток. Повторите через несколько минут';
	@override String get errorInvalidPhone => 'Неверный номер телефона';
	@override String get errorEmailInUse => 'Эта почта уже зарегистрирована';
	@override String get verifyEmailTitle => 'Подтвердите почту';
	@override String verifyEmailBody({required Object email}) => 'Мы отправили ссылку на ${email}. Откройте её и вернитесь сюда.';
	@override String get resendEmail => 'Отправить ссылку снова';
	@override String get emailResent => 'Ссылка отправлена снова';
	@override String get checkVerification => 'Я подтвердил';
	@override String get stillNotVerified => 'Почта ещё не подтверждена';
	@override String get linkPhone => 'Подтвердить телефон';
	@override String get phoneLinked => 'Телефон подтверждён';
	@override String get phoneAlreadyUsed => 'Этот номер уже привязан к другому аккаунту';
	@override String get emailAlreadyLinked => 'К аккаунту уже привязана почта';
	@override String get addEmailPassword => 'Добавить почту и пароль';
	@override String get verified => 'Подтверждено';
	@override String get linkGoogle => 'Привязать аккаунт Google';
	@override String get googleLinked => 'Привязан';
	@override String get googleAlreadyUsed => 'Этот аккаунт Google уже привязан к другому пользователю';
	@override String get googleAlreadyLinked => 'Аккаунт Google уже привязан';
	@override String get phoneGateTitle => 'Подтвердите телефон';
	@override String get phoneGateBody => 'Каждый аккаунт подтверждается по телефону. Мы отправим вам код в SMS.';
	@override String get changeNumber => 'Изменить номер';
	@override String get signInTitle => 'Вход';
	@override String get phoneFirstHint => 'Впервые здесь? Продолжите с телефоном или Google.';
	@override String get errorAccountExistsDifferentCredential => 'Этот адрес уже принадлежит другому аккаунту. Войдите тем способом, которым регистрировались.';
	@override String get errorCredentialInUse => 'Эти данные уже принадлежат другому аккаунту';
	@override String get continueWithApple => 'Войти через Apple';
	@override String get linkApple => 'Привязать аккаунт Apple';
	@override String get appleLinked => 'Привязан';
	@override String get appleAlreadyUsed => 'Этот аккаунт Apple уже принадлежит другому пользователю';
	@override String get appleAlreadyLinked => 'Аккаунт Apple уже привязан';
	@override String get blockedTitle => 'Аккаунт заблокирован';
	@override String get blockedBody => 'Этот аккаунт заблокирован администратором приложения. За подробностями напишите нам с экрана поддержки.';
	@override String get phoneClaimedTitle => 'Этот номер принадлежит существующему аккаунту';
	@override String phoneClaimedBody({required Object phone}) => 'Номер ${phone} уже связан с другим аккаунтом EasyPlate. Чтобы попасть в тот аккаунт и к его рецептам, войдите так же, как раньше (Google, Apple или почта), и подтвердите номер там заново.';
	@override String get phoneClaimedSignIn => 'Войти в мой существующий аккаунт';
	@override String get phoneClaimedCreateNew => 'Всё равно создать новый аккаунт';
	@override String get phoneClaimedCreateNewConfirm => 'Для этого номера будет открыт новый пустой аккаунт. Существующий аккаунт останется как есть, но с этим номером в него больше не войти.';
	@override String get sessionOtherDeviceTitle => 'Вход выполнен на другом устройстве';
	@override String sessionOtherDeviceBody({required Object platform, required Object since}) => 'Этот аккаунт сейчас открыт на ${platform}${since}. Им можно пользоваться только на одном устройстве: выйдите там, затем нажмите «Повторить».';
	@override String sessionSince({required Object date}) => ' с ${date}';
	@override String get sessionExpiredTitle => 'Срок входа истёк';
	@override String get sessionExpiredBody => 'Вход действует до месяца. Войдите снова, чтобы продолжить.';
	@override String get sessionRetry => 'Повторить';
	@override String get platformIos => 'iPhone';
	@override String get platformAndroid => 'телефоне Android';
	@override String get platformOther => 'другом устройстве';
	@override String get sessionRequestRelease => 'Запросить отключение';
	@override String get sessionRequestSent => 'Мы отправили запрос подключённому устройству. Как только оно выйдет, вы войдёте здесь автоматически.';
	@override String get sessionRequestQueued => 'Не удалось отправить уведомление на другое устройство. Запрос появится там при следующем открытии приложения.';
	@override String get sessionRequestFailed => 'Не удалось отправить запрос. Попробуйте чуть позже.';
	@override String get sessionRequestDeclined => 'Другое устройство решило остаться в аккаунте.';
	@override String sessionRequestTakeover({required Object when}) => 'Если другое устройство не ответит, вы войдёте здесь ${when}, а оно выйдет из аккаунта.';
	@override String get sessionTakeover => 'Нет доступа к другому устройству – войти здесь';
	@override String get sessionTakeoverTitle => 'Вход на этом устройстве';
	@override String sessionTakeoverBody({required Object phone}) => 'Мы отправим новый код на ${phone}. После подтверждения аккаунт перейдёт на это устройство, а другое выйдет из аккаунта.';
	@override String get sessionTakeoverNoPhone => 'В аккаунте нет номера телефона, поэтому подтвердить здесь нельзя. Попросите выйти или напишите в поддержку.';
	@override String get sessionTakeoverFailed => 'Не удалось перенести аккаунт на это устройство. Попробуйте ещё раз.';
	@override String get reverifyTitle => 'Подтвердите телефон ещё раз';
	@override String reverifyBody({required Object phone}) => 'В целях безопасности подтвердите телефон ещё раз перед удалением аккаунта. Мы отправим новый код на ${phone}.';
	@override String get reverifyNoPhone => 'У этого аккаунта нет номера телефона, поэтому его нельзя подтвердить здесь. Чтобы удалить аккаунт, обратитесь в поддержку.';
	@override String socialTakeoverBody({required Object provider}) => 'Мы ещё раз подтвердим аккаунт через ${provider}. После подтверждения аккаунт перейдёт на это устройство, а другое выйдет из аккаунта.';
	@override String socialReverifyBody({required Object provider}) => 'В целях безопасности ещё раз подтвердите аккаунт через ${provider} перед удалением.';
	@override String socialReverifyButton({required Object provider}) => 'Подтвердить через ${provider}';
	@override String get sessionReleaseTitle => 'Другое устройство хочет войти';
	@override String sessionReleaseBody({required Object platform}) => 'Устройство (${platform}) хочет войти в ваш аккаунт. Выйти на этом устройстве?';
	@override String get sessionReleaseConfirm => 'Выйти здесь';
	@override String get sessionReleaseStay => 'Остаться';
	@override String get sessionReleasePushTitle => 'Запрос на отключение';
	@override String get sessionReleasePushBody => 'Другое устройство хочет войти в ваш аккаунт. Нажмите, чтобы решить.';
}

// Path: profile
class _Translations$profile$ru extends Translations$profile$he {
	_Translations$profile$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get setupTitle => 'Последние детали';
	@override String get setupSubtitle => 'Чтобы знать, как к вам обращаться';
	@override String get fullName => 'Полное имя';
	@override String get fullNameHint => 'Иван Иванов';
	@override String get fullNameRequired => 'Укажите полное имя';
	@override String get photo => 'Фото профиля';
	@override String get addPhoto => 'Добавить фото';
	@override String get phoneOptional => 'Телефон (необязательно)';
	@override String get emailOptional => 'Почта (необязательно)';
	@override String get save => 'Завершить регистрацию';
	@override String get saving => 'Сохранение...';
	@override String get saveFailed => 'Не удалось сохранить профиль';
	@override String get myProfile => 'Мой профиль';
}

// Path: onboarding
class _Translations$onboarding$ru extends Translations$onboarding$he {
	_Translations$onboarding$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get lookAndLanguage => 'Оформление и язык';
	@override String get welcomeTitle => 'Добро пожаловать в EasyPlate';
	@override String get welcomeSubtitle => 'Планируйте меню, готовьте и делайте покупки — всё в одном месте';
	@override String get shoppingDayTitle => 'Какой у вас день еженедельных покупок?';
	@override String get dietaryTitle => 'Каковы ваши пищевые предпочтения?';
	@override String get dietarySubtitle => 'Можно выбрать несколько';
	@override String get finish => 'Начнём';
	@override String get saveFailed => 'Не удалось сохранить ваш выбор. Проверьте подключение и попробуйте снова.';
}

// Path: dietary
class _Translations$dietary$ru extends Translations$dietary$he {
	_Translations$dietary$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get meat => 'Мясное';
	@override String get dairy => 'Молочное';
	@override String get vegetarian => 'Вегетарианское';
	@override String get vegan => 'Веганское';
	@override String get kosher => 'Кошерное';
	@override String get glutenFree => 'Без глютена';
	@override String get allergy => 'Аллергия';
}

// Path: allergens
class _Translations$allergens$ru extends Translations$allergens$he {
	_Translations$allergens$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Аллергены';
	@override String get avoid => 'Я избегаю:';
	@override String get pick => 'Отметить аллергены';
	@override String get contains => 'Содержит';
	@override String get mayContain => 'Может содержать';
	@override String get gluten => 'Глютен';
	@override String get milk => 'Молоко';
	@override String get eggs => 'Яйца';
	@override String get fish => 'Рыба';
	@override String get shellfish => 'Морепродукты';
	@override String get peanuts => 'Арахис';
	@override String get treeNuts => 'Орехи';
	@override String get sesame => 'Кунжут';
	@override String get soy => 'Соя';
}

// Path: weekday
class _Translations$weekday$ru extends Translations$weekday$he {
	_Translations$weekday$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get sunday => 'Воскресенье';
	@override String get monday => 'Понедельник';
	@override String get tuesday => 'Вторник';
	@override String get wednesday => 'Среда';
	@override String get thursday => 'Четверг';
	@override String get friday => 'Пятница';
	@override String get saturday => 'Суббота';
}

// Path: settings
class _Translations$settings$ru extends Translations$settings$he {
	_Translations$settings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки';
	@override String get dietaryPreferences => 'Пищевые предпочтения';
	@override String get shoppingDay => 'День покупок';
	@override String get shoppingDays => 'Дни покупок';
	@override String get shoppingDaysHint => 'Выберите один или несколько дней в неделю. Напоминания приходят перед каждым из них.';
	@override String get language => 'Язык';
	@override String get appearance => 'Оформление';
	@override String get themeSystem => 'Как в системе';
	@override String get themeLight => 'Светлая';
	@override String get themeDark => 'Тёмная';
	@override String get textSize => 'Размер текста';
	@override String get textSizeNormal => 'Обычный';
	@override String get textSizeLarge => 'Крупный';
	@override String get textSizeExtraLarge => 'Очень крупный';
	@override String get textSizePreview => 'Так будет выглядеть текст в приложении';
	@override String get soundEffects => 'Звуковые эффекты (перелистывание страниц)';
	@override String get fastPageTurn => 'Быстрое перелистывание';
	@override String get fastPageTurnHint => 'Переход из оглавления или быстрой навигации переворачивает одну страницу до цели. Выключите, чтобы листать все страницы по пути.';
	@override String get sharedAccess => 'Управление доступом';
	@override String get noSharedAccess => 'Вы ещё не делились книгами или списками';
	@override String get communityPrices => 'Средние цены сообщества';
	@override String get communityPricesHint => 'Если у вас нет своей цены на товар, показывать медианную цену, которой поделились другие';
	@override String get shoppingReminders => 'Напоминания о дне покупок';
	@override String get shoppingRemindersHint => 'Отправляются устройством по выбранному дню покупок';
	@override String get reminderTwoDaysBefore => 'За два дня (вечером)';
	@override String get reminderDayBefore => 'За день (вечером)';
	@override String get reminderSameDayMorning => 'В день покупок (утром)';
	@override String get reminderSameDayAfternoon => 'В день покупок (днём)';
	@override String get translatingContent => 'Переводим ваши рецепты и меню…';
	@override String translatedContent({required Object count}) => 'Переведено элементов: ${count}';
	@override String get translationPartialTitle => 'Перевод не завершён';
	@override String translationPartial({required Object count}) => '${count} элементов остались на своём языке. Попробуйте позже.';
	@override String get translationFailed => 'Не удалось перевести. Содержимое осталось на своём языке.';
	@override String get saveFailed => 'Не удалось сохранить изменение. Проверьте подключение и попробуйте снова.';
	@override String get account => 'Аккаунт';
	@override String get notifications => 'Уведомления';
	@override String get notificationsHint => 'Какие оповещения вы получаете и как';
	@override String get settingsHint => 'Аккаунт, уведомления, язык и оформление';
	@override String get dangerZone => 'Опасная зона';
	@override String get deleteAccount => 'Удалить аккаунт';
	@override String get deleteAccountHint => 'Безвозвратно удалить аккаунт и всё его содержимое';
	@override String get rateApp => 'Оцените нас в магазине';
	@override String get rateAppHint => 'Пара звёзд и доброе слово помогают другим найти нас';
	@override String get rateAppFailed => 'Не удалось открыть магазин. Попробуйте позже.';
	@override String get deleteAccountTitle => 'Удалить аккаунт навсегда?';
	@override String get deleteAccountBody => 'Ваш аккаунт, рецепты, книги, планы питания, списки покупок, чеки, фото, посты и ответы будут безвозвратно удалены с наших серверов и с этого устройства, восстановить их будет невозможно. То, чем вы делились, исчезнет и у тех, с кем вы делились. Активная подписка не отменяется автоматически: отмените её в App Store или Google Play.';
	@override String get deleteAccountConfirm => 'Удалить навсегда';
	@override String get deletingAccount => 'Удаляем аккаунт…';
	@override String get deleteAccountFailed => 'Не удалось удалить аккаунт. Попробуйте ещё раз или напишите на support@aieasyplate.app.';
	@override String get deleteAccountHousehold => 'Вы владелец общей семьи. Сначала закройте её на экране «Семья», затем попробуйте снова.';
}

// Path: notificationSettings
class _Translations$notificationSettings$ru extends Translations$notificationSettings$he {
	_Translations$notificationSettings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки уведомлений';
	@override String get push => 'Push-уведомления';
	@override String get pushHint => 'Оповещения на этом устройстве. Если выключено, на телефон ничего не приходит; входящие продолжают пополняться.';
	@override String get pushDenied => 'Уведомления EasyPlate заблокированы в настройках устройства. Разрешите их там, чтобы получать оповещения.';
	@override String get community => 'Сообщество';
	@override String get repliesOnMyPosts => 'Ответы на мои посты';
	@override String get repliesOnMyPostsHint => 'Кто-то ответил в обсуждении, которое вы открыли';
	@override String get repliesOnThreads => 'Ответы в обсуждениях, где я участвую';
	@override String get repliesOnThreadsHint => 'Новый ответ в обсуждении, где вы отвечали';
	@override String get sharing => 'Совместный доступ';
	@override String get shareInvites => 'Приглашения';
	@override String get shareInvitesHint => 'Кто-то поделился с вами рецептом, книгой или планом. Приглашение всегда приходит во входящие; здесь только оповещение.';
	@override String get sharedRecipeUpdates => 'Обновления сохранённых рецептов';
	@override String get sharedRecipeUpdatesHint => 'Автор изменил рецепт из сообщества, который вы сохранили';
	@override String get easyPlate => 'От EasyPlate';
	@override String get adminReplies => 'Ответы на мои обращения в поддержку';
	@override String get announcements => 'Объявления';
	@override String get announcementsHint => 'Новости и обновления от команды EasyPlate';
	@override String get inApp => 'Когда приложение открыто';
	@override String get foregroundPopups => 'Показывать оповещения всплывающей карточкой';
	@override String get foregroundPopupsHint => 'Уведомление, пришедшее пока вы в приложении, открывает небольшую карточку. Если выключено, оно попадает только во входящие.';
	@override String get reminders => 'Напоминания о покупках';
}

// Path: shoppingReminder
class _Translations$shoppingReminder$ru extends Translations$shoppingReminder$he {
	_Translations$shoppingReminder$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get twoDaysBefore => 'Приближается день покупок — пора начать планировать меню';
	@override String get dayBefore => 'Завтра день покупок — проверьте, что меню актуально';
	@override String get sameDayMorning => 'Сегодня день покупок — завершите меню, чтобы получить точный список';
	@override String get sameDayAfternoon => 'Последнее напоминание перед покупками — список покупок ждёт вас';
}

// Path: preferences
class _Translations$preferences$ru extends Translations$preferences$he {
	_Translations$preferences$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Предпочтения';
	@override String get hint => 'Покупки, питание и поведение книг';
	@override String get shopping => 'Покупки';
	@override String get books => 'Книги рецептов';
}

// Path: more
class _Translations$more$ru extends Translations$more$he {
	_Translations$more$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ещё';
	@override String get settings => 'Настройки';
	@override String get profile => 'Мой профиль';
	@override String get support => 'Поддержка';
	@override String get supportTitle => 'Чем помочь?';
	@override String get supportBody => 'Напишите нам, и мы ответим.';
	@override String get whatsapp => 'Написать в WhatsApp';
	@override String get email => 'Отправить письмо';
	@override String get supportUnavailable => 'Не удалось открыть приложение';
	@override String appVersion({required Object version}) => 'Версия ${version}';
	@override String get signatureTitle => 'Данные для службы поддержки';
	@override String get signatureName => 'Имя';
	@override String get signatureEmail => 'Эл. почта';
	@override String get signaturePhone => 'Телефон';
	@override String get signatureId => 'ID аккаунта';
	@override String get signatureVersion => 'Версия';
	@override String get preferences => 'Предпочтения';
	@override String get help => 'Поддержка и документы';
	@override String get helpHint => 'Поддержка, политика конфиденциальности и условия';
	@override String get legal => 'Документы';
}

// Path: language
class _Translations$language$ru extends Translations$language$he {
	_Translations$language$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get hebrew => 'עברית';
	@override String get english => 'English';
	@override String get arabic => 'العربية';
	@override String get french => 'Français';
	@override String get russian => 'Русский';
}

// Path: books
class _Translations$books$ru extends Translations$books$he {
	_Translations$books$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get myLibrary => 'Моя библиотека';
	@override String get myRecipes => 'Мои рецепты';
	@override String get librarySubtitle => 'Все ваши книги рецептов в одном месте';
	@override String get recipesSubtitle => 'Ищите и фильтруйте все собранные рецепты';
	@override String get collection => 'Коллекция';
	@override String recipesCount({required Object count}) => 'Рецептов: ${count}';
	@override String get newBook => 'Новая книга';
	@override String get newBookTitle => 'Название книги';
	@override String get tableOfContents => 'Содержание';
	@override String get emptyLibrary => 'У вас пока нет книг. Создайте первую!';
	@override String get emptyBook => 'Эта книга пуста. Добавьте первый рецепт';
	@override String get quickNav => 'Быстрый переход';
	@override String get share => 'Поделиться книгой';
	@override String get viewer => 'Читатель';
	@override String get editor => 'Редактор';
	@override String get reorderHint => 'Перетащите, чтобы изменить порядок рецептов';
	@override String get coverImage => 'Обложка';
	@override String get bookOptions => 'Параметры книги';
	@override String get renameBook => 'Переименовать книгу';
	@override String get spineColor => 'Цвет корешка';
	@override String deleteConfirm({required Object title}) => 'Удалить «${title}»? Рецепты из неё останутся в вашей библиотеке.';
	@override String deleteSharedConfirm({required Object title}) => 'Удалить «${title}»? Она исчезнет и у всех, с кем вы ею поделились. Рецепты останутся в вашей библиотеке.';
	@override String leaveConfirm({required Object title}) => 'Покинуть «${title}»? Она больше не будет на вашей полке.';
}

// Path: recipe
class _Translations$recipe$ru extends Translations$recipe$he {
	_Translations$recipe$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get prepTime => 'Время подготовки';
	@override String get cookTime => 'Время приготовления';
	@override String get ingredients => 'Ингредиенты';
	@override String ingredientsCount({required Object count}) => 'Ингредиентов: ${count}';
	@override String minutes({required Object count}) => '${count} мин';
	@override String hours({required Object count}) => '${count} ч';
	@override String hoursAndMinutes({required Object hours, required Object minutes}) => '${hours} ч ${minutes} мин';
	@override String get instructions => 'Приготовление';
	@override String get addToBook => 'Добавить в книгу';
	@override String get removeFromBook => 'Убрать из книги';
	@override String get deleteRecipe => 'Удалить рецепт';
	@override String get photo => 'Фото рецепта';
	@override String get mine => 'Мои рецепты';
	@override String get saved => 'Сохранённые';
	@override String get noneMine => 'Вы ещё не создали ни одного рецепта';
	@override String get noneSaved => 'Вы ещё ничего не сохранили';
	@override String get pendingAnalysis => 'Ожидает анализа';
	@override String get pendingAnalysisHint => 'Сохранён как сырой текст. Проанализируйте сейчас или отредактируйте вручную.';
	@override String get analyzeNow => 'Проанализировать с AI';
	@override String get analyzing => 'Анализируем рецепт...';
	@override String get analyzeFailed => 'Анализ не удался — попробуйте позже';
	@override String get communityUpdateTitle => 'Этот рецепт опубликован';
	@override String get communityUpdateBody => 'Обновить и копию в сообществе, или только вашу?';
	@override String get communityUpdateBoth => 'И в сообществе';
	@override String get communityUpdateLocal => 'Только у меня';
	@override String get communityUpdated => 'Копия в сообществе обновлена';
	@override String get communityGone => 'Рецепта больше нет в сообществе; сохранено только у вас';
	@override String get communityUpdateFailed => 'Сохранено у вас. Публикация в сообществе не обновлена, попробуйте позже.';
	@override String get sourceLink => 'Оригинальный рецепт';
	@override String get sourceLinkHint => 'Открыть источник, откуда импортирован рецепт';
	@override String get sourceOpenFailed => 'Не удалось открыть ссылку';
	@override String get delete => 'Удалить рецепт';
	@override String get deleteConfirm => 'Рецепт будет удалён навсегда. Это нельзя отменить.';
	@override String get deleteSharedConfirm => 'Рецепт удалится только у вас. У остальных участников он останется.';
	@override String get deleted => 'Рецепт удалён';
	@override String get undo => 'Отменить';
	@override String get savedRemoved => 'Удалено из сохранённых рецептов';
	@override String bookDeleted({required Object title}) => 'Книга «${title}» удалена';
	@override String get removedFromBook => 'Убрано из книги';
	@override String get noBookToAdd => 'Некуда добавить — рецепт уже во всех книгах, или книг пока нет';
	@override String get lastUsedBook => 'В прошлый раз';
	@override String get alreadyInBook => 'Уже в этой книге';
	@override String get viewOnlyBook => 'Только просмотр';
	@override String get addToPlan => 'Добавить в меню';
	@override String get planLabel => 'Меню';
	@override String get dayLabel => 'День';
	@override String get mealLabel => 'Приём пищи';
	@override String get noPlanToAdd => 'Пока нет меню, куда добавить. Создайте его во вкладке меню';
	@override String addedToPlan({required Object day, required Object meal}) => 'Добавлено в меню: ${day} · ${meal}';
	@override String get recentlyCooked => 'Недавно готовили';
	@override String get mostCooked => 'Чаще всего готовили';
	@override String cookedTimes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'Готовили ${n} раз',
		few: 'Готовили ${n} раза',
		many: 'Готовили ${n} раз',
		other: 'Готовили ${n} раза',
	);
	@override String get allCooked => 'Всё, что вы готовили';
	@override String get prepShort => 'Подготовка';
	@override late final _Translations$recipe$viewModes$ru viewModes = _Translations$recipe$viewModes$ru._(_root);
	@override String get shareWithUsers => 'Поделиться с людьми';
	@override String get shareToCommunity => 'Поделиться в сообществе';
	@override String get sharedToCommunity => 'Рецепт опубликован в сообществе';
	@override String get alreadyInCommunity => 'Этот рецепт уже в сообществе';
	@override String get cookedHint => 'Прокрутите вверх к недавно приготовленному';
	@override String get cookedLockedTitle => 'Чаще всего и недавно приготовленное';
	@override String get cookedLockedBody => 'Рецепты, к которым вы возвращаетесь, в одном месте — функция Premium.';
	@override String get cookedHintLocked => 'Прокрутите вверх · Premium';
	@override String get cookedRelease => 'Отпустите, чтобы показать';
}

// Path: cookMode
class _Translations$cookMode$ru extends Translations$cookMode$he {
	_Translations$cookMode$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Режим готовки';
	@override String get start => 'Начать готовить';
	@override String stepOf({required Object n, required Object total}) => 'Шаг ${n} из ${total}';
	@override String get ingredients => 'Ингредиенты';
	@override String get inThisStep => 'В этом шаге';
	@override String get timer => 'Таймер';
	@override String get startTimer => 'Запустить таймер';
	@override String get pause => 'Пауза';
	@override String get resume => 'Продолжить';
	@override String get reset => 'Сбросить';
	@override String get timeUp => 'Время вышло!';
	@override String get next => 'Следующий шаг';
	@override String get previous => 'Назад';
	@override String get finish => 'Готово';
	@override String get finishedTitle => 'Приятного аппетита!';
	@override String get finishedBody => 'Все шаги выполнены. Экран снова может гаснуть.';
	@override String get screenOn => 'Экран не гаснет, пока вы готовите';
	@override String get noSteps => 'У этого рецепта пока нет шагов';
	@override String runningOnStep({required Object n}) => 'Таймер идёт на шаге ${n}';
	@override String get inProgress => 'Готовка продолжается';
	@override String inProgressBody({required Object recipe, required Object n, required Object total}) => '«${recipe}» · шаг ${n} из ${total}';
	@override String get resumeCooking => 'Продолжить';
	@override String get endCooking => 'Завершить';
	@override String stepLabel({required Object n}) => 'Шаг ${n}';
	@override String ongoingBody({required Object time, required Object total, required Object n}) => 'Закончится в ${time} · ${total} · шаг ${n}';
	@override String timeUpBody({required Object n}) => 'Шаг ${n}: время вышло';
	@override String get runningTimers => 'Идут таймеры';
	@override String get premiumOnly => 'Режим готовки входит в EasyPlate Premium';
	@override String get voiceOn => 'Включить голосовые команды';
	@override String get voiceOff => 'Выключить голосовые команды';
	@override String get voiceListening => 'Слушаю… скажите «дальше», «назад», «повтори» или «таймер»';
	@override String voiceHeard({required Object command}) => 'Услышал: ${command}';
	@override String get voiceMicDenied => 'Для голосовых команд нужен доступ к микрофону';
	@override String get voiceUnavailable => 'Распознавание речи недоступно на этом устройстве';
	@override String get repeat => 'Повтори';
	@override String get chooseLength => 'Выберите время';
	@override String minutesShort({required Object n}) => '${n} мин';
}

// Path: nutrition
class _Translations$nutrition$ru extends Translations$nutrition$he {
	_Translations$nutrition$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Пищевая ценность';
	@override String get perServing => 'на порцию';
	@override String get perServingHint => 'Все значения указаны на одну порцию. Оставьте пустым, чтобы убрать оценку.';
	@override String get servings => 'порций';
	@override String servingsCount({required Object count}) => '${count} порций';
	@override String get calories => 'Калории';
	@override String get kcal => 'ккал';
	@override String get protein => 'Белки';
	@override String get carbs => 'Углеводы';
	@override String get fat => 'Жиры';
	@override String get gramsShort => 'г';
	@override String get estimate => 'Оценить с помощью ИИ';
	@override String get estimating => 'Оцениваем пищевую ценность…';
	@override String get estimateFailed => 'Оценка не удалась, попробуйте ещё раз';
	@override String get none => 'Для этого рецепта ещё нет пищевой ценности';
	@override String get noneHint => 'ИИ может оценить калории, белки, углеводы и жиры по списку ингредиентов';
	@override String get estimated => 'Пищевая ценность обновлена';
	@override String get editorServings => 'Количество порций';
	@override String get editorCalories => 'Калорий на порцию';
	@override String get editorProtein => 'Белки (г)';
	@override String get editorCarbs => 'Углеводы (г)';
	@override String get editorFat => 'Жиры (г)';
	@override String get dashboard => 'Панель питания';
	@override String get weekly => 'На этой неделе';
	@override String get today => 'Сегодня';
	@override String get dayTotal => 'Итого за день';
	@override String get weekTotal => 'Итого за неделю';
	@override String get dailyAverage => 'В среднем на запланированный день';
	@override String get perMeal => 'По приёмам пищи';
	@override String get perDay => 'По дням';
	@override String get noPlanned => 'Пока нет запланированных блюд с рецептами';
	@override String missingCount({required Object count}) => '${count} позиций без пищевой ценности';
	@override String get macroSplit => 'Распределение калорий';
	@override String get kcalPerDay => 'ккал в день';
	@override String get openDashboard => 'Недельная панель';
	@override String get perRecipe => 'Весь рецепт';
	@override String perRecipeServings({required Object count}) => 'порций: ${count}';
}

// Path: community
class _Translations$community$ru extends Translations$community$he {
	_Translations$community$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сообщество';
	@override String get forum => 'Форум';
	@override String get sharedRecipes => 'Общие рецепты';
	@override String get newPost => 'Новый пост';
	@override String get postTitle => 'Заголовок';
	@override String get postBody => 'О чём хотите спросить или рассказать?';
	@override String get postTitleRequired => 'Нужен заголовок';
	@override String get postBodyRequired => 'Нужен текст';
	@override String get publish => 'Опубликовать';
	@override String replies({required Object count}) => 'Ответов: ${count}';
	@override String get noReplies => 'Ответов пока нет';
	@override String get oneReply => 'Один ответ';
	@override String get writeReply => 'Написать ответ...';
	@override String get send => 'Отправить';
	@override String get noPosts => 'Постов пока нет. Будьте первым!';
	@override String get noSharedRecipes => 'Рецептов пока не публиковали. Поделитесь первым!';
	@override String get shareRecipe => 'Поделиться рецептом';
	@override String get pickRecipeToShare => 'Каким рецептом поделиться?';
	@override String get saveToMyRecipes => 'Сохранить к себе';
	@override String get savedToMyRecipes => 'Рецепт сохранён';
	@override String get deletePost => 'Удалить пост';
	@override String get deletePostConfirm => 'Пост и ответы будут удалены навсегда.';
	@override String get unshare => 'Убрать из ленты';
	@override String get unshareConfirm => 'Рецепт будет убран из общей ленты.';
	@override String byAuthor({required Object name}) => 'от ${name}';
	@override String get loadFailed => 'Не удалось загрузить содержимое';
	@override String get allRecipes => 'Все рецепты';
	@override String get myRecipes => 'Мои рецепты';
	@override String get editShared => 'Редактировать общий рецепт';
	@override String get sharedUpdated => 'Рецепт обновлён';
	@override String get noneOfMine => 'Вы ещё ничего не публиковали';
	@override String get search => 'Поиск';
	@override String get searchHint => 'Название рецепта или автор';
	@override String get savedOnly => 'Сохранённые';
	@override String get noResults => 'Ничего не найдено';
	@override String get attachRecipe => 'Прикрепить рецепт';
	@override String get openRecipe => 'Открыть рецепт';
	@override String get recipeUnavailable => 'Этот рецепт больше недоступен';
	@override String get sortAndFilter => 'Сортировка и фильтр';
	@override String get sort => 'Сортировка';
	@override String get sortNewest => 'Сначала новые';
	@override String get sortOldest => 'Сначала старые';
	@override String get sortMostLiked => 'Самые популярные';
	@override String get topics => 'Темы';
	@override String get likes => 'Лайки';
	@override String get anyLikes => 'Любое';
	@override String atLeastLikes({required Object count}) => 'от ${count}';
	@override String get totalTime => 'Общее время';
	@override String get anyTime => 'Любое время';
	@override String upTo({required Object duration}) => 'До ${duration}';
	@override String get clearFilters => 'Сбросить фильтры';
	@override String get applyFilters => 'Показать результаты';
	@override String likesPlus({required Object count}) => '${count}+';
	@override String durationPlus({required Object duration}) => '${duration}+';
	@override String get splitTimes => 'Разделить на подготовку и готовку';
	@override String get alreadySaved => 'Этот рецепт у вас уже есть';
	@override String get savedTag => 'Сохранено';
	@override String get removeSaved => 'Убрать из сохранённых';
	@override String get removeSavedConfirm => 'Рецепт будет убран из сохранённых. Его можно снова сохранить из сообщества.';
	@override String get oneNewPost => '1 новый пост';
	@override String newPosts({required Object count}) => 'Новых постов: ${count}';
	@override String get replyFailed => 'Не удалось отправить ваш ответ';
	@override String get postFailed => 'Не удалось опубликовать ваш пост';
	@override String get deletePostFailed => 'Не удалось удалить пост';
	@override String get shareFailed => 'Не удалось поделиться рецептом';
	@override String get updateFailed => 'Не удалось обновить общий рецепт';
	@override String get unshareFailed => 'Не удалось убрать рецепт из ленты';
	@override String get importFailed => 'Не удалось сохранить рецепт';
	@override String ageMinutes({required Object n}) => '${n} мин';
	@override String ageHours({required Object n}) => '${n} ч';
	@override String ageDays({required Object n}) => '${n} д';
	@override String get offensiveText => 'Нельзя публиковать ругательства и оскорбления. Пожалуйста, перефразируйте.';
}

// Path: sharing
class _Translations$sharing$ru extends Translations$sharing$he {
	_Translations$sharing$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Поделиться рецептом';
	@override String get contactLabel => 'Почта или телефон человека';
	@override String get contactHint => 'name@example.com или 05…';
	@override String get roleTitle => 'Права';
	@override String get roleViewer => 'Только просмотр';
	@override String get roleViewerHint => 'Видит рецепт, но не может менять';
	@override String get roleEditor => 'Редактирование';
	@override String get roleEditorHint => 'Его изменения появятся и у вас';
	@override String get send => 'Отправить приглашение';
	@override String get sent => 'Приглашение отправлено';
	@override String get invalidContact => 'Введите корректную почту или телефон с кодом страны (+…)';
	@override String get notFound => 'Аккаунт с такими данными не найден. Убедитесь, что почта или телефон привязаны к его аккаунту и что приложение недавно открывалось.';
	@override String get self => 'Нельзя поделиться с самим собой';
	@override String get failed => 'Не удалось поделиться, попробуйте снова';
	@override String get pendingInvites => 'Ожидающие приглашения';
	@override String get noPendingInvites => 'Нет ожидающих приглашений';
	@override String get sharedByMe => 'Чем я поделился';
	@override String get sharedWithMe => 'Чем поделились со мной';
	@override String get nothingSharedByMe => 'Вы ещё ничем не поделились';
	@override String get nothingSharedWithMe => 'С вами ещё ничем не поделились';
	@override String get accept => 'Принять';
	@override String get decline => 'Отклонить';
	@override String get accepted => 'Рецепт добавлен к вашим';
	@override String get declined => 'Приглашение отклонено';
	@override String get acceptFailed => 'Не удалось принять, попробуйте снова';
	@override String get acceptQueued => 'Сейчас нет соединения. Вы присоединились; копия появится при следующем открытии приложения с сетью.';
	@override String get collabMissing => 'Этот доступ больше не действует: владелец удалил его';
	@override String get members => 'Участники';
	@override String get noMembersYet => 'Пока никто не принял';
	@override String get remove => 'Удалить';
	@override String get leave => 'Покинуть';
	@override String get removed => 'Участник удалён';
	@override String get left => 'Вы вышли из общего доступа';
	@override String invitedBy({required Object name}) => 'от ${name}';
	@override String get sharedTag => 'Общий';
	@override String get viewerTag => 'Только просмотр';
	@override String get editorTag => 'Редактор';
	@override String get ownerTag => 'Мой';
	@override String get syncFailed => 'Не удалось обновить общий рецепт, показана сохранённая версия';
	@override String get viewerCannotEdit => 'Рецепт доступен вам только для просмотра';
	@override String get shareAction => 'Поделиться';
	@override String get directoryUnavailable => 'Общий доступ ещё не настроен на сервере. Выйдите и войдите снова; если не помогает — нужно развернуть правила Firestore.';
	@override String get shareBook => 'Поделиться книгой';
	@override String get sharePlan => 'Поделиться меню';
	@override String get acceptedBook => 'Книга добавлена в вашу библиотеку';
	@override String get acceptedPlan => 'Меню добавлено в ваши меню';
	@override String get viewerCannotEditBook => 'Эта книга доступна вам только для просмотра';
	@override String get viewerCannotEditPlan => 'Это меню доступно вам только для просмотра';
	@override String get kindRecipe => 'Рецепт';
	@override String get kindBook => 'Книга';
	@override String get kindPlan => 'Меню';
	@override String get recipesTravel => 'Рецепты внутри будут переданы вместе с ним';
	@override String get shareList => 'Поделиться списком покупок';
	@override String get acceptedList => 'Список добавлен в ваши списки покупок';
	@override String get viewerCannotEditList => 'Этот список открыт вам только для просмотра';
	@override String get kindList => 'список покупок';
	@override String sharedBooksCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} общая книга',
		few: '${n} общие книги',
		many: '${n} общих книг',
		other: '${n} общей книги',
	);
	@override String sharedListsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} общий список покупок',
		few: '${n} общих списка покупок',
		many: '${n} общих списков покупок',
		other: '${n} общего списка покупок',
	);
}

// Path: notifications
class _Translations$notifications$ru extends Translations$notifications$he {
	_Translations$notifications$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Уведомления';
	@override String get empty => 'Уведомлений нет';
	@override String sharedRecipe({required Object name, required Object recipe}) => '${name} поделился(-ась) с вами «${recipe}»';
	@override String get asViewer => 'только просмотр';
	@override String get asEditor => 'для редактирования';
	@override String get markAllRead => 'Отметить все прочитанными';
	@override String get openRecipe => 'Открыть рецепт';
	@override String get alreadyHandled => 'Приглашение уже обработано';
	@override String recipeUpdated({required Object name, required Object recipe}) => '${name} обновил(а) «${recipe}»';
	@override String get recipeUpdatedHint => 'Есть новая версия сохранённого вами рецепта';
	@override String get refreshCopy => 'Обновить до новой версии';
	@override String get keepCopy => 'Оставить мою копию';
	@override String get refreshed => 'Ваша копия обновлена';
	@override String get keptCopy => 'Ваша копия осталась без изменений';
	@override String get recipeGone => 'Рецепта больше нет в сообществе';
	@override String get deleteAll => 'Удалить все уведомления';
	@override String get deleteAllBody => 'Все уведомления будут удалены.';
	@override String get openInbox => 'Открыть уведомления';
	@override String sharedBook({required Object name, required Object recipe}) => '${name} поделился(-ась) с вами книгой «${recipe}»';
	@override String sharedPlan({required Object name, required Object recipe}) => '${name} поделился(-ась) с вами меню «${recipe}»';
	@override String get adminReply => 'Ответ команды EasyPlate на ваше обращение';
	@override String adminTicketNew({required Object name}) => 'Новое обращение от ${name}';
	@override String adminTicketFollowUp({required Object name}) => '${name} написал(а) в обращении';
	@override String adminReplyQuote({required Object excerpt}) => 'Ваше обращение: "${excerpt}"';
	@override String get adminMessage => 'Сообщение от EasyPlate';
	@override String forumReplyOnMyPost({required Object name, required Object post}) => '${name} ответил(а) на ваш пост «${post}»';
	@override String forumReplyOnThread({required Object name, required Object post}) => '${name} ответил(а) в «${post}»';
	@override String get openThread => 'Открыть обсуждение';
	@override String get threadGone => 'Это обсуждение удалено';
	@override String get settings => 'Настройки';
	@override String sharedList({required Object name, required Object recipe}) => '${name} поделился/лась с вами списком покупок «${recipe}»';
	@override String get actionPaywall => 'Подробнее о Премиум';
	@override String get actionScreen => 'Открыть';
	@override String get actionUrl => 'Открыть ссылку';
}

// Path: editor
class _Translations$editor$ru extends Translations$editor$he {
	_Translations$editor$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Редактирование рецепта';
	@override String get recipeTitle => 'Название рецепта';
	@override String get titleHint => 'Например: иерусалимская шакшука';
	@override String get topics => 'Темы';
	@override String get titleRequired => 'Укажите название рецепта';
	@override String get prepMinutes => 'Подготовка (мин)';
	@override String get cookMinutes => 'Готовка (мин)';
	@override String get amount => 'Количество';
	@override String get unit => 'Единица';
	@override String get ingredientName => 'Название ингредиента';
	@override String get stepHint => 'Опишите шаг';
	@override String get addIngredient => 'Добавить ингредиент';
	@override String get addStep => 'Добавить шаг';
	@override String get removeIngredient => 'Удалить ингредиент';
	@override String get removeStep => 'Удалить шаг';
	@override String get reorderStep => 'Изменить порядок шага';
	@override String get fixSpelling => 'Исправить орфографию';
	@override String get refining => 'Исправляем рецепт...';
	@override String get refineError => 'Не удалось исправить рецепт';
	@override String get spellingFixed => 'Рецепт исправлен';
	@override String get noChanges => 'Орфографических ошибок не найдено';
	@override String get timesSynced => 'Время в инструкциях обновлено';
	@override String get discardTitle => 'Отменить изменения?';
	@override String get discardBody => 'Ваши правки не будут сохранены.';
	@override String get discard => 'Отменить';
	@override String get saveOptionsTitle => 'Как сохранить?';
	@override String get savePlainHint => 'Сохранить изменения как есть, без ожидания';
	@override String get saveWithAi => 'Сохранить с проверкой AI';
	@override String get saveWithAiHint => 'Исправить орфографию и согласовать время в шагах';
}

// Path: bulkImport
class _Translations$bulkImport$ru extends Translations$bulkImport$he {
	_Translations$bulkImport$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Импорт нескольких рецептов';
	@override String get entry => 'Импортировать несколько рецептов сразу';
	@override String get entryHint => 'Вставьте список ссылок или выберите экспорт чата WhatsApp';
	@override String get pasteHint => 'Вставьте сюда ссылки или рецепты — каждый с новой строки или абзаца';
	@override String get findInText => 'Найти рецепты в тексте';
	@override String get pickExport => 'Выбрать экспорт чата (txt или zip)';
	@override String get exportHelp => 'В WhatsApp: откройте чат → Ещё → Экспорт чата → Без медиафайлов, затем поделитесь им с EasyPlate или сохраните в Файлы.';
	@override String get privacyNote => 'Отправляется только текст отмеченных сообщений — без имён, номеров и дат.';
	@override String get noneFound => 'Здесь не найдено ссылок или рецептов';
	@override String get fileUnreadable => 'Не удалось прочитать этот файл';
	@override String foundCount({required Object count}) => 'Найдено: ${count}';
	@override String get quotaNote => 'Каждый рецепт расходует дневной лимит, как обычный импорт.';
	@override String get selectAll => 'Отметить все';
	@override String get selectNone => 'Снять отметки';
	@override String importCount({required Object count}) => 'Импортировать: ${count}';
	@override String get stop => 'Остановить';
	@override String get done => 'Готово';
	@override String get leaveWhileRunning => 'Импорт ещё идёт. Остановить и выйти? Уже сохранённое останется.';
	@override String get kindPage => 'Страница рецепта';
	@override String get kindVideo => 'Видео';
	@override String get kindText => 'Текст рецепта';
	@override String get statusWaiting => 'В очереди';
	@override String get statusRunning => 'Импорт…';
	@override String get statusDone => 'Сохранён';
	@override String get statusFailed => 'Не удалось';
	@override String get statusSkipped => 'Пропущен';
	@override String quotaStopped({required Object done}) => 'Дневной лимит закончился, поэтому мы остановились. Сохранено рецептов: ${done} — остальные можно импортировать завтра.';
	@override String refusedStopped({required Object done}) => 'Мы остановились: этот аккаунт сейчас не может анализировать рецепты. Сохранено рецептов: ${done}.';
	@override String stopped({required Object done}) => 'Остановлено. Сохранено рецептов: ${done}.';
	@override String finished({required Object done}) => 'Готово! Сохранено рецептов: ${done}.';
	@override String finishedWithFailures({required Object done, required Object failed}) => 'Готово: сохранено ${done}, не удалось ${failed}.';
}

// Path: clipboardPrompt
class _Translations$clipboardPrompt$ru extends Translations$clipboardPrompt$he {
	_Translations$clipboardPrompt$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'В буфере обмена есть ссылка';
	@override String get message => 'Добавить её как рецепт?';
	@override String get add => 'Добавить';
	@override String get dismiss => 'Не сейчас';
	@override String get noLink => 'В буфере обмена уже нет ссылки';
}

// Path: ingestion
class _Translations$ingestion$ru extends Translations$ingestion$he {
	_Translations$ingestion$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Добавить рецепт';
	@override String get pasteText => 'Вставить текст';
	@override String get pasteHint => 'Вставьте сюда рецепт из WhatsApp или любого другого источника';
	@override String get webSearch => 'Поиск в интернете';
	@override String get urlScrape => 'Ссылка на сайт';
	@override String get socialVideo => 'Видео из соцсетей';
	@override String get socialVideoHint => 'Вставьте ссылку на видео из TikTok, Instagram, YouTube или Facebook';
	@override String get socialUnreadable => 'Не удалось прочитать это видео. Возможно, аккаунт закрыт или платформа заблокировала запрос. Скопируйте описание и вставьте его как текст.';
	@override String get aiRequest => 'Запросить рецепт';
	@override String get aiRequestHint => 'Опишите, что хотите приготовить. Например: манная каша для годовалого ребёнка с фруктами';
	@override String get parse => 'Разобрать рецепт';
	@override String get parsing => 'Разбираем рецепт...';
	@override String get searching => 'Ищем рецепты...';
	@override String get parseError => 'Не удалось разобрать рецепт';
	@override String get reviewTitle => 'Проверьте перед сохранением';
	@override String get notConfigured => 'Для этой функции нужен внешний сервис, который ещё не настроен';
	@override String get openOptionsTitle => 'Как открыть рецепт?';
	@override String get viewOriginal => 'Показать оригинал';
	@override String get viewOriginalHint => 'Текст страницы как есть, без обработки — мгновенно';
	@override String get generateStructured => 'Создать структурированный рецепт';
	@override String get generateStructuredHint => 'Автоматическое извлечение ингредиентов, количеств и шагов';
	@override String get originalTitle => 'Оригинальный рецепт';
	@override String get fetchFailed => 'Не удалось загрузить страницу';
	@override String get loadingOriginal => 'Загружаем страницу...';
	@override String get structuredFromSite => 'Прочитано напрямую из структурированных данных сайта, без AI';
	@override String get useStructured => 'Продолжить со структурированным рецептом';
	@override String get preferAi => 'Обработать через AI';
	@override String get analysisTimedOut => 'Анализ не завершился вовремя';
	@override String get analysisFailed => 'Анализ не удался';
	@override String get unparsedHint => 'Текст сохранён как есть. Попробуйте снова, отредактируйте вручную или сохраните и проанализируйте позже.';
	@override String get retryAnalysis => 'Попробовать снова';
	@override String get editManually => 'Редактировать вручную';
	@override String get saveForLater => 'Сохранить и проанализировать позже';
	@override String get untitledRecipe => 'Рецепт без названия';
	@override String get manual => 'Написать вручную';
	@override String get manualHint => 'Заполните рецепт сами в структурированном формате — без AI и без ожидания.';
	@override String get openBlankEditor => 'Открыть пустой редактор';
	@override String get generate => 'Создать рецепт';
	@override String get generating => 'Пишем ваш рецепт...';
	@override String get file => 'Запись / PDF';
	@override String get fileHint => 'Запись или PDF можно также отправить в Easy Plate прямо из любого приложения через обычную кнопку «Поделиться».';
	@override String get chooseFile => 'Выбрать файл';
	@override String get replaceFile => 'Другой файл';
	@override String get fileTooLarge => 'Файлы слишком большие. Общий предел — 10 МБ, около десяти минут записи.';
	@override String textTooLong({required Object max}) => 'Текст слишком длинный — не более ${max} символов.';
	@override String get fileUnsupported => 'Анализировать можно только аудиофайлы и PDF.';
	@override String sharedIn({required Object app}) => 'Из ${app}';
	@override String get addFile => 'Добавить файл';
	@override String filesAsOne({required Object count}) => '${count} файлов — будут проанализированы вместе как один рецепт, по порядку';
	@override String get shareMoreHint => 'Можно вернуться в WhatsApp и поделиться ещё одной записью — она добавится к списку здесь.';
	@override String get chooseSource => 'Откуда рецепт?';
	@override String get autoHint => 'Вставьте ссылку или рецепт, или напишите, чего хочется — мы сами поймём, что это';
	@override String get autoPicked => 'Категория выбрана автоматически по тексту · можно выбрать другую';
	@override String get autoWaiting => 'Категория выберется автоматически по тому, что вы напишете';
	@override String get tapForInfo => 'Нажмите на категорию, чтобы увидеть пояснение';
	@override String get sharedAppended => 'Присланный текст добавлен в конец';
	@override String autoRunIn({required Object seconds}) => 'Начинаем через ${seconds}…';
	@override String get autoRunTitle => 'Разбираем рецепт, которым вы поделились';
	@override String get autoRunBody => 'Ссылка будет разобрана автоматически. Отмените, чтобы оставить её в поле.';
	@override String get autoRunNow => 'Начать сейчас';
	@override String get recentTitle => 'Недавние';
	@override String get voiceStart => 'Ввод голосом';
	@override String get voiceStop => 'Остановить запись';
	@override String get voiceUnavailable => 'Распознавание речи недоступно на этом устройстве';
	@override String get addToBookTitle => 'Добавить рецепт в книгу?';
	@override String get addToBookSkip => 'Не сейчас';
	@override String addedToBook({required Object book}) => 'Добавлено в «${book}»';
	@override String get pasteTextDescription => 'Получили рецепт в WhatsApp или скопировали с сайта или из сообщения? Вставьте текст как есть. Модель найдёт название блюда, ингредиенты с количествами и шаги и оформит всё в едином формате. Без дневного лимита.';
	@override String get webSearchDescription => 'Напишите, что хочется приготовить, и мы поищем рецепты в интернете. Из результатов можно прочитать оригинальную страницу как есть или импортировать её в структурированный формат приложения.';
	@override String get webSearchHint => 'Например: шакшука, чизкейк, свекольная кубба';
	@override String get urlScrapeDescription => 'Вставьте ссылку на страницу рецепта на сайте или в блоге. Мы прочитаем страницу, пропустим рекламу и истории вокруг и извлечём только рецепт: ингредиенты, количества и шаги. На многих сайтах это даже не расходует дневной лимит.';
	@override String get urlScrapeHint => 'https://www.example.com/recipe/...';
	@override String get invalidUrl => 'Это не похоже на ссылку. Вставьте полный адрес, начинающийся с http:// или https://';
	@override String get socialVideoDescription => 'Вставьте ссылку на видео из TikTok, Instagram, YouTube или Facebook. Мы посмотрим его за вас, послушаем, что говорят, прочитаем субтитры и описание и превратим всё в записанный, структурированный рецепт. Это занимает около минуты.';
	@override String get aiRequestDescription => 'Нет рецепта, есть только идея? Опишите блюдо, для кого оно и что для вас важно, и модель напишет полный рецепт с учётом ваших пищевых предпочтений.';
	@override String get manualDescription => 'Напишите рецепт сами, прямо в структурированном редакторе: название, ингредиенты с количествами и единицами, шаги. Без ИИ и без ожидания. Для бабушкиного рецепта, который вы знаете наизусть.';
	@override String get fileDescription => 'Выберите аудиофайл, где кто-то читает или рассказывает рецепт, голосовое сообщение из WhatsApp или PDF с рецептом. Мы расшифруем и прочитаем всё и извлечём аккуратный рецепт. Можно приложить несколько файлов — они анализируются вместе как один рецепт.';
	@override String get saveFailed => 'Не удалось сохранить рецепт. Попробуйте ещё раз.';
	@override String get recordingTag => 'Запись';
	@override String get filePhoto => 'Файл / фото';
	@override String get filePhotoDescription => 'Сфотографируйте страницу кулинарной книги или рецепт от руки, выберите в галерее скриншот (например, поста в Instagram) или приложите запись, голосовое сообщение из WhatsApp или PDF. Мы прочитаем всё и извлечём аккуратный рецепт. Несколько фото или файлов анализируются вместе как один рецепт — например, рецепт на двух страницах.';
	@override String get filePhotoHint => 'Фото, скриншот, запись или PDF можно также отправить в Easy Plate прямо из любого приложения через обычную кнопку «Поделиться».';
	@override String get takePhoto => 'Сфотографировать';
	@override String get fromGallery => 'Из галереи';
	@override String get photoTag => 'Фото';
	@override String get filePhotoUnsupported => 'Анализировать можно только фото, аудиофайлы и PDF.';
	@override String sizeKb({required Object n}) => '${n} КБ';
	@override String sizeMb({required Object n}) => '${n} МБ';
	@override String get videoPhotoTitle => 'Картинка из видео';
	@override String get videoPhotoHint => 'Выберите картинку для рецепта. Её можно поменять и позже.';
	@override String get videoPhotoCover => 'Обложка поста';
	@override String get videoPhotoNone => 'Без картинки';
	@override String get videoPhotoFailed => 'Не удалось сохранить картинку, попробуйте другую';
	@override String get suggestForMe => 'Предложения для меня';
	@override String get suggestForMeHint => 'Напишите, чего хочется (например, десерты), или оставьте пустым — и получите до 10 рецептов из интернета под ваши предпочтения. Выберите один, разберите и сохраните, затем вернитесь за следующим.';
	@override String get suggesting => 'Ищем рецепты для вас…';
	@override String get suggestionsTitle => 'Подобрано для вас';
	@override String get suggestionsHint => 'Выберите рецепт для разбора. После сохранения вы вернётесь сюда за следующим.';
	@override String get savedFromList => 'Рецепт сохранён. Выберите следующий';
	@override String get savedTag => 'Сохранено';
	@override String get suggestionsDone => 'Готово';
	@override String get backToResults => 'Назад к списку';
	@override String get suggestionsEmpty => 'Сейчас предложений нет. Попробуйте чуть позже.';
	@override String get suggestTopicLabel => 'Чего хочется? (необязательно)';
	@override String get suggestTopicHint => 'Например: десерты, быстрый ужин, супы';
	@override String get suggestDietLabel => 'Питание для этого поиска';
	@override String get suggestDietNote => 'Начинается с ваших предпочтений. Изменение здесь не меняет настройки.';
	@override String get suggestDietReset => 'Вернуть мои предпочтения';
	@override String get suggestSearch => 'Найти предложения';
}

// Path: mealPlanner
class _Translations$mealPlanner$ru extends Translations$mealPlanner$he {
	_Translations$mealPlanner$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Планирование питания';
	@override String get fillWeek => 'Заполнить неделю';
	@override String get fillWeekHint => 'Заполняет пустые приёмы пищи вашими рецептами, без повторов';
	@override String fillWeekDone({required Object count}) => 'Заполнено приёмов пищи: ${count}';
	@override String fillWeekPartial({required Object filled, required Object total}) => 'Заполнено ${filled} из ${total} — для остальных не хватило подходящих рецептов';
	@override String get fillWeekNothing => 'Нет пустых приёмов пищи';
	@override String get fillWeekNoRecipes => 'Ни один из ваших рецептов не подходит для пустых приёмов пищи';
	@override String get copyWeek => 'Скопировать прошлую неделю';
	@override String get copyWeekHint => 'Копирует блюда из прошлого меню в пустые приёмы пищи';
	@override String get copyWeekPick => 'Из какого меню скопировать?';
	@override String copyWeekDone({required Object name, required Object count}) => 'Скопировано из «${name}»: ${count}';
	@override String get copyWeekNothing => 'Нет пустых приёмов пищи для копирования';
	@override String get copyWeekNoSource => 'Нет прошлого меню с блюдами';
	@override String get clearDay => 'Очистить день';
	@override String get dayCleared => 'Блюда этого дня убраны';
	@override String get mealRemoved => 'Приём пищи удалён';
	@override String get dishRemoved => 'Блюдо убрано';
	@override String get emptyWeek => 'Неделя пока пустая';
	@override String get emptyWeekHint => 'Заполните её своими рецептами одним нажатием или скопируйте прошлую неделю';
	@override String get newPlan => 'Новое меню';
	@override String get planName => 'Название меню';
	@override String get addMeal => 'Добавить приём пищи';
	@override String get mealName => 'Название приёма пищи';
	@override String get addItem => 'Добавить позицию';
	@override String get pickRecipe => 'Выбрать рецепт';
	@override String get quickEntry => 'Быстрая позиция';
	@override String get noPlans => 'Меню пока нет. Создайте первое!';
	@override String get addMealHint => 'Выберите рецепт или добавьте быструю позицию';
	@override String get breakfast => 'Завтрак';
	@override String get lunch => 'Обед';
	@override String get dinner => 'Ужин';
	@override String get morningSnack => 'Утренний перекус';
	@override String get afternoonSnack => 'Дневной перекус';
	@override String get eveningSnack => 'Вечерний перекус';
	@override String get template => 'Начальный шаблон';
	@override String get templateFree => 'Начать с пустого';
	@override String get templateThree => '3 приёма пищи';
	@override String get templateSix => '6 приёмов пищи';
	@override String get templateFreeHint => 'Пустое меню — добавьте приёмы пищи сами';
	@override String get templateThreeHint => 'Завтрак, обед и ужин каждый день';
	@override String get templateSixHint => '3 основных приёма пищи и перекусы каждый день';
	@override String get nameRequired => 'Дайте меню название';
	@override String get products => 'Продукты';
	@override String get addProduct => 'Добавить продукт';
	@override String get productName => 'Название продукта';
	@override String get noProducts => 'Без продуктов позиция попадёт в список покупок одной строкой под своим названием';
	@override String get itemName => 'Название позиции';
	@override String get editItem => 'Изменить позицию';
	@override String get planOptions => 'Параметры плана';
	@override String get deletePlan => 'Удалить план';
	@override String deletePlanConfirm({required Object name}) => 'Удалить план «${name}»? Его приёмы пищи тоже будут удалены.';
	@override String leavePlanConfirm({required Object name}) => 'Выйти из общего плана «${name}»? Он исчезнет из вашего списка.';
	@override String get planDeleted => 'План удалён';
}

// Path: groceryList
class _Translations$groceryList$ru extends Translations$groceryList$he {
	_Translations$groceryList$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Список покупок';
	@override String get voiceAdd => 'Надиктовать';
	@override String get voiceListening => 'Слушаю… например: молоко, яйца и две пачки хлеба';
	@override String voiceHeard({required Object count}) => 'Распознано: ${count} — уберите лишнее перед добавлением';
	@override String voiceAddAll({required Object count}) => 'Добавить (${count})';
	@override String get voiceNothing => 'Ничего не распознано, попробуйте ещё раз';
	@override String get voiceUnavailable => 'Распознавание речи недоступно на этом устройстве';
	@override String itemsAdded({required Object count}) => 'Добавлено: ${count}';
	@override String get boughtAll => 'Всё куплено';
	@override String boughtAllDone({required Object count}) => 'Отмечено: ${count}';
	@override String get itemRemoved => 'Товар удалён';
	@override String checkedDeleted({required Object count}) => 'Удалено: ${count}';
	@override String listDeletedUndo({required Object name}) => 'Список «${name}» удалён';
	@override String get aisleSort => 'По отделам';
	@override String get aisleProduce => 'Овощи и фрукты';
	@override String get aisleDairy => 'Молочное и яйца';
	@override String get aisleBakery => 'Хлеб и выпечка';
	@override String get aisleMeat => 'Мясо и рыба';
	@override String get aisleDryGoods => 'Бакалея';
	@override String get aisleFrozen => 'Заморозка';
	@override String get aisleCleaning => 'Бытовая химия';
	@override String get aisleOther => 'Прочее';
	@override String get aggregated => 'Собран из всех активных меню';
	@override String get addItem => 'Новая позиция';
	@override String get category => 'Категория';
	@override String get breakdownTitle => 'Источники количества';
	@override String get collectionProgress => 'Прогресс сбора';
	@override String itemsCollected({required Object collected, required Object total}) => 'Собрано ${collected} из ${total} позиций';
	@override String get adjustAmounts => 'Изменить количество';
	@override String get buffer => 'Дополнительное количество';
	@override String get share => 'Поделиться списком';
	@override String get empty => 'Список сейчас пуст';
	@override String get uncheckedSection => 'Ещё собрать';
	@override String get checkedSection => 'Собрано';
	@override String get selectAll => 'Выбрать всё';
	@override String get clearAll => 'Снять выбор';
	@override String get deleteChecked => 'Удалить собранные';
	@override String get amount => 'Количество';
	@override String get unit => 'Единица';
	@override String get lastSource => 'Должен остаться хотя бы один источник';
	@override String get itemName => 'Название позиции';
	@override String get planFilter => 'Все меню';
	@override String get choosePlans => 'Выбрать меню';
	@override String plansSelected({required Object count}) => 'Выбрано меню: ${count}';
	@override String get onePlanSelected => 'Выбрано одно меню';
	@override String get noPlansToPick => 'Пока нет меню для выбора';
	@override String get allPlansHint => 'Сводка по всем меню';
	@override String get selectPlansTitle => 'Какие меню входят в список?';
	@override String get applySelection => 'Обновить список';
	@override String get selectAllPlans => 'Все меню';
	@override String get myLists => 'Мои списки';
	@override String listsCount({required Object count}) => 'Списков: ${count}';
	@override String get oneList => 'Один список';
	@override String get newList => 'Новый список';
	@override String get newListTitle => 'Новый список покупок';
	@override String get listName => 'Название списка';
	@override String get defaultListName => 'Список покупок';
	@override String get fromPlans => 'Из меню';
	@override String get fromPlansHint => 'Объединяет рецепты из ваших планов питания';
	@override String get fromRecipe => 'Из рецепта';
	@override String get fromRecipeHint => 'Ингредиенты одного рецепта';
	@override String get emptyList => 'Пустой список';
	@override String get emptyListHint => 'Вы добавляете товары вручную';
	@override String get sourcePlans => 'Из меню';
	@override String sourceRecipe({required Object title}) => 'Из рецепта «${title}»';
	@override String get sourceManual => 'Ручной список';
	@override String get renameList => 'Переименовать список';
	@override String get deleteList => 'Удалить список';
	@override String deleteListConfirm({required Object name}) => '«${name}» и все его товары будут удалены.';
	@override String progress({required Object checked, required Object total}) => '${checked}/${total}';
	@override String get servings => 'Порции';
	@override String get timesOver => 'Количество';
	@override String scaleValue({required Object value}) => '×${value}';
	@override String get rebuildFromRecipe => 'Пересобрать из рецепта';
	@override String get createFromRecipe => 'Создать список покупок';
	@override String get createList => 'Создать список';
	@override String get recipeListTitle => 'Список покупок из рецепта';
	@override String get recipeListHint => 'Ингредиенты рецепта с учётом того, сколько вы готовите';
	@override String listCreated({required Object name}) => 'Список «${name}» создан';
	@override String get openList => 'Открыть список';
	@override String get stayHere => 'Остаться здесь';
	@override String get noIngredients => 'В этом рецепте нет ингредиентов для покупки';
	@override String get addFirstItem => 'Добавить товар';
	@override String leaveListConfirm({required Object name}) => 'Выйти из общего списка «${name}»? Он исчезнет из ваших списков.';
}

// Path: receipt
class _Translations$receipt$ru extends Translations$receipt$he {
	_Translations$receipt$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сканировать чек';
	@override String get subtitle => 'Сфотографируйте чек или загрузите PDF, и цены сохранятся для списка покупок';
	@override String get camera => 'Сфотографировать чек';
	@override String get cameraHint => 'Длинный чек? Сделайте несколько фото, мы их объединим';
	@override String get gallery => 'Выбрать из галереи';
	@override String get pdf => 'Файл PDF';
	@override String get addPhoto => 'Ещё фото';
	@override String get scan => 'Сканировать';
	@override String get scanning => 'Читаем чек…';
	@override String pagesCount({required Object count}) => '${count} фото';
	@override String get scanFailed => 'Не удалось прочитать чек. Попробуйте более чёткое фото или PDF.';
	@override String get deleteFailed => 'Не удалось удалить. Проверьте подключение и попробуйте снова.';
	@override String get renameFailed => 'Не удалось переименовать магазин. Проверьте подключение и попробуйте снова.';
	@override String get reviewTitle => 'Что распознано';
	@override String get reviewSubtitle => 'Исправьте названия и цены перед сохранением';
	@override String get store => 'Магазин';
	@override String get date => 'Дата';
	@override String get receiptTotal => 'Итого по чеку';
	@override String get itemsTotal => 'Итого распознанных товаров';
	@override String get captured => 'Распознанные товары';
	@override String capturedCount({required Object count}) => '${count} товаров';
	@override String get unreadable => 'Не удалось распознать';
	@override String get unreadableHint => 'Заметки о строках, которые не удалось прочитать. При необходимости добавьте их вручную ниже.';
	@override String get addLine => 'Добавить товар';
	@override String get itemName => 'Название товара';
	@override String get price => 'Цена за единицу';
	@override String get quantity => 'Количество';
	@override String get removeLine => 'Удалить строку';
	@override String get shareToggle => 'Поделиться ценами с сообществом';
	@override String get shareHint => 'Только названия товаров и цены. Без магазина, даты и того, кто платил.';
	@override String get save => 'Сохранить цены';
	@override String saved({required Object count}) => 'Сохранено цен: ${count}';
	@override String savedShared({required Object count}) => 'Сохранено и отправлено цен: ${count}';
	@override String savedShareQuota({required Object count}) => 'Сохранено цен: ${count}. Дневной лимит отправки исчерпан, поэтому они не отправлены';
	@override String savedShareFailed({required Object count}) => 'Сохранено цен: ${count}. Не удалось поделиться ими с сообществом';
	@override String get pdfTooLarge => 'Этот PDF слишком большой. Предел — 10 МБ.';
	@override String get nothingToSave => 'Нет товаров для сохранения';
	@override String get estimated => 'Оценка по прошлым данным';
	@override String get estimatedTotal => 'Ориентировочная стоимость';
	@override String get noData => 'Нет данных';
	@override String get fromReceipt => 'Из вашего чека';
	@override String get fromCommunity => 'Медиана сообщества';
	@override String unpriced({required Object count}) => 'Без цены: ${count}';
	@override String get priceBook => 'Мои цены';
	@override String get priceBookEmpty => 'Чеки ещё не сканировались. Отсканируйте первый, чтобы узнать стоимость покупок.';
	@override String get deleteRecord => 'Удалить цену';
	@override String get cameraGuide => 'Поместите чек в рамку';
	@override String get cameraHold => 'Не двигайте…';
	@override String get cameraCaptured => 'Снято!';
	@override String get cameraUnavailable => 'Нет доступа к камере';
	@override String get perUnit => 'за шт.';
	@override String get perKg => 'за кг';
	@override String get perLiter => 'за литр';
	@override String printedAs({required Object name}) => 'Напечатано: ${name}';
	@override String get receipts => 'Чеки';
	@override String get prices => 'Цены';
	@override String get sortBy => 'Сортировка';
	@override String get sortDate => 'Дата';
	@override String get sortStore => 'Магазин';
	@override String get sortTotal => 'Сумма';
	@override String get sortName => 'Название';
	@override String get noReceipts => 'Сохранённых чеков пока нет';
	@override String get noPrices => 'Сохранённых цен пока нет';
	@override String get deleteReceipt => 'Удалить чек';
	@override String get deleteReceiptBody => 'Чек и все цены из него будут удалены.';
	@override String get addPrice => 'Добавить цену';
	@override String get addPriceHint => 'Без чека: цена, которую вы заплатили или знаете';
	@override String get manualSource => 'Введено вручную';
	@override String get lastPaid => 'Последняя цена';
	@override String get priceSaved => 'Цена сохранена';
	@override String itemsInReceipt({required Object count}) => 'Товаров: ${count}';
	@override String get search => 'Поиск товара';
	@override String get viewImage => 'Фото чека';
	@override String get noImage => 'Для этого чека фото не сохранено';
	@override String get pdfFile => 'Чек из PDF-файла';
	@override String get filter => 'Фильтр';
	@override String get filterAll => 'Все';
	@override String get periodAll => 'За всё время';
	@override String get period30 => '30 дней';
	@override String get period90 => '90 дней';
	@override String get sourceReceipt => 'Из чеков';
	@override String get sourceManual => 'Введены вручную';
	@override String get deleteProduct => 'Удалить товар';
	@override String get deleteProductBody => 'Все сохранённые цены этого товара будут удалены.';
	@override String get pickFromPrices => 'Выбрать из моих цен';
	@override String get pickerTitle => 'Мои товары';
	@override String existingPrice({required Object price}) => 'Уже известно: ${price}';
	@override String get keepNew => 'Новая цена';
	@override String get keepOld => 'Старая цена';
	@override String get keepAverage => 'Среднее';
	@override String get deleteReceiptOnly => 'Удалить только чек';
	@override String get deleteReceiptOnlyHint => 'Цены из него останутся';
	@override String get deleteReceiptAndPrices => 'Удалить чек и его цены';
	@override String get deleteAll => 'Удалить все цены';
	@override String get deleteAllBody => 'Все цены, чеки и настройки будут удалены. Отменить нельзя.';
	@override String get pricingTitle => 'Какую цену использовать';
	@override String get pricingLatest => 'Последняя';
	@override String get pricingAverage => 'Среднее по всем';
	@override String get pricingStore => 'По магазину';
	@override String get pricingReceipts => 'Выбранные чеки';
	@override String pricingActive({required Object price}) => 'Используется: ${price}';
	@override String get history => 'История цен';
	@override String get noStore => 'Без магазина';
	@override String get pricingSaved => 'Выбор сохранён';
	@override String get renameStore => 'Переименовать магазин';
	@override String get storeName => 'Название магазина';
	@override String get allStores => 'Все магазины';
	@override String get applyFilters => 'Применить';
	@override String get clearFilters => 'Сбросить';
}

// Path: unit
class _Translations$unit$ru extends Translations$unit$he {
	_Translations$unit$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get gram => 'г';
	@override String get kilogram => 'кг';
	@override String get milliliter => 'мл';
	@override String get liter => 'л';
	@override String get teaspoon => 'ч. л.';
	@override String get tablespoon => 'ст. л.';
	@override String get cup => 'стакан';
	@override String get unit => 'шт.';
	@override String get pinch => 'щепотка';
	@override String get unspecified => '—';
}

// Path: image
class _Translations$image$ru extends Translations$image$he {
	_Translations$image$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get add => 'Добавить фото';
	@override String get change => 'Изменить фото';
	@override String get gallery => 'Выбрать из галереи';
	@override String get camera => 'Сделать фото';
	@override String get remove => 'Удалить фото';
	@override String get generate => 'Создать с помощью ИИ';
	@override String get generating => 'Создаём изображение… это займёт несколько секунд';
	@override String get generateFailed => 'Не удалось создать изображение, попробуйте ещё раз';
	@override String get coverTitle => 'Какую обложку создать?';
	@override String get coverHint => 'Выберите категорию, напишите что-нибудь или и то и другое';
	@override String get coverFreeText => 'Свободный текст, например: бургеры';
	@override String get coverRequired => 'Выберите категорию или напишите что-нибудь';
	@override String get coverGenerate => 'Создать обложку';
	@override String get themeKids => 'Детское';
	@override String get themeHealthy => 'Здоровое';
	@override String get themeIndulgent => 'Вкусное и сытное';
	@override String get themeSweets => 'Сладкое и выпечка';
	@override String get themeMeat => 'Мясо и гриль';
	@override String get themeVegan => 'Веганское';
	@override String get themeHolidays => 'Праздники';
	@override String get themeQuick => 'Быстро и просто';
	@override String get webSearch => 'Поиск в Google Картинках';
	@override String get webSearchTitle => 'Поиск картинки';
	@override String get webSearchHint => 'Что искать? например: кубе со свёклой';
	@override String get webSearchEmpty => 'Картинки не найдены, попробуйте другие слова';
	@override String get webSearchFailed => 'Поиск не удался, попробуйте ещё раз';
	@override String get webSearchQuota => 'Дневной лимит поиска изображений исчерпан. Попробуйте завтра';
	@override String get webSearchUnavailable => 'Поиск картинок сейчас недоступен';
	@override String get webSearchEnd => 'Это все результаты';
	@override String get webSearchDownloadFailed => 'Не удалось загрузить эту картинку, попробуйте другую';
}

// Path: nav
class _Translations$nav$ru extends Translations$nav$he {
	_Translations$nav$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get library => 'Книги';
	@override String get recipes => 'Рецепты';
	@override String get mealPlan => 'Меню';
	@override String get groceries => 'Покупки';
	@override String get settings => 'Настройки';
	@override String get community => 'Сообщество';
}

// Path: update
class _Translations$update$ru extends Translations$update$he {
	_Translations$update$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get forcedTitle => 'Требуется обновление';
	@override String get forcedBody => 'Эта версия EasyPlate больше не поддерживается. Обновите приложение, чтобы продолжить.';
	@override String get optionalTitle => 'Вышла новая версия';
	@override String get optionalBody => 'Обновите приложение, чтобы получить последние улучшения.';
	@override String get updateNow => 'Обновить';
	@override String get later => 'Пропустить';
}

// Path: ads
class _Translations$ads$ru extends Translations$ads$he {
	_Translations$ads$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get badge => 'Реклама';
	@override String freeViewsLeft({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count,
		one: 'На сегодня осталось бесплатных рецептов: ${count}',
		other: 'На сегодня осталось бесплатных рецептов: ${count}',
	);
	@override String rewardedViewsLeft({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count,
		one: 'На сегодня осталось открытий за короткое видео: ${count}',
		other: 'На сегодня осталось открытий за короткое видео: ${count}',
	);
	@override String get sharedQuotaReached => 'Вы достигли дневного лимита общих рецептов. Завтра он обнулится!';
	@override String get unlockRecipeTitle => 'Открыть общий рецепт';
	@override String unlockRecipeMessage({required Object count}) => 'Посмотрите короткое видео, чтобы открыть этот рецепт (осталось на сегодня: ${count})';
	@override String aiQuotaLeft({required Object remaining, required Object total}) => 'На сегодня осталось ИИ-извлечений: ${remaining}/${total}';
	@override String get aiQuotaReached => 'Вы достигли дневного лимита ИИ-извлечений. Завтра снова откроется!';
	@override String aiQuotaWeekLeft({required Object remaining, required Object total}) => 'на этой неделе: ${remaining}/${total}';
	@override String aiWeeklyQuotaReached({required Object n}) => 'Вы использовали ${n} ИИ-извлечения этой недели. Они обновятся в воскресенье. В Premium недельного лимита нет.';
	@override String get aiLockedHint => 'Для извлечения по ссылке нужно посмотреть короткое видео';
	@override String get unlockAiTitle => 'Извлечь рецепт с помощью ИИ';
	@override String unlockAiMessage({required Object count}) => 'Посмотрите короткое видео, чтобы извлечь рецепт по ссылке (осталось на сегодня: ${count})';
	@override String get watchVideo => 'Смотреть видео';
	@override String get parseWithVideo => 'Посмотреть видео и разобрать';
	@override String get blockedForToday => 'Закрыто на сегодня';
	@override String get loadingVideo => 'Загрузка видео...';
	@override String get videoNotCompleted => 'Видео не досмотрено, рецепт остаётся закрытым';
	@override String get videoUnavailable => 'Сейчас нет доступного видео, попробуйте через минуту';
}

// Path: premium
class _Translations$premium$ru extends Translations$premium$he {
	_Translations$premium$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'EasyPlate Premium';
	@override String get headline => 'Без рекламы, больше ИИ';
	@override String get subtitle => 'Всё, что умеет EasyPlate, и гораздо больше ИИ каждый день.';
	@override String get benefitNoAds => 'Без рекламы в лентах сообщества';
	@override String get benefitShared => 'Общие рецепты без дневного лимита';
	@override String benefitAi({required Object count}) => 'Извлечение рецептов с помощью ИИ из любой ссылки, до ${count} в день';
	@override String get periodWeekly => 'Еженедельно';
	@override String get periodMonthly => 'Ежемесячно';
	@override String get periodTwoMonth => 'Раз в 2 месяца';
	@override String get periodThreeMonth => 'Ежеквартально';
	@override String get periodSixMonth => 'Раз в 6 месяцев';
	@override String get periodAnnual => 'Ежегодно';
	@override String get periodLifetime => 'Навсегда';
	@override String get bestValue => 'Выгоднее всего';
	@override String subscribeFor({required Object price}) => 'Оформить за ${price}';
	@override String buyFor({required Object price}) => 'Купить за ${price}';
	@override String get restore => 'Восстановить покупки';
	@override String get restored => 'Подписка восстановлена';
	@override String get nothingToRestore => 'Покупок для восстановления не найдено';
	@override String get activeTitle => 'Premium активен';
	@override String get activeBody => 'Спасибо! Реклама и дневные лимиты отключены для этого аккаунта.';
	@override String get manage => 'Управление подпиской';
	@override String get cancel => 'Отменить подписку';
	@override String get cancelNote => 'Отмена отключает автопродление. Премиум остаётся активным до конца уже оплаченного периода. Возврат средств не производится.';
	@override String get unavailable => 'Подписки сейчас недоступны. Попробуйте позже.';
	@override String get purchaseFailed => 'Покупка не завершена';
	@override String get purchased => 'Добро пожаловать в Premium!';
	@override String get legal => 'Подписка продлевается автоматически в конце каждого периода, если не отменить её минимум за 24 часа до окончания. Оплата списывается с аккаунта магазина; управлять подпиской или отменить её можно в настройках магазина.';
	@override String get terms => 'Условия использования';
	@override String get privacy => 'Политика конфиденциальности';
	@override String startFor({required Object price}) => 'Начать за ${price}';
	@override String get startFree => 'Начать бесплатно';
	@override String get free => 'Бесплатно';
	@override String introDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'в первый день',
		other: 'первые ${n} дн.',
	);
	@override String introWeeks({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'в первую неделю',
		other: 'первые ${n} нед.',
	);
	@override String introMonths({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'в первый месяц',
		other: 'первые ${n} мес.',
	);
	@override String introYears({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: 'в первый год',
		other: 'первые ${n} г.',
	);
	@override String introPaidTerms({required Object price, required Object span, required Object then}) => '${price} ${span}, затем ${then}. Цена изменится автоматически.';
	@override String introFreeTerms({required Object span, required Object then}) => 'Бесплатно ${span}, затем ${then}. Списание начнётся автоматически.';
	@override String get redeem => 'У меня есть промокод';
	@override String get redeemTitle => 'Промокод';
	@override String get redeemHint => 'Введите полученный код';
	@override String get redeemConfirm => 'Активировать в магазине';
	@override String get perWeekly => 'в неделю';
	@override String get perMonthly => 'в месяц';
	@override String get perTwoMonth => 'раз в 2 месяца';
	@override String get perThreeMonth => 'раз в 3 месяца';
	@override String get perSixMonth => 'раз в 6 месяцев';
	@override String get perAnnual => 'в год';
	@override String get tierPro => 'Pro';
	@override String get tierDuo => 'Pro Duo';
	@override String get tierFamily => 'Pro Family';
	@override String get tierProHint => 'Один аккаунт';
	@override String get tierDuoHint => '2 аккаунта, всё синхронизировано';
	@override String get tierFamilyHint => 'До 6 аккаунтов, всё синхронизировано';
	@override String benefitHousehold({required Object n}) => 'Общий аккаунт на ${n} человек: рецепты, планы и списки синхронизированы';
	@override String get switchTitle => 'Смена пакета';
	@override String get switchHint => 'Перейти на другой пакет можно в любой момент. Смена вступает в силу сразу, а оставшееся время текущего пакета засчитывается.';
	@override String get switchInherited => 'Ваш пакет предоставлен семьёй. Сменить его может только тот, кто платит за семью.';
	@override String get currentPlan => 'Ваш пакет';
	@override String switchTo({required Object price}) => 'Перейти за ${price}';
	@override String get switched => 'Пакет изменён';
	@override String get webRow => 'Оформить или управлять подпиской на сайте';
	@override String get webRowHint => 'Карта, Apple Pay или Google Pay, без комиссии магазина';
	@override String get webManagedTitle => 'Подписка куплена на сайте';
	@override String get webManagedBody => 'Смена тарифа, отмена и способ оплаты — в вашем аккаунте на сайте.';
	@override String get otherStoreBody => 'Ваш тариф куплен в другом магазине приложений (App Store или Google Play). Сменить или отменить его можно там.';
	@override String get paymentPending => 'Платёж ожидает подтверждения. Премиум включится сам, когда он пройдёт, покупать заново не нужно.';
	@override String get webOpen => 'Открыть сайт';
	@override String get webLinkFailed => 'Не удалось открыть сайт. Попробуйте ещё раз.';
}

// Path: upsell
class _Translations$upsell$ru extends Translations$upsell$he {
	_Translations$upsell$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get channelName => 'Предложения Премиум';
	@override String get nudge1Title => 'Вас ждёт бесплатный пробный Премиум';
	@override String get nudge1Body => 'Без рекламы, больше ИИ каждый день и все закрытые инструменты. Отмена в любой момент.';
	@override String get nudge3Title => 'Что готовим на этой неделе?';
	@override String get nudge3Body => 'С Премиум добавляйте рецепт из любой ссылки, видео или файла без рекламы. Попробуйте бесплатно.';
	@override String get nudge5Title => 'Пробный период всё ещё доступен';
	@override String get nudge5Body => 'Попробуйте Премиум бесплатно, без обязательств. Отмена в одно касание в настройках магазина.';
	@override String get abandonedTitle => 'Ещё думаете?';
	@override String get abandonedBody => 'Премиум всё ещё ждёт: без рекламы и больше ИИ каждый день. Отмена в любой момент в настройках магазина.';
	@override String get quotaPremium => 'Премиум: без видео и без ожидания';
	@override String get quotaSpentTitle => 'Лимит на сегодня исчерпан';
	@override String get quotaSpentPitch => 'В Премиум больше возможностей каждый день, без видео и без рекламы.';
	@override String get quotaSpentConfirm => 'Попробовать Премиум';
	@override String get notNow => 'Не сейчас';
	@override String get seePlans => 'Посмотреть Премиум';
	@override String get tryFree => 'Попробовать бесплатно';
	@override String tryFreeDays({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} день бесплатно',
		few: '${n} дня бесплатно',
		many: '${n} дней бесплатно',
		other: '${n} дня бесплатно',
	);
	@override String momentTitle({required Object n}) => 'Уже сохранено рецептов: ${n}!';
	@override String momentBody({required Object count}) => 'С Премиум: до ${count} ИИ-анализов в день без видео, без рекламы и все инструменты, закрытые в бесплатном аккаунте.';
	@override String get headlineB => 'Больше готовьте, меньше ищите';
	@override String get headlineC => 'Ваша кухня на новом уровне';
	@override String get colFree => 'Бесплатно';
	@override String get colPremium => 'Премиум';
	@override String get rowAi => 'ИИ-анализ рецептов';
	@override String perDayWithVideo({required Object n}) => '${n} в день, с видео';
	@override String perDayAndWeekWithVideo({required Object n, required Object w}) => '${n} в день, до ${w} в неделю, с видео';
	@override String perDay({required Object n}) => 'До ${n} в день';
	@override String get none => '—';
	@override String get rowAds => 'Реклама';
	@override String get adsYes => 'Есть';
	@override String get adsNo => 'Нет';
	@override String get rowShared => 'Рецепты сообщества';
	@override String sharedFree({required Object n, required Object m}) => '${n} в день + ${m} с видео';
	@override String get noDailyLimit => 'Без дневного лимита';
	@override String get cancelAnytime => 'Без обязательств. Отмена в любой момент в настройках магазина.';
	@override String get continueFree => 'Продолжить бесплатно';
}

// Path: walkthrough
class _Translations$walkthrough$ru extends Translations$walkthrough$he {
	_Translations$walkthrough$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Обучение';
	@override String get start => 'Запустить обучение';
	@override String get startHint => 'Пошаговая экскурсия по всем возможностям приложения';
	@override String get startFull => 'Начать полную экскурсию';
	@override String get focused => 'Показать подсказку по действию';
	@override String get next => 'Далее';
	@override String get finish => 'Готово';
	@override String get skipStep => 'Пропустить шаг';
	@override String get close => 'Закрыть обучение';
	@override String stepOf({required Object current, required Object total}) => 'Шаг ${current} из ${total}';
	@override String get tapHint => 'Нажмите на выделенную область или «Далее»';
	@override String get bookTitle => 'Справочник EasyPlate';
	@override String get bookSubtitle => 'Всё, что умеет приложение, глава за главой. Примеры в этой книге не сохраняются; живой тур выполняет настоящие действия, а поля уже заполнены.';
	@override String get contents => 'Оглавление';
	@override String chapter({required Object number}) => 'Глава ${number}';
	@override String get backToContents => 'К оглавлению';
	@override String get stepsTitle => 'Шаги';
	@override String get welcomeTitle => 'Добро пожаловать в EasyPlate';
	@override String get welcomeBody => 'Пройдём вместе по основным действиям и выполним их по-настоящему: поля уже заполнены за вас. Любой шаг можно пропустить, или закрыть тур и запустить его снова с экрана поддержки.';
	@override late final _Translations$walkthrough$topics$ru topics = _Translations$walkthrough$topics$ru._(_root);
	@override late final _Translations$walkthrough$demo$ru demo = _Translations$walkthrough$demo$ru._(_root);
	@override String get demoRecipes => 'Примеры рецептов';
	@override String get demoRecipesHint => 'Так выглядят рецепты в приложении. Нажмите на рецепт, чтобы увидеть его страницу целиком: время, темы, аллергены, ингредиенты и шаги.';
	@override String get demoBooks => 'Примеры книг';
	@override String get demoBooksHint => 'Так выглядит книга рецептов. Нажмите на книгу, чтобы открыть её, листать страницы и переходить из оглавления.';
	@override String get demoOnly => 'Только пример, не сохраняется';
}

// Path: whatsNew
class _Translations$whatsNew$ru extends Translations$whatsNew$he {
	_Translations$whatsNew$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Что нового в EasyPlate';
	@override String pageOf({required Object current, required Object total}) => '${current} из ${total}';
	@override String releasedIn({required Object version}) => 'Версия ${version}';
	@override String get next => 'Далее';
	@override String get gotIt => 'Понятно';
	@override String get tryIt => 'Попробовать';
	@override String get close => 'Закрыть';
	@override String get premiumTag => 'Премиум';
	@override String get supportTitle => 'Что нового';
	@override String get supportHint => 'Главное в последней версии, страница за страницей';
	@override String get nothingYet => 'Пока нет заметок о выпуске';
}

// Path: feedback
class _Translations$feedback$ru extends Translations$feedback$he {
	_Translations$feedback$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Связаться с поддержкой';
	@override String get subtitle => 'Ошибка, идея или вопрос? Выберите причину, напишите нам, и мы ответим прямо здесь, в чате.';
	@override String get reasonLabel => 'Причина обращения';
	@override String get reasonHint => 'Выберите причину…';
	@override late final _Translations$feedback$reasons$ru reasons = _Translations$feedback$reasons$ru._(_root);
	@override String get messageLabel => 'Сообщение';
	@override String get messageHint => 'Расскажите, что случилось или чего вы хотите…';
	@override String get send => 'Отправить';
	@override String get sent => 'Спасибо! Сообщение отправлено, скоро ответим.';
	@override String get failed => 'Не удалось отправить, попробуйте позже';
	@override String get myConversations => 'Мои обращения';
	@override String get noConversations => 'Обращений пока нет';
	@override String get chatTitle => 'Чат с поддержкой';
	@override String get team => 'Команда EasyPlate';
	@override String get you => 'Вы';
	@override String get replyHint => 'Написать ответ…';
	@override String get waitingForReply => 'Мы получили сообщение и ответим здесь.';
	@override String get viaShefi => 'через Шефи';
	@override String get details => 'Детали';
	@override String get conversationGone => 'Этого обращения больше нет';
	@override String get admin => 'Входящие отзывы';
	@override String get all => 'Все';
	@override String get bugs => 'Ошибки';
	@override String get suggestions => 'Предложения';
	@override String get none => 'Сообщений пока нет';
	@override String version({required Object version}) => 'Версия ${version}';
	@override String get notAllowed => 'Этот экран только для администратора';
	@override String userWrote({required Object date}) => 'Пользователь · ${date}';
	@override String get bug => 'Ошибка';
	@override String get suggestion => 'Предложение';
	@override String get closedNotice => 'Команда закрыла это обращение. Его можно читать, но не писать в нём; для нового вопроса откройте новое.';
	@override String get threadFull => 'Этот разговор заполнен. Начните новый, чтобы продолжить писать.';
	@override String closedConversations({required Object n}) => 'Закрытые обращения (${n})';
	@override String get noOpenConversations => 'Нет открытых обращений';
	@override String get closedTag => 'Закрыто';
	@override String get dailyLimit => 'Вы достигли дневного лимита новых обращений в поддержку. Попробуйте завтра или напишите в уже открытое обращение.';
}

// Path: adminBilling
class _Translations$adminBilling$ru extends Translations$adminBilling$he {
	_Translations$adminBilling$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Пользователи';
	@override String get all => 'Все';
	@override String get paying => 'Платят';
	@override String get problems => 'Проблемы';
	@override String get searchHint => 'Поиск по имени, почте, телефону или uid';
	@override String get none => 'Нет аккаунтов для показа';
	@override String get premium => 'Премиум';
	@override String get free => 'Бесплатно';
	@override String untilDate({required Object date}) => 'До ${date}';
	@override String get adminLocked => 'Задано админом';
	@override String get viaRevenueCat => 'Из RevenueCat';
	@override String get sandbox => 'Sandbox';
	@override String lastEvent({required Object type, required Object date}) => '${type} · ${date}';
	@override String product({required Object id}) => 'Продукт: ${id}';
	@override String eventsCount({required Object count}) => '${count} событий';
	@override String get grant => 'Дать премиум';
	@override String get revoke => 'Снять премиум';
	@override String get release => 'Вернуть RevenueCat';
	@override String get releaseHint => 'Задано вручную: следующее событие RevenueCat игнорируется до снятия блокировки.';
	@override String get granted => 'Премиум выдан';
	@override String get revoked => 'Премиум снят';
	@override String get released => 'Снова под управлением RevenueCat';
	@override String revokeConfirm({required Object name}) => 'Снять премиум у ${name}?';
	@override String get problemPaidNotPremium => 'Оплатил, но аккаунт не премиум';
	@override String get problemNoEntitlement => 'Покупка пришла без entitlement (продукт не привязан в RevenueCat)';
	@override String get orphanTitle => 'Покупки без аккаунта';
	@override String get orphanBody => 'Чеки, пришедшие под анонимным id RevenueCat, без пользователя для разблокировки';
	@override String summary({required Object premium, required Object problems, required Object total}) => '${premium} премиум · ${problems} проблем · ${total} аккаунтов';
	@override String get noEntitlementTag => 'Без entitlement';
}

// Path: adminDashboard
class _Translations$adminDashboard$ru extends Translations$adminDashboard$he {
	_Translations$adminDashboard$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Панель управления';
	@override String get tabDashboard => 'Обзор';
	@override String get tabSubscriptions => 'Пользователи';
	@override String get tabTickets => 'Обращения';
	@override String get rangeToday => 'Сегодня';
	@override String get rangeMonth => '30 дней';
	@override String get rangeAll => 'Всё';
	@override String get aiCost => 'Стоимость ИИ';
	@override String get aiCostHint => 'токены × прайс';
	@override String get revenue => 'Доход';
	@override String get revenueNone => 'Платежей за период нет';
	@override String sandboxNote({required Object count}) => '${count} sandbox-платежей не учтено';
	@override String paymentsCount({required Object count}) => '${count} платежей';
	@override String get aiCalls => 'Запросы ИИ';
	@override String cacheSaved({required Object count}) => '${count} из кэша (бесплатно)';
	@override String errorsCount({required Object count}) => '${count} ошибок';
	@override String get tokens => 'Токены';
	@override String tokensHint({required Object input, required Object output}) => 'вход ${input} · выход ${output}';
	@override String get usersTotal => 'Всего пользователей';
	@override String newUsers({required Object count}) => '${count} новых';
	@override String disabledCount({required Object count}) => '${count} заблокировано';
	@override String get premiumUsers => 'Платящие';
	@override String freeCount({required Object count}) => '${count} бесплатных';
	@override String get freeUsers => 'Бесплатные';
	@override String get activeUsers => 'Активные пользователи ИИ';
	@override String get costPerUser => 'Стоимость на активного';
	@override String get tickets => 'Обращения';
	@override String unreadCount({required Object count}) => '${count} новых';
	@override String get chartCost => 'Стоимость ИИ по дням';
	@override String get chartCalls => 'Запросы ИИ по дням';
	@override String get chartSignups => 'Регистрации по дням';
	@override String get chartPlatform => 'Пользователи по платформам';
	@override String get chartPlan => 'Бесплатные и платящие';
	@override String get chartKinds => 'Запросы по функциям';
	@override String get chartModels => 'Стоимость по моделям';
	@override String get chartVersions => 'Версии приложения';
	@override String get platformIos => 'iOS';
	@override String get platformAndroid => 'Android';
	@override String get platformUnknown => 'Неизвестно';
	@override String get noAiUsage => 'За этот период ИИ не использовался';
	@override String get unknownModel => 'нет в прайсе';
	@override String get usersCost => 'Стоимость по пользователям';
	@override String usersCount({required Object count}) => '${count} пользователей';
	@override String get searchUser => 'Поиск по имени, почте или uid';
	@override String showAll({required Object count}) => 'Показать всех (${count})';
	@override String callsCount({required Object count}) => '${count} запросов';
	@override String get content => 'Контент и сообщество';
	@override String get sharedRecipes => 'Общие рецепты';
	@override String get forumPosts => 'Темы форума';
	@override String get withPush => 'Устройств с push';
	@override String get cacheEntries => 'Ссылок в кэше';
	@override String get cacheHits => 'Попаданий в кэш (сэкономлено запросов)';
	@override String get config => 'Удалённые настройки';
	@override String get environment => 'Среда';
	@override String get prod => 'Production';
	@override String get dev => 'Dev';
	@override String get adsEnabled => 'Реклама';
	@override String get adsFailOpen => 'Открывать без рекламы';
	@override String get on => 'Вкл';
	@override String get off => 'Выкл';
	@override String get feedInterval => 'Интервал рекламы в ленте';
	@override String get quotaSharedFree => 'Бесплатных просмотров в день';
	@override String get quotaSharedRewarded => 'Просмотров за видео в день';
	@override String get quotaAiRewarded => 'ИИ за видео в день';
	@override String get quotaAiRewardedWeekly => 'Бесплатный ИИ в неделю';
	@override String get quotaAiPremium => 'ИИ для премиум в день';
	@override String get minVersion => 'Минимальная версия';
	@override String get latestVersion => 'Версия в магазине';
	@override String get thisBuild => 'Эта сборка';
	@override String get pricing => 'Прайс на токены';
	@override String get pricingHint => 'Доллары США за миллион токенов. Значения по умолчанию — оценка, обновите их по прайсу Google.';
	@override String get editPricing => 'Изменить прайс';
	@override String get priceInput => 'Вход';
	@override String get priceOutput => 'Выход';
	@override String get priceCached => 'Вход из кэша';
	@override String get usdToIls => 'Курс USD/ILS';
	@override String get pricingSaved => 'Прайс сохранён';
	@override String loadedAt({required Object date}) => 'Обновлено ${date}';
	@override String get kindText => 'Текст';
	@override String get kindUrl => 'Ссылка';
	@override String get kindSocial => 'Соцсеть';
	@override String get kindSocialVideo => 'Видео (сервер)';
	@override String get kindVideo => 'Видео';
	@override String get kindSearch => 'Поиск';
	@override String get kindImage => 'Изображение';
	@override String get kindReceipt => 'Чек';
	@override String get kindNutrition => 'Питание';
	@override String get kindRefine => 'Правка';
	@override String get kindGenerate => 'Генерация';
	@override String get allTime => 'за всё время';
	@override String get recentCalls => 'Последние запросы';
	@override String get noCalls => 'Запросов нет';
	@override String get cacheHit => 'кэш';
	@override String get statusOk => 'ок';
	@override String get pushTitle => 'Заголовок (необязательно)';
	@override String get pushBody => 'Текст сообщения';
	@override String get send => 'Отправить';
	@override String get blocked => 'Заблокированные';
	@override String get disable => 'Заблокировать аккаунт';
	@override String get enable => 'Разблокировать';
	@override String get blockMessageHint => 'Что увидит пользователь при попытке войти';
	@override String get disabledDone => 'Аккаунт заблокирован';
	@override String get enabledDone => 'Блокировка снята';
	@override String get deleteAccount => 'Удалить аккаунт';
	@override String deleteAccountConfirm({required Object name}) => 'Удалить ${name} навсегда? Пользователь, его рецепты, книги и меню будут удалены без возможности восстановления.';
	@override String get deleted => 'Аккаунт удалён';
	@override String get sendPush => 'Отправить уведомление';
	@override String get noPush => 'У этого устройства нет push-токена — сообщение появится только на экране уведомлений';
	@override String get pushSent => 'Уведомление отправлено';
	@override String get sendPushAll => 'Уведомить всех';
	@override String broadcastConfirm({required Object count}) => 'Отправить сообщение всем пользователям (${count})?';
	@override String broadcastDone({required Object items, required Object sent, required Object failed}) => 'Записано в ${items} ящиков · ${sent} push доставлено · ${failed} не удалось';
	@override String platformTag({required Object platform, required Object version}) => '${platform} · v${version}';
	@override String lastSeen({required Object date}) => 'Был(а) ${date}';
	@override String disabledSince({required Object message}) => 'Причина блокировки: ${message}';
	@override String get unread => 'Новые';
	@override String get markAllRead => 'Прочитал всё';
	@override String get allRead => 'Все обращения отмечены прочитанными';
	@override String get noUnread => 'Новых обращений нет';
	@override String get deleteTicket => 'Удалить обращение';
	@override String deleteTicketConfirm({required Object name}) => 'Удалить обращение от ${name}?';
	@override String get ticketDeleted => 'Обращение удалено';
	@override String get reply => 'Ответить';
	@override String get replyHint => 'Ответ придёт пользователю в уведомления (и push на телефон)';
	@override String get replySent => 'Ответ отправлен';
	@override String yourReply({required Object date}) => 'Ваш ответ · ${date}';
	@override String get markRead => 'Отметить прочитанным';
	@override String get markUnread => 'Отметить непрочитанным';
	@override String get pricingSync => 'Синхронизировать цены из Google';
	@override String pricingSynced({required Object count}) => '${count} моделей обновлено из каталога Google Cloud Billing';
	@override String pricingSyncFailed({required Object reason}) => 'Синхронизация не удалась: ${reason}';
	@override String pricingSourceCatalog({required Object date}) => 'Источник: Google Cloud Billing (реальный прайс) · ${date}';
	@override String pricingSourceManual({required Object date}) => 'Источник: введено вручную · ${date}';
	@override String get pricingSourceDefaults => 'Только оценка — нажмите синхронизацию, чтобы получить реальные цены Google';
	@override String get searchPrice => 'Google Search grounding (\$ за 1 000 запросов)';
	@override String rateLine({required Object rate, required Object date}) => '${rate} · обновляется раз в неделю · ${date}';
	@override String searchesCount({required Object count}) => '${count} поисков';
	@override String get rangeCustom => 'Выбрать';
	@override String customRange({required Object from, required Object to}) => '${from} – ${to} · нажмите, чтобы изменить';
	@override String get priceImageOutput => 'Вывод изображений';
	@override String dataSince({required Object date}) => 'Данные собираются с ${date}. Более ранние списания Google здесь не учтены.';
	@override String grantTitle({required Object name}) => 'Премиум для ${name} — на сколько?';
	@override String get grantForever => 'Навсегда (пока не отменю)';
	@override String get grantWeek => 'Неделя';
	@override String get grantMonth => 'Месяц';
	@override String get grantYear => 'Год';
	@override String get grantRange => 'Точный диапазон дат';
	@override String grantedUntil({required Object date}) => 'Премиум выдан до ${date}';
	@override String grantStarts({required Object date}) => 'Начнётся ${date}';
	@override String cappedAccounts({required Object count}) => 'Показаны только первые ${count} аккаунтов';
	@override String cappedEvents({required Object count}) => 'Показаны только первые ${count} событий покупки';
	@override String get chartActions => 'Что делали с ИИ';
	@override String get whatTheyDid => 'Что делали';
	@override late final _Translations$adminDashboard$actions$ru actions = _Translations$adminDashboard$actions$ru._(_root);
	@override late final _Translations$adminDashboard$subHistory$ru subHistory = _Translations$adminDashboard$subHistory$ru._(_root);
	@override late final _Translations$adminDashboard$osPlan$ru osPlan = _Translations$adminDashboard$osPlan$ru._(_root);
	@override String premiumSince({required Object date}) => 'Premium с ${date}';
	@override String cancelledOn({required Object date}) => 'Отменил ${date}';
	@override String get chartCategories => 'По разделам';
	@override late final _Translations$adminDashboard$categories$ru categories = _Translations$adminDashboard$categories$ru._(_root);
}

// Path: assistant
class _Translations$assistant$ru extends Translations$assistant$he {
	_Translations$assistant$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Шефи';
	@override String get subtitle => 'Ваш су-шеф: вопросы, планы, покупки, готовка';
	@override String get placeholder => 'Спросите или скажите, что сделать…';
	@override String get send => 'Отправить';
	@override String get thinking => 'Думаю…';
	@override String working({required Object tool}) => 'Выполняю: ${tool}';
	@override String welcome({required Object name}) => 'Привет, ${name}! Я могу добавить покупки, спланировать неделю, импортировать рецепты по ссылке, запустить режим готовки и не только. Что делаем?';
	@override String get error => 'Что-то пошло не так. Попробуйте снова.';
	@override String get quotaReached => 'Дневной лимит ИИ исчерпан. Откроется завтра.';
	@override String get premiumOnly => 'Ассистент входит в EasyPlate Premium';
	@override String get unlock => 'Открыть Premium';
	@override String get clear => 'Новый разговор';
	@override String get openResult => 'Открыть';
	@override String get done => 'Готово';
	@override String get undone => 'Отменено';
	@override String get confirmTitle => 'Удалить?';
	@override String confirmBody({required Object what}) => '${what} будет удалено.';
	@override String notFound({required Object name}) => 'Не нашёл «${name}».';
	@override String get listTitle => 'Список покупок';
	@override String addedItems({required Object count}) => 'Добавлено: ${count}';
	@override String plannedMeal({required Object day, required Object slot}) => 'Запланировано на ${day} · ${slot}';
	@override String get recipeSaved => 'Рецепт сохранён';
	@override String get cookStarted => 'Режим готовки запущен';
	@override String timerSet({required Object n}) => 'Таймер на шаг ${n}';
	@override String get prefSaved => 'Настройка сохранена';
	@override String get needsPremium => 'Для этого нужен EasyPlate Premium.';
	@override String results({required Object count}) => 'Результатов: ${count}';
	@override late final _Translations$assistant$suggest$ru suggest = _Translations$assistant$suggest$ru._(_root);
	@override String get whichList => 'В какой список?';
	@override String get listCreated => 'Список создан';
	@override String get offTopic => 'Я здесь для готовки, рецептов, планов питания и покупок. Спросите что угодно про кухню, и я помогу!';
	@override String get welcomeAnon => 'Привет! Я могу добавить покупки, спланировать неделю, импортировать рецепты по ссылке, запустить режим готовки и не только. Что делаем?';
	@override String scopedWelcome({required Object name}) => 'Что вы хотите узнать о «${name}»?';
	@override String scopedOffTopic({required Object name}) => 'Здесь я помогаю только с «${name}». Для остального откройте Шефи из меню.';
	@override String get askAboutRecipe => 'Спросить Шефи об этом рецепте';
	@override String get askAboutPlan => 'Спросить Шефи об этом меню';
	@override String get askAboutList => 'Спросить Шефи об этом списке';
	@override String get listen => 'Говорить с Шефи';
	@override String get stopListening => 'Остановить прослушивание';
	@override String get speakReplies => 'Читать ответы вслух';
	@override String get micUnavailable => 'Микрофон недоступен. Проверьте разрешения на микрофон и распознавание речи в настройках устройства.';
	@override late final _Translations$assistant$scopedPrompts$ru scopedPrompts = _Translations$assistant$scopedPrompts$ru._(_root);
	@override String get listening => 'Слушаю…';
	@override String get stop => 'Стоп';
	@override String get cancelled => 'Отменено.';
	@override String get toggleFailed => 'Не удалось обновить список. Попробуйте ещё раз.';
	@override String get roundsExhausted => 'Я не успел закончить за отведённые шаги. Попробуйте разбить просьбу на части.';
}

// Path: shareCode
class _Translations$shareCode$ru extends Translations$shareCode$he {
	_Translations$shareCode$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Код и ссылка';
	@override String get tabContact => 'Контакт';
	@override String get tabCode => 'Код или ссылка';
	@override String explain({required Object role}) => 'Любой с этим кодом может присоединиться как ${role}. Действует 30 дней.';
	@override String get create => 'Создать код';
	@override String get code => 'Код';
	@override String get link => 'Ссылка';
	@override String get copy => 'Копировать';
	@override String get copied => 'Скопировано';
	@override String get share => 'Поделиться';
	@override String get showQr => 'Показать QR';
	@override String get scanQr => 'Сканировать QR';
	@override String get enterCode => 'Ввести код';
	@override String get join => 'Присоединиться';
	@override String get joinTitle => 'Присоединиться по коду';
	@override String get joinHint => 'Вставьте полученный код или отсканируйте его QR.';
	@override String get joinPlaceholder => 'XXXXXXXX';
	@override String joined({required Object title}) => 'Готово: ${title}';
	@override String get alreadyMember => 'У вас это уже есть.';
	@override String get invalid => 'Код недействителен.';
	@override String get expired => 'Срок кода истёк.';
	@override String get revoked => 'Код отменён.';
	@override String get usedUp => 'Код исчерпан.';
	@override String get self => 'Это ваш собственный код.';
	@override String get gone => 'То, чем делился этот код, больше не существует.';
	@override String get tooManyRecipes => 'В этом доступе слишком много рецептов, чтобы присоединиться сразу. Попросите владельца разделить его.';
	@override String get failed => 'Не удалось присоединиться. Попробуйте снова.';
	@override String messageText({required Object name, required Object title, required Object code, required Object link}) => '${name} поделился «${title}» с вами в EasyPlate. Код: ${code}\n${link}';
	@override String get revoke => 'Отменить код';
	@override String limitRecipes({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} рецептов в неделю.';
	@override String limitBooks({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} книг.';
	@override String limitPlans({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} планов.';
	@override String get upgrade => 'Открыть Premium';
	@override String get scanHint => 'Наведите камеру на QR-код';
	@override String householdMessage({required Object name, required Object code, required Object link}) => '${name} приглашает вас в общий аккаунт EasyPlate. Код: ${code}\n${link}';
	@override String limitLists({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} списков покупок.';
}

// Path: household
class _Translations$household$ru extends Translations$household$he {
	_Translations$household$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Общий аккаунт';
	@override String get duo => 'Pro Duo';
	@override String get family => 'Pro Family';
	@override String seats({required Object used, required Object total}) => 'Занято мест: ${used} из ${total}';
	@override String get intro => 'Откройте общий аккаунт: рецепты, книги, планы и списки синхронизируются у всех участников, и они получают Premium вместе с вами.';
	@override String get create => 'Открыть общий аккаунт';
	@override String get nameHint => 'Название, например семья Ивановых';
	@override String get notEligible => 'Общий аккаунт входит в Pro Duo (2 аккаунта) или Pro Family (до 6 аккаунтов).';
	@override String get seePlans => 'Смотреть тарифы';
	@override String get members => 'Участники';
	@override String get owner => 'Владелец';
	@override String get you => 'Вы';
	@override String get invite => 'Пригласить участника';
	@override String inviteExplain({required num free}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(free,
		one: 'Любой, у кого есть этот код, присоединится к общему аккаунту. Свободных мест: ${free}.',
		other: 'Любой, у кого есть этот код, присоединится к общему аккаунту. Свободных мест: ${free}.',
	);
	@override String get noSeats => 'Все места заняты.';
	@override String get remove => 'Удалить';
	@override String removeConfirm({required Object name}) => 'Удалить ${name} из общего аккаунта? Доступ и Premium пропадут.';
	@override String get leave => 'Покинуть общий аккаунт';
	@override String get leaveConfirm => 'Покинуть? Сохранённое здесь остаётся в общем аккаунте; ваш аккаунт вернётся к тому, что было раньше.';
	@override String get dissolve => 'Закрыть общий аккаунт';
	@override String get dissolveConfirm => 'Закрыть общий аккаунт? Участники потеряют доступ и Premium. Ваши данные вернутся в ваш аккаунт.';
	@override String get joined => 'Добро пожаловать в общий аккаунт!';
	@override String inheritedNote({required Object name}) => 'Premium предоставлен подпиской ${name}.';
	@override String get failed => 'Не получилось. Попробуйте ещё раз.';
	@override String get full => 'В общем аккаунте нет мест.';
	@override String get inHousehold => 'Вы уже в общем аккаунте.';
	@override String get notEligibleCode => 'Тариф владельца больше не включает общий аккаунт.';
	@override String get lapsed => 'Подписка владельца закончилась; Premium участников приостановлен.';
}

// Path: homeWidgets
class _Translations$homeWidgets$ru extends Translations$homeWidgets$he {
	_Translations$homeWidgets$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Виджеты главного экрана';
	@override String get hint => 'Шефи, список покупок и меню на сегодня прямо на главном экране';
	@override String get intro => 'Добавьте виджеты EasyPlate на главный экран: спросите Шефи, добавьте в список покупок, смотрите список и меню на сегодня, не открывая приложение.';
	@override String get howToIos => 'Нажмите и удерживайте пустое место на главном экране, нажмите +, найдите EasyPlate и выберите виджет. Те же виджеты подходят для экрана блокировки.';
	@override String get howToAndroid => 'Нажмите и удерживайте пустое место на главном экране, выберите «Виджеты» и найдите EasyPlate, или нажмите «Добавить на главный экран» ниже.';
	@override String get addToHome => 'Добавить на главный экран';
	@override String installed({required Object count}) => '${count} на главном экране';
	@override String get pinFailed => 'Лаунчер не предложил добавить виджет. Добавьте его из списка виджетов главного экрана.';
	@override String get defaults => 'Значения по умолчанию для новых виджетов';
	@override String get defaultsHint => 'Каждый виджет можно потом изменить в его настройках (долгое нажатие на виджет).';
	@override String get defaultList => 'Список покупок';
	@override String get openList => 'Открытый список';
	@override String get defaultPlan => 'План питания';
	@override String get firstPlan => 'Первый план';
	@override String get noLists => 'Списка покупок пока нет';
	@override String get noPlans => 'Плана питания пока нет';
	@override String get followApp => 'Как в приложении';
	@override String get voiceOpen => 'Шефи открывается и слушает';
	@override String get voiceOpenHint => 'Кнопка Шефи сразу включает микрофон';
	@override String get widgetAssistant => 'Спросить Шефи';
	@override String get widgetAssistantHint => 'Кнопка, открывающая Шефи, при желании с микрофоном, и быстрые вопросы.';
	@override String get widgetGroceryAdd => 'Быстрое добавление в список';
	@override String get widgetGroceryAddHint => 'Введите или продиктуйте продукт прямо в выбранный список.';
	@override String get widgetGroceryList => 'Список покупок';
	@override String get widgetGroceryListHint => 'Что осталось купить; отмечайте продукты прямо в виджете.';
	@override String get widgetTodayMenu => 'Меню на сегодня';
	@override String get widgetTodayMenuHint => 'Блюда на сегодня из выбранного плана, каждый день.';
	@override String get askShefi => 'Спросить Шефи';
	@override String get tapToAsk => 'Что готовим?';
	@override String get speak => 'Говорить';
	@override String get quickAdd => 'Быстрое добавление';
	@override String get addItem => 'Добавить продукт';
	@override String get itemHint => 'Что купить?';
	@override String get add => 'Добавить';
	@override String get todayMenu => 'Меню на сегодня';
	@override String get today => 'Сегодня';
	@override String get noMeals => 'На сегодня ничего не запланировано';
	@override String get noPlan => 'Плана питания пока нет';
	@override String get emptyList => 'Список пуст';
	@override String get allDone => 'Всё куплено';
	@override String get remainingNative => '{n} осталось купить';
	@override String get signIn => 'Войдите в EasyPlate, чтобы увидеть списки';
	@override String get openApp => 'Открыть EasyPlate';
	@override String get showChecked => 'Показывать и отмеченные';
	@override String get pendingSync => 'Синхронизируется при открытии приложения';
	@override String get configTitle => 'Настройки виджета';
	@override String get prompt1 => 'Что приготовить сегодня?';
	@override String get prompt2 => 'Чего не хватает в списке?';
	@override String get prompt3 => 'Спланируй мою неделю';
	@override String get demo1 => 'Молоко';
	@override String get demo2 => 'Хлеб';
	@override String get demo3 => 'Яйца';
}

// Path: feature
class _Translations$feature$ru extends Translations$feature$he {
	_Translations$feature$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get comingSoon => 'Скоро';
	@override String get comingSoonMessage => 'Эта функция скоро появится';
	@override String get maintenance => 'Обслуживание';
	@override String get maintenanceMessage => 'Эта функция на обслуживании и временно недоступна. Скоро вернёмся';
	@override String get unavailable => 'Эта функция сейчас недоступна';
	@override String get premiumOnly => 'Премиум';
	@override String get premiumOnlyMessage => 'Эта функция для подписчиков Премиум';
	@override String get premiumOnlyTitle => 'Только для Премиум';
	@override String premiumOnlyFor({required Object name}) => 'Функция «${name}» доступна только подписчикам Премиум';
	@override String get goPremium => 'Перейти на Премиум';
}

// Path: featureName
class _Translations$featureName$ru extends Translations$featureName$he {
	_Translations$featureName$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get books => 'Книги рецептов';
	@override String get mealPlans => 'Планы питания';
	@override String get groceryLists => 'Списки покупок';
	@override String get community => 'Сообщество';
	@override String get ingestText => 'Рецепт из текста';
	@override String get ingestWebSearch => 'Поиск рецепта в интернете';
	@override String get ingestLink => 'Рецепт по ссылке';
	@override String get ingestSocialVideo => 'Рецепт из видео';
	@override String get ingestAiRequest => 'Запрос рецепта у ИИ';
	@override String get ingestFile => 'Рецепт из файла';
	@override String get ingestAutoChannel => 'Автовыбор категории при добавлении рецепта';
	@override String get ingestPasteAutoRun => 'Автоанализ вставленной ссылки';
	@override String get ingestRecent => 'Недавние запросы при добавлении рецепта';
	@override String get ingestVoice => 'Голосовой ввод при добавлении рецепта';
	@override String get saveToBookPrompt => 'Предложение добавить в книгу после сохранения';
	@override String get clipboardLinkPrompt => 'Ссылка из буфера обмена';
	@override String get ingestPhoto => 'Рецепт из фото';
	@override String get reviewStickySave => 'Закреплённая кнопка сохранения';
	@override String get bulkImport => 'Импорт нескольких рецептов';
	@override String get recipeQuickMenu => 'Быстрое меню по долгому нажатию';
	@override String get undoInsteadOfConfirm => 'Отмена вместо подтверждения';
	@override String get rememberLastChoices => 'Запоминать последний выбор';
	@override String get recentCooked => 'Недавно / чаще всего готовили';
	@override String get planAutofill => 'Заполнить неделю';
	@override String get planCopyWeek => 'Копировать прошлую неделю';
	@override String get groceryVoiceAdd => 'Голосовое добавление в список';
	@override String get groceryAisleSort => 'Сортировка по отделам';
	@override String get groceryCheckAll => 'Купил всё';
	@override String get textSize => 'Размер текста';
	@override String get cookVoiceNext => '«Дальше» голосом в режиме готовки';
	@override String get shareIn => 'Импорт из другого приложения';
	@override String get saveWithAi => 'Сохранение с ИИ';
	@override String get cookMode => 'Режим готовки';
	@override String get cookTimers => 'Таймеры готовки';
	@override String get nutrition => 'Питательная ценность';
	@override String get recipeImageAi => 'Картинка от ИИ';
	@override String get recipeImageSearch => 'Поиск картинок Google';
	@override String get groceryFromRecipe => 'Список покупок из рецепта';
	@override String get sharedRecipes => 'Общие рецепты';
	@override String get forum => 'Форум';
	@override String get likes => 'Лайки';
	@override String get shareRecipes => 'Обмен рецептами';
	@override String get shareBooks => 'Обмен книгами';
	@override String get sharePlans => 'Обмен планами';
	@override String get shareGroceryLists => 'Обмен списками покупок';
	@override String get shareCodes => 'Коды доступа';
	@override String get households => 'Семья';
	@override String get priceBook => 'Книга цен';
	@override String get receiptScan => 'Сканирование чека';
	@override String get groceryCost => 'Примерная стоимость';
	@override String get shoppingReminder => 'Напоминание о покупках';
	@override String get multiShoppingDays => 'Несколько дней покупок';
	@override String get assistant => 'Шефи (помощник)';
	@override String get notifications => 'Уведомления';
	@override String get pushReplyMyPost => 'Ответ на мой пост';
	@override String get pushReplyThread => 'Ответ в обсуждении';
	@override String get pushShareInvite => 'Приглашение к обмену';
	@override String get pushSharedUpdate => 'Изменение общего рецепта';
	@override String get pushAdminReply => 'Ответ поддержки';
	@override String get pushAnnouncements => 'Объявления';
	@override String get premium => 'Премиум';
	@override String get contentTranslation => 'Перевод контента';
	@override String get theming => 'Оформление';
	@override String get walkthrough => 'Обучение';
	@override String get tutorialBook => 'Руководство';
	@override String get feedback => 'Обратная связь';
	@override String get assistantScoped => 'Шефи внутри элемента';
	@override String get assistantVoice => 'Голос с Шефи';
	@override String get singleSession => 'Одно устройство на аккаунт';
	@override String get phoneOptional => 'Регистрация без телефона (Google/Apple)';
	@override String get homeWidgets => 'Виджеты главного экрана';
	@override String get wakeWord => 'Эй, Шефи';
	@override String get voiceAssistants => 'Шефи в Siri и Gemini';
	@override String get shefiLauncher => 'Значок Шефи';
	@override String get whatsNew => 'Что нового';
	@override String get supportChat => 'Чат поддержки';
	@override String get storeReview => 'Запрос оценки в магазине';
	@override String get quickActions => 'Быстрые действия значка';
	@override String get webCheckout => 'Покупка на сайте';
	@override String get socialVideoPhoto => 'Картинка из видео';
	@override String get recipeSourceLink => 'Ссылка на оригинальный рецепт';
	@override String get deleteRecipe => 'Удаление рецепта';
	@override String get ingredientSections => 'Заголовки групп ингредиентов';
	@override String get recipeSuggestions => 'Подбор рецептов по предпочтениям';
	@override String get webCheckoutIl => 'Покупка на сайте (Израиль)';
	@override String get webCheckoutIntl => 'Покупка на сайте (за рубежом)';
	@override String get whatsappBot => 'Бот WhatsApp для списка покупок';
	@override String get profanityFilter => 'Фильтр ругательств';
	@override String get rateApp => 'Кнопка оценки в магазине';
	@override String get paywallFirstRun => 'Экран Премиум после регистрации';
	@override String get paywallMoments => 'Предложение Премиум в удачный момент';
	@override String get paywallOnQuota => 'Предложение Премиум при исчерпании лимита';
	@override String get trialNudges => 'Напоминания о пробном Премиум';
	@override String get notificationActions => 'Действие по нажатию на сообщение';
	@override String get bookCookMode => 'Кнопка готовки в книге';
	@override String get cookTimerRange => 'Выбор длины таймера из диапазона';
	@override String get cookVoiceReadStep => 'Читать шаг при переходе';
	@override String get mostCookedList => 'Список самых приготовляемых';
	@override String get recipeViewModes => 'Варианты отображения рецептов';
	@override String get recipeReorder => 'Порядок рецептов перетаскиванием';
	@override String get bookReorder => 'Порядок книг перетаскиванием';
}

// Path: wakeWord
class _Translations$wakeWord$ru extends Translations$wakeWord$he {
	_Translations$wakeWord$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Эй, Шефи';
	@override String get hint => 'Начните разговор с Шефи голосом, не касаясь телефона';
	@override String get intro => 'Скажите «Эй, Шефи», и Шефи откроется и будет слушать. Можно продолжить той же фразой, и Шефи сразу ответит.';
	@override List<String> get examples => [
		'Эй, Шефи',
		'Эй, Шефи, что приготовить сегодня?',
		'Эй, Шефи, добавь молоко в список покупок',
		'Эй, Шефи, поставь таймер на десять минут',
	];
	@override String get enable => 'Слушать «Эй, Шефи»';
	@override String get enableHint => 'Микрофон открыт только для распознавания слов активации. Ничего не записывается и не сохраняется.';
	@override String get closedTitle => 'Когда приложение закрыто';
	@override String get background => 'Даже когда приложение закрыто';
	@override String get backgroundHint => 'Прослушивание продолжается в фоне с постоянным уведомлением, а микрофон отображается как используемый. Распознавание идёт на телефоне и расходует мало батареи. Оно приостанавливается при выключенном экране, а после перезагрузки приложение нужно открыть один раз.';
	@override String get openDirectly => 'Открывать сразу из фона';
	@override String get openDirectlyHint => 'Без разрешения «Поверх других приложений» Шефи появится уведомлением, на которое нужно нажать. Нажмите, чтобы разрешить.';
	@override String get openDirectlyGranted => 'Разрешено: Шефи открывается сразу, даже из другого приложения';
	@override String get siriBody => 'В iOS закрытое приложение не может пользоваться микрофоном. Когда приложение закрыто, просто скажите Siri:';
	@override List<String> get siriPhrases => [
		'Привет, Siri, эй, Шефи',
		'Привет, Siri, поговорить с Шефи в Easy Plate',
	];
	@override String get privacyAndroid => 'На Android «Эй, Шефи» распознаётся на самом телефоне небольшой моделью, без интернета: пока фраза не прозвучала, звук не покидает устройство. В распознавание речи Google уходит только просьба, сказанная после неё. EasyPlate не записывает и не хранит звук.';
	@override String get privacyIos => 'Распознавание выполняется на устройстве, когда это возможно, иначе через речевой сервис Apple. EasyPlate не записывает и не хранит звук.';
	@override String get permissionTitle => 'Нужен микрофон';
	@override String get permissionDenied => 'Чтобы слышать «Эй, Шефи», приложению нужен микрофон (а в iOS ещё и распознавание речи).';
	@override String get toggleFailed => 'Сейчас не удалось изменить «Эй, Шефи». Попробуйте снова.';
	@override String get openSettings => 'Открыть настройки';
	@override String get notificationTitle => 'Шефи слушает';
	@override String get notificationBody => 'Скажите «Эй, Шефи», чтобы начать разговор';
	@override String get notificationStop => 'Остановить';
	@override String get heardTitle => 'Шефи здесь';
	@override String get heardBody => 'Нажмите, чтобы поговорить с Шефи';
	@override String get channelListening => 'Прослушивание «Эй, Шефи»';
	@override String get channelHeard => 'Шефи вас услышал';
	@override String get overlayListening => 'Шефи слушает…';
	@override String get overlayThinking => 'Шефи думает…';
	@override String get overlayNoSpeech => 'Не расслышал. Попробуйте ещё раз.';
	@override String get overlayHint => 'Напишите Шефи…';
	@override String get overlayTapToTalk => 'Нажмите на микрофон или напишите';
}

// Path: voiceAssistants
class _Translations$voiceAssistants$ru extends Translations$voiceAssistants$he {
	_Translations$voiceAssistants$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Шефи в Siri и Gemini';
	@override String get intro => 'Обращайтесь к Шефи через ассистента телефона, и в машине тоже, не открывая приложение. Шефи выполнит просьбу, а ассистент прочитает ответ.';
	@override String get iosHow => 'Скажите «Привет, Siri, эй, Шефи». Siri спросит, что нужно, и вы скажете просьбу. Работает и в CarPlay с голосовой кнопкой на руле.';
	@override List<String> get iosExamples => [
		'Добавь молоко и яйца в список покупок',
		'Что сегодня в меню?',
		'Что осталось купить?',
		'Сколько варить рис?',
	];
	@override String get androidHow => 'На Android через Gemini: скажите «открой Easy Plate» (или нажмите значок «Шефи»), и Шефи откроется, готовый слушать. Микрофон EasyPlate до этого закрыт.';
	@override String get limits => 'Голосом нельзя удалять, импортировать по ссылке или открывать экраны. Это делается в приложении.';
	@override String get signedOut => 'Чтобы поговорить с Шефи, сначала войдите в приложение EasyPlate.';
	@override String get empty => 'Я не услышал просьбу. Попробуйте ещё раз.';
	@override String get premiumOnly => 'Шефи доступен с Премиум. Обновиться можно в приложении EasyPlate.';
	@override String get unavailable => 'Шефи сейчас недоступен.';
	@override String get failed => 'Шефи не смог ответить. Попробуйте чуть позже.';
	@override String get goodbye => 'С удовольствием! Я здесь, когда понадоблюсь.';
	@override String get geminiOpensShefi => 'Открытие через Gemini ведёт к Шефи';
	@override String get geminiOpensShefiHint => 'Скажите Gemini «открой Easy Plate», и приложение откроется сразу на разговоре с Шефи, готовым слушать. До этого микрофон EasyPlate остаётся закрытым. Открытие с иконки приложения по-прежнему ведёт на главный экран.';
	@override String get geminiPanel => 'Плавающей панелью';
	@override String get geminiPanelHint => 'Шефи открывается плавающей панелью внизу экрана, поверх того, что было открыто, а не как приложение. Коснитесь вне панели, чтобы вернуться.';
}

// Path: adminConfig
class _Translations$adminConfig$ru extends Translations$adminConfig$he {
	_Translations$adminConfig$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$adminConfig$labels$ru labels = _Translations$adminConfig$labels$ru._(_root);
}

// Path: quickActions
class _Translations$quickActions$ru extends Translations$quickActions$he {
	_Translations$quickActions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get shefi => 'Поговорить с Шефи';
	@override String get groceryAdd => 'Добавить в список покупок';
	@override String get receipt => 'Добавить чек';
	@override String get support => 'Написать в поддержку';
}

// Path: countries
class _Translations$countries$ru extends Translations$countries$he {
	_Translations$countries$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get IL => 'Израиль';
	@override String get US => 'США';
	@override String get CA => 'Канада';
	@override String get GB => 'Великобритания';
	@override String get FR => 'Франция';
	@override String get RU => 'Россия';
	@override String get UA => 'Украина';
	@override String get DE => 'Германия';
	@override String get ES => 'Испания';
	@override String get IT => 'Италия';
	@override String get NL => 'Нидерланды';
	@override String get BE => 'Бельгия';
	@override String get CH => 'Швейцария';
	@override String get AE => 'ОАЭ';
	@override String get PS => 'Палестина';
	@override String get JO => 'Иордания';
	@override String get EG => 'Египет';
	@override String get MA => 'Марокко';
	@override String get ET => 'Эфиопия';
	@override String get AU => 'Австралия';
	@override String get BR => 'Бразилия';
}

// Path: whatsappBot
class _Translations$whatsappBot$ru extends Translations$whatsappBot$he {
	_Translations$whatsappBot$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подключить WhatsApp';
	@override String get hint => 'Добавляйте покупки в список сообщением в WhatsApp';
	@override String get connected => 'WhatsApp подключён';
	@override String get notConnected => 'WhatsApp не подключён';
	@override String get intro => 'Напишите боту EasyPlate в WhatsApp, что купить — «молоко, 2 батона и оливковое масло» — и покупки появятся в вашем списке.';
	@override String get howTitle => 'Как подключить';
	@override String get step1 => 'Нажмите «Получить код», чтобы получить 6-значный код.';
	@override String get step2 => 'Нажмите «Отправить код в WhatsApp» — откроется чат с ботом с готовым сообщением.';
	@override String get step3 => 'Отправьте его. Номер, с которого оно пришло, привяжется к аккаунту.';
	@override String get getCode => 'Получить код';
	@override String get yourCode => 'Ваш код привязки';
	@override String validUntil({required Object time}) => 'Действует до ${time}';
	@override String get copy => 'Копировать';
	@override String get copied => 'Код скопирован';
	@override String get sendCode => 'Отправить код в WhatsApp';
	@override String codeMessage({required Object code}) => 'Мой код привязки EasyPlate: ${code}';
	@override String get waiting => 'После отправки экран обновится сам.';
	@override String get newCode => 'Новый код';
	@override String get linkedNumber => 'Привязанный номер';
	@override String get usageTitle => 'В этом месяце';
	@override String usage({required Object used, required Object limit}) => 'Использовано ${used} из ${limit} сообщений в месяц';
	@override String get premiumTag => 'Premium';
	@override String get freeNote => 'В бесплатном тарифе есть месячный лимит. Сообщение без покупок не засчитывается.';
	@override String get quotaReached => 'Лимит месяца исчерпан. Он обнулится в начале следующего месяца, или оформите Premium.';
	@override String get upgrade => 'Перейти на Premium';
	@override String get targetList => 'В какой список добавлять';
	@override String get targetAuto => 'Автоматически (основной список)';
	@override String get targetHint => 'Общие списки здесь не показаны — бот добавляет только в ваши списки.';
	@override String get openChat => 'Открыть чат с ботом';
	@override String get unlink => 'Отвязать номер';
	@override String get unlinkConfirm => 'Отвязать номер от бота? Его сообщения больше не будут попадать в список покупок. Привязать снова можно в любой момент.';
	@override String get unlinked => 'Номер отвязан';
	@override String get unavailable => 'Подключение WhatsApp сейчас недоступно.';
	@override String get listGone => 'Этого списка больше нет или его нельзя изменить.';
	@override String get failed => 'Что-то пошло не так. Попробуйте ещё раз.';
	@override String get offline => 'Нет подключения к интернету. Проверьте его и повторите.';
	@override String get botNotReady => 'Бот ещё не настроен. Попробуйте позже.';
	@override String get cannotOpen => 'Не удалось открыть WhatsApp. Убедитесь, что он установлен.';
	@override String get retry => 'Повторить';
}

// Path: recipe.viewModes
class _Translations$recipe$viewModes$ru extends Translations$recipe$viewModes$he {
	_Translations$recipe$viewModes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вид';
	@override String get one => 'Крупно';
	@override String get oneHint => 'Один рецепт в ряд, большое фото';
	@override String get two => '2 в ряд';
	@override String get twoHint => 'Две карточки в ряд (по умолчанию)';
	@override String get four => '4 в ряд';
	@override String get fourHint => 'Маленькие фото, много рецептов сразу';
	@override String get list => 'Список';
	@override String get listHint => 'Миниатюра, название, время и калории';
	@override String get compact => 'Компактный список';
	@override String get compactHint => 'Только текст, плотно, для больших коллекций';
	@override String get magazine => 'Журнал';
	@override String get magazineHint => 'Большая карточка, затем две, по очереди';
	@override String get mosaic => 'Мозаика';
	@override String get mosaicHint => 'Две короткие рядом с одной высокой, по очереди';
	@override String get reorder => 'Порядок перетаскиванием';
	@override String get reorderHint => 'Удерживайте рецепт и перетащите его';
	@override String get reorderReset => 'Вернуть исходный порядок';
	@override String get reorderDone => 'Готово';
}

// Path: walkthrough.topics
class _Translations$walkthrough$topics$ru extends Translations$walkthrough$topics$he {
	_Translations$walkthrough$topics$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$walkthrough$topics$addRecipe$ru addRecipe = _Translations$walkthrough$topics$addRecipe$ru._(_root);
	@override late final _Translations$walkthrough$topics$myRecipes$ru myRecipes = _Translations$walkthrough$topics$myRecipes$ru._(_root);
	@override late final _Translations$walkthrough$topics$library$ru library = _Translations$walkthrough$topics$library$ru._(_root);
	@override late final _Translations$walkthrough$topics$mealPlan$ru mealPlan = _Translations$walkthrough$topics$mealPlan$ru._(_root);
	@override late final _Translations$walkthrough$topics$groceries$ru groceries = _Translations$walkthrough$topics$groceries$ru._(_root);
	@override late final _Translations$walkthrough$topics$community$ru community = _Translations$walkthrough$topics$community$ru._(_root);
	@override late final _Translations$walkthrough$topics$account$ru account = _Translations$walkthrough$topics$account$ru._(_root);
	@override late final _Translations$walkthrough$topics$settings$ru settings = _Translations$walkthrough$topics$settings$ru._(_root);
}

// Path: walkthrough.demo
class _Translations$walkthrough$demo$ru extends Translations$walkthrough$demo$he {
	_Translations$walkthrough$demo$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get bookTitle => 'Обучение';
	@override String get planName => 'Учебный план';
	@override String get mealName => 'Ужин';
	@override String get groceryItem => 'Помидоры';
	@override String get recipeText => 'Иерусалимская шакшука\n\nИнгредиенты:\n400 г протёртых томатов\n4 яйца\n1 луковица\n2 ст. л. оливкового масла\n1 ч. л. сладкой паприки\nЩепотка соли\n\nПриготовление:\n1. Разогреть оливковое масло на сковороде и обжарить лук до золотистого цвета.\n2. Добавить томаты и паприку, тушить 10 минут на слабом огне.\n3. Разбить яйца в соус, накрыть крышкой и готовить, пока белок не схватится.';
}

// Path: feedback.reasons
class _Translations$feedback$reasons$ru extends Translations$feedback$reasons$he {
	_Translations$feedback$reasons$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get bug => 'Ошибка';
	@override String get suggestion => 'Предложение';
	@override String get account => 'Аккаунт и вход';
	@override String get billing => 'Премиум и оплата';
	@override String get sharing => 'Общий доступ и партнёры';
	@override String get recipes => 'Добавление рецептов и ИИ';
	@override String get other => 'Другое';
}

// Path: adminDashboard.actions
class _Translations$adminDashboard$actions$ru extends Translations$adminDashboard$actions$he {
	_Translations$adminDashboard$actions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get recipe_text => 'Рецепт из текста';
	@override String get recipe_photo => 'Рецепт из фото';
	@override String get recipe_pdf => 'Рецепт из PDF';
	@override String get recipe_audio => 'Рецепт из записи';
	@override String get recipe_file => 'Рецепт из файла';
	@override String get recipe_url => 'Рецепт по ссылке';
	@override String get recipe_video => 'Рецепт из видео';
	@override String get recipe_generate => 'Создан новый рецепт';
	@override String get recipe_refine => 'Улучшение рецепта';
	@override String get recipe_search => 'Поиск рецептов в сети';
	@override String get recipe_suggest => 'Подборка рецептов';
	@override String get nutrition => 'Расчёт пищевой ценности';
	@override String get receipt_scan => 'Скан чека';
	@override String get image_recipe => 'Картинка для рецепта';
	@override String get image_book_cover => 'Обложка для книги';
	@override String get image_other => 'Картинка';
	@override String get assistant_chat => 'Чат с Шефи';
	@override String get translate => 'Перевод контента';
	@override String get whatsapp => 'Бот WhatsApp';
	@override String get admin => 'Контент из консоли';
	@override String get other => 'Другое';
}

// Path: adminDashboard.subHistory
class _Translations$adminDashboard$subHistory$ru extends Translations$adminDashboard$subHistory$he {
	_Translations$adminDashboard$subHistory$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'История подписки';
	@override String get empty => 'Нет событий подписки';
	@override String get joinedAt => 'Оформил Premium';
	@override String get lastCancelledAt => 'Последняя отмена';
	@override String get lastEndedAt => 'Подписка закончилась';
	@override String get renewals => 'Продления';
	@override String get sandbox => 'Тест';
	@override String by({required Object email}) => 'от ${email}';
	@override late final _Translations$adminDashboard$subHistory$steps$ru steps = _Translations$adminDashboard$subHistory$steps$ru._(_root);
	@override String get firstPaidAt => 'Первый платёж';
	@override String get lastPaidAt => 'Последний платёж';
}

// Path: adminDashboard.osPlan
class _Translations$adminDashboard$osPlan$ru extends Translations$adminDashboard$osPlan$he {
	_Translations$adminDashboard$osPlan$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Пользователи и Premium по ОС';
	@override String get os => 'ОС';
	@override String get users => 'Пользователи';
	@override String get premium => 'Premium';
	@override String get free => 'Бесплатно';
	@override String get premiumShare => '% Premium';
	@override String get ofUsers => '% от пользователей';
	@override String get ofPremium => '% от Premium';
	@override String get total => 'Итого';
	@override String get hint => '% Premium = от пользователей этой ОС';
}

// Path: adminDashboard.categories
class _Translations$adminDashboard$categories$ru extends Translations$adminDashboard$categories$he {
	_Translations$adminDashboard$categories$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get recipes => 'Рецепты';
	@override String get books => 'Книги';
	@override String get shopping => 'Покупки';
	@override String get assistant => 'Шефи';
	@override String get translate => 'Перевод';
	@override String get admin => 'Консоль';
	@override String get other => 'Другое';
}

// Path: assistant.suggest
class _Translations$assistant$suggest$ru extends Translations$assistant$suggest$he {
	_Translations$assistant$suggest$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get templates => [
		'Добавь {food} в список покупок',
		'Добавь {food} и {food2} в список',
		'Запланируй {dish} на {meal} в {day}',
		'Запланируй что-то быстрое на {meal} в {day}',
		'Что приготовить из {food} и {food2}?',
		'Импортируй рецепт из {site}',
		'Найди рецепт {dish} в интернете',
		'Начни готовить {dish}',
		'Поставь таймер на {n} минут для шага 2',
		'Составь список покупок из {dish}',
		'Создай книгу «{book}»',
		'Какие мои рецепты {diet}?',
		'Отметь {food} как купленное',
		'Убери {food} из списка',
		'Создай план на следующую неделю',
		'Что запланировано на {day}?',
		'Поменяй день покупок на {day}',
		'Предложи {diet} ужин на {day}',
		'Сколько варить яйцо вкрутую?',
		'Чем заменить {food} в рецепте?',
		'Как хранить {food}?',
		'Сколько калорий в {dish}?',
		'Какая температура духовки для {dish}?',
		'Как сделать {dish} веганским?',
		'Сколько граммов в {n} столовых ложках?',
		'Почему {dish} получился сухим?',
		'Что подать к {dish}?',
		'Можно ли заморозить {food}?',
		'Как загустить соус?',
		'Идея быстрого {diet} {meal}?',
	];
	@override List<String> get food => [
		'молоко',
		'яйца',
		'хлеб',
		'помидоры',
		'лук',
		'оливковое масло',
		'рис',
		'курицу',
		'лимоны',
		'чеснок',
		'масло',
		'муку',
		'сыр',
		'йогурт',
		'огурцы',
		'пасту',
	];
	@override List<String> get dish => [
		'шакшуку',
		'чечевичный суп',
		'пасту песто',
		'куриное карри',
		'лосось',
		'овощи вок',
		'панкейки',
		'хумус',
		'запечённые овощи',
		'банановый хлеб',
	];
	@override List<String> get day => [
		'воскресенье',
		'понедельник',
		'вторник',
		'среду',
		'четверг',
		'пятницу',
		'субботу',
		'завтра',
	];
	@override List<String> get meal => [
		'завтрак',
		'обед',
		'ужин',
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
		'блога',
	];
	@override List<String> get book => [
		'Будни',
		'Шаббат',
		'Детям',
		'Десерты',
	];
	@override List<String> get diet => [
		'вегетарианские',
		'веганские',
		'без глютена',
		'молочные',
	];
}

// Path: assistant.scopedPrompts
class _Translations$assistant$scopedPrompts$ru extends Translations$assistant$scopedPrompts$he {
	_Translations$assistant$scopedPrompts$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override List<String> get recipe => [
		'Какое КБЖУ на порцию?',
		'Как приготовить это на 8 человек?',
		'Чем заменить ингредиент, которого нет?',
		'Добавь этот рецепт в меню на завтра',
		'Создай список покупок из этого рецепта',
	];
	@override List<String> get mealPlan => [
		'Что едим сегодня?',
		'Добавь ужин на вторник',
		'Чего не хватает на этой неделе?',
		'Создай список покупок из этого меню',
		'Сколько калорий в среду?',
	];
	@override List<String> get groceryList => [
		'Что осталось купить?',
		'Добавь молоко и яйца',
		'Отметь помидоры как купленные',
		'Удали то, что я уже купил',
		'Сколько граммов в 2 стаканах муки?',
	];
}

// Path: adminConfig.labels
class _Translations$adminConfig$labels$ru extends Translations$adminConfig$labels$he {
	_Translations$adminConfig$labels$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get admin_all_features => 'Показывать администратору все функции';
	@override String get quota_whatsapp_free_monthly => 'Месячный лимит WhatsApp (бесплатно)';
	@override String get quota_whatsapp_premium_monthly => 'Месячный лимит WhatsApp (Premium)';
	@override String get paywall_headline_variant => 'Заголовок экрана Премиум (тест 0/1/2)';
	@override String get paywall_first_run_timing => 'Когда первый экран Премиум (0 сразу, 1 после рецепта)';
	@override String get upsell_recipe_moment => 'Предложение Премиум после рецепта №';
	@override String get upsell_cooldown_days => 'Дней между предложениями Премиум';
	@override String get paywall_social_proof => 'Строка доверия на экране Премиум';
}

// Path: walkthrough.topics.addRecipe
class _Translations$walkthrough$topics$addRecipe$ru extends Translations$walkthrough$topics$addRecipe$he {
	_Translations$walkthrough$topics$addRecipe$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Добавить рецепт';
	@override String get summary => 'Загрузите рецепт из любого источника, и ИИ приведёт его к единому формату: ингредиенты, количества, шаги, теги, порции и питательная ценность.';
	@override String get s1 => 'Нажмите кнопку с плюсом рядом с заголовком, чтобы добавить рецепт.';
	@override String get s2 => 'Выберите источник: вставленный текст, поиск в интернете, ссылка на сайт, видео из TikTok, Instagram, YouTube или Facebook, свободный запрос к ИИ или ввод вручную.';
	@override String get s3 => 'Здесь уже заполнен рецепт-пример, как если бы вы его вставили. Кнопка ниже отправляет его ИИ, который возвращает аккуратный рецепт для проверки, правки и сохранения. Разбор занимает до полминуты, так что оставьте его на после тура.';
}

// Path: walkthrough.topics.myRecipes
class _Translations$walkthrough$topics$myRecipes$ru extends Translations$walkthrough$topics$myRecipes$he {
	_Translations$walkthrough$topics$myRecipes$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Мои и сохранённые рецепты';
	@override String get summary => 'Рецепты, которые вы написали, и те, что сохранили из сообщества, с поиском и фильтрами по темам.';
	@override String get s1 => 'Здесь переключаются между рецептами, которые вы написали, и сохранёнными из сообщества.';
	@override String get s2 => 'Поиск по названию и фильтр по темам: мясное, молочное, вегетарианское, веганское, кошерное, без глютена и аллергия. В каждом рецепте отмечены и его аллергены.';
}

// Path: walkthrough.topics.library
class _Translations$walkthrough$topics$library$ru extends Translations$walkthrough$topics$library$he {
	_Translations$walkthrough$topics$library$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Книги рецептов';
	@override String get summary => 'Собирайте рецепты в книги с оглавлением, обложкой и перелистыванием, и делитесь целой книгой с другим аккаунтом.';
	@override String get s1 => 'Нажмите «Библиотека», чтобы перейти к книгам.';
	@override String get s2 => 'Нажмите плюс, чтобы создать новую книгу.';
	@override String get s3 => 'Название книги уже заполнено: «Обучение». Нажмите на поле, чтобы изменить его, и продолжайте.';
	@override String get s4 => 'Нажмите «Сохранить», чтобы создать книгу.';
	@override String get s5 => 'Выберите цвет корешка, по которому книги различаются на полке, и нажмите «Сохранить». Книга сразу откроется.';
	@override String get s6 => 'Это созданная вами книга. Отсюда в неё добавляют рецепты; внутри листают страницы и переходят из оглавления. Долгое нажатие на книгу на полке открывает общий доступ, обложку, переименование и удаление.';
}

// Path: walkthrough.topics.mealPlan
class _Translations$walkthrough$topics$mealPlan$ru extends Translations$walkthrough$topics$mealPlan$he {
	_Translations$walkthrough$topics$mealPlan$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Меню на неделю и питание';
	@override String get summary => 'План на всю неделю со сводкой питательности по дням, из которого строится список покупок.';
	@override String get s1 => 'Нажмите «Меню», чтобы спланировать неделю.';
	@override String get s2 => 'Нажмите здесь, чтобы создать недельный план.';
	@override String get s3 => 'Название плана уже заполнено. Ниже выберите шаблон: свободный, три приёма пищи в день или шесть.';
	@override String get s4 => 'Нажмите «Сохранить», чтобы создать план.';
	@override String get s5 => 'Расставьте рецепты по приёмам пищи каждого дня. Карточка питания суммирует калории, белки, углеводы и жиры по порциям. Нажмите на график, чтобы открыть недельную панель.';
	@override String get s6 => 'Панель: среднее за день, итог за неделю, столбец на каждый день и распределение макронутриентов. Значения оценивает ИИ для каждого рецепта, на порцию.';
	@override String get s7 => 'Кнопка «Поделиться» отправляет план другому аккаунту как редактору или зрителю. Правка с одной стороны доходит до всех.';
}

// Path: walkthrough.topics.groceries
class _Translations$walkthrough$topics$groceries$ru extends Translations$walkthrough$topics$groceries$he {
	_Translations$walkthrough$topics$groceries$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Список покупок и цены';
	@override String get summary => 'Список, построенный из плана, с отметкой уже собранного, оценкой стоимости по вашим чекам и общим доступом для тех, кто ходит за покупками с вами.';
	@override String get s1 => 'Нажмите «Покупки».';
	@override String get s2 => 'Обновление заново собирает список из всех рецептов недельного плана.';
	@override String get s3 => 'Нажмите плюс, чтобы добавить пункт вручную.';
	@override String get s4 => 'Название пункта уже заполнено. Выберите количество и единицу, или начните с товара, который уже знают ваши чеки.';
	@override String get s5 => 'Нажмите «Добавить», и пункт попадёт в список.';
	@override String get s6 => 'Нажмите здесь, чтобы открыть книгу цен.';
	@override String get s7 => 'Отсканируйте чек, и цена каждого товара сохранится. Список покупок получит оценку стоимости, а медианные цены сообщества дополнят то, что вы ещё не покупали.';
	@override String get shefi => 'Спросите Шефи об этом списке: чего не хватает для блюда, что заменить, или добавьте позиции голосом.';
}

// Path: walkthrough.topics.community
class _Translations$walkthrough$topics$community$ru extends Translations$walkthrough$topics$community$he {
	_Translations$walkthrough$topics$community$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сообщество';
	@override String get summary => 'Рецепты, которыми делятся все, и форум вопросов и ответов.';
	@override String get s1 => 'Нажмите «Сообщество».';
	@override String get s2 => 'Общие рецепты и форум. Ставьте лайк рецепту, теме или ответу, сохраняйте рецепт себе и прикрепляйте рецепт к ответу на форуме.';
	@override String get s3 => 'Кнопка «Поделиться» публикует один из ваших рецептов в сообществе.';
}

// Path: walkthrough.topics.account
class _Translations$walkthrough$topics$account$ru extends Translations$walkthrough$topics$account$he {
	_Translations$walkthrough$topics$account$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Аккаунт, премиум и настройки';
	@override String get summary => 'Уведомления о приглашениях к общему доступу, и аккаунт с премиумом, общим доступом, настройками и режимом отображения.';
	@override String get s1 => 'Уведомления: приглашения к общим книгам и планам, и обновления.';
	@override String get s2 => 'Нажмите на фото, чтобы открыть аккаунт.';
	@override String get s3 => 'Премиум: больший дневной лимит разборов ИИ и без рекламы. Бесплатный аккаунт получает дневную квоту, которую расширяет короткое видео.';
	@override String get s4 => 'Общий доступ: кто делится с вами книгами, планами и списками покупок, и чем поделились вы.';
	@override String get s5 => 'Нажмите «Настройки».';
	@override String get s6 => 'Режим отображения: светлый, тёмный или как на устройстве. В настройках также язык, пищевые предпочтения и аллергены. Это руководство можно запустить снова с экрана поддержки в аккаунте.';
	@override String get shefi => 'Шефи, умный помощник: эта плавающая кнопка открывает чат. Спросите текстом или голосом — Шефи ответит, добавит в план, соберёт список или запустит режим готовки. Внутри рецепта, плана или списка кнопка «Спросить Шефи» говорит только об этом элементе.';
}

// Path: walkthrough.topics.settings
class _Translations$walkthrough$topics$settings$ru extends Translations$walkthrough$topics$settings$he {
	_Translations$walkthrough$topics$settings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки и предпочтения';
	@override String get summary => 'Каждая строка настроек и предпочтений: профиль, доступ, уведомления, язык, оформление, удаление аккаунта, день покупок, цены, питание и книги.';
	@override String get s1 => 'Нажмите «Настройки»: здесь аккаунт и приложение.';
	@override String get s2 => 'Профиль: имя и фото, которые видят те, с кем вы делитесь, и привязанные способы входа.';
	@override String get s3 => 'Общий доступ: кто делится с вами рецептами, книгами, меню и списками, и чем поделились вы. Вход по коду или QR тоже начинается здесь.';
	@override String get s4 => 'Нажмите «Настройки уведомлений».';
	@override String get s5 => 'Push-уведомления: главный выключатель. Выключен — ничего не отправляется; ниже вы выбираете, что отправлять: ответы, приглашения, обновления и сообщения команды.';
	@override String get s6 => 'Напоминания о дне покупок: когда напомнить перед походом в магазин. Планируются на устройстве, независимо от push.';
	@override String get s7 => 'Язык: смена переводит и ваши рецепты, книги, меню и списки.';
	@override String get s8 => 'Оформление: светлое, тёмное или как на устройстве. Выбор сохраняется в аккаунте и переходит с вами на следующее устройство.';
	@override String get s9 => 'Удалить аккаунт: безвозвратно удаляет аккаунт и всё его содержимое после подтверждения. Подписка в магазине отменяется отдельно.';
	@override String get s10 => 'Снова в аккаунте: нажмите «Предпочтения» — как приложение ведёт себя для вас.';
	@override String get s11 => 'День покупок: день, вокруг которого строится список покупок и на который настроены напоминания.';
	@override String get s12 => 'Цены сообщества: когда включено, цены из ваших чеков анонимно попадают в средние, а строки, которые вы не покупали, оцениваются по ним.';
	@override String get s13 => 'Пищевые предпочтения и аллергены: отметьте их здесь, и приложение выделит их в рецептах и общих рецептах.';
	@override String get s14 => 'Быстрое перелистывание книг: прыжок на далёкую страницу переворачивает одну страницу. Выключено — листаются все страницы по пути.';
	@override String get s15 => 'Звуки: звуковые эффекты при перелистывании и действиях. Можно выключить.';
}

// Path: adminDashboard.subHistory.steps
class _Translations$adminDashboard$subHistory$steps$ru extends Translations$adminDashboard$subHistory$steps$he {
	_Translations$adminDashboard$subHistory$steps$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Оформил Premium';
	@override String get trial => 'Начал пробный период';
	@override String get renewed => 'Продление';
	@override String cancelled({required Object date}) => 'Отменил · Premium до ${date}';
	@override String get cancelledNoDate => 'Отменил';
	@override String get uncancelled => 'Передумал отменять';
	@override String get ended => 'Подписка закончилась';
	@override String get billingIssue => 'Проблема с оплатой';
	@override String get changedPlan => 'Сменил тариф';
	@override String get oneTime => 'Разовая покупка';
	@override String get paused => 'Приостановлена';
	@override String get transferred => 'Перенесена';
	@override String get refunded => 'Возврат денег';
	@override String adminGrant({required Object date}) => 'Выдано админом · до ${date}';
	@override String get adminGrantForever => 'Выдано админом · бессрочно';
	@override String get adminRevoke => 'Снято админом';
	@override String other({required Object type}) => 'Событие: ${type}';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Easy Plate',
			'common.save' => 'Сохранить',
			'common.cancel' => 'Отмена',
			'common.ok' => 'ОК',
			'common.next' => 'Далее',
			'common.back' => 'Назад',
			'common.like' => 'Нравится',
			'common.increase' => 'Увеличить',
			'common.decrease' => 'Уменьшить',
			'common.filters' => 'Фильтры',
			'common.done' => 'Готово',
			'common.add' => 'Добавить',
			'common.edit' => 'Изменить',
			'common.delete' => 'Удалить',
			'common.search' => 'Поиск',
			'common.retry' => 'Повторить',
			'common.loading' => 'Загрузка...',
			'common.error' => 'Произошла ошибка',
			'common.or' => 'или',
			'common.missingInfo' => '[нет данных]',
			'common.networkError' => 'Нет подключения к интернету',
			'common.loadFailed' => 'Не удалось загрузить. Проверьте подключение и попробуйте снова',
			'common.landscapeHint' => 'Удобнее в горизонтальном режиме',
			'common.rotateLandscape' => 'Повернуть',
			'common.rotatePortrait' => 'Вернуть портрет',
			'auth.welcome' => 'Добро пожаловать в EasyPlate',
			'auth.subtitle' => 'Войдите, чтобы сохранять рецепты',
			'auth.signIn' => 'Вход',
			'auth.signUp' => 'Регистрация',
			'auth.signOut' => 'Выйти',
			'auth.email' => 'Эл. почта',
			'auth.emailHint' => 'name@example.com',
			'auth.password' => 'Пароль',
			'auth.passwordHint' => 'Минимум 6 символов',
			'auth.continueWithGoogle' => 'Войти через Google',
			'auth.continueWithPhone' => 'Войти по телефону',
			'auth.continueWithEmail' => 'Войти по почте',
			'auth.phoneNumber' => 'Номер телефона',
			'auth.phoneHint' => '0501234567',
			'auth.countryCode' => 'Код',
			'auth.countrySearch' => 'Поиск страны или кода',
			'auth.countryNotFound' => 'Страна не найдена',
			'auth.sendCode' => 'Отправить код',
			'auth.smsCode' => 'Код из SMS',
			'auth.codeSentTo' => ({required Object phone}) => 'Мы отправили код на ${phone}',
			'auth.verify' => 'Подтвердить',
			'auth.resendCode' => 'Отправить снова',
			'auth.resendIn' => ({required Object seconds}) => 'Отправить снова через ${seconds} с',
			'auth.forgotPassword' => 'Забыли пароль',
			'auth.resetSent' => 'Письмо для сброса отправлено',
			'auth.noAccount' => 'Нет аккаунта? Зарегистрируйтесь',
			'auth.haveAccount' => 'Есть аккаунт? Войдите',
			'auth.invalidEmail' => 'Неверный адрес эл. почты',
			'auth.passwordTooShort' => 'Пароль должен содержать минимум 6 символов',
			'auth.invalidPhone' => 'Неверный номер телефона',
			'auth.phoneNeedsCountryCode' => 'Укажите код страны, например +7 912 345 67 89',
			'auth.codeRequired' => 'Введите полученный код',
			'auth.errorUnauthorized' => 'Введённые данные неверны',
			'auth.errorNetwork' => 'Нет подключения к интернету',
			'auth.errorUnknown' => 'Не удалось войти, попробуйте снова',
			'auth.signOutTitle' => 'Выйти?',
			'auth.signOutBody' => 'Чтобы вернуться к рецептам, нужно будет войти снова.',
			'auth.errorOperationNotAllowed' => 'Этот способ входа сейчас недоступен',
			'auth.errorTooManyRequests' => 'Слишком много попыток. Повторите через несколько минут',
			'auth.errorInvalidPhone' => 'Неверный номер телефона',
			'auth.errorEmailInUse' => 'Эта почта уже зарегистрирована',
			'auth.verifyEmailTitle' => 'Подтвердите почту',
			'auth.verifyEmailBody' => ({required Object email}) => 'Мы отправили ссылку на ${email}. Откройте её и вернитесь сюда.',
			'auth.resendEmail' => 'Отправить ссылку снова',
			'auth.emailResent' => 'Ссылка отправлена снова',
			'auth.checkVerification' => 'Я подтвердил',
			'auth.stillNotVerified' => 'Почта ещё не подтверждена',
			'auth.linkPhone' => 'Подтвердить телефон',
			'auth.phoneLinked' => 'Телефон подтверждён',
			'auth.phoneAlreadyUsed' => 'Этот номер уже привязан к другому аккаунту',
			'auth.emailAlreadyLinked' => 'К аккаунту уже привязана почта',
			'auth.addEmailPassword' => 'Добавить почту и пароль',
			'auth.verified' => 'Подтверждено',
			'auth.linkGoogle' => 'Привязать аккаунт Google',
			'auth.googleLinked' => 'Привязан',
			'auth.googleAlreadyUsed' => 'Этот аккаунт Google уже привязан к другому пользователю',
			'auth.googleAlreadyLinked' => 'Аккаунт Google уже привязан',
			'auth.phoneGateTitle' => 'Подтвердите телефон',
			'auth.phoneGateBody' => 'Каждый аккаунт подтверждается по телефону. Мы отправим вам код в SMS.',
			'auth.changeNumber' => 'Изменить номер',
			'auth.signInTitle' => 'Вход',
			'auth.phoneFirstHint' => 'Впервые здесь? Продолжите с телефоном или Google.',
			'auth.errorAccountExistsDifferentCredential' => 'Этот адрес уже принадлежит другому аккаунту. Войдите тем способом, которым регистрировались.',
			'auth.errorCredentialInUse' => 'Эти данные уже принадлежат другому аккаунту',
			'auth.continueWithApple' => 'Войти через Apple',
			'auth.linkApple' => 'Привязать аккаунт Apple',
			'auth.appleLinked' => 'Привязан',
			'auth.appleAlreadyUsed' => 'Этот аккаунт Apple уже принадлежит другому пользователю',
			'auth.appleAlreadyLinked' => 'Аккаунт Apple уже привязан',
			'auth.blockedTitle' => 'Аккаунт заблокирован',
			'auth.blockedBody' => 'Этот аккаунт заблокирован администратором приложения. За подробностями напишите нам с экрана поддержки.',
			'auth.phoneClaimedTitle' => 'Этот номер принадлежит существующему аккаунту',
			'auth.phoneClaimedBody' => ({required Object phone}) => 'Номер ${phone} уже связан с другим аккаунтом EasyPlate. Чтобы попасть в тот аккаунт и к его рецептам, войдите так же, как раньше (Google, Apple или почта), и подтвердите номер там заново.',
			'auth.phoneClaimedSignIn' => 'Войти в мой существующий аккаунт',
			'auth.phoneClaimedCreateNew' => 'Всё равно создать новый аккаунт',
			'auth.phoneClaimedCreateNewConfirm' => 'Для этого номера будет открыт новый пустой аккаунт. Существующий аккаунт останется как есть, но с этим номером в него больше не войти.',
			'auth.sessionOtherDeviceTitle' => 'Вход выполнен на другом устройстве',
			'auth.sessionOtherDeviceBody' => ({required Object platform, required Object since}) => 'Этот аккаунт сейчас открыт на ${platform}${since}. Им можно пользоваться только на одном устройстве: выйдите там, затем нажмите «Повторить».',
			'auth.sessionSince' => ({required Object date}) => ' с ${date}',
			'auth.sessionExpiredTitle' => 'Срок входа истёк',
			'auth.sessionExpiredBody' => 'Вход действует до месяца. Войдите снова, чтобы продолжить.',
			'auth.sessionRetry' => 'Повторить',
			'auth.platformIos' => 'iPhone',
			'auth.platformAndroid' => 'телефоне Android',
			'auth.platformOther' => 'другом устройстве',
			'auth.sessionRequestRelease' => 'Запросить отключение',
			'auth.sessionRequestSent' => 'Мы отправили запрос подключённому устройству. Как только оно выйдет, вы войдёте здесь автоматически.',
			'auth.sessionRequestQueued' => 'Не удалось отправить уведомление на другое устройство. Запрос появится там при следующем открытии приложения.',
			'auth.sessionRequestFailed' => 'Не удалось отправить запрос. Попробуйте чуть позже.',
			'auth.sessionRequestDeclined' => 'Другое устройство решило остаться в аккаунте.',
			'auth.sessionRequestTakeover' => ({required Object when}) => 'Если другое устройство не ответит, вы войдёте здесь ${when}, а оно выйдет из аккаунта.',
			'auth.sessionTakeover' => 'Нет доступа к другому устройству – войти здесь',
			'auth.sessionTakeoverTitle' => 'Вход на этом устройстве',
			'auth.sessionTakeoverBody' => ({required Object phone}) => 'Мы отправим новый код на ${phone}. После подтверждения аккаунт перейдёт на это устройство, а другое выйдет из аккаунта.',
			'auth.sessionTakeoverNoPhone' => 'В аккаунте нет номера телефона, поэтому подтвердить здесь нельзя. Попросите выйти или напишите в поддержку.',
			'auth.sessionTakeoverFailed' => 'Не удалось перенести аккаунт на это устройство. Попробуйте ещё раз.',
			'auth.reverifyTitle' => 'Подтвердите телефон ещё раз',
			'auth.reverifyBody' => ({required Object phone}) => 'В целях безопасности подтвердите телефон ещё раз перед удалением аккаунта. Мы отправим новый код на ${phone}.',
			'auth.reverifyNoPhone' => 'У этого аккаунта нет номера телефона, поэтому его нельзя подтвердить здесь. Чтобы удалить аккаунт, обратитесь в поддержку.',
			'auth.socialTakeoverBody' => ({required Object provider}) => 'Мы ещё раз подтвердим аккаунт через ${provider}. После подтверждения аккаунт перейдёт на это устройство, а другое выйдет из аккаунта.',
			'auth.socialReverifyBody' => ({required Object provider}) => 'В целях безопасности ещё раз подтвердите аккаунт через ${provider} перед удалением.',
			'auth.socialReverifyButton' => ({required Object provider}) => 'Подтвердить через ${provider}',
			'auth.sessionReleaseTitle' => 'Другое устройство хочет войти',
			'auth.sessionReleaseBody' => ({required Object platform}) => 'Устройство (${platform}) хочет войти в ваш аккаунт. Выйти на этом устройстве?',
			'auth.sessionReleaseConfirm' => 'Выйти здесь',
			'auth.sessionReleaseStay' => 'Остаться',
			'auth.sessionReleasePushTitle' => 'Запрос на отключение',
			'auth.sessionReleasePushBody' => 'Другое устройство хочет войти в ваш аккаунт. Нажмите, чтобы решить.',
			'profile.setupTitle' => 'Последние детали',
			'profile.setupSubtitle' => 'Чтобы знать, как к вам обращаться',
			'profile.fullName' => 'Полное имя',
			'profile.fullNameHint' => 'Иван Иванов',
			'profile.fullNameRequired' => 'Укажите полное имя',
			'profile.photo' => 'Фото профиля',
			'profile.addPhoto' => 'Добавить фото',
			'profile.phoneOptional' => 'Телефон (необязательно)',
			'profile.emailOptional' => 'Почта (необязательно)',
			'profile.save' => 'Завершить регистрацию',
			'profile.saving' => 'Сохранение...',
			'profile.saveFailed' => 'Не удалось сохранить профиль',
			'profile.myProfile' => 'Мой профиль',
			'onboarding.lookAndLanguage' => 'Оформление и язык',
			'onboarding.welcomeTitle' => 'Добро пожаловать в EasyPlate',
			'onboarding.welcomeSubtitle' => 'Планируйте меню, готовьте и делайте покупки — всё в одном месте',
			'onboarding.shoppingDayTitle' => 'Какой у вас день еженедельных покупок?',
			'onboarding.dietaryTitle' => 'Каковы ваши пищевые предпочтения?',
			'onboarding.dietarySubtitle' => 'Можно выбрать несколько',
			'onboarding.finish' => 'Начнём',
			'onboarding.saveFailed' => 'Не удалось сохранить ваш выбор. Проверьте подключение и попробуйте снова.',
			'dietary.meat' => 'Мясное',
			'dietary.dairy' => 'Молочное',
			'dietary.vegetarian' => 'Вегетарианское',
			'dietary.vegan' => 'Веганское',
			'dietary.kosher' => 'Кошерное',
			'dietary.glutenFree' => 'Без глютена',
			'dietary.allergy' => 'Аллергия',
			'allergens.title' => 'Аллергены',
			'allergens.avoid' => 'Я избегаю:',
			'allergens.pick' => 'Отметить аллергены',
			'allergens.contains' => 'Содержит',
			'allergens.mayContain' => 'Может содержать',
			'allergens.gluten' => 'Глютен',
			'allergens.milk' => 'Молоко',
			'allergens.eggs' => 'Яйца',
			'allergens.fish' => 'Рыба',
			'allergens.shellfish' => 'Морепродукты',
			'allergens.peanuts' => 'Арахис',
			'allergens.treeNuts' => 'Орехи',
			'allergens.sesame' => 'Кунжут',
			'allergens.soy' => 'Соя',
			'weekday.sunday' => 'Воскресенье',
			'weekday.monday' => 'Понедельник',
			'weekday.tuesday' => 'Вторник',
			'weekday.wednesday' => 'Среда',
			'weekday.thursday' => 'Четверг',
			'weekday.friday' => 'Пятница',
			'weekday.saturday' => 'Суббота',
			'settings.title' => 'Настройки',
			'settings.dietaryPreferences' => 'Пищевые предпочтения',
			'settings.shoppingDay' => 'День покупок',
			'settings.shoppingDays' => 'Дни покупок',
			'settings.shoppingDaysHint' => 'Выберите один или несколько дней в неделю. Напоминания приходят перед каждым из них.',
			'settings.language' => 'Язык',
			'settings.appearance' => 'Оформление',
			'settings.themeSystem' => 'Как в системе',
			'settings.themeLight' => 'Светлая',
			'settings.themeDark' => 'Тёмная',
			'settings.textSize' => 'Размер текста',
			'settings.textSizeNormal' => 'Обычный',
			'settings.textSizeLarge' => 'Крупный',
			'settings.textSizeExtraLarge' => 'Очень крупный',
			'settings.textSizePreview' => 'Так будет выглядеть текст в приложении',
			'settings.soundEffects' => 'Звуковые эффекты (перелистывание страниц)',
			'settings.fastPageTurn' => 'Быстрое перелистывание',
			'settings.fastPageTurnHint' => 'Переход из оглавления или быстрой навигации переворачивает одну страницу до цели. Выключите, чтобы листать все страницы по пути.',
			'settings.sharedAccess' => 'Управление доступом',
			'settings.noSharedAccess' => 'Вы ещё не делились книгами или списками',
			'settings.communityPrices' => 'Средние цены сообщества',
			'settings.communityPricesHint' => 'Если у вас нет своей цены на товар, показывать медианную цену, которой поделились другие',
			'settings.shoppingReminders' => 'Напоминания о дне покупок',
			'settings.shoppingRemindersHint' => 'Отправляются устройством по выбранному дню покупок',
			'settings.reminderTwoDaysBefore' => 'За два дня (вечером)',
			'settings.reminderDayBefore' => 'За день (вечером)',
			'settings.reminderSameDayMorning' => 'В день покупок (утром)',
			'settings.reminderSameDayAfternoon' => 'В день покупок (днём)',
			'settings.translatingContent' => 'Переводим ваши рецепты и меню…',
			'settings.translatedContent' => ({required Object count}) => 'Переведено элементов: ${count}',
			'settings.translationPartialTitle' => 'Перевод не завершён',
			'settings.translationPartial' => ({required Object count}) => '${count} элементов остались на своём языке. Попробуйте позже.',
			'settings.translationFailed' => 'Не удалось перевести. Содержимое осталось на своём языке.',
			'settings.saveFailed' => 'Не удалось сохранить изменение. Проверьте подключение и попробуйте снова.',
			'settings.account' => 'Аккаунт',
			'settings.notifications' => 'Уведомления',
			'settings.notificationsHint' => 'Какие оповещения вы получаете и как',
			'settings.settingsHint' => 'Аккаунт, уведомления, язык и оформление',
			'settings.dangerZone' => 'Опасная зона',
			'settings.deleteAccount' => 'Удалить аккаунт',
			'settings.deleteAccountHint' => 'Безвозвратно удалить аккаунт и всё его содержимое',
			'settings.rateApp' => 'Оцените нас в магазине',
			'settings.rateAppHint' => 'Пара звёзд и доброе слово помогают другим найти нас',
			'settings.rateAppFailed' => 'Не удалось открыть магазин. Попробуйте позже.',
			'settings.deleteAccountTitle' => 'Удалить аккаунт навсегда?',
			'settings.deleteAccountBody' => 'Ваш аккаунт, рецепты, книги, планы питания, списки покупок, чеки, фото, посты и ответы будут безвозвратно удалены с наших серверов и с этого устройства, восстановить их будет невозможно. То, чем вы делились, исчезнет и у тех, с кем вы делились. Активная подписка не отменяется автоматически: отмените её в App Store или Google Play.',
			'settings.deleteAccountConfirm' => 'Удалить навсегда',
			'settings.deletingAccount' => 'Удаляем аккаунт…',
			'settings.deleteAccountFailed' => 'Не удалось удалить аккаунт. Попробуйте ещё раз или напишите на support@aieasyplate.app.',
			'settings.deleteAccountHousehold' => 'Вы владелец общей семьи. Сначала закройте её на экране «Семья», затем попробуйте снова.',
			'notificationSettings.title' => 'Настройки уведомлений',
			'notificationSettings.push' => 'Push-уведомления',
			'notificationSettings.pushHint' => 'Оповещения на этом устройстве. Если выключено, на телефон ничего не приходит; входящие продолжают пополняться.',
			'notificationSettings.pushDenied' => 'Уведомления EasyPlate заблокированы в настройках устройства. Разрешите их там, чтобы получать оповещения.',
			'notificationSettings.community' => 'Сообщество',
			'notificationSettings.repliesOnMyPosts' => 'Ответы на мои посты',
			'notificationSettings.repliesOnMyPostsHint' => 'Кто-то ответил в обсуждении, которое вы открыли',
			'notificationSettings.repliesOnThreads' => 'Ответы в обсуждениях, где я участвую',
			'notificationSettings.repliesOnThreadsHint' => 'Новый ответ в обсуждении, где вы отвечали',
			'notificationSettings.sharing' => 'Совместный доступ',
			'notificationSettings.shareInvites' => 'Приглашения',
			'notificationSettings.shareInvitesHint' => 'Кто-то поделился с вами рецептом, книгой или планом. Приглашение всегда приходит во входящие; здесь только оповещение.',
			'notificationSettings.sharedRecipeUpdates' => 'Обновления сохранённых рецептов',
			'notificationSettings.sharedRecipeUpdatesHint' => 'Автор изменил рецепт из сообщества, который вы сохранили',
			'notificationSettings.easyPlate' => 'От EasyPlate',
			'notificationSettings.adminReplies' => 'Ответы на мои обращения в поддержку',
			'notificationSettings.announcements' => 'Объявления',
			'notificationSettings.announcementsHint' => 'Новости и обновления от команды EasyPlate',
			'notificationSettings.inApp' => 'Когда приложение открыто',
			'notificationSettings.foregroundPopups' => 'Показывать оповещения всплывающей карточкой',
			'notificationSettings.foregroundPopupsHint' => 'Уведомление, пришедшее пока вы в приложении, открывает небольшую карточку. Если выключено, оно попадает только во входящие.',
			'notificationSettings.reminders' => 'Напоминания о покупках',
			'shoppingReminder.twoDaysBefore' => 'Приближается день покупок — пора начать планировать меню',
			'shoppingReminder.dayBefore' => 'Завтра день покупок — проверьте, что меню актуально',
			'shoppingReminder.sameDayMorning' => 'Сегодня день покупок — завершите меню, чтобы получить точный список',
			'shoppingReminder.sameDayAfternoon' => 'Последнее напоминание перед покупками — список покупок ждёт вас',
			'preferences.title' => 'Предпочтения',
			'preferences.hint' => 'Покупки, питание и поведение книг',
			'preferences.shopping' => 'Покупки',
			'preferences.books' => 'Книги рецептов',
			'more.title' => 'Ещё',
			'more.settings' => 'Настройки',
			'more.profile' => 'Мой профиль',
			'more.support' => 'Поддержка',
			'more.supportTitle' => 'Чем помочь?',
			'more.supportBody' => 'Напишите нам, и мы ответим.',
			'more.whatsapp' => 'Написать в WhatsApp',
			'more.email' => 'Отправить письмо',
			'more.supportUnavailable' => 'Не удалось открыть приложение',
			'more.appVersion' => ({required Object version}) => 'Версия ${version}',
			'more.signatureTitle' => 'Данные для службы поддержки',
			'more.signatureName' => 'Имя',
			'more.signatureEmail' => 'Эл. почта',
			'more.signaturePhone' => 'Телефон',
			'more.signatureId' => 'ID аккаунта',
			'more.signatureVersion' => 'Версия',
			'more.preferences' => 'Предпочтения',
			'more.help' => 'Поддержка и документы',
			'more.helpHint' => 'Поддержка, политика конфиденциальности и условия',
			'more.legal' => 'Документы',
			'language.hebrew' => 'עברית',
			'language.english' => 'English',
			'language.arabic' => 'العربية',
			'language.french' => 'Français',
			'language.russian' => 'Русский',
			'books.myLibrary' => 'Моя библиотека',
			'books.myRecipes' => 'Мои рецепты',
			'books.librarySubtitle' => 'Все ваши книги рецептов в одном месте',
			'books.recipesSubtitle' => 'Ищите и фильтруйте все собранные рецепты',
			'books.collection' => 'Коллекция',
			'books.recipesCount' => ({required Object count}) => 'Рецептов: ${count}',
			'books.newBook' => 'Новая книга',
			'books.newBookTitle' => 'Название книги',
			'books.tableOfContents' => 'Содержание',
			'books.emptyLibrary' => 'У вас пока нет книг. Создайте первую!',
			'books.emptyBook' => 'Эта книга пуста. Добавьте первый рецепт',
			'books.quickNav' => 'Быстрый переход',
			'books.share' => 'Поделиться книгой',
			'books.viewer' => 'Читатель',
			'books.editor' => 'Редактор',
			'books.reorderHint' => 'Перетащите, чтобы изменить порядок рецептов',
			'books.coverImage' => 'Обложка',
			'books.bookOptions' => 'Параметры книги',
			'books.renameBook' => 'Переименовать книгу',
			'books.spineColor' => 'Цвет корешка',
			'books.deleteConfirm' => ({required Object title}) => 'Удалить «${title}»? Рецепты из неё останутся в вашей библиотеке.',
			'books.deleteSharedConfirm' => ({required Object title}) => 'Удалить «${title}»? Она исчезнет и у всех, с кем вы ею поделились. Рецепты останутся в вашей библиотеке.',
			'books.leaveConfirm' => ({required Object title}) => 'Покинуть «${title}»? Она больше не будет на вашей полке.',
			'recipe.prepTime' => 'Время подготовки',
			'recipe.cookTime' => 'Время приготовления',
			'recipe.ingredients' => 'Ингредиенты',
			'recipe.ingredientsCount' => ({required Object count}) => 'Ингредиентов: ${count}',
			'recipe.minutes' => ({required Object count}) => '${count} мин',
			'recipe.hours' => ({required Object count}) => '${count} ч',
			'recipe.hoursAndMinutes' => ({required Object hours, required Object minutes}) => '${hours} ч ${minutes} мин',
			'recipe.instructions' => 'Приготовление',
			'recipe.addToBook' => 'Добавить в книгу',
			'recipe.removeFromBook' => 'Убрать из книги',
			'recipe.deleteRecipe' => 'Удалить рецепт',
			'recipe.photo' => 'Фото рецепта',
			'recipe.mine' => 'Мои рецепты',
			'recipe.saved' => 'Сохранённые',
			'recipe.noneMine' => 'Вы ещё не создали ни одного рецепта',
			'recipe.noneSaved' => 'Вы ещё ничего не сохранили',
			'recipe.pendingAnalysis' => 'Ожидает анализа',
			'recipe.pendingAnalysisHint' => 'Сохранён как сырой текст. Проанализируйте сейчас или отредактируйте вручную.',
			'recipe.analyzeNow' => 'Проанализировать с AI',
			'recipe.analyzing' => 'Анализируем рецепт...',
			'recipe.analyzeFailed' => 'Анализ не удался — попробуйте позже',
			'recipe.communityUpdateTitle' => 'Этот рецепт опубликован',
			'recipe.communityUpdateBody' => 'Обновить и копию в сообществе, или только вашу?',
			'recipe.communityUpdateBoth' => 'И в сообществе',
			'recipe.communityUpdateLocal' => 'Только у меня',
			'recipe.communityUpdated' => 'Копия в сообществе обновлена',
			'recipe.communityGone' => 'Рецепта больше нет в сообществе; сохранено только у вас',
			'recipe.communityUpdateFailed' => 'Сохранено у вас. Публикация в сообществе не обновлена, попробуйте позже.',
			'recipe.sourceLink' => 'Оригинальный рецепт',
			'recipe.sourceLinkHint' => 'Открыть источник, откуда импортирован рецепт',
			'recipe.sourceOpenFailed' => 'Не удалось открыть ссылку',
			'recipe.delete' => 'Удалить рецепт',
			'recipe.deleteConfirm' => 'Рецепт будет удалён навсегда. Это нельзя отменить.',
			'recipe.deleteSharedConfirm' => 'Рецепт удалится только у вас. У остальных участников он останется.',
			'recipe.deleted' => 'Рецепт удалён',
			'recipe.undo' => 'Отменить',
			'recipe.savedRemoved' => 'Удалено из сохранённых рецептов',
			'recipe.bookDeleted' => ({required Object title}) => 'Книга «${title}» удалена',
			'recipe.removedFromBook' => 'Убрано из книги',
			'recipe.noBookToAdd' => 'Некуда добавить — рецепт уже во всех книгах, или книг пока нет',
			'recipe.lastUsedBook' => 'В прошлый раз',
			'recipe.alreadyInBook' => 'Уже в этой книге',
			'recipe.viewOnlyBook' => 'Только просмотр',
			'recipe.addToPlan' => 'Добавить в меню',
			'recipe.planLabel' => 'Меню',
			'recipe.dayLabel' => 'День',
			'recipe.mealLabel' => 'Приём пищи',
			'recipe.noPlanToAdd' => 'Пока нет меню, куда добавить. Создайте его во вкладке меню',
			'recipe.addedToPlan' => ({required Object day, required Object meal}) => 'Добавлено в меню: ${day} · ${meal}',
			'recipe.recentlyCooked' => 'Недавно готовили',
			'recipe.mostCooked' => 'Чаще всего готовили',
			'recipe.cookedTimes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'Готовили ${n} раз', few: 'Готовили ${n} раза', many: 'Готовили ${n} раз', other: 'Готовили ${n} раза', ), 
			'recipe.allCooked' => 'Всё, что вы готовили',
			'recipe.prepShort' => 'Подготовка',
			'recipe.viewModes.title' => 'Вид',
			'recipe.viewModes.one' => 'Крупно',
			'recipe.viewModes.oneHint' => 'Один рецепт в ряд, большое фото',
			'recipe.viewModes.two' => '2 в ряд',
			'recipe.viewModes.twoHint' => 'Две карточки в ряд (по умолчанию)',
			'recipe.viewModes.four' => '4 в ряд',
			'recipe.viewModes.fourHint' => 'Маленькие фото, много рецептов сразу',
			'recipe.viewModes.list' => 'Список',
			'recipe.viewModes.listHint' => 'Миниатюра, название, время и калории',
			'recipe.viewModes.compact' => 'Компактный список',
			'recipe.viewModes.compactHint' => 'Только текст, плотно, для больших коллекций',
			'recipe.viewModes.magazine' => 'Журнал',
			'recipe.viewModes.magazineHint' => 'Большая карточка, затем две, по очереди',
			'recipe.viewModes.mosaic' => 'Мозаика',
			'recipe.viewModes.mosaicHint' => 'Две короткие рядом с одной высокой, по очереди',
			'recipe.viewModes.reorder' => 'Порядок перетаскиванием',
			'recipe.viewModes.reorderHint' => 'Удерживайте рецепт и перетащите его',
			'recipe.viewModes.reorderReset' => 'Вернуть исходный порядок',
			'recipe.viewModes.reorderDone' => 'Готово',
			'recipe.shareWithUsers' => 'Поделиться с людьми',
			'recipe.shareToCommunity' => 'Поделиться в сообществе',
			'recipe.sharedToCommunity' => 'Рецепт опубликован в сообществе',
			'recipe.alreadyInCommunity' => 'Этот рецепт уже в сообществе',
			'recipe.cookedHint' => 'Прокрутите вверх к недавно приготовленному',
			'recipe.cookedLockedTitle' => 'Чаще всего и недавно приготовленное',
			'recipe.cookedLockedBody' => 'Рецепты, к которым вы возвращаетесь, в одном месте — функция Premium.',
			'recipe.cookedHintLocked' => 'Прокрутите вверх · Premium',
			'recipe.cookedRelease' => 'Отпустите, чтобы показать',
			'cookMode.title' => 'Режим готовки',
			'cookMode.start' => 'Начать готовить',
			'cookMode.stepOf' => ({required Object n, required Object total}) => 'Шаг ${n} из ${total}',
			'cookMode.ingredients' => 'Ингредиенты',
			'cookMode.inThisStep' => 'В этом шаге',
			'cookMode.timer' => 'Таймер',
			'cookMode.startTimer' => 'Запустить таймер',
			'cookMode.pause' => 'Пауза',
			'cookMode.resume' => 'Продолжить',
			'cookMode.reset' => 'Сбросить',
			'cookMode.timeUp' => 'Время вышло!',
			'cookMode.next' => 'Следующий шаг',
			'cookMode.previous' => 'Назад',
			'cookMode.finish' => 'Готово',
			'cookMode.finishedTitle' => 'Приятного аппетита!',
			'cookMode.finishedBody' => 'Все шаги выполнены. Экран снова может гаснуть.',
			'cookMode.screenOn' => 'Экран не гаснет, пока вы готовите',
			'cookMode.noSteps' => 'У этого рецепта пока нет шагов',
			'cookMode.runningOnStep' => ({required Object n}) => 'Таймер идёт на шаге ${n}',
			'cookMode.inProgress' => 'Готовка продолжается',
			'cookMode.inProgressBody' => ({required Object recipe, required Object n, required Object total}) => '«${recipe}» · шаг ${n} из ${total}',
			'cookMode.resumeCooking' => 'Продолжить',
			'cookMode.endCooking' => 'Завершить',
			'cookMode.stepLabel' => ({required Object n}) => 'Шаг ${n}',
			'cookMode.ongoingBody' => ({required Object time, required Object total, required Object n}) => 'Закончится в ${time} · ${total} · шаг ${n}',
			'cookMode.timeUpBody' => ({required Object n}) => 'Шаг ${n}: время вышло',
			'cookMode.runningTimers' => 'Идут таймеры',
			'cookMode.premiumOnly' => 'Режим готовки входит в EasyPlate Premium',
			'cookMode.voiceOn' => 'Включить голосовые команды',
			'cookMode.voiceOff' => 'Выключить голосовые команды',
			'cookMode.voiceListening' => 'Слушаю… скажите «дальше», «назад», «повтори» или «таймер»',
			'cookMode.voiceHeard' => ({required Object command}) => 'Услышал: ${command}',
			'cookMode.voiceMicDenied' => 'Для голосовых команд нужен доступ к микрофону',
			'cookMode.voiceUnavailable' => 'Распознавание речи недоступно на этом устройстве',
			'cookMode.repeat' => 'Повтори',
			'cookMode.chooseLength' => 'Выберите время',
			'cookMode.minutesShort' => ({required Object n}) => '${n} мин',
			'nutrition.title' => 'Пищевая ценность',
			'nutrition.perServing' => 'на порцию',
			'nutrition.perServingHint' => 'Все значения указаны на одну порцию. Оставьте пустым, чтобы убрать оценку.',
			'nutrition.servings' => 'порций',
			'nutrition.servingsCount' => ({required Object count}) => '${count} порций',
			'nutrition.calories' => 'Калории',
			'nutrition.kcal' => 'ккал',
			'nutrition.protein' => 'Белки',
			'nutrition.carbs' => 'Углеводы',
			'nutrition.fat' => 'Жиры',
			'nutrition.gramsShort' => 'г',
			'nutrition.estimate' => 'Оценить с помощью ИИ',
			'nutrition.estimating' => 'Оцениваем пищевую ценность…',
			'nutrition.estimateFailed' => 'Оценка не удалась, попробуйте ещё раз',
			'nutrition.none' => 'Для этого рецепта ещё нет пищевой ценности',
			'nutrition.noneHint' => 'ИИ может оценить калории, белки, углеводы и жиры по списку ингредиентов',
			'nutrition.estimated' => 'Пищевая ценность обновлена',
			'nutrition.editorServings' => 'Количество порций',
			'nutrition.editorCalories' => 'Калорий на порцию',
			'nutrition.editorProtein' => 'Белки (г)',
			'nutrition.editorCarbs' => 'Углеводы (г)',
			'nutrition.editorFat' => 'Жиры (г)',
			'nutrition.dashboard' => 'Панель питания',
			'nutrition.weekly' => 'На этой неделе',
			'nutrition.today' => 'Сегодня',
			'nutrition.dayTotal' => 'Итого за день',
			'nutrition.weekTotal' => 'Итого за неделю',
			'nutrition.dailyAverage' => 'В среднем на запланированный день',
			'nutrition.perMeal' => 'По приёмам пищи',
			'nutrition.perDay' => 'По дням',
			'nutrition.noPlanned' => 'Пока нет запланированных блюд с рецептами',
			'nutrition.missingCount' => ({required Object count}) => '${count} позиций без пищевой ценности',
			'nutrition.macroSplit' => 'Распределение калорий',
			'nutrition.kcalPerDay' => 'ккал в день',
			'nutrition.openDashboard' => 'Недельная панель',
			'nutrition.perRecipe' => 'Весь рецепт',
			'nutrition.perRecipeServings' => ({required Object count}) => 'порций: ${count}',
			'community.title' => 'Сообщество',
			'community.forum' => 'Форум',
			'community.sharedRecipes' => 'Общие рецепты',
			'community.newPost' => 'Новый пост',
			'community.postTitle' => 'Заголовок',
			'community.postBody' => 'О чём хотите спросить или рассказать?',
			'community.postTitleRequired' => 'Нужен заголовок',
			'community.postBodyRequired' => 'Нужен текст',
			'community.publish' => 'Опубликовать',
			'community.replies' => ({required Object count}) => 'Ответов: ${count}',
			'community.noReplies' => 'Ответов пока нет',
			'community.oneReply' => 'Один ответ',
			'community.writeReply' => 'Написать ответ...',
			'community.send' => 'Отправить',
			'community.noPosts' => 'Постов пока нет. Будьте первым!',
			'community.noSharedRecipes' => 'Рецептов пока не публиковали. Поделитесь первым!',
			'community.shareRecipe' => 'Поделиться рецептом',
			'community.pickRecipeToShare' => 'Каким рецептом поделиться?',
			'community.saveToMyRecipes' => 'Сохранить к себе',
			'community.savedToMyRecipes' => 'Рецепт сохранён',
			'community.deletePost' => 'Удалить пост',
			'community.deletePostConfirm' => 'Пост и ответы будут удалены навсегда.',
			'community.unshare' => 'Убрать из ленты',
			'community.unshareConfirm' => 'Рецепт будет убран из общей ленты.',
			'community.byAuthor' => ({required Object name}) => 'от ${name}',
			'community.loadFailed' => 'Не удалось загрузить содержимое',
			'community.allRecipes' => 'Все рецепты',
			'community.myRecipes' => 'Мои рецепты',
			'community.editShared' => 'Редактировать общий рецепт',
			'community.sharedUpdated' => 'Рецепт обновлён',
			'community.noneOfMine' => 'Вы ещё ничего не публиковали',
			'community.search' => 'Поиск',
			'community.searchHint' => 'Название рецепта или автор',
			'community.savedOnly' => 'Сохранённые',
			'community.noResults' => 'Ничего не найдено',
			'community.attachRecipe' => 'Прикрепить рецепт',
			'community.openRecipe' => 'Открыть рецепт',
			'community.recipeUnavailable' => 'Этот рецепт больше недоступен',
			'community.sortAndFilter' => 'Сортировка и фильтр',
			'community.sort' => 'Сортировка',
			'community.sortNewest' => 'Сначала новые',
			'community.sortOldest' => 'Сначала старые',
			'community.sortMostLiked' => 'Самые популярные',
			'community.topics' => 'Темы',
			'community.likes' => 'Лайки',
			'community.anyLikes' => 'Любое',
			_ => null,
		} ?? switch (path) {
			'community.atLeastLikes' => ({required Object count}) => 'от ${count}',
			'community.totalTime' => 'Общее время',
			'community.anyTime' => 'Любое время',
			'community.upTo' => ({required Object duration}) => 'До ${duration}',
			'community.clearFilters' => 'Сбросить фильтры',
			'community.applyFilters' => 'Показать результаты',
			'community.likesPlus' => ({required Object count}) => '${count}+',
			'community.durationPlus' => ({required Object duration}) => '${duration}+',
			'community.splitTimes' => 'Разделить на подготовку и готовку',
			'community.alreadySaved' => 'Этот рецепт у вас уже есть',
			'community.savedTag' => 'Сохранено',
			'community.removeSaved' => 'Убрать из сохранённых',
			'community.removeSavedConfirm' => 'Рецепт будет убран из сохранённых. Его можно снова сохранить из сообщества.',
			'community.oneNewPost' => '1 новый пост',
			'community.newPosts' => ({required Object count}) => 'Новых постов: ${count}',
			'community.replyFailed' => 'Не удалось отправить ваш ответ',
			'community.postFailed' => 'Не удалось опубликовать ваш пост',
			'community.deletePostFailed' => 'Не удалось удалить пост',
			'community.shareFailed' => 'Не удалось поделиться рецептом',
			'community.updateFailed' => 'Не удалось обновить общий рецепт',
			'community.unshareFailed' => 'Не удалось убрать рецепт из ленты',
			'community.importFailed' => 'Не удалось сохранить рецепт',
			'community.ageMinutes' => ({required Object n}) => '${n} мин',
			'community.ageHours' => ({required Object n}) => '${n} ч',
			'community.ageDays' => ({required Object n}) => '${n} д',
			'community.offensiveText' => 'Нельзя публиковать ругательства и оскорбления. Пожалуйста, перефразируйте.',
			'sharing.title' => 'Поделиться рецептом',
			'sharing.contactLabel' => 'Почта или телефон человека',
			'sharing.contactHint' => 'name@example.com или 05…',
			'sharing.roleTitle' => 'Права',
			'sharing.roleViewer' => 'Только просмотр',
			'sharing.roleViewerHint' => 'Видит рецепт, но не может менять',
			'sharing.roleEditor' => 'Редактирование',
			'sharing.roleEditorHint' => 'Его изменения появятся и у вас',
			'sharing.send' => 'Отправить приглашение',
			'sharing.sent' => 'Приглашение отправлено',
			'sharing.invalidContact' => 'Введите корректную почту или телефон с кодом страны (+…)',
			'sharing.notFound' => 'Аккаунт с такими данными не найден. Убедитесь, что почта или телефон привязаны к его аккаунту и что приложение недавно открывалось.',
			'sharing.self' => 'Нельзя поделиться с самим собой',
			'sharing.failed' => 'Не удалось поделиться, попробуйте снова',
			'sharing.pendingInvites' => 'Ожидающие приглашения',
			'sharing.noPendingInvites' => 'Нет ожидающих приглашений',
			'sharing.sharedByMe' => 'Чем я поделился',
			'sharing.sharedWithMe' => 'Чем поделились со мной',
			'sharing.nothingSharedByMe' => 'Вы ещё ничем не поделились',
			'sharing.nothingSharedWithMe' => 'С вами ещё ничем не поделились',
			'sharing.accept' => 'Принять',
			'sharing.decline' => 'Отклонить',
			'sharing.accepted' => 'Рецепт добавлен к вашим',
			'sharing.declined' => 'Приглашение отклонено',
			'sharing.acceptFailed' => 'Не удалось принять, попробуйте снова',
			'sharing.acceptQueued' => 'Сейчас нет соединения. Вы присоединились; копия появится при следующем открытии приложения с сетью.',
			'sharing.collabMissing' => 'Этот доступ больше не действует: владелец удалил его',
			'sharing.members' => 'Участники',
			'sharing.noMembersYet' => 'Пока никто не принял',
			'sharing.remove' => 'Удалить',
			'sharing.leave' => 'Покинуть',
			'sharing.removed' => 'Участник удалён',
			'sharing.left' => 'Вы вышли из общего доступа',
			'sharing.invitedBy' => ({required Object name}) => 'от ${name}',
			'sharing.sharedTag' => 'Общий',
			'sharing.viewerTag' => 'Только просмотр',
			'sharing.editorTag' => 'Редактор',
			'sharing.ownerTag' => 'Мой',
			'sharing.syncFailed' => 'Не удалось обновить общий рецепт, показана сохранённая версия',
			'sharing.viewerCannotEdit' => 'Рецепт доступен вам только для просмотра',
			'sharing.shareAction' => 'Поделиться',
			'sharing.directoryUnavailable' => 'Общий доступ ещё не настроен на сервере. Выйдите и войдите снова; если не помогает — нужно развернуть правила Firestore.',
			'sharing.shareBook' => 'Поделиться книгой',
			'sharing.sharePlan' => 'Поделиться меню',
			'sharing.acceptedBook' => 'Книга добавлена в вашу библиотеку',
			'sharing.acceptedPlan' => 'Меню добавлено в ваши меню',
			'sharing.viewerCannotEditBook' => 'Эта книга доступна вам только для просмотра',
			'sharing.viewerCannotEditPlan' => 'Это меню доступно вам только для просмотра',
			'sharing.kindRecipe' => 'Рецепт',
			'sharing.kindBook' => 'Книга',
			'sharing.kindPlan' => 'Меню',
			'sharing.recipesTravel' => 'Рецепты внутри будут переданы вместе с ним',
			'sharing.shareList' => 'Поделиться списком покупок',
			'sharing.acceptedList' => 'Список добавлен в ваши списки покупок',
			'sharing.viewerCannotEditList' => 'Этот список открыт вам только для просмотра',
			'sharing.kindList' => 'список покупок',
			'sharing.sharedBooksCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} общая книга', few: '${n} общие книги', many: '${n} общих книг', other: '${n} общей книги', ), 
			'sharing.sharedListsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} общий список покупок', few: '${n} общих списка покупок', many: '${n} общих списков покупок', other: '${n} общего списка покупок', ), 
			'notifications.title' => 'Уведомления',
			'notifications.empty' => 'Уведомлений нет',
			'notifications.sharedRecipe' => ({required Object name, required Object recipe}) => '${name} поделился(-ась) с вами «${recipe}»',
			'notifications.asViewer' => 'только просмотр',
			'notifications.asEditor' => 'для редактирования',
			'notifications.markAllRead' => 'Отметить все прочитанными',
			'notifications.openRecipe' => 'Открыть рецепт',
			'notifications.alreadyHandled' => 'Приглашение уже обработано',
			'notifications.recipeUpdated' => ({required Object name, required Object recipe}) => '${name} обновил(а) «${recipe}»',
			'notifications.recipeUpdatedHint' => 'Есть новая версия сохранённого вами рецепта',
			'notifications.refreshCopy' => 'Обновить до новой версии',
			'notifications.keepCopy' => 'Оставить мою копию',
			'notifications.refreshed' => 'Ваша копия обновлена',
			'notifications.keptCopy' => 'Ваша копия осталась без изменений',
			'notifications.recipeGone' => 'Рецепта больше нет в сообществе',
			'notifications.deleteAll' => 'Удалить все уведомления',
			'notifications.deleteAllBody' => 'Все уведомления будут удалены.',
			'notifications.openInbox' => 'Открыть уведомления',
			'notifications.sharedBook' => ({required Object name, required Object recipe}) => '${name} поделился(-ась) с вами книгой «${recipe}»',
			'notifications.sharedPlan' => ({required Object name, required Object recipe}) => '${name} поделился(-ась) с вами меню «${recipe}»',
			'notifications.adminReply' => 'Ответ команды EasyPlate на ваше обращение',
			'notifications.adminTicketNew' => ({required Object name}) => 'Новое обращение от ${name}',
			'notifications.adminTicketFollowUp' => ({required Object name}) => '${name} написал(а) в обращении',
			'notifications.adminReplyQuote' => ({required Object excerpt}) => 'Ваше обращение: "${excerpt}"',
			'notifications.adminMessage' => 'Сообщение от EasyPlate',
			'notifications.forumReplyOnMyPost' => ({required Object name, required Object post}) => '${name} ответил(а) на ваш пост «${post}»',
			'notifications.forumReplyOnThread' => ({required Object name, required Object post}) => '${name} ответил(а) в «${post}»',
			'notifications.openThread' => 'Открыть обсуждение',
			'notifications.threadGone' => 'Это обсуждение удалено',
			'notifications.settings' => 'Настройки',
			'notifications.sharedList' => ({required Object name, required Object recipe}) => '${name} поделился/лась с вами списком покупок «${recipe}»',
			'notifications.actionPaywall' => 'Подробнее о Премиум',
			'notifications.actionScreen' => 'Открыть',
			'notifications.actionUrl' => 'Открыть ссылку',
			'editor.title' => 'Редактирование рецепта',
			'editor.recipeTitle' => 'Название рецепта',
			'editor.titleHint' => 'Например: иерусалимская шакшука',
			'editor.topics' => 'Темы',
			'editor.titleRequired' => 'Укажите название рецепта',
			'editor.prepMinutes' => 'Подготовка (мин)',
			'editor.cookMinutes' => 'Готовка (мин)',
			'editor.amount' => 'Количество',
			'editor.unit' => 'Единица',
			'editor.ingredientName' => 'Название ингредиента',
			'editor.stepHint' => 'Опишите шаг',
			'editor.addIngredient' => 'Добавить ингредиент',
			'editor.addStep' => 'Добавить шаг',
			'editor.removeIngredient' => 'Удалить ингредиент',
			'editor.removeStep' => 'Удалить шаг',
			'editor.reorderStep' => 'Изменить порядок шага',
			'editor.fixSpelling' => 'Исправить орфографию',
			'editor.refining' => 'Исправляем рецепт...',
			'editor.refineError' => 'Не удалось исправить рецепт',
			'editor.spellingFixed' => 'Рецепт исправлен',
			'editor.noChanges' => 'Орфографических ошибок не найдено',
			'editor.timesSynced' => 'Время в инструкциях обновлено',
			'editor.discardTitle' => 'Отменить изменения?',
			'editor.discardBody' => 'Ваши правки не будут сохранены.',
			'editor.discard' => 'Отменить',
			'editor.saveOptionsTitle' => 'Как сохранить?',
			'editor.savePlainHint' => 'Сохранить изменения как есть, без ожидания',
			'editor.saveWithAi' => 'Сохранить с проверкой AI',
			'editor.saveWithAiHint' => 'Исправить орфографию и согласовать время в шагах',
			'bulkImport.title' => 'Импорт нескольких рецептов',
			'bulkImport.entry' => 'Импортировать несколько рецептов сразу',
			'bulkImport.entryHint' => 'Вставьте список ссылок или выберите экспорт чата WhatsApp',
			'bulkImport.pasteHint' => 'Вставьте сюда ссылки или рецепты — каждый с новой строки или абзаца',
			'bulkImport.findInText' => 'Найти рецепты в тексте',
			'bulkImport.pickExport' => 'Выбрать экспорт чата (txt или zip)',
			'bulkImport.exportHelp' => 'В WhatsApp: откройте чат → Ещё → Экспорт чата → Без медиафайлов, затем поделитесь им с EasyPlate или сохраните в Файлы.',
			'bulkImport.privacyNote' => 'Отправляется только текст отмеченных сообщений — без имён, номеров и дат.',
			'bulkImport.noneFound' => 'Здесь не найдено ссылок или рецептов',
			'bulkImport.fileUnreadable' => 'Не удалось прочитать этот файл',
			'bulkImport.foundCount' => ({required Object count}) => 'Найдено: ${count}',
			'bulkImport.quotaNote' => 'Каждый рецепт расходует дневной лимит, как обычный импорт.',
			'bulkImport.selectAll' => 'Отметить все',
			'bulkImport.selectNone' => 'Снять отметки',
			'bulkImport.importCount' => ({required Object count}) => 'Импортировать: ${count}',
			'bulkImport.stop' => 'Остановить',
			'bulkImport.done' => 'Готово',
			'bulkImport.leaveWhileRunning' => 'Импорт ещё идёт. Остановить и выйти? Уже сохранённое останется.',
			'bulkImport.kindPage' => 'Страница рецепта',
			'bulkImport.kindVideo' => 'Видео',
			'bulkImport.kindText' => 'Текст рецепта',
			'bulkImport.statusWaiting' => 'В очереди',
			'bulkImport.statusRunning' => 'Импорт…',
			'bulkImport.statusDone' => 'Сохранён',
			'bulkImport.statusFailed' => 'Не удалось',
			'bulkImport.statusSkipped' => 'Пропущен',
			'bulkImport.quotaStopped' => ({required Object done}) => 'Дневной лимит закончился, поэтому мы остановились. Сохранено рецептов: ${done} — остальные можно импортировать завтра.',
			'bulkImport.refusedStopped' => ({required Object done}) => 'Мы остановились: этот аккаунт сейчас не может анализировать рецепты. Сохранено рецептов: ${done}.',
			'bulkImport.stopped' => ({required Object done}) => 'Остановлено. Сохранено рецептов: ${done}.',
			'bulkImport.finished' => ({required Object done}) => 'Готово! Сохранено рецептов: ${done}.',
			'bulkImport.finishedWithFailures' => ({required Object done, required Object failed}) => 'Готово: сохранено ${done}, не удалось ${failed}.',
			'clipboardPrompt.title' => 'В буфере обмена есть ссылка',
			'clipboardPrompt.message' => 'Добавить её как рецепт?',
			'clipboardPrompt.add' => 'Добавить',
			'clipboardPrompt.dismiss' => 'Не сейчас',
			'clipboardPrompt.noLink' => 'В буфере обмена уже нет ссылки',
			'ingestion.title' => 'Добавить рецепт',
			'ingestion.pasteText' => 'Вставить текст',
			'ingestion.pasteHint' => 'Вставьте сюда рецепт из WhatsApp или любого другого источника',
			'ingestion.webSearch' => 'Поиск в интернете',
			'ingestion.urlScrape' => 'Ссылка на сайт',
			'ingestion.socialVideo' => 'Видео из соцсетей',
			'ingestion.socialVideoHint' => 'Вставьте ссылку на видео из TikTok, Instagram, YouTube или Facebook',
			'ingestion.socialUnreadable' => 'Не удалось прочитать это видео. Возможно, аккаунт закрыт или платформа заблокировала запрос. Скопируйте описание и вставьте его как текст.',
			'ingestion.aiRequest' => 'Запросить рецепт',
			'ingestion.aiRequestHint' => 'Опишите, что хотите приготовить. Например: манная каша для годовалого ребёнка с фруктами',
			'ingestion.parse' => 'Разобрать рецепт',
			'ingestion.parsing' => 'Разбираем рецепт...',
			'ingestion.searching' => 'Ищем рецепты...',
			'ingestion.parseError' => 'Не удалось разобрать рецепт',
			'ingestion.reviewTitle' => 'Проверьте перед сохранением',
			'ingestion.notConfigured' => 'Для этой функции нужен внешний сервис, который ещё не настроен',
			'ingestion.openOptionsTitle' => 'Как открыть рецепт?',
			'ingestion.viewOriginal' => 'Показать оригинал',
			'ingestion.viewOriginalHint' => 'Текст страницы как есть, без обработки — мгновенно',
			'ingestion.generateStructured' => 'Создать структурированный рецепт',
			'ingestion.generateStructuredHint' => 'Автоматическое извлечение ингредиентов, количеств и шагов',
			'ingestion.originalTitle' => 'Оригинальный рецепт',
			'ingestion.fetchFailed' => 'Не удалось загрузить страницу',
			'ingestion.loadingOriginal' => 'Загружаем страницу...',
			'ingestion.structuredFromSite' => 'Прочитано напрямую из структурированных данных сайта, без AI',
			'ingestion.useStructured' => 'Продолжить со структурированным рецептом',
			'ingestion.preferAi' => 'Обработать через AI',
			'ingestion.analysisTimedOut' => 'Анализ не завершился вовремя',
			'ingestion.analysisFailed' => 'Анализ не удался',
			'ingestion.unparsedHint' => 'Текст сохранён как есть. Попробуйте снова, отредактируйте вручную или сохраните и проанализируйте позже.',
			'ingestion.retryAnalysis' => 'Попробовать снова',
			'ingestion.editManually' => 'Редактировать вручную',
			'ingestion.saveForLater' => 'Сохранить и проанализировать позже',
			'ingestion.untitledRecipe' => 'Рецепт без названия',
			'ingestion.manual' => 'Написать вручную',
			'ingestion.manualHint' => 'Заполните рецепт сами в структурированном формате — без AI и без ожидания.',
			'ingestion.openBlankEditor' => 'Открыть пустой редактор',
			'ingestion.generate' => 'Создать рецепт',
			'ingestion.generating' => 'Пишем ваш рецепт...',
			'ingestion.file' => 'Запись / PDF',
			'ingestion.fileHint' => 'Запись или PDF можно также отправить в Easy Plate прямо из любого приложения через обычную кнопку «Поделиться».',
			'ingestion.chooseFile' => 'Выбрать файл',
			'ingestion.replaceFile' => 'Другой файл',
			'ingestion.fileTooLarge' => 'Файлы слишком большие. Общий предел — 10 МБ, около десяти минут записи.',
			'ingestion.textTooLong' => ({required Object max}) => 'Текст слишком длинный — не более ${max} символов.',
			'ingestion.fileUnsupported' => 'Анализировать можно только аудиофайлы и PDF.',
			'ingestion.sharedIn' => ({required Object app}) => 'Из ${app}',
			'ingestion.addFile' => 'Добавить файл',
			'ingestion.filesAsOne' => ({required Object count}) => '${count} файлов — будут проанализированы вместе как один рецепт, по порядку',
			'ingestion.shareMoreHint' => 'Можно вернуться в WhatsApp и поделиться ещё одной записью — она добавится к списку здесь.',
			'ingestion.chooseSource' => 'Откуда рецепт?',
			'ingestion.autoHint' => 'Вставьте ссылку или рецепт, или напишите, чего хочется — мы сами поймём, что это',
			'ingestion.autoPicked' => 'Категория выбрана автоматически по тексту · можно выбрать другую',
			'ingestion.autoWaiting' => 'Категория выберется автоматически по тому, что вы напишете',
			'ingestion.tapForInfo' => 'Нажмите на категорию, чтобы увидеть пояснение',
			'ingestion.sharedAppended' => 'Присланный текст добавлен в конец',
			'ingestion.autoRunIn' => ({required Object seconds}) => 'Начинаем через ${seconds}…',
			'ingestion.autoRunTitle' => 'Разбираем рецепт, которым вы поделились',
			'ingestion.autoRunBody' => 'Ссылка будет разобрана автоматически. Отмените, чтобы оставить её в поле.',
			'ingestion.autoRunNow' => 'Начать сейчас',
			'ingestion.recentTitle' => 'Недавние',
			'ingestion.voiceStart' => 'Ввод голосом',
			'ingestion.voiceStop' => 'Остановить запись',
			'ingestion.voiceUnavailable' => 'Распознавание речи недоступно на этом устройстве',
			'ingestion.addToBookTitle' => 'Добавить рецепт в книгу?',
			'ingestion.addToBookSkip' => 'Не сейчас',
			'ingestion.addedToBook' => ({required Object book}) => 'Добавлено в «${book}»',
			'ingestion.pasteTextDescription' => 'Получили рецепт в WhatsApp или скопировали с сайта или из сообщения? Вставьте текст как есть. Модель найдёт название блюда, ингредиенты с количествами и шаги и оформит всё в едином формате. Без дневного лимита.',
			'ingestion.webSearchDescription' => 'Напишите, что хочется приготовить, и мы поищем рецепты в интернете. Из результатов можно прочитать оригинальную страницу как есть или импортировать её в структурированный формат приложения.',
			'ingestion.webSearchHint' => 'Например: шакшука, чизкейк, свекольная кубба',
			'ingestion.urlScrapeDescription' => 'Вставьте ссылку на страницу рецепта на сайте или в блоге. Мы прочитаем страницу, пропустим рекламу и истории вокруг и извлечём только рецепт: ингредиенты, количества и шаги. На многих сайтах это даже не расходует дневной лимит.',
			'ingestion.urlScrapeHint' => 'https://www.example.com/recipe/...',
			'ingestion.invalidUrl' => 'Это не похоже на ссылку. Вставьте полный адрес, начинающийся с http:// или https://',
			'ingestion.socialVideoDescription' => 'Вставьте ссылку на видео из TikTok, Instagram, YouTube или Facebook. Мы посмотрим его за вас, послушаем, что говорят, прочитаем субтитры и описание и превратим всё в записанный, структурированный рецепт. Это занимает около минуты.',
			'ingestion.aiRequestDescription' => 'Нет рецепта, есть только идея? Опишите блюдо, для кого оно и что для вас важно, и модель напишет полный рецепт с учётом ваших пищевых предпочтений.',
			'ingestion.manualDescription' => 'Напишите рецепт сами, прямо в структурированном редакторе: название, ингредиенты с количествами и единицами, шаги. Без ИИ и без ожидания. Для бабушкиного рецепта, который вы знаете наизусть.',
			'ingestion.fileDescription' => 'Выберите аудиофайл, где кто-то читает или рассказывает рецепт, голосовое сообщение из WhatsApp или PDF с рецептом. Мы расшифруем и прочитаем всё и извлечём аккуратный рецепт. Можно приложить несколько файлов — они анализируются вместе как один рецепт.',
			'ingestion.saveFailed' => 'Не удалось сохранить рецепт. Попробуйте ещё раз.',
			'ingestion.recordingTag' => 'Запись',
			'ingestion.filePhoto' => 'Файл / фото',
			'ingestion.filePhotoDescription' => 'Сфотографируйте страницу кулинарной книги или рецепт от руки, выберите в галерее скриншот (например, поста в Instagram) или приложите запись, голосовое сообщение из WhatsApp или PDF. Мы прочитаем всё и извлечём аккуратный рецепт. Несколько фото или файлов анализируются вместе как один рецепт — например, рецепт на двух страницах.',
			'ingestion.filePhotoHint' => 'Фото, скриншот, запись или PDF можно также отправить в Easy Plate прямо из любого приложения через обычную кнопку «Поделиться».',
			'ingestion.takePhoto' => 'Сфотографировать',
			'ingestion.fromGallery' => 'Из галереи',
			'ingestion.photoTag' => 'Фото',
			'ingestion.filePhotoUnsupported' => 'Анализировать можно только фото, аудиофайлы и PDF.',
			'ingestion.sizeKb' => ({required Object n}) => '${n} КБ',
			'ingestion.sizeMb' => ({required Object n}) => '${n} МБ',
			'ingestion.videoPhotoTitle' => 'Картинка из видео',
			'ingestion.videoPhotoHint' => 'Выберите картинку для рецепта. Её можно поменять и позже.',
			'ingestion.videoPhotoCover' => 'Обложка поста',
			'ingestion.videoPhotoNone' => 'Без картинки',
			'ingestion.videoPhotoFailed' => 'Не удалось сохранить картинку, попробуйте другую',
			'ingestion.suggestForMe' => 'Предложения для меня',
			'ingestion.suggestForMeHint' => 'Напишите, чего хочется (например, десерты), или оставьте пустым — и получите до 10 рецептов из интернета под ваши предпочтения. Выберите один, разберите и сохраните, затем вернитесь за следующим.',
			'ingestion.suggesting' => 'Ищем рецепты для вас…',
			'ingestion.suggestionsTitle' => 'Подобрано для вас',
			'ingestion.suggestionsHint' => 'Выберите рецепт для разбора. После сохранения вы вернётесь сюда за следующим.',
			'ingestion.savedFromList' => 'Рецепт сохранён. Выберите следующий',
			'ingestion.savedTag' => 'Сохранено',
			'ingestion.suggestionsDone' => 'Готово',
			'ingestion.backToResults' => 'Назад к списку',
			'ingestion.suggestionsEmpty' => 'Сейчас предложений нет. Попробуйте чуть позже.',
			'ingestion.suggestTopicLabel' => 'Чего хочется? (необязательно)',
			'ingestion.suggestTopicHint' => 'Например: десерты, быстрый ужин, супы',
			'ingestion.suggestDietLabel' => 'Питание для этого поиска',
			'ingestion.suggestDietNote' => 'Начинается с ваших предпочтений. Изменение здесь не меняет настройки.',
			'ingestion.suggestDietReset' => 'Вернуть мои предпочтения',
			'ingestion.suggestSearch' => 'Найти предложения',
			'mealPlanner.title' => 'Планирование питания',
			'mealPlanner.fillWeek' => 'Заполнить неделю',
			'mealPlanner.fillWeekHint' => 'Заполняет пустые приёмы пищи вашими рецептами, без повторов',
			'mealPlanner.fillWeekDone' => ({required Object count}) => 'Заполнено приёмов пищи: ${count}',
			'mealPlanner.fillWeekPartial' => ({required Object filled, required Object total}) => 'Заполнено ${filled} из ${total} — для остальных не хватило подходящих рецептов',
			'mealPlanner.fillWeekNothing' => 'Нет пустых приёмов пищи',
			'mealPlanner.fillWeekNoRecipes' => 'Ни один из ваших рецептов не подходит для пустых приёмов пищи',
			'mealPlanner.copyWeek' => 'Скопировать прошлую неделю',
			'mealPlanner.copyWeekHint' => 'Копирует блюда из прошлого меню в пустые приёмы пищи',
			'mealPlanner.copyWeekPick' => 'Из какого меню скопировать?',
			'mealPlanner.copyWeekDone' => ({required Object name, required Object count}) => 'Скопировано из «${name}»: ${count}',
			'mealPlanner.copyWeekNothing' => 'Нет пустых приёмов пищи для копирования',
			'mealPlanner.copyWeekNoSource' => 'Нет прошлого меню с блюдами',
			'mealPlanner.clearDay' => 'Очистить день',
			'mealPlanner.dayCleared' => 'Блюда этого дня убраны',
			'mealPlanner.mealRemoved' => 'Приём пищи удалён',
			'mealPlanner.dishRemoved' => 'Блюдо убрано',
			'mealPlanner.emptyWeek' => 'Неделя пока пустая',
			'mealPlanner.emptyWeekHint' => 'Заполните её своими рецептами одним нажатием или скопируйте прошлую неделю',
			'mealPlanner.newPlan' => 'Новое меню',
			'mealPlanner.planName' => 'Название меню',
			'mealPlanner.addMeal' => 'Добавить приём пищи',
			'mealPlanner.mealName' => 'Название приёма пищи',
			'mealPlanner.addItem' => 'Добавить позицию',
			'mealPlanner.pickRecipe' => 'Выбрать рецепт',
			'mealPlanner.quickEntry' => 'Быстрая позиция',
			'mealPlanner.noPlans' => 'Меню пока нет. Создайте первое!',
			'mealPlanner.addMealHint' => 'Выберите рецепт или добавьте быструю позицию',
			'mealPlanner.breakfast' => 'Завтрак',
			'mealPlanner.lunch' => 'Обед',
			'mealPlanner.dinner' => 'Ужин',
			'mealPlanner.morningSnack' => 'Утренний перекус',
			'mealPlanner.afternoonSnack' => 'Дневной перекус',
			'mealPlanner.eveningSnack' => 'Вечерний перекус',
			'mealPlanner.template' => 'Начальный шаблон',
			'mealPlanner.templateFree' => 'Начать с пустого',
			'mealPlanner.templateThree' => '3 приёма пищи',
			'mealPlanner.templateSix' => '6 приёмов пищи',
			'mealPlanner.templateFreeHint' => 'Пустое меню — добавьте приёмы пищи сами',
			'mealPlanner.templateThreeHint' => 'Завтрак, обед и ужин каждый день',
			'mealPlanner.templateSixHint' => '3 основных приёма пищи и перекусы каждый день',
			'mealPlanner.nameRequired' => 'Дайте меню название',
			'mealPlanner.products' => 'Продукты',
			'mealPlanner.addProduct' => 'Добавить продукт',
			'mealPlanner.productName' => 'Название продукта',
			'mealPlanner.noProducts' => 'Без продуктов позиция попадёт в список покупок одной строкой под своим названием',
			'mealPlanner.itemName' => 'Название позиции',
			'mealPlanner.editItem' => 'Изменить позицию',
			'mealPlanner.planOptions' => 'Параметры плана',
			'mealPlanner.deletePlan' => 'Удалить план',
			'mealPlanner.deletePlanConfirm' => ({required Object name}) => 'Удалить план «${name}»? Его приёмы пищи тоже будут удалены.',
			'mealPlanner.leavePlanConfirm' => ({required Object name}) => 'Выйти из общего плана «${name}»? Он исчезнет из вашего списка.',
			'mealPlanner.planDeleted' => 'План удалён',
			'groceryList.title' => 'Список покупок',
			'groceryList.voiceAdd' => 'Надиктовать',
			'groceryList.voiceListening' => 'Слушаю… например: молоко, яйца и две пачки хлеба',
			'groceryList.voiceHeard' => ({required Object count}) => 'Распознано: ${count} — уберите лишнее перед добавлением',
			'groceryList.voiceAddAll' => ({required Object count}) => 'Добавить (${count})',
			'groceryList.voiceNothing' => 'Ничего не распознано, попробуйте ещё раз',
			'groceryList.voiceUnavailable' => 'Распознавание речи недоступно на этом устройстве',
			'groceryList.itemsAdded' => ({required Object count}) => 'Добавлено: ${count}',
			'groceryList.boughtAll' => 'Всё куплено',
			'groceryList.boughtAllDone' => ({required Object count}) => 'Отмечено: ${count}',
			'groceryList.itemRemoved' => 'Товар удалён',
			'groceryList.checkedDeleted' => ({required Object count}) => 'Удалено: ${count}',
			'groceryList.listDeletedUndo' => ({required Object name}) => 'Список «${name}» удалён',
			'groceryList.aisleSort' => 'По отделам',
			'groceryList.aisleProduce' => 'Овощи и фрукты',
			'groceryList.aisleDairy' => 'Молочное и яйца',
			'groceryList.aisleBakery' => 'Хлеб и выпечка',
			'groceryList.aisleMeat' => 'Мясо и рыба',
			'groceryList.aisleDryGoods' => 'Бакалея',
			'groceryList.aisleFrozen' => 'Заморозка',
			'groceryList.aisleCleaning' => 'Бытовая химия',
			'groceryList.aisleOther' => 'Прочее',
			'groceryList.aggregated' => 'Собран из всех активных меню',
			'groceryList.addItem' => 'Новая позиция',
			'groceryList.category' => 'Категория',
			'groceryList.breakdownTitle' => 'Источники количества',
			'groceryList.collectionProgress' => 'Прогресс сбора',
			'groceryList.itemsCollected' => ({required Object collected, required Object total}) => 'Собрано ${collected} из ${total} позиций',
			'groceryList.adjustAmounts' => 'Изменить количество',
			'groceryList.buffer' => 'Дополнительное количество',
			'groceryList.share' => 'Поделиться списком',
			'groceryList.empty' => 'Список сейчас пуст',
			'groceryList.uncheckedSection' => 'Ещё собрать',
			'groceryList.checkedSection' => 'Собрано',
			'groceryList.selectAll' => 'Выбрать всё',
			'groceryList.clearAll' => 'Снять выбор',
			'groceryList.deleteChecked' => 'Удалить собранные',
			'groceryList.amount' => 'Количество',
			'groceryList.unit' => 'Единица',
			'groceryList.lastSource' => 'Должен остаться хотя бы один источник',
			'groceryList.itemName' => 'Название позиции',
			'groceryList.planFilter' => 'Все меню',
			'groceryList.choosePlans' => 'Выбрать меню',
			'groceryList.plansSelected' => ({required Object count}) => 'Выбрано меню: ${count}',
			'groceryList.onePlanSelected' => 'Выбрано одно меню',
			'groceryList.noPlansToPick' => 'Пока нет меню для выбора',
			'groceryList.allPlansHint' => 'Сводка по всем меню',
			'groceryList.selectPlansTitle' => 'Какие меню входят в список?',
			'groceryList.applySelection' => 'Обновить список',
			'groceryList.selectAllPlans' => 'Все меню',
			'groceryList.myLists' => 'Мои списки',
			'groceryList.listsCount' => ({required Object count}) => 'Списков: ${count}',
			'groceryList.oneList' => 'Один список',
			'groceryList.newList' => 'Новый список',
			'groceryList.newListTitle' => 'Новый список покупок',
			'groceryList.listName' => 'Название списка',
			'groceryList.defaultListName' => 'Список покупок',
			'groceryList.fromPlans' => 'Из меню',
			'groceryList.fromPlansHint' => 'Объединяет рецепты из ваших планов питания',
			'groceryList.fromRecipe' => 'Из рецепта',
			'groceryList.fromRecipeHint' => 'Ингредиенты одного рецепта',
			'groceryList.emptyList' => 'Пустой список',
			'groceryList.emptyListHint' => 'Вы добавляете товары вручную',
			'groceryList.sourcePlans' => 'Из меню',
			'groceryList.sourceRecipe' => ({required Object title}) => 'Из рецепта «${title}»',
			'groceryList.sourceManual' => 'Ручной список',
			'groceryList.renameList' => 'Переименовать список',
			'groceryList.deleteList' => 'Удалить список',
			'groceryList.deleteListConfirm' => ({required Object name}) => '«${name}» и все его товары будут удалены.',
			'groceryList.progress' => ({required Object checked, required Object total}) => '${checked}/${total}',
			'groceryList.servings' => 'Порции',
			'groceryList.timesOver' => 'Количество',
			'groceryList.scaleValue' => ({required Object value}) => '×${value}',
			'groceryList.rebuildFromRecipe' => 'Пересобрать из рецепта',
			'groceryList.createFromRecipe' => 'Создать список покупок',
			'groceryList.createList' => 'Создать список',
			'groceryList.recipeListTitle' => 'Список покупок из рецепта',
			'groceryList.recipeListHint' => 'Ингредиенты рецепта с учётом того, сколько вы готовите',
			'groceryList.listCreated' => ({required Object name}) => 'Список «${name}» создан',
			'groceryList.openList' => 'Открыть список',
			'groceryList.stayHere' => 'Остаться здесь',
			'groceryList.noIngredients' => 'В этом рецепте нет ингредиентов для покупки',
			'groceryList.addFirstItem' => 'Добавить товар',
			'groceryList.leaveListConfirm' => ({required Object name}) => 'Выйти из общего списка «${name}»? Он исчезнет из ваших списков.',
			'receipt.title' => 'Сканировать чек',
			'receipt.subtitle' => 'Сфотографируйте чек или загрузите PDF, и цены сохранятся для списка покупок',
			'receipt.camera' => 'Сфотографировать чек',
			'receipt.cameraHint' => 'Длинный чек? Сделайте несколько фото, мы их объединим',
			'receipt.gallery' => 'Выбрать из галереи',
			'receipt.pdf' => 'Файл PDF',
			'receipt.addPhoto' => 'Ещё фото',
			'receipt.scan' => 'Сканировать',
			'receipt.scanning' => 'Читаем чек…',
			'receipt.pagesCount' => ({required Object count}) => '${count} фото',
			'receipt.scanFailed' => 'Не удалось прочитать чек. Попробуйте более чёткое фото или PDF.',
			'receipt.deleteFailed' => 'Не удалось удалить. Проверьте подключение и попробуйте снова.',
			'receipt.renameFailed' => 'Не удалось переименовать магазин. Проверьте подключение и попробуйте снова.',
			'receipt.reviewTitle' => 'Что распознано',
			'receipt.reviewSubtitle' => 'Исправьте названия и цены перед сохранением',
			'receipt.store' => 'Магазин',
			'receipt.date' => 'Дата',
			'receipt.receiptTotal' => 'Итого по чеку',
			'receipt.itemsTotal' => 'Итого распознанных товаров',
			'receipt.captured' => 'Распознанные товары',
			'receipt.capturedCount' => ({required Object count}) => '${count} товаров',
			'receipt.unreadable' => 'Не удалось распознать',
			'receipt.unreadableHint' => 'Заметки о строках, которые не удалось прочитать. При необходимости добавьте их вручную ниже.',
			'receipt.addLine' => 'Добавить товар',
			'receipt.itemName' => 'Название товара',
			'receipt.price' => 'Цена за единицу',
			'receipt.quantity' => 'Количество',
			'receipt.removeLine' => 'Удалить строку',
			'receipt.shareToggle' => 'Поделиться ценами с сообществом',
			'receipt.shareHint' => 'Только названия товаров и цены. Без магазина, даты и того, кто платил.',
			'receipt.save' => 'Сохранить цены',
			'receipt.saved' => ({required Object count}) => 'Сохранено цен: ${count}',
			'receipt.savedShared' => ({required Object count}) => 'Сохранено и отправлено цен: ${count}',
			'receipt.savedShareQuota' => ({required Object count}) => 'Сохранено цен: ${count}. Дневной лимит отправки исчерпан, поэтому они не отправлены',
			'receipt.savedShareFailed' => ({required Object count}) => 'Сохранено цен: ${count}. Не удалось поделиться ими с сообществом',
			'receipt.pdfTooLarge' => 'Этот PDF слишком большой. Предел — 10 МБ.',
			'receipt.nothingToSave' => 'Нет товаров для сохранения',
			'receipt.estimated' => 'Оценка по прошлым данным',
			'receipt.estimatedTotal' => 'Ориентировочная стоимость',
			'receipt.noData' => 'Нет данных',
			'receipt.fromReceipt' => 'Из вашего чека',
			'receipt.fromCommunity' => 'Медиана сообщества',
			'receipt.unpriced' => ({required Object count}) => 'Без цены: ${count}',
			'receipt.priceBook' => 'Мои цены',
			'receipt.priceBookEmpty' => 'Чеки ещё не сканировались. Отсканируйте первый, чтобы узнать стоимость покупок.',
			'receipt.deleteRecord' => 'Удалить цену',
			'receipt.cameraGuide' => 'Поместите чек в рамку',
			'receipt.cameraHold' => 'Не двигайте…',
			'receipt.cameraCaptured' => 'Снято!',
			'receipt.cameraUnavailable' => 'Нет доступа к камере',
			'receipt.perUnit' => 'за шт.',
			'receipt.perKg' => 'за кг',
			'receipt.perLiter' => 'за литр',
			'receipt.printedAs' => ({required Object name}) => 'Напечатано: ${name}',
			'receipt.receipts' => 'Чеки',
			'receipt.prices' => 'Цены',
			'receipt.sortBy' => 'Сортировка',
			'receipt.sortDate' => 'Дата',
			'receipt.sortStore' => 'Магазин',
			'receipt.sortTotal' => 'Сумма',
			'receipt.sortName' => 'Название',
			'receipt.noReceipts' => 'Сохранённых чеков пока нет',
			'receipt.noPrices' => 'Сохранённых цен пока нет',
			'receipt.deleteReceipt' => 'Удалить чек',
			'receipt.deleteReceiptBody' => 'Чек и все цены из него будут удалены.',
			'receipt.addPrice' => 'Добавить цену',
			'receipt.addPriceHint' => 'Без чека: цена, которую вы заплатили или знаете',
			'receipt.manualSource' => 'Введено вручную',
			'receipt.lastPaid' => 'Последняя цена',
			'receipt.priceSaved' => 'Цена сохранена',
			'receipt.itemsInReceipt' => ({required Object count}) => 'Товаров: ${count}',
			'receipt.search' => 'Поиск товара',
			'receipt.viewImage' => 'Фото чека',
			'receipt.noImage' => 'Для этого чека фото не сохранено',
			'receipt.pdfFile' => 'Чек из PDF-файла',
			'receipt.filter' => 'Фильтр',
			'receipt.filterAll' => 'Все',
			'receipt.periodAll' => 'За всё время',
			'receipt.period30' => '30 дней',
			'receipt.period90' => '90 дней',
			'receipt.sourceReceipt' => 'Из чеков',
			'receipt.sourceManual' => 'Введены вручную',
			'receipt.deleteProduct' => 'Удалить товар',
			_ => null,
		} ?? switch (path) {
			'receipt.deleteProductBody' => 'Все сохранённые цены этого товара будут удалены.',
			'receipt.pickFromPrices' => 'Выбрать из моих цен',
			'receipt.pickerTitle' => 'Мои товары',
			'receipt.existingPrice' => ({required Object price}) => 'Уже известно: ${price}',
			'receipt.keepNew' => 'Новая цена',
			'receipt.keepOld' => 'Старая цена',
			'receipt.keepAverage' => 'Среднее',
			'receipt.deleteReceiptOnly' => 'Удалить только чек',
			'receipt.deleteReceiptOnlyHint' => 'Цены из него останутся',
			'receipt.deleteReceiptAndPrices' => 'Удалить чек и его цены',
			'receipt.deleteAll' => 'Удалить все цены',
			'receipt.deleteAllBody' => 'Все цены, чеки и настройки будут удалены. Отменить нельзя.',
			'receipt.pricingTitle' => 'Какую цену использовать',
			'receipt.pricingLatest' => 'Последняя',
			'receipt.pricingAverage' => 'Среднее по всем',
			'receipt.pricingStore' => 'По магазину',
			'receipt.pricingReceipts' => 'Выбранные чеки',
			'receipt.pricingActive' => ({required Object price}) => 'Используется: ${price}',
			'receipt.history' => 'История цен',
			'receipt.noStore' => 'Без магазина',
			'receipt.pricingSaved' => 'Выбор сохранён',
			'receipt.renameStore' => 'Переименовать магазин',
			'receipt.storeName' => 'Название магазина',
			'receipt.allStores' => 'Все магазины',
			'receipt.applyFilters' => 'Применить',
			'receipt.clearFilters' => 'Сбросить',
			'unit.gram' => 'г',
			'unit.kilogram' => 'кг',
			'unit.milliliter' => 'мл',
			'unit.liter' => 'л',
			'unit.teaspoon' => 'ч. л.',
			'unit.tablespoon' => 'ст. л.',
			'unit.cup' => 'стакан',
			'unit.unit' => 'шт.',
			'unit.pinch' => 'щепотка',
			'unit.unspecified' => '—',
			'image.add' => 'Добавить фото',
			'image.change' => 'Изменить фото',
			'image.gallery' => 'Выбрать из галереи',
			'image.camera' => 'Сделать фото',
			'image.remove' => 'Удалить фото',
			'image.generate' => 'Создать с помощью ИИ',
			'image.generating' => 'Создаём изображение… это займёт несколько секунд',
			'image.generateFailed' => 'Не удалось создать изображение, попробуйте ещё раз',
			'image.coverTitle' => 'Какую обложку создать?',
			'image.coverHint' => 'Выберите категорию, напишите что-нибудь или и то и другое',
			'image.coverFreeText' => 'Свободный текст, например: бургеры',
			'image.coverRequired' => 'Выберите категорию или напишите что-нибудь',
			'image.coverGenerate' => 'Создать обложку',
			'image.themeKids' => 'Детское',
			'image.themeHealthy' => 'Здоровое',
			'image.themeIndulgent' => 'Вкусное и сытное',
			'image.themeSweets' => 'Сладкое и выпечка',
			'image.themeMeat' => 'Мясо и гриль',
			'image.themeVegan' => 'Веганское',
			'image.themeHolidays' => 'Праздники',
			'image.themeQuick' => 'Быстро и просто',
			'image.webSearch' => 'Поиск в Google Картинках',
			'image.webSearchTitle' => 'Поиск картинки',
			'image.webSearchHint' => 'Что искать? например: кубе со свёклой',
			'image.webSearchEmpty' => 'Картинки не найдены, попробуйте другие слова',
			'image.webSearchFailed' => 'Поиск не удался, попробуйте ещё раз',
			'image.webSearchQuota' => 'Дневной лимит поиска изображений исчерпан. Попробуйте завтра',
			'image.webSearchUnavailable' => 'Поиск картинок сейчас недоступен',
			'image.webSearchEnd' => 'Это все результаты',
			'image.webSearchDownloadFailed' => 'Не удалось загрузить эту картинку, попробуйте другую',
			'nav.library' => 'Книги',
			'nav.recipes' => 'Рецепты',
			'nav.mealPlan' => 'Меню',
			'nav.groceries' => 'Покупки',
			'nav.settings' => 'Настройки',
			'nav.community' => 'Сообщество',
			'update.forcedTitle' => 'Требуется обновление',
			'update.forcedBody' => 'Эта версия EasyPlate больше не поддерживается. Обновите приложение, чтобы продолжить.',
			'update.optionalTitle' => 'Вышла новая версия',
			'update.optionalBody' => 'Обновите приложение, чтобы получить последние улучшения.',
			'update.updateNow' => 'Обновить',
			'update.later' => 'Пропустить',
			'ads.badge' => 'Реклама',
			'ads.freeViewsLeft' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count, one: 'На сегодня осталось бесплатных рецептов: ${count}', other: 'На сегодня осталось бесплатных рецептов: ${count}', ), 
			'ads.rewardedViewsLeft' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(count, one: 'На сегодня осталось открытий за короткое видео: ${count}', other: 'На сегодня осталось открытий за короткое видео: ${count}', ), 
			'ads.sharedQuotaReached' => 'Вы достигли дневного лимита общих рецептов. Завтра он обнулится!',
			'ads.unlockRecipeTitle' => 'Открыть общий рецепт',
			'ads.unlockRecipeMessage' => ({required Object count}) => 'Посмотрите короткое видео, чтобы открыть этот рецепт (осталось на сегодня: ${count})',
			'ads.aiQuotaLeft' => ({required Object remaining, required Object total}) => 'На сегодня осталось ИИ-извлечений: ${remaining}/${total}',
			'ads.aiQuotaReached' => 'Вы достигли дневного лимита ИИ-извлечений. Завтра снова откроется!',
			'ads.aiQuotaWeekLeft' => ({required Object remaining, required Object total}) => 'на этой неделе: ${remaining}/${total}',
			'ads.aiWeeklyQuotaReached' => ({required Object n}) => 'Вы использовали ${n} ИИ-извлечения этой недели. Они обновятся в воскресенье. В Premium недельного лимита нет.',
			'ads.aiLockedHint' => 'Для извлечения по ссылке нужно посмотреть короткое видео',
			'ads.unlockAiTitle' => 'Извлечь рецепт с помощью ИИ',
			'ads.unlockAiMessage' => ({required Object count}) => 'Посмотрите короткое видео, чтобы извлечь рецепт по ссылке (осталось на сегодня: ${count})',
			'ads.watchVideo' => 'Смотреть видео',
			'ads.parseWithVideo' => 'Посмотреть видео и разобрать',
			'ads.blockedForToday' => 'Закрыто на сегодня',
			'ads.loadingVideo' => 'Загрузка видео...',
			'ads.videoNotCompleted' => 'Видео не досмотрено, рецепт остаётся закрытым',
			'ads.videoUnavailable' => 'Сейчас нет доступного видео, попробуйте через минуту',
			'premium.title' => 'EasyPlate Premium',
			'premium.headline' => 'Без рекламы, больше ИИ',
			'premium.subtitle' => 'Всё, что умеет EasyPlate, и гораздо больше ИИ каждый день.',
			'premium.benefitNoAds' => 'Без рекламы в лентах сообщества',
			'premium.benefitShared' => 'Общие рецепты без дневного лимита',
			'premium.benefitAi' => ({required Object count}) => 'Извлечение рецептов с помощью ИИ из любой ссылки, до ${count} в день',
			'premium.periodWeekly' => 'Еженедельно',
			'premium.periodMonthly' => 'Ежемесячно',
			'premium.periodTwoMonth' => 'Раз в 2 месяца',
			'premium.periodThreeMonth' => 'Ежеквартально',
			'premium.periodSixMonth' => 'Раз в 6 месяцев',
			'premium.periodAnnual' => 'Ежегодно',
			'premium.periodLifetime' => 'Навсегда',
			'premium.bestValue' => 'Выгоднее всего',
			'premium.subscribeFor' => ({required Object price}) => 'Оформить за ${price}',
			'premium.buyFor' => ({required Object price}) => 'Купить за ${price}',
			'premium.restore' => 'Восстановить покупки',
			'premium.restored' => 'Подписка восстановлена',
			'premium.nothingToRestore' => 'Покупок для восстановления не найдено',
			'premium.activeTitle' => 'Premium активен',
			'premium.activeBody' => 'Спасибо! Реклама и дневные лимиты отключены для этого аккаунта.',
			'premium.manage' => 'Управление подпиской',
			'premium.cancel' => 'Отменить подписку',
			'premium.cancelNote' => 'Отмена отключает автопродление. Премиум остаётся активным до конца уже оплаченного периода. Возврат средств не производится.',
			'premium.unavailable' => 'Подписки сейчас недоступны. Попробуйте позже.',
			'premium.purchaseFailed' => 'Покупка не завершена',
			'premium.purchased' => 'Добро пожаловать в Premium!',
			'premium.legal' => 'Подписка продлевается автоматически в конце каждого периода, если не отменить её минимум за 24 часа до окончания. Оплата списывается с аккаунта магазина; управлять подпиской или отменить её можно в настройках магазина.',
			'premium.terms' => 'Условия использования',
			'premium.privacy' => 'Политика конфиденциальности',
			'premium.startFor' => ({required Object price}) => 'Начать за ${price}',
			'premium.startFree' => 'Начать бесплатно',
			'premium.free' => 'Бесплатно',
			'premium.introDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'в первый день', other: 'первые ${n} дн.', ), 
			'premium.introWeeks' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'в первую неделю', other: 'первые ${n} нед.', ), 
			'premium.introMonths' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'в первый месяц', other: 'первые ${n} мес.', ), 
			'premium.introYears' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: 'в первый год', other: 'первые ${n} г.', ), 
			'premium.introPaidTerms' => ({required Object price, required Object span, required Object then}) => '${price} ${span}, затем ${then}. Цена изменится автоматически.',
			'premium.introFreeTerms' => ({required Object span, required Object then}) => 'Бесплатно ${span}, затем ${then}. Списание начнётся автоматически.',
			'premium.redeem' => 'У меня есть промокод',
			'premium.redeemTitle' => 'Промокод',
			'premium.redeemHint' => 'Введите полученный код',
			'premium.redeemConfirm' => 'Активировать в магазине',
			'premium.perWeekly' => 'в неделю',
			'premium.perMonthly' => 'в месяц',
			'premium.perTwoMonth' => 'раз в 2 месяца',
			'premium.perThreeMonth' => 'раз в 3 месяца',
			'premium.perSixMonth' => 'раз в 6 месяцев',
			'premium.perAnnual' => 'в год',
			'premium.tierPro' => 'Pro',
			'premium.tierDuo' => 'Pro Duo',
			'premium.tierFamily' => 'Pro Family',
			'premium.tierProHint' => 'Один аккаунт',
			'premium.tierDuoHint' => '2 аккаунта, всё синхронизировано',
			'premium.tierFamilyHint' => 'До 6 аккаунтов, всё синхронизировано',
			'premium.benefitHousehold' => ({required Object n}) => 'Общий аккаунт на ${n} человек: рецепты, планы и списки синхронизированы',
			'premium.switchTitle' => 'Смена пакета',
			'premium.switchHint' => 'Перейти на другой пакет можно в любой момент. Смена вступает в силу сразу, а оставшееся время текущего пакета засчитывается.',
			'premium.switchInherited' => 'Ваш пакет предоставлен семьёй. Сменить его может только тот, кто платит за семью.',
			'premium.currentPlan' => 'Ваш пакет',
			'premium.switchTo' => ({required Object price}) => 'Перейти за ${price}',
			'premium.switched' => 'Пакет изменён',
			'premium.webRow' => 'Оформить или управлять подпиской на сайте',
			'premium.webRowHint' => 'Карта, Apple Pay или Google Pay, без комиссии магазина',
			'premium.webManagedTitle' => 'Подписка куплена на сайте',
			'premium.webManagedBody' => 'Смена тарифа, отмена и способ оплаты — в вашем аккаунте на сайте.',
			'premium.otherStoreBody' => 'Ваш тариф куплен в другом магазине приложений (App Store или Google Play). Сменить или отменить его можно там.',
			'premium.paymentPending' => 'Платёж ожидает подтверждения. Премиум включится сам, когда он пройдёт, покупать заново не нужно.',
			'premium.webOpen' => 'Открыть сайт',
			'premium.webLinkFailed' => 'Не удалось открыть сайт. Попробуйте ещё раз.',
			'upsell.channelName' => 'Предложения Премиум',
			'upsell.nudge1Title' => 'Вас ждёт бесплатный пробный Премиум',
			'upsell.nudge1Body' => 'Без рекламы, больше ИИ каждый день и все закрытые инструменты. Отмена в любой момент.',
			'upsell.nudge3Title' => 'Что готовим на этой неделе?',
			'upsell.nudge3Body' => 'С Премиум добавляйте рецепт из любой ссылки, видео или файла без рекламы. Попробуйте бесплатно.',
			'upsell.nudge5Title' => 'Пробный период всё ещё доступен',
			'upsell.nudge5Body' => 'Попробуйте Премиум бесплатно, без обязательств. Отмена в одно касание в настройках магазина.',
			'upsell.abandonedTitle' => 'Ещё думаете?',
			'upsell.abandonedBody' => 'Премиум всё ещё ждёт: без рекламы и больше ИИ каждый день. Отмена в любой момент в настройках магазина.',
			'upsell.quotaPremium' => 'Премиум: без видео и без ожидания',
			'upsell.quotaSpentTitle' => 'Лимит на сегодня исчерпан',
			'upsell.quotaSpentPitch' => 'В Премиум больше возможностей каждый день, без видео и без рекламы.',
			'upsell.quotaSpentConfirm' => 'Попробовать Премиум',
			'upsell.notNow' => 'Не сейчас',
			'upsell.seePlans' => 'Посмотреть Премиум',
			'upsell.tryFree' => 'Попробовать бесплатно',
			'upsell.tryFreeDays' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} день бесплатно', few: '${n} дня бесплатно', many: '${n} дней бесплатно', other: '${n} дня бесплатно', ), 
			'upsell.momentTitle' => ({required Object n}) => 'Уже сохранено рецептов: ${n}!',
			'upsell.momentBody' => ({required Object count}) => 'С Премиум: до ${count} ИИ-анализов в день без видео, без рекламы и все инструменты, закрытые в бесплатном аккаунте.',
			'upsell.headlineB' => 'Больше готовьте, меньше ищите',
			'upsell.headlineC' => 'Ваша кухня на новом уровне',
			'upsell.colFree' => 'Бесплатно',
			'upsell.colPremium' => 'Премиум',
			'upsell.rowAi' => 'ИИ-анализ рецептов',
			'upsell.perDayWithVideo' => ({required Object n}) => '${n} в день, с видео',
			'upsell.perDayAndWeekWithVideo' => ({required Object n, required Object w}) => '${n} в день, до ${w} в неделю, с видео',
			'upsell.perDay' => ({required Object n}) => 'До ${n} в день',
			'upsell.none' => '—',
			'upsell.rowAds' => 'Реклама',
			'upsell.adsYes' => 'Есть',
			'upsell.adsNo' => 'Нет',
			'upsell.rowShared' => 'Рецепты сообщества',
			'upsell.sharedFree' => ({required Object n, required Object m}) => '${n} в день + ${m} с видео',
			'upsell.noDailyLimit' => 'Без дневного лимита',
			'upsell.cancelAnytime' => 'Без обязательств. Отмена в любой момент в настройках магазина.',
			'upsell.continueFree' => 'Продолжить бесплатно',
			'walkthrough.title' => 'Обучение',
			'walkthrough.start' => 'Запустить обучение',
			'walkthrough.startHint' => 'Пошаговая экскурсия по всем возможностям приложения',
			'walkthrough.startFull' => 'Начать полную экскурсию',
			'walkthrough.focused' => 'Показать подсказку по действию',
			'walkthrough.next' => 'Далее',
			'walkthrough.finish' => 'Готово',
			'walkthrough.skipStep' => 'Пропустить шаг',
			'walkthrough.close' => 'Закрыть обучение',
			'walkthrough.stepOf' => ({required Object current, required Object total}) => 'Шаг ${current} из ${total}',
			'walkthrough.tapHint' => 'Нажмите на выделенную область или «Далее»',
			'walkthrough.bookTitle' => 'Справочник EasyPlate',
			'walkthrough.bookSubtitle' => 'Всё, что умеет приложение, глава за главой. Примеры в этой книге не сохраняются; живой тур выполняет настоящие действия, а поля уже заполнены.',
			'walkthrough.contents' => 'Оглавление',
			'walkthrough.chapter' => ({required Object number}) => 'Глава ${number}',
			'walkthrough.backToContents' => 'К оглавлению',
			'walkthrough.stepsTitle' => 'Шаги',
			'walkthrough.welcomeTitle' => 'Добро пожаловать в EasyPlate',
			'walkthrough.welcomeBody' => 'Пройдём вместе по основным действиям и выполним их по-настоящему: поля уже заполнены за вас. Любой шаг можно пропустить, или закрыть тур и запустить его снова с экрана поддержки.',
			'walkthrough.topics.addRecipe.title' => 'Добавить рецепт',
			'walkthrough.topics.addRecipe.summary' => 'Загрузите рецепт из любого источника, и ИИ приведёт его к единому формату: ингредиенты, количества, шаги, теги, порции и питательная ценность.',
			'walkthrough.topics.addRecipe.s1' => 'Нажмите кнопку с плюсом рядом с заголовком, чтобы добавить рецепт.',
			'walkthrough.topics.addRecipe.s2' => 'Выберите источник: вставленный текст, поиск в интернете, ссылка на сайт, видео из TikTok, Instagram, YouTube или Facebook, свободный запрос к ИИ или ввод вручную.',
			'walkthrough.topics.addRecipe.s3' => 'Здесь уже заполнен рецепт-пример, как если бы вы его вставили. Кнопка ниже отправляет его ИИ, который возвращает аккуратный рецепт для проверки, правки и сохранения. Разбор занимает до полминуты, так что оставьте его на после тура.',
			'walkthrough.topics.myRecipes.title' => 'Мои и сохранённые рецепты',
			'walkthrough.topics.myRecipes.summary' => 'Рецепты, которые вы написали, и те, что сохранили из сообщества, с поиском и фильтрами по темам.',
			'walkthrough.topics.myRecipes.s1' => 'Здесь переключаются между рецептами, которые вы написали, и сохранёнными из сообщества.',
			'walkthrough.topics.myRecipes.s2' => 'Поиск по названию и фильтр по темам: мясное, молочное, вегетарианское, веганское, кошерное, без глютена и аллергия. В каждом рецепте отмечены и его аллергены.',
			'walkthrough.topics.library.title' => 'Книги рецептов',
			'walkthrough.topics.library.summary' => 'Собирайте рецепты в книги с оглавлением, обложкой и перелистыванием, и делитесь целой книгой с другим аккаунтом.',
			'walkthrough.topics.library.s1' => 'Нажмите «Библиотека», чтобы перейти к книгам.',
			'walkthrough.topics.library.s2' => 'Нажмите плюс, чтобы создать новую книгу.',
			'walkthrough.topics.library.s3' => 'Название книги уже заполнено: «Обучение». Нажмите на поле, чтобы изменить его, и продолжайте.',
			'walkthrough.topics.library.s4' => 'Нажмите «Сохранить», чтобы создать книгу.',
			'walkthrough.topics.library.s5' => 'Выберите цвет корешка, по которому книги различаются на полке, и нажмите «Сохранить». Книга сразу откроется.',
			'walkthrough.topics.library.s6' => 'Это созданная вами книга. Отсюда в неё добавляют рецепты; внутри листают страницы и переходят из оглавления. Долгое нажатие на книгу на полке открывает общий доступ, обложку, переименование и удаление.',
			'walkthrough.topics.mealPlan.title' => 'Меню на неделю и питание',
			'walkthrough.topics.mealPlan.summary' => 'План на всю неделю со сводкой питательности по дням, из которого строится список покупок.',
			'walkthrough.topics.mealPlan.s1' => 'Нажмите «Меню», чтобы спланировать неделю.',
			'walkthrough.topics.mealPlan.s2' => 'Нажмите здесь, чтобы создать недельный план.',
			'walkthrough.topics.mealPlan.s3' => 'Название плана уже заполнено. Ниже выберите шаблон: свободный, три приёма пищи в день или шесть.',
			'walkthrough.topics.mealPlan.s4' => 'Нажмите «Сохранить», чтобы создать план.',
			'walkthrough.topics.mealPlan.s5' => 'Расставьте рецепты по приёмам пищи каждого дня. Карточка питания суммирует калории, белки, углеводы и жиры по порциям. Нажмите на график, чтобы открыть недельную панель.',
			'walkthrough.topics.mealPlan.s6' => 'Панель: среднее за день, итог за неделю, столбец на каждый день и распределение макронутриентов. Значения оценивает ИИ для каждого рецепта, на порцию.',
			'walkthrough.topics.mealPlan.s7' => 'Кнопка «Поделиться» отправляет план другому аккаунту как редактору или зрителю. Правка с одной стороны доходит до всех.',
			'walkthrough.topics.groceries.title' => 'Список покупок и цены',
			'walkthrough.topics.groceries.summary' => 'Список, построенный из плана, с отметкой уже собранного, оценкой стоимости по вашим чекам и общим доступом для тех, кто ходит за покупками с вами.',
			'walkthrough.topics.groceries.s1' => 'Нажмите «Покупки».',
			'walkthrough.topics.groceries.s2' => 'Обновление заново собирает список из всех рецептов недельного плана.',
			'walkthrough.topics.groceries.s3' => 'Нажмите плюс, чтобы добавить пункт вручную.',
			'walkthrough.topics.groceries.s4' => 'Название пункта уже заполнено. Выберите количество и единицу, или начните с товара, который уже знают ваши чеки.',
			'walkthrough.topics.groceries.s5' => 'Нажмите «Добавить», и пункт попадёт в список.',
			'walkthrough.topics.groceries.s6' => 'Нажмите здесь, чтобы открыть книгу цен.',
			'walkthrough.topics.groceries.s7' => 'Отсканируйте чек, и цена каждого товара сохранится. Список покупок получит оценку стоимости, а медианные цены сообщества дополнят то, что вы ещё не покупали.',
			'walkthrough.topics.groceries.shefi' => 'Спросите Шефи об этом списке: чего не хватает для блюда, что заменить, или добавьте позиции голосом.',
			'walkthrough.topics.community.title' => 'Сообщество',
			'walkthrough.topics.community.summary' => 'Рецепты, которыми делятся все, и форум вопросов и ответов.',
			'walkthrough.topics.community.s1' => 'Нажмите «Сообщество».',
			'walkthrough.topics.community.s2' => 'Общие рецепты и форум. Ставьте лайк рецепту, теме или ответу, сохраняйте рецепт себе и прикрепляйте рецепт к ответу на форуме.',
			'walkthrough.topics.community.s3' => 'Кнопка «Поделиться» публикует один из ваших рецептов в сообществе.',
			'walkthrough.topics.account.title' => 'Аккаунт, премиум и настройки',
			'walkthrough.topics.account.summary' => 'Уведомления о приглашениях к общему доступу, и аккаунт с премиумом, общим доступом, настройками и режимом отображения.',
			'walkthrough.topics.account.s1' => 'Уведомления: приглашения к общим книгам и планам, и обновления.',
			'walkthrough.topics.account.s2' => 'Нажмите на фото, чтобы открыть аккаунт.',
			'walkthrough.topics.account.s3' => 'Премиум: больший дневной лимит разборов ИИ и без рекламы. Бесплатный аккаунт получает дневную квоту, которую расширяет короткое видео.',
			'walkthrough.topics.account.s4' => 'Общий доступ: кто делится с вами книгами, планами и списками покупок, и чем поделились вы.',
			'walkthrough.topics.account.s5' => 'Нажмите «Настройки».',
			'walkthrough.topics.account.s6' => 'Режим отображения: светлый, тёмный или как на устройстве. В настройках также язык, пищевые предпочтения и аллергены. Это руководство можно запустить снова с экрана поддержки в аккаунте.',
			'walkthrough.topics.account.shefi' => 'Шефи, умный помощник: эта плавающая кнопка открывает чат. Спросите текстом или голосом — Шефи ответит, добавит в план, соберёт список или запустит режим готовки. Внутри рецепта, плана или списка кнопка «Спросить Шефи» говорит только об этом элементе.',
			'walkthrough.topics.settings.title' => 'Настройки и предпочтения',
			'walkthrough.topics.settings.summary' => 'Каждая строка настроек и предпочтений: профиль, доступ, уведомления, язык, оформление, удаление аккаунта, день покупок, цены, питание и книги.',
			'walkthrough.topics.settings.s1' => 'Нажмите «Настройки»: здесь аккаунт и приложение.',
			'walkthrough.topics.settings.s2' => 'Профиль: имя и фото, которые видят те, с кем вы делитесь, и привязанные способы входа.',
			'walkthrough.topics.settings.s3' => 'Общий доступ: кто делится с вами рецептами, книгами, меню и списками, и чем поделились вы. Вход по коду или QR тоже начинается здесь.',
			'walkthrough.topics.settings.s4' => 'Нажмите «Настройки уведомлений».',
			'walkthrough.topics.settings.s5' => 'Push-уведомления: главный выключатель. Выключен — ничего не отправляется; ниже вы выбираете, что отправлять: ответы, приглашения, обновления и сообщения команды.',
			'walkthrough.topics.settings.s6' => 'Напоминания о дне покупок: когда напомнить перед походом в магазин. Планируются на устройстве, независимо от push.',
			'walkthrough.topics.settings.s7' => 'Язык: смена переводит и ваши рецепты, книги, меню и списки.',
			'walkthrough.topics.settings.s8' => 'Оформление: светлое, тёмное или как на устройстве. Выбор сохраняется в аккаунте и переходит с вами на следующее устройство.',
			'walkthrough.topics.settings.s9' => 'Удалить аккаунт: безвозвратно удаляет аккаунт и всё его содержимое после подтверждения. Подписка в магазине отменяется отдельно.',
			'walkthrough.topics.settings.s10' => 'Снова в аккаунте: нажмите «Предпочтения» — как приложение ведёт себя для вас.',
			'walkthrough.topics.settings.s11' => 'День покупок: день, вокруг которого строится список покупок и на который настроены напоминания.',
			'walkthrough.topics.settings.s12' => 'Цены сообщества: когда включено, цены из ваших чеков анонимно попадают в средние, а строки, которые вы не покупали, оцениваются по ним.',
			'walkthrough.topics.settings.s13' => 'Пищевые предпочтения и аллергены: отметьте их здесь, и приложение выделит их в рецептах и общих рецептах.',
			'walkthrough.topics.settings.s14' => 'Быстрое перелистывание книг: прыжок на далёкую страницу переворачивает одну страницу. Выключено — листаются все страницы по пути.',
			'walkthrough.topics.settings.s15' => 'Звуки: звуковые эффекты при перелистывании и действиях. Можно выключить.',
			'walkthrough.demo.bookTitle' => 'Обучение',
			'walkthrough.demo.planName' => 'Учебный план',
			'walkthrough.demo.mealName' => 'Ужин',
			'walkthrough.demo.groceryItem' => 'Помидоры',
			'walkthrough.demo.recipeText' => 'Иерусалимская шакшука\n\nИнгредиенты:\n400 г протёртых томатов\n4 яйца\n1 луковица\n2 ст. л. оливкового масла\n1 ч. л. сладкой паприки\nЩепотка соли\n\nПриготовление:\n1. Разогреть оливковое масло на сковороде и обжарить лук до золотистого цвета.\n2. Добавить томаты и паприку, тушить 10 минут на слабом огне.\n3. Разбить яйца в соус, накрыть крышкой и готовить, пока белок не схватится.',
			'walkthrough.demoRecipes' => 'Примеры рецептов',
			'walkthrough.demoRecipesHint' => 'Так выглядят рецепты в приложении. Нажмите на рецепт, чтобы увидеть его страницу целиком: время, темы, аллергены, ингредиенты и шаги.',
			'walkthrough.demoBooks' => 'Примеры книг',
			'walkthrough.demoBooksHint' => 'Так выглядит книга рецептов. Нажмите на книгу, чтобы открыть её, листать страницы и переходить из оглавления.',
			'walkthrough.demoOnly' => 'Только пример, не сохраняется',
			'whatsNew.title' => 'Что нового в EasyPlate',
			'whatsNew.pageOf' => ({required Object current, required Object total}) => '${current} из ${total}',
			'whatsNew.releasedIn' => ({required Object version}) => 'Версия ${version}',
			'whatsNew.next' => 'Далее',
			'whatsNew.gotIt' => 'Понятно',
			'whatsNew.tryIt' => 'Попробовать',
			'whatsNew.close' => 'Закрыть',
			'whatsNew.premiumTag' => 'Премиум',
			'whatsNew.supportTitle' => 'Что нового',
			'whatsNew.supportHint' => 'Главное в последней версии, страница за страницей',
			'whatsNew.nothingYet' => 'Пока нет заметок о выпуске',
			'feedback.title' => 'Связаться с поддержкой',
			'feedback.subtitle' => 'Ошибка, идея или вопрос? Выберите причину, напишите нам, и мы ответим прямо здесь, в чате.',
			'feedback.reasonLabel' => 'Причина обращения',
			'feedback.reasonHint' => 'Выберите причину…',
			'feedback.reasons.bug' => 'Ошибка',
			'feedback.reasons.suggestion' => 'Предложение',
			'feedback.reasons.account' => 'Аккаунт и вход',
			'feedback.reasons.billing' => 'Премиум и оплата',
			'feedback.reasons.sharing' => 'Общий доступ и партнёры',
			'feedback.reasons.recipes' => 'Добавление рецептов и ИИ',
			'feedback.reasons.other' => 'Другое',
			'feedback.messageLabel' => 'Сообщение',
			'feedback.messageHint' => 'Расскажите, что случилось или чего вы хотите…',
			'feedback.send' => 'Отправить',
			'feedback.sent' => 'Спасибо! Сообщение отправлено, скоро ответим.',
			'feedback.failed' => 'Не удалось отправить, попробуйте позже',
			'feedback.myConversations' => 'Мои обращения',
			'feedback.noConversations' => 'Обращений пока нет',
			'feedback.chatTitle' => 'Чат с поддержкой',
			'feedback.team' => 'Команда EasyPlate',
			'feedback.you' => 'Вы',
			'feedback.replyHint' => 'Написать ответ…',
			'feedback.waitingForReply' => 'Мы получили сообщение и ответим здесь.',
			'feedback.viaShefi' => 'через Шефи',
			'feedback.details' => 'Детали',
			'feedback.conversationGone' => 'Этого обращения больше нет',
			'feedback.admin' => 'Входящие отзывы',
			'feedback.all' => 'Все',
			'feedback.bugs' => 'Ошибки',
			'feedback.suggestions' => 'Предложения',
			'feedback.none' => 'Сообщений пока нет',
			'feedback.version' => ({required Object version}) => 'Версия ${version}',
			'feedback.notAllowed' => 'Этот экран только для администратора',
			'feedback.userWrote' => ({required Object date}) => 'Пользователь · ${date}',
			'feedback.bug' => 'Ошибка',
			'feedback.suggestion' => 'Предложение',
			'feedback.closedNotice' => 'Команда закрыла это обращение. Его можно читать, но не писать в нём; для нового вопроса откройте новое.',
			'feedback.threadFull' => 'Этот разговор заполнен. Начните новый, чтобы продолжить писать.',
			'feedback.closedConversations' => ({required Object n}) => 'Закрытые обращения (${n})',
			'feedback.noOpenConversations' => 'Нет открытых обращений',
			'feedback.closedTag' => 'Закрыто',
			'feedback.dailyLimit' => 'Вы достигли дневного лимита новых обращений в поддержку. Попробуйте завтра или напишите в уже открытое обращение.',
			'adminBilling.title' => 'Пользователи',
			'adminBilling.all' => 'Все',
			'adminBilling.paying' => 'Платят',
			'adminBilling.problems' => 'Проблемы',
			'adminBilling.searchHint' => 'Поиск по имени, почте, телефону или uid',
			'adminBilling.none' => 'Нет аккаунтов для показа',
			'adminBilling.premium' => 'Премиум',
			'adminBilling.free' => 'Бесплатно',
			'adminBilling.untilDate' => ({required Object date}) => 'До ${date}',
			'adminBilling.adminLocked' => 'Задано админом',
			'adminBilling.viaRevenueCat' => 'Из RevenueCat',
			'adminBilling.sandbox' => 'Sandbox',
			'adminBilling.lastEvent' => ({required Object type, required Object date}) => '${type} · ${date}',
			'adminBilling.product' => ({required Object id}) => 'Продукт: ${id}',
			'adminBilling.eventsCount' => ({required Object count}) => '${count} событий',
			'adminBilling.grant' => 'Дать премиум',
			'adminBilling.revoke' => 'Снять премиум',
			'adminBilling.release' => 'Вернуть RevenueCat',
			'adminBilling.releaseHint' => 'Задано вручную: следующее событие RevenueCat игнорируется до снятия блокировки.',
			'adminBilling.granted' => 'Премиум выдан',
			'adminBilling.revoked' => 'Премиум снят',
			'adminBilling.released' => 'Снова под управлением RevenueCat',
			'adminBilling.revokeConfirm' => ({required Object name}) => 'Снять премиум у ${name}?',
			'adminBilling.problemPaidNotPremium' => 'Оплатил, но аккаунт не премиум',
			'adminBilling.problemNoEntitlement' => 'Покупка пришла без entitlement (продукт не привязан в RevenueCat)',
			'adminBilling.orphanTitle' => 'Покупки без аккаунта',
			'adminBilling.orphanBody' => 'Чеки, пришедшие под анонимным id RevenueCat, без пользователя для разблокировки',
			'adminBilling.summary' => ({required Object premium, required Object problems, required Object total}) => '${premium} премиум · ${problems} проблем · ${total} аккаунтов',
			'adminBilling.noEntitlementTag' => 'Без entitlement',
			'adminDashboard.title' => 'Панель управления',
			'adminDashboard.tabDashboard' => 'Обзор',
			'adminDashboard.tabSubscriptions' => 'Пользователи',
			'adminDashboard.tabTickets' => 'Обращения',
			'adminDashboard.rangeToday' => 'Сегодня',
			'adminDashboard.rangeMonth' => '30 дней',
			'adminDashboard.rangeAll' => 'Всё',
			'adminDashboard.aiCost' => 'Стоимость ИИ',
			'adminDashboard.aiCostHint' => 'токены × прайс',
			'adminDashboard.revenue' => 'Доход',
			'adminDashboard.revenueNone' => 'Платежей за период нет',
			'adminDashboard.sandboxNote' => ({required Object count}) => '${count} sandbox-платежей не учтено',
			'adminDashboard.paymentsCount' => ({required Object count}) => '${count} платежей',
			'adminDashboard.aiCalls' => 'Запросы ИИ',
			'adminDashboard.cacheSaved' => ({required Object count}) => '${count} из кэша (бесплатно)',
			'adminDashboard.errorsCount' => ({required Object count}) => '${count} ошибок',
			'adminDashboard.tokens' => 'Токены',
			'adminDashboard.tokensHint' => ({required Object input, required Object output}) => 'вход ${input} · выход ${output}',
			'adminDashboard.usersTotal' => 'Всего пользователей',
			'adminDashboard.newUsers' => ({required Object count}) => '${count} новых',
			'adminDashboard.disabledCount' => ({required Object count}) => '${count} заблокировано',
			'adminDashboard.premiumUsers' => 'Платящие',
			'adminDashboard.freeCount' => ({required Object count}) => '${count} бесплатных',
			'adminDashboard.freeUsers' => 'Бесплатные',
			'adminDashboard.activeUsers' => 'Активные пользователи ИИ',
			'adminDashboard.costPerUser' => 'Стоимость на активного',
			'adminDashboard.tickets' => 'Обращения',
			'adminDashboard.unreadCount' => ({required Object count}) => '${count} новых',
			'adminDashboard.chartCost' => 'Стоимость ИИ по дням',
			'adminDashboard.chartCalls' => 'Запросы ИИ по дням',
			'adminDashboard.chartSignups' => 'Регистрации по дням',
			'adminDashboard.chartPlatform' => 'Пользователи по платформам',
			'adminDashboard.chartPlan' => 'Бесплатные и платящие',
			'adminDashboard.chartKinds' => 'Запросы по функциям',
			'adminDashboard.chartModels' => 'Стоимость по моделям',
			'adminDashboard.chartVersions' => 'Версии приложения',
			'adminDashboard.platformIos' => 'iOS',
			'adminDashboard.platformAndroid' => 'Android',
			'adminDashboard.platformUnknown' => 'Неизвестно',
			'adminDashboard.noAiUsage' => 'За этот период ИИ не использовался',
			'adminDashboard.unknownModel' => 'нет в прайсе',
			'adminDashboard.usersCost' => 'Стоимость по пользователям',
			'adminDashboard.usersCount' => ({required Object count}) => '${count} пользователей',
			'adminDashboard.searchUser' => 'Поиск по имени, почте или uid',
			'adminDashboard.showAll' => ({required Object count}) => 'Показать всех (${count})',
			'adminDashboard.callsCount' => ({required Object count}) => '${count} запросов',
			'adminDashboard.content' => 'Контент и сообщество',
			'adminDashboard.sharedRecipes' => 'Общие рецепты',
			'adminDashboard.forumPosts' => 'Темы форума',
			'adminDashboard.withPush' => 'Устройств с push',
			'adminDashboard.cacheEntries' => 'Ссылок в кэше',
			'adminDashboard.cacheHits' => 'Попаданий в кэш (сэкономлено запросов)',
			'adminDashboard.config' => 'Удалённые настройки',
			'adminDashboard.environment' => 'Среда',
			'adminDashboard.prod' => 'Production',
			'adminDashboard.dev' => 'Dev',
			'adminDashboard.adsEnabled' => 'Реклама',
			'adminDashboard.adsFailOpen' => 'Открывать без рекламы',
			'adminDashboard.on' => 'Вкл',
			'adminDashboard.off' => 'Выкл',
			'adminDashboard.feedInterval' => 'Интервал рекламы в ленте',
			'adminDashboard.quotaSharedFree' => 'Бесплатных просмотров в день',
			'adminDashboard.quotaSharedRewarded' => 'Просмотров за видео в день',
			'adminDashboard.quotaAiRewarded' => 'ИИ за видео в день',
			'adminDashboard.quotaAiRewardedWeekly' => 'Бесплатный ИИ в неделю',
			'adminDashboard.quotaAiPremium' => 'ИИ для премиум в день',
			'adminDashboard.minVersion' => 'Минимальная версия',
			'adminDashboard.latestVersion' => 'Версия в магазине',
			'adminDashboard.thisBuild' => 'Эта сборка',
			'adminDashboard.pricing' => 'Прайс на токены',
			'adminDashboard.pricingHint' => 'Доллары США за миллион токенов. Значения по умолчанию — оценка, обновите их по прайсу Google.',
			'adminDashboard.editPricing' => 'Изменить прайс',
			'adminDashboard.priceInput' => 'Вход',
			'adminDashboard.priceOutput' => 'Выход',
			'adminDashboard.priceCached' => 'Вход из кэша',
			'adminDashboard.usdToIls' => 'Курс USD/ILS',
			'adminDashboard.pricingSaved' => 'Прайс сохранён',
			'adminDashboard.loadedAt' => ({required Object date}) => 'Обновлено ${date}',
			'adminDashboard.kindText' => 'Текст',
			'adminDashboard.kindUrl' => 'Ссылка',
			'adminDashboard.kindSocial' => 'Соцсеть',
			'adminDashboard.kindSocialVideo' => 'Видео (сервер)',
			'adminDashboard.kindVideo' => 'Видео',
			'adminDashboard.kindSearch' => 'Поиск',
			'adminDashboard.kindImage' => 'Изображение',
			'adminDashboard.kindReceipt' => 'Чек',
			'adminDashboard.kindNutrition' => 'Питание',
			'adminDashboard.kindRefine' => 'Правка',
			'adminDashboard.kindGenerate' => 'Генерация',
			'adminDashboard.allTime' => 'за всё время',
			'adminDashboard.recentCalls' => 'Последние запросы',
			'adminDashboard.noCalls' => 'Запросов нет',
			'adminDashboard.cacheHit' => 'кэш',
			'adminDashboard.statusOk' => 'ок',
			'adminDashboard.pushTitle' => 'Заголовок (необязательно)',
			'adminDashboard.pushBody' => 'Текст сообщения',
			'adminDashboard.send' => 'Отправить',
			'adminDashboard.blocked' => 'Заблокированные',
			'adminDashboard.disable' => 'Заблокировать аккаунт',
			'adminDashboard.enable' => 'Разблокировать',
			'adminDashboard.blockMessageHint' => 'Что увидит пользователь при попытке войти',
			'adminDashboard.disabledDone' => 'Аккаунт заблокирован',
			'adminDashboard.enabledDone' => 'Блокировка снята',
			'adminDashboard.deleteAccount' => 'Удалить аккаунт',
			'adminDashboard.deleteAccountConfirm' => ({required Object name}) => 'Удалить ${name} навсегда? Пользователь, его рецепты, книги и меню будут удалены без возможности восстановления.',
			'adminDashboard.deleted' => 'Аккаунт удалён',
			'adminDashboard.sendPush' => 'Отправить уведомление',
			'adminDashboard.noPush' => 'У этого устройства нет push-токена — сообщение появится только на экране уведомлений',
			'adminDashboard.pushSent' => 'Уведомление отправлено',
			'adminDashboard.sendPushAll' => 'Уведомить всех',
			'adminDashboard.broadcastConfirm' => ({required Object count}) => 'Отправить сообщение всем пользователям (${count})?',
			'adminDashboard.broadcastDone' => ({required Object items, required Object sent, required Object failed}) => 'Записано в ${items} ящиков · ${sent} push доставлено · ${failed} не удалось',
			'adminDashboard.platformTag' => ({required Object platform, required Object version}) => '${platform} · v${version}',
			'adminDashboard.lastSeen' => ({required Object date}) => 'Был(а) ${date}',
			'adminDashboard.disabledSince' => ({required Object message}) => 'Причина блокировки: ${message}',
			'adminDashboard.unread' => 'Новые',
			'adminDashboard.markAllRead' => 'Прочитал всё',
			'adminDashboard.allRead' => 'Все обращения отмечены прочитанными',
			'adminDashboard.noUnread' => 'Новых обращений нет',
			'adminDashboard.deleteTicket' => 'Удалить обращение',
			'adminDashboard.deleteTicketConfirm' => ({required Object name}) => 'Удалить обращение от ${name}?',
			'adminDashboard.ticketDeleted' => 'Обращение удалено',
			'adminDashboard.reply' => 'Ответить',
			'adminDashboard.replyHint' => 'Ответ придёт пользователю в уведомления (и push на телефон)',
			'adminDashboard.replySent' => 'Ответ отправлен',
			'adminDashboard.yourReply' => ({required Object date}) => 'Ваш ответ · ${date}',
			'adminDashboard.markRead' => 'Отметить прочитанным',
			'adminDashboard.markUnread' => 'Отметить непрочитанным',
			'adminDashboard.pricingSync' => 'Синхронизировать цены из Google',
			'adminDashboard.pricingSynced' => ({required Object count}) => '${count} моделей обновлено из каталога Google Cloud Billing',
			'adminDashboard.pricingSyncFailed' => ({required Object reason}) => 'Синхронизация не удалась: ${reason}',
			_ => null,
		} ?? switch (path) {
			'adminDashboard.pricingSourceCatalog' => ({required Object date}) => 'Источник: Google Cloud Billing (реальный прайс) · ${date}',
			'adminDashboard.pricingSourceManual' => ({required Object date}) => 'Источник: введено вручную · ${date}',
			'adminDashboard.pricingSourceDefaults' => 'Только оценка — нажмите синхронизацию, чтобы получить реальные цены Google',
			'adminDashboard.searchPrice' => 'Google Search grounding (\$ за 1 000 запросов)',
			'adminDashboard.rateLine' => ({required Object rate, required Object date}) => '${rate} · обновляется раз в неделю · ${date}',
			'adminDashboard.searchesCount' => ({required Object count}) => '${count} поисков',
			'adminDashboard.rangeCustom' => 'Выбрать',
			'adminDashboard.customRange' => ({required Object from, required Object to}) => '${from} – ${to} · нажмите, чтобы изменить',
			'adminDashboard.priceImageOutput' => 'Вывод изображений',
			'adminDashboard.dataSince' => ({required Object date}) => 'Данные собираются с ${date}. Более ранние списания Google здесь не учтены.',
			'adminDashboard.grantTitle' => ({required Object name}) => 'Премиум для ${name} — на сколько?',
			'adminDashboard.grantForever' => 'Навсегда (пока не отменю)',
			'adminDashboard.grantWeek' => 'Неделя',
			'adminDashboard.grantMonth' => 'Месяц',
			'adminDashboard.grantYear' => 'Год',
			'adminDashboard.grantRange' => 'Точный диапазон дат',
			'adminDashboard.grantedUntil' => ({required Object date}) => 'Премиум выдан до ${date}',
			'adminDashboard.grantStarts' => ({required Object date}) => 'Начнётся ${date}',
			'adminDashboard.cappedAccounts' => ({required Object count}) => 'Показаны только первые ${count} аккаунтов',
			'adminDashboard.cappedEvents' => ({required Object count}) => 'Показаны только первые ${count} событий покупки',
			'adminDashboard.chartActions' => 'Что делали с ИИ',
			'adminDashboard.whatTheyDid' => 'Что делали',
			'adminDashboard.actions.recipe_text' => 'Рецепт из текста',
			'adminDashboard.actions.recipe_photo' => 'Рецепт из фото',
			'adminDashboard.actions.recipe_pdf' => 'Рецепт из PDF',
			'adminDashboard.actions.recipe_audio' => 'Рецепт из записи',
			'adminDashboard.actions.recipe_file' => 'Рецепт из файла',
			'adminDashboard.actions.recipe_url' => 'Рецепт по ссылке',
			'adminDashboard.actions.recipe_video' => 'Рецепт из видео',
			'adminDashboard.actions.recipe_generate' => 'Создан новый рецепт',
			'adminDashboard.actions.recipe_refine' => 'Улучшение рецепта',
			'adminDashboard.actions.recipe_search' => 'Поиск рецептов в сети',
			'adminDashboard.actions.recipe_suggest' => 'Подборка рецептов',
			'adminDashboard.actions.nutrition' => 'Расчёт пищевой ценности',
			'adminDashboard.actions.receipt_scan' => 'Скан чека',
			'adminDashboard.actions.image_recipe' => 'Картинка для рецепта',
			'adminDashboard.actions.image_book_cover' => 'Обложка для книги',
			'adminDashboard.actions.image_other' => 'Картинка',
			'adminDashboard.actions.assistant_chat' => 'Чат с Шефи',
			'adminDashboard.actions.translate' => 'Перевод контента',
			'adminDashboard.actions.whatsapp' => 'Бот WhatsApp',
			'adminDashboard.actions.admin' => 'Контент из консоли',
			'adminDashboard.actions.other' => 'Другое',
			'adminDashboard.subHistory.title' => 'История подписки',
			'adminDashboard.subHistory.empty' => 'Нет событий подписки',
			'adminDashboard.subHistory.joinedAt' => 'Оформил Premium',
			'adminDashboard.subHistory.lastCancelledAt' => 'Последняя отмена',
			'adminDashboard.subHistory.lastEndedAt' => 'Подписка закончилась',
			'adminDashboard.subHistory.renewals' => 'Продления',
			'adminDashboard.subHistory.sandbox' => 'Тест',
			'adminDashboard.subHistory.by' => ({required Object email}) => 'от ${email}',
			'adminDashboard.subHistory.steps.joined' => 'Оформил Premium',
			'adminDashboard.subHistory.steps.trial' => 'Начал пробный период',
			'adminDashboard.subHistory.steps.renewed' => 'Продление',
			'adminDashboard.subHistory.steps.cancelled' => ({required Object date}) => 'Отменил · Premium до ${date}',
			'adminDashboard.subHistory.steps.cancelledNoDate' => 'Отменил',
			'adminDashboard.subHistory.steps.uncancelled' => 'Передумал отменять',
			'adminDashboard.subHistory.steps.ended' => 'Подписка закончилась',
			'adminDashboard.subHistory.steps.billingIssue' => 'Проблема с оплатой',
			'adminDashboard.subHistory.steps.changedPlan' => 'Сменил тариф',
			'adminDashboard.subHistory.steps.oneTime' => 'Разовая покупка',
			'adminDashboard.subHistory.steps.paused' => 'Приостановлена',
			'adminDashboard.subHistory.steps.transferred' => 'Перенесена',
			'adminDashboard.subHistory.steps.refunded' => 'Возврат денег',
			'adminDashboard.subHistory.steps.adminGrant' => ({required Object date}) => 'Выдано админом · до ${date}',
			'adminDashboard.subHistory.steps.adminGrantForever' => 'Выдано админом · бессрочно',
			'adminDashboard.subHistory.steps.adminRevoke' => 'Снято админом',
			'adminDashboard.subHistory.steps.other' => ({required Object type}) => 'Событие: ${type}',
			'adminDashboard.subHistory.firstPaidAt' => 'Первый платёж',
			'adminDashboard.subHistory.lastPaidAt' => 'Последний платёж',
			'adminDashboard.osPlan.title' => 'Пользователи и Premium по ОС',
			'adminDashboard.osPlan.os' => 'ОС',
			'adminDashboard.osPlan.users' => 'Пользователи',
			'adminDashboard.osPlan.premium' => 'Premium',
			'adminDashboard.osPlan.free' => 'Бесплатно',
			'adminDashboard.osPlan.premiumShare' => '% Premium',
			'adminDashboard.osPlan.ofUsers' => '% от пользователей',
			'adminDashboard.osPlan.ofPremium' => '% от Premium',
			'adminDashboard.osPlan.total' => 'Итого',
			'adminDashboard.osPlan.hint' => '% Premium = от пользователей этой ОС',
			'adminDashboard.premiumSince' => ({required Object date}) => 'Premium с ${date}',
			'adminDashboard.cancelledOn' => ({required Object date}) => 'Отменил ${date}',
			'adminDashboard.chartCategories' => 'По разделам',
			'adminDashboard.categories.recipes' => 'Рецепты',
			'adminDashboard.categories.books' => 'Книги',
			'adminDashboard.categories.shopping' => 'Покупки',
			'adminDashboard.categories.assistant' => 'Шефи',
			'adminDashboard.categories.translate' => 'Перевод',
			'adminDashboard.categories.admin' => 'Консоль',
			'adminDashboard.categories.other' => 'Другое',
			'assistant.title' => 'Шефи',
			'assistant.subtitle' => 'Ваш су-шеф: вопросы, планы, покупки, готовка',
			'assistant.placeholder' => 'Спросите или скажите, что сделать…',
			'assistant.send' => 'Отправить',
			'assistant.thinking' => 'Думаю…',
			'assistant.working' => ({required Object tool}) => 'Выполняю: ${tool}',
			'assistant.welcome' => ({required Object name}) => 'Привет, ${name}! Я могу добавить покупки, спланировать неделю, импортировать рецепты по ссылке, запустить режим готовки и не только. Что делаем?',
			'assistant.error' => 'Что-то пошло не так. Попробуйте снова.',
			'assistant.quotaReached' => 'Дневной лимит ИИ исчерпан. Откроется завтра.',
			'assistant.premiumOnly' => 'Ассистент входит в EasyPlate Premium',
			'assistant.unlock' => 'Открыть Premium',
			'assistant.clear' => 'Новый разговор',
			'assistant.openResult' => 'Открыть',
			'assistant.done' => 'Готово',
			'assistant.undone' => 'Отменено',
			'assistant.confirmTitle' => 'Удалить?',
			'assistant.confirmBody' => ({required Object what}) => '${what} будет удалено.',
			'assistant.notFound' => ({required Object name}) => 'Не нашёл «${name}».',
			'assistant.listTitle' => 'Список покупок',
			'assistant.addedItems' => ({required Object count}) => 'Добавлено: ${count}',
			'assistant.plannedMeal' => ({required Object day, required Object slot}) => 'Запланировано на ${day} · ${slot}',
			'assistant.recipeSaved' => 'Рецепт сохранён',
			'assistant.cookStarted' => 'Режим готовки запущен',
			'assistant.timerSet' => ({required Object n}) => 'Таймер на шаг ${n}',
			'assistant.prefSaved' => 'Настройка сохранена',
			'assistant.needsPremium' => 'Для этого нужен EasyPlate Premium.',
			'assistant.results' => ({required Object count}) => 'Результатов: ${count}',
			'assistant.suggest.templates.0' => 'Добавь {food} в список покупок',
			'assistant.suggest.templates.1' => 'Добавь {food} и {food2} в список',
			'assistant.suggest.templates.2' => 'Запланируй {dish} на {meal} в {day}',
			'assistant.suggest.templates.3' => 'Запланируй что-то быстрое на {meal} в {day}',
			'assistant.suggest.templates.4' => 'Что приготовить из {food} и {food2}?',
			'assistant.suggest.templates.5' => 'Импортируй рецепт из {site}',
			'assistant.suggest.templates.6' => 'Найди рецепт {dish} в интернете',
			'assistant.suggest.templates.7' => 'Начни готовить {dish}',
			'assistant.suggest.templates.8' => 'Поставь таймер на {n} минут для шага 2',
			'assistant.suggest.templates.9' => 'Составь список покупок из {dish}',
			'assistant.suggest.templates.10' => 'Создай книгу «{book}»',
			'assistant.suggest.templates.11' => 'Какие мои рецепты {diet}?',
			'assistant.suggest.templates.12' => 'Отметь {food} как купленное',
			'assistant.suggest.templates.13' => 'Убери {food} из списка',
			'assistant.suggest.templates.14' => 'Создай план на следующую неделю',
			'assistant.suggest.templates.15' => 'Что запланировано на {day}?',
			'assistant.suggest.templates.16' => 'Поменяй день покупок на {day}',
			'assistant.suggest.templates.17' => 'Предложи {diet} ужин на {day}',
			'assistant.suggest.templates.18' => 'Сколько варить яйцо вкрутую?',
			'assistant.suggest.templates.19' => 'Чем заменить {food} в рецепте?',
			'assistant.suggest.templates.20' => 'Как хранить {food}?',
			'assistant.suggest.templates.21' => 'Сколько калорий в {dish}?',
			'assistant.suggest.templates.22' => 'Какая температура духовки для {dish}?',
			'assistant.suggest.templates.23' => 'Как сделать {dish} веганским?',
			'assistant.suggest.templates.24' => 'Сколько граммов в {n} столовых ложках?',
			'assistant.suggest.templates.25' => 'Почему {dish} получился сухим?',
			'assistant.suggest.templates.26' => 'Что подать к {dish}?',
			'assistant.suggest.templates.27' => 'Можно ли заморозить {food}?',
			'assistant.suggest.templates.28' => 'Как загустить соус?',
			'assistant.suggest.templates.29' => 'Идея быстрого {diet} {meal}?',
			'assistant.suggest.food.0' => 'молоко',
			'assistant.suggest.food.1' => 'яйца',
			'assistant.suggest.food.2' => 'хлеб',
			'assistant.suggest.food.3' => 'помидоры',
			'assistant.suggest.food.4' => 'лук',
			'assistant.suggest.food.5' => 'оливковое масло',
			'assistant.suggest.food.6' => 'рис',
			'assistant.suggest.food.7' => 'курицу',
			'assistant.suggest.food.8' => 'лимоны',
			'assistant.suggest.food.9' => 'чеснок',
			'assistant.suggest.food.10' => 'масло',
			'assistant.suggest.food.11' => 'муку',
			'assistant.suggest.food.12' => 'сыр',
			'assistant.suggest.food.13' => 'йогурт',
			'assistant.suggest.food.14' => 'огурцы',
			'assistant.suggest.food.15' => 'пасту',
			'assistant.suggest.dish.0' => 'шакшуку',
			'assistant.suggest.dish.1' => 'чечевичный суп',
			'assistant.suggest.dish.2' => 'пасту песто',
			'assistant.suggest.dish.3' => 'куриное карри',
			'assistant.suggest.dish.4' => 'лосось',
			'assistant.suggest.dish.5' => 'овощи вок',
			'assistant.suggest.dish.6' => 'панкейки',
			'assistant.suggest.dish.7' => 'хумус',
			'assistant.suggest.dish.8' => 'запечённые овощи',
			'assistant.suggest.dish.9' => 'банановый хлеб',
			'assistant.suggest.day.0' => 'воскресенье',
			'assistant.suggest.day.1' => 'понедельник',
			'assistant.suggest.day.2' => 'вторник',
			'assistant.suggest.day.3' => 'среду',
			'assistant.suggest.day.4' => 'четверг',
			'assistant.suggest.day.5' => 'пятницу',
			'assistant.suggest.day.6' => 'субботу',
			'assistant.suggest.day.7' => 'завтра',
			'assistant.suggest.meal.0' => 'завтрак',
			'assistant.suggest.meal.1' => 'обед',
			'assistant.suggest.meal.2' => 'ужин',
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
			'assistant.suggest.site.3' => 'блога',
			'assistant.suggest.book.0' => 'Будни',
			'assistant.suggest.book.1' => 'Шаббат',
			'assistant.suggest.book.2' => 'Детям',
			'assistant.suggest.book.3' => 'Десерты',
			'assistant.suggest.diet.0' => 'вегетарианские',
			'assistant.suggest.diet.1' => 'веганские',
			'assistant.suggest.diet.2' => 'без глютена',
			'assistant.suggest.diet.3' => 'молочные',
			'assistant.whichList' => 'В какой список?',
			'assistant.listCreated' => 'Список создан',
			'assistant.offTopic' => 'Я здесь для готовки, рецептов, планов питания и покупок. Спросите что угодно про кухню, и я помогу!',
			'assistant.welcomeAnon' => 'Привет! Я могу добавить покупки, спланировать неделю, импортировать рецепты по ссылке, запустить режим готовки и не только. Что делаем?',
			'assistant.scopedWelcome' => ({required Object name}) => 'Что вы хотите узнать о «${name}»?',
			'assistant.scopedOffTopic' => ({required Object name}) => 'Здесь я помогаю только с «${name}». Для остального откройте Шефи из меню.',
			'assistant.askAboutRecipe' => 'Спросить Шефи об этом рецепте',
			'assistant.askAboutPlan' => 'Спросить Шефи об этом меню',
			'assistant.askAboutList' => 'Спросить Шефи об этом списке',
			'assistant.listen' => 'Говорить с Шефи',
			'assistant.stopListening' => 'Остановить прослушивание',
			'assistant.speakReplies' => 'Читать ответы вслух',
			'assistant.micUnavailable' => 'Микрофон недоступен. Проверьте разрешения на микрофон и распознавание речи в настройках устройства.',
			'assistant.scopedPrompts.recipe.0' => 'Какое КБЖУ на порцию?',
			'assistant.scopedPrompts.recipe.1' => 'Как приготовить это на 8 человек?',
			'assistant.scopedPrompts.recipe.2' => 'Чем заменить ингредиент, которого нет?',
			'assistant.scopedPrompts.recipe.3' => 'Добавь этот рецепт в меню на завтра',
			'assistant.scopedPrompts.recipe.4' => 'Создай список покупок из этого рецепта',
			'assistant.scopedPrompts.mealPlan.0' => 'Что едим сегодня?',
			'assistant.scopedPrompts.mealPlan.1' => 'Добавь ужин на вторник',
			'assistant.scopedPrompts.mealPlan.2' => 'Чего не хватает на этой неделе?',
			'assistant.scopedPrompts.mealPlan.3' => 'Создай список покупок из этого меню',
			'assistant.scopedPrompts.mealPlan.4' => 'Сколько калорий в среду?',
			'assistant.scopedPrompts.groceryList.0' => 'Что осталось купить?',
			'assistant.scopedPrompts.groceryList.1' => 'Добавь молоко и яйца',
			'assistant.scopedPrompts.groceryList.2' => 'Отметь помидоры как купленные',
			'assistant.scopedPrompts.groceryList.3' => 'Удали то, что я уже купил',
			'assistant.scopedPrompts.groceryList.4' => 'Сколько граммов в 2 стаканах муки?',
			'assistant.listening' => 'Слушаю…',
			'assistant.stop' => 'Стоп',
			'assistant.cancelled' => 'Отменено.',
			'assistant.toggleFailed' => 'Не удалось обновить список. Попробуйте ещё раз.',
			'assistant.roundsExhausted' => 'Я не успел закончить за отведённые шаги. Попробуйте разбить просьбу на части.',
			'shareCode.title' => 'Код и ссылка',
			'shareCode.tabContact' => 'Контакт',
			'shareCode.tabCode' => 'Код или ссылка',
			'shareCode.explain' => ({required Object role}) => 'Любой с этим кодом может присоединиться как ${role}. Действует 30 дней.',
			'shareCode.create' => 'Создать код',
			'shareCode.code' => 'Код',
			'shareCode.link' => 'Ссылка',
			'shareCode.copy' => 'Копировать',
			'shareCode.copied' => 'Скопировано',
			'shareCode.share' => 'Поделиться',
			'shareCode.showQr' => 'Показать QR',
			'shareCode.scanQr' => 'Сканировать QR',
			'shareCode.enterCode' => 'Ввести код',
			'shareCode.join' => 'Присоединиться',
			'shareCode.joinTitle' => 'Присоединиться по коду',
			'shareCode.joinHint' => 'Вставьте полученный код или отсканируйте его QR.',
			'shareCode.joinPlaceholder' => 'XXXXXXXX',
			'shareCode.joined' => ({required Object title}) => 'Готово: ${title}',
			'shareCode.alreadyMember' => 'У вас это уже есть.',
			'shareCode.invalid' => 'Код недействителен.',
			'shareCode.expired' => 'Срок кода истёк.',
			'shareCode.revoked' => 'Код отменён.',
			'shareCode.usedUp' => 'Код исчерпан.',
			'shareCode.self' => 'Это ваш собственный код.',
			'shareCode.gone' => 'То, чем делился этот код, больше не существует.',
			'shareCode.tooManyRecipes' => 'В этом доступе слишком много рецептов, чтобы присоединиться сразу. Попросите владельца разделить его.',
			'shareCode.failed' => 'Не удалось присоединиться. Попробуйте снова.',
			'shareCode.messageText' => ({required Object name, required Object title, required Object code, required Object link}) => '${name} поделился «${title}» с вами в EasyPlate. Код: ${code}\n${link}',
			'shareCode.revoke' => 'Отменить код',
			'shareCode.limitRecipes' => ({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} рецептов в неделю.',
			'shareCode.limitBooks' => ({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} книг.',
			'shareCode.limitPlans' => ({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} планов.',
			'shareCode.upgrade' => 'Открыть Premium',
			'shareCode.scanHint' => 'Наведите камеру на QR-код',
			'shareCode.householdMessage' => ({required Object name, required Object code, required Object link}) => '${name} приглашает вас в общий аккаунт EasyPlate. Код: ${code}\n${link}',
			'shareCode.limitLists' => ({required Object count}) => 'Бесплатный аккаунт может делиться до ${count} списков покупок.',
			'household.title' => 'Общий аккаунт',
			'household.duo' => 'Pro Duo',
			'household.family' => 'Pro Family',
			'household.seats' => ({required Object used, required Object total}) => 'Занято мест: ${used} из ${total}',
			'household.intro' => 'Откройте общий аккаунт: рецепты, книги, планы и списки синхронизируются у всех участников, и они получают Premium вместе с вами.',
			'household.create' => 'Открыть общий аккаунт',
			'household.nameHint' => 'Название, например семья Ивановых',
			'household.notEligible' => 'Общий аккаунт входит в Pro Duo (2 аккаунта) или Pro Family (до 6 аккаунтов).',
			'household.seePlans' => 'Смотреть тарифы',
			'household.members' => 'Участники',
			'household.owner' => 'Владелец',
			'household.you' => 'Вы',
			'household.invite' => 'Пригласить участника',
			'household.inviteExplain' => ({required num free}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(free, one: 'Любой, у кого есть этот код, присоединится к общему аккаунту. Свободных мест: ${free}.', other: 'Любой, у кого есть этот код, присоединится к общему аккаунту. Свободных мест: ${free}.', ), 
			'household.noSeats' => 'Все места заняты.',
			'household.remove' => 'Удалить',
			'household.removeConfirm' => ({required Object name}) => 'Удалить ${name} из общего аккаунта? Доступ и Premium пропадут.',
			'household.leave' => 'Покинуть общий аккаунт',
			'household.leaveConfirm' => 'Покинуть? Сохранённое здесь остаётся в общем аккаунте; ваш аккаунт вернётся к тому, что было раньше.',
			'household.dissolve' => 'Закрыть общий аккаунт',
			'household.dissolveConfirm' => 'Закрыть общий аккаунт? Участники потеряют доступ и Premium. Ваши данные вернутся в ваш аккаунт.',
			'household.joined' => 'Добро пожаловать в общий аккаунт!',
			'household.inheritedNote' => ({required Object name}) => 'Premium предоставлен подпиской ${name}.',
			'household.failed' => 'Не получилось. Попробуйте ещё раз.',
			'household.full' => 'В общем аккаунте нет мест.',
			'household.inHousehold' => 'Вы уже в общем аккаунте.',
			'household.notEligibleCode' => 'Тариф владельца больше не включает общий аккаунт.',
			'household.lapsed' => 'Подписка владельца закончилась; Premium участников приостановлен.',
			'homeWidgets.title' => 'Виджеты главного экрана',
			'homeWidgets.hint' => 'Шефи, список покупок и меню на сегодня прямо на главном экране',
			'homeWidgets.intro' => 'Добавьте виджеты EasyPlate на главный экран: спросите Шефи, добавьте в список покупок, смотрите список и меню на сегодня, не открывая приложение.',
			'homeWidgets.howToIos' => 'Нажмите и удерживайте пустое место на главном экране, нажмите +, найдите EasyPlate и выберите виджет. Те же виджеты подходят для экрана блокировки.',
			'homeWidgets.howToAndroid' => 'Нажмите и удерживайте пустое место на главном экране, выберите «Виджеты» и найдите EasyPlate, или нажмите «Добавить на главный экран» ниже.',
			'homeWidgets.addToHome' => 'Добавить на главный экран',
			'homeWidgets.installed' => ({required Object count}) => '${count} на главном экране',
			'homeWidgets.pinFailed' => 'Лаунчер не предложил добавить виджет. Добавьте его из списка виджетов главного экрана.',
			'homeWidgets.defaults' => 'Значения по умолчанию для новых виджетов',
			'homeWidgets.defaultsHint' => 'Каждый виджет можно потом изменить в его настройках (долгое нажатие на виджет).',
			'homeWidgets.defaultList' => 'Список покупок',
			'homeWidgets.openList' => 'Открытый список',
			'homeWidgets.defaultPlan' => 'План питания',
			'homeWidgets.firstPlan' => 'Первый план',
			'homeWidgets.noLists' => 'Списка покупок пока нет',
			'homeWidgets.noPlans' => 'Плана питания пока нет',
			'homeWidgets.followApp' => 'Как в приложении',
			'homeWidgets.voiceOpen' => 'Шефи открывается и слушает',
			'homeWidgets.voiceOpenHint' => 'Кнопка Шефи сразу включает микрофон',
			'homeWidgets.widgetAssistant' => 'Спросить Шефи',
			'homeWidgets.widgetAssistantHint' => 'Кнопка, открывающая Шефи, при желании с микрофоном, и быстрые вопросы.',
			'homeWidgets.widgetGroceryAdd' => 'Быстрое добавление в список',
			'homeWidgets.widgetGroceryAddHint' => 'Введите или продиктуйте продукт прямо в выбранный список.',
			'homeWidgets.widgetGroceryList' => 'Список покупок',
			'homeWidgets.widgetGroceryListHint' => 'Что осталось купить; отмечайте продукты прямо в виджете.',
			'homeWidgets.widgetTodayMenu' => 'Меню на сегодня',
			'homeWidgets.widgetTodayMenuHint' => 'Блюда на сегодня из выбранного плана, каждый день.',
			'homeWidgets.askShefi' => 'Спросить Шефи',
			'homeWidgets.tapToAsk' => 'Что готовим?',
			'homeWidgets.speak' => 'Говорить',
			'homeWidgets.quickAdd' => 'Быстрое добавление',
			'homeWidgets.addItem' => 'Добавить продукт',
			'homeWidgets.itemHint' => 'Что купить?',
			'homeWidgets.add' => 'Добавить',
			'homeWidgets.todayMenu' => 'Меню на сегодня',
			'homeWidgets.today' => 'Сегодня',
			'homeWidgets.noMeals' => 'На сегодня ничего не запланировано',
			'homeWidgets.noPlan' => 'Плана питания пока нет',
			'homeWidgets.emptyList' => 'Список пуст',
			'homeWidgets.allDone' => 'Всё куплено',
			'homeWidgets.remainingNative' => '{n} осталось купить',
			'homeWidgets.signIn' => 'Войдите в EasyPlate, чтобы увидеть списки',
			'homeWidgets.openApp' => 'Открыть EasyPlate',
			'homeWidgets.showChecked' => 'Показывать и отмеченные',
			'homeWidgets.pendingSync' => 'Синхронизируется при открытии приложения',
			'homeWidgets.configTitle' => 'Настройки виджета',
			'homeWidgets.prompt1' => 'Что приготовить сегодня?',
			'homeWidgets.prompt2' => 'Чего не хватает в списке?',
			'homeWidgets.prompt3' => 'Спланируй мою неделю',
			'homeWidgets.demo1' => 'Молоко',
			'homeWidgets.demo2' => 'Хлеб',
			'homeWidgets.demo3' => 'Яйца',
			'feature.comingSoon' => 'Скоро',
			'feature.comingSoonMessage' => 'Эта функция скоро появится',
			'feature.maintenance' => 'Обслуживание',
			'feature.maintenanceMessage' => 'Эта функция на обслуживании и временно недоступна. Скоро вернёмся',
			'feature.unavailable' => 'Эта функция сейчас недоступна',
			'feature.premiumOnly' => 'Премиум',
			'feature.premiumOnlyMessage' => 'Эта функция для подписчиков Премиум',
			'feature.premiumOnlyTitle' => 'Только для Премиум',
			'feature.premiumOnlyFor' => ({required Object name}) => 'Функция «${name}» доступна только подписчикам Премиум',
			'feature.goPremium' => 'Перейти на Премиум',
			'featureName.books' => 'Книги рецептов',
			'featureName.mealPlans' => 'Планы питания',
			'featureName.groceryLists' => 'Списки покупок',
			'featureName.community' => 'Сообщество',
			'featureName.ingestText' => 'Рецепт из текста',
			'featureName.ingestWebSearch' => 'Поиск рецепта в интернете',
			'featureName.ingestLink' => 'Рецепт по ссылке',
			'featureName.ingestSocialVideo' => 'Рецепт из видео',
			'featureName.ingestAiRequest' => 'Запрос рецепта у ИИ',
			'featureName.ingestFile' => 'Рецепт из файла',
			'featureName.ingestAutoChannel' => 'Автовыбор категории при добавлении рецепта',
			'featureName.ingestPasteAutoRun' => 'Автоанализ вставленной ссылки',
			'featureName.ingestRecent' => 'Недавние запросы при добавлении рецепта',
			'featureName.ingestVoice' => 'Голосовой ввод при добавлении рецепта',
			'featureName.saveToBookPrompt' => 'Предложение добавить в книгу после сохранения',
			'featureName.clipboardLinkPrompt' => 'Ссылка из буфера обмена',
			'featureName.ingestPhoto' => 'Рецепт из фото',
			'featureName.reviewStickySave' => 'Закреплённая кнопка сохранения',
			'featureName.bulkImport' => 'Импорт нескольких рецептов',
			'featureName.recipeQuickMenu' => 'Быстрое меню по долгому нажатию',
			'featureName.undoInsteadOfConfirm' => 'Отмена вместо подтверждения',
			'featureName.rememberLastChoices' => 'Запоминать последний выбор',
			'featureName.recentCooked' => 'Недавно / чаще всего готовили',
			'featureName.planAutofill' => 'Заполнить неделю',
			'featureName.planCopyWeek' => 'Копировать прошлую неделю',
			'featureName.groceryVoiceAdd' => 'Голосовое добавление в список',
			'featureName.groceryAisleSort' => 'Сортировка по отделам',
			'featureName.groceryCheckAll' => 'Купил всё',
			'featureName.textSize' => 'Размер текста',
			'featureName.cookVoiceNext' => '«Дальше» голосом в режиме готовки',
			'featureName.shareIn' => 'Импорт из другого приложения',
			'featureName.saveWithAi' => 'Сохранение с ИИ',
			'featureName.cookMode' => 'Режим готовки',
			'featureName.cookTimers' => 'Таймеры готовки',
			'featureName.nutrition' => 'Питательная ценность',
			'featureName.recipeImageAi' => 'Картинка от ИИ',
			'featureName.recipeImageSearch' => 'Поиск картинок Google',
			'featureName.groceryFromRecipe' => 'Список покупок из рецепта',
			'featureName.sharedRecipes' => 'Общие рецепты',
			'featureName.forum' => 'Форум',
			'featureName.likes' => 'Лайки',
			'featureName.shareRecipes' => 'Обмен рецептами',
			'featureName.shareBooks' => 'Обмен книгами',
			'featureName.sharePlans' => 'Обмен планами',
			'featureName.shareGroceryLists' => 'Обмен списками покупок',
			'featureName.shareCodes' => 'Коды доступа',
			'featureName.households' => 'Семья',
			'featureName.priceBook' => 'Книга цен',
			'featureName.receiptScan' => 'Сканирование чека',
			'featureName.groceryCost' => 'Примерная стоимость',
			'featureName.shoppingReminder' => 'Напоминание о покупках',
			'featureName.multiShoppingDays' => 'Несколько дней покупок',
			'featureName.assistant' => 'Шефи (помощник)',
			'featureName.notifications' => 'Уведомления',
			'featureName.pushReplyMyPost' => 'Ответ на мой пост',
			'featureName.pushReplyThread' => 'Ответ в обсуждении',
			'featureName.pushShareInvite' => 'Приглашение к обмену',
			'featureName.pushSharedUpdate' => 'Изменение общего рецепта',
			'featureName.pushAdminReply' => 'Ответ поддержки',
			'featureName.pushAnnouncements' => 'Объявления',
			'featureName.premium' => 'Премиум',
			'featureName.contentTranslation' => 'Перевод контента',
			'featureName.theming' => 'Оформление',
			'featureName.walkthrough' => 'Обучение',
			'featureName.tutorialBook' => 'Руководство',
			'featureName.feedback' => 'Обратная связь',
			'featureName.assistantScoped' => 'Шефи внутри элемента',
			'featureName.assistantVoice' => 'Голос с Шефи',
			'featureName.singleSession' => 'Одно устройство на аккаунт',
			'featureName.phoneOptional' => 'Регистрация без телефона (Google/Apple)',
			'featureName.homeWidgets' => 'Виджеты главного экрана',
			'featureName.wakeWord' => 'Эй, Шефи',
			'featureName.voiceAssistants' => 'Шефи в Siri и Gemini',
			'featureName.shefiLauncher' => 'Значок Шефи',
			'featureName.whatsNew' => 'Что нового',
			'featureName.supportChat' => 'Чат поддержки',
			'featureName.storeReview' => 'Запрос оценки в магазине',
			'featureName.quickActions' => 'Быстрые действия значка',
			'featureName.webCheckout' => 'Покупка на сайте',
			'featureName.socialVideoPhoto' => 'Картинка из видео',
			'featureName.recipeSourceLink' => 'Ссылка на оригинальный рецепт',
			'featureName.deleteRecipe' => 'Удаление рецепта',
			'featureName.ingredientSections' => 'Заголовки групп ингредиентов',
			'featureName.recipeSuggestions' => 'Подбор рецептов по предпочтениям',
			'featureName.webCheckoutIl' => 'Покупка на сайте (Израиль)',
			'featureName.webCheckoutIntl' => 'Покупка на сайте (за рубежом)',
			'featureName.whatsappBot' => 'Бот WhatsApp для списка покупок',
			'featureName.profanityFilter' => 'Фильтр ругательств',
			'featureName.rateApp' => 'Кнопка оценки в магазине',
			'featureName.paywallFirstRun' => 'Экран Премиум после регистрации',
			'featureName.paywallMoments' => 'Предложение Премиум в удачный момент',
			'featureName.paywallOnQuota' => 'Предложение Премиум при исчерпании лимита',
			'featureName.trialNudges' => 'Напоминания о пробном Премиум',
			'featureName.notificationActions' => 'Действие по нажатию на сообщение',
			'featureName.bookCookMode' => 'Кнопка готовки в книге',
			'featureName.cookTimerRange' => 'Выбор длины таймера из диапазона',
			'featureName.cookVoiceReadStep' => 'Читать шаг при переходе',
			'featureName.mostCookedList' => 'Список самых приготовляемых',
			'featureName.recipeViewModes' => 'Варианты отображения рецептов',
			'featureName.recipeReorder' => 'Порядок рецептов перетаскиванием',
			'featureName.bookReorder' => 'Порядок книг перетаскиванием',
			'wakeWord.title' => 'Эй, Шефи',
			'wakeWord.hint' => 'Начните разговор с Шефи голосом, не касаясь телефона',
			'wakeWord.intro' => 'Скажите «Эй, Шефи», и Шефи откроется и будет слушать. Можно продолжить той же фразой, и Шефи сразу ответит.',
			'wakeWord.examples.0' => 'Эй, Шефи',
			'wakeWord.examples.1' => 'Эй, Шефи, что приготовить сегодня?',
			'wakeWord.examples.2' => 'Эй, Шефи, добавь молоко в список покупок',
			'wakeWord.examples.3' => 'Эй, Шефи, поставь таймер на десять минут',
			'wakeWord.enable' => 'Слушать «Эй, Шефи»',
			'wakeWord.enableHint' => 'Микрофон открыт только для распознавания слов активации. Ничего не записывается и не сохраняется.',
			'wakeWord.closedTitle' => 'Когда приложение закрыто',
			'wakeWord.background' => 'Даже когда приложение закрыто',
			'wakeWord.backgroundHint' => 'Прослушивание продолжается в фоне с постоянным уведомлением, а микрофон отображается как используемый. Распознавание идёт на телефоне и расходует мало батареи. Оно приостанавливается при выключенном экране, а после перезагрузки приложение нужно открыть один раз.',
			'wakeWord.openDirectly' => 'Открывать сразу из фона',
			'wakeWord.openDirectlyHint' => 'Без разрешения «Поверх других приложений» Шефи появится уведомлением, на которое нужно нажать. Нажмите, чтобы разрешить.',
			'wakeWord.openDirectlyGranted' => 'Разрешено: Шефи открывается сразу, даже из другого приложения',
			'wakeWord.siriBody' => 'В iOS закрытое приложение не может пользоваться микрофоном. Когда приложение закрыто, просто скажите Siri:',
			'wakeWord.siriPhrases.0' => 'Привет, Siri, эй, Шефи',
			'wakeWord.siriPhrases.1' => 'Привет, Siri, поговорить с Шефи в Easy Plate',
			'wakeWord.privacyAndroid' => 'На Android «Эй, Шефи» распознаётся на самом телефоне небольшой моделью, без интернета: пока фраза не прозвучала, звук не покидает устройство. В распознавание речи Google уходит только просьба, сказанная после неё. EasyPlate не записывает и не хранит звук.',
			'wakeWord.privacyIos' => 'Распознавание выполняется на устройстве, когда это возможно, иначе через речевой сервис Apple. EasyPlate не записывает и не хранит звук.',
			'wakeWord.permissionTitle' => 'Нужен микрофон',
			'wakeWord.permissionDenied' => 'Чтобы слышать «Эй, Шефи», приложению нужен микрофон (а в iOS ещё и распознавание речи).',
			'wakeWord.toggleFailed' => 'Сейчас не удалось изменить «Эй, Шефи». Попробуйте снова.',
			'wakeWord.openSettings' => 'Открыть настройки',
			'wakeWord.notificationTitle' => 'Шефи слушает',
			'wakeWord.notificationBody' => 'Скажите «Эй, Шефи», чтобы начать разговор',
			'wakeWord.notificationStop' => 'Остановить',
			'wakeWord.heardTitle' => 'Шефи здесь',
			'wakeWord.heardBody' => 'Нажмите, чтобы поговорить с Шефи',
			'wakeWord.channelListening' => 'Прослушивание «Эй, Шефи»',
			'wakeWord.channelHeard' => 'Шефи вас услышал',
			'wakeWord.overlayListening' => 'Шефи слушает…',
			'wakeWord.overlayThinking' => 'Шефи думает…',
			'wakeWord.overlayNoSpeech' => 'Не расслышал. Попробуйте ещё раз.',
			'wakeWord.overlayHint' => 'Напишите Шефи…',
			'wakeWord.overlayTapToTalk' => 'Нажмите на микрофон или напишите',
			'voiceAssistants.title' => 'Шефи в Siri и Gemini',
			'voiceAssistants.intro' => 'Обращайтесь к Шефи через ассистента телефона, и в машине тоже, не открывая приложение. Шефи выполнит просьбу, а ассистент прочитает ответ.',
			'voiceAssistants.iosHow' => 'Скажите «Привет, Siri, эй, Шефи». Siri спросит, что нужно, и вы скажете просьбу. Работает и в CarPlay с голосовой кнопкой на руле.',
			'voiceAssistants.iosExamples.0' => 'Добавь молоко и яйца в список покупок',
			'voiceAssistants.iosExamples.1' => 'Что сегодня в меню?',
			'voiceAssistants.iosExamples.2' => 'Что осталось купить?',
			'voiceAssistants.iosExamples.3' => 'Сколько варить рис?',
			'voiceAssistants.androidHow' => 'На Android через Gemini: скажите «открой Easy Plate» (или нажмите значок «Шефи»), и Шефи откроется, готовый слушать. Микрофон EasyPlate до этого закрыт.',
			'voiceAssistants.limits' => 'Голосом нельзя удалять, импортировать по ссылке или открывать экраны. Это делается в приложении.',
			'voiceAssistants.signedOut' => 'Чтобы поговорить с Шефи, сначала войдите в приложение EasyPlate.',
			'voiceAssistants.empty' => 'Я не услышал просьбу. Попробуйте ещё раз.',
			'voiceAssistants.premiumOnly' => 'Шефи доступен с Премиум. Обновиться можно в приложении EasyPlate.',
			_ => null,
		} ?? switch (path) {
			'voiceAssistants.unavailable' => 'Шефи сейчас недоступен.',
			'voiceAssistants.failed' => 'Шефи не смог ответить. Попробуйте чуть позже.',
			'voiceAssistants.goodbye' => 'С удовольствием! Я здесь, когда понадоблюсь.',
			'voiceAssistants.geminiOpensShefi' => 'Открытие через Gemini ведёт к Шефи',
			'voiceAssistants.geminiOpensShefiHint' => 'Скажите Gemini «открой Easy Plate», и приложение откроется сразу на разговоре с Шефи, готовым слушать. До этого микрофон EasyPlate остаётся закрытым. Открытие с иконки приложения по-прежнему ведёт на главный экран.',
			'voiceAssistants.geminiPanel' => 'Плавающей панелью',
			'voiceAssistants.geminiPanelHint' => 'Шефи открывается плавающей панелью внизу экрана, поверх того, что было открыто, а не как приложение. Коснитесь вне панели, чтобы вернуться.',
			'adminConfig.labels.admin_all_features' => 'Показывать администратору все функции',
			'adminConfig.labels.quota_whatsapp_free_monthly' => 'Месячный лимит WhatsApp (бесплатно)',
			'adminConfig.labels.quota_whatsapp_premium_monthly' => 'Месячный лимит WhatsApp (Premium)',
			'adminConfig.labels.paywall_headline_variant' => 'Заголовок экрана Премиум (тест 0/1/2)',
			'adminConfig.labels.paywall_first_run_timing' => 'Когда первый экран Премиум (0 сразу, 1 после рецепта)',
			'adminConfig.labels.upsell_recipe_moment' => 'Предложение Премиум после рецепта №',
			'adminConfig.labels.upsell_cooldown_days' => 'Дней между предложениями Премиум',
			'adminConfig.labels.paywall_social_proof' => 'Строка доверия на экране Премиум',
			'quickActions.shefi' => 'Поговорить с Шефи',
			'quickActions.groceryAdd' => 'Добавить в список покупок',
			'quickActions.receipt' => 'Добавить чек',
			'quickActions.support' => 'Написать в поддержку',
			'countries.IL' => 'Израиль',
			'countries.US' => 'США',
			'countries.CA' => 'Канада',
			'countries.GB' => 'Великобритания',
			'countries.FR' => 'Франция',
			'countries.RU' => 'Россия',
			'countries.UA' => 'Украина',
			'countries.DE' => 'Германия',
			'countries.ES' => 'Испания',
			'countries.IT' => 'Италия',
			'countries.NL' => 'Нидерланды',
			'countries.BE' => 'Бельгия',
			'countries.CH' => 'Швейцария',
			'countries.AE' => 'ОАЭ',
			'countries.PS' => 'Палестина',
			'countries.JO' => 'Иордания',
			'countries.EG' => 'Египет',
			'countries.MA' => 'Марокко',
			'countries.ET' => 'Эфиопия',
			'countries.AU' => 'Австралия',
			'countries.BR' => 'Бразилия',
			'whatsappBot.title' => 'Подключить WhatsApp',
			'whatsappBot.hint' => 'Добавляйте покупки в список сообщением в WhatsApp',
			'whatsappBot.connected' => 'WhatsApp подключён',
			'whatsappBot.notConnected' => 'WhatsApp не подключён',
			'whatsappBot.intro' => 'Напишите боту EasyPlate в WhatsApp, что купить — «молоко, 2 батона и оливковое масло» — и покупки появятся в вашем списке.',
			'whatsappBot.howTitle' => 'Как подключить',
			'whatsappBot.step1' => 'Нажмите «Получить код», чтобы получить 6-значный код.',
			'whatsappBot.step2' => 'Нажмите «Отправить код в WhatsApp» — откроется чат с ботом с готовым сообщением.',
			'whatsappBot.step3' => 'Отправьте его. Номер, с которого оно пришло, привяжется к аккаунту.',
			'whatsappBot.getCode' => 'Получить код',
			'whatsappBot.yourCode' => 'Ваш код привязки',
			'whatsappBot.validUntil' => ({required Object time}) => 'Действует до ${time}',
			'whatsappBot.copy' => 'Копировать',
			'whatsappBot.copied' => 'Код скопирован',
			'whatsappBot.sendCode' => 'Отправить код в WhatsApp',
			'whatsappBot.codeMessage' => ({required Object code}) => 'Мой код привязки EasyPlate: ${code}',
			'whatsappBot.waiting' => 'После отправки экран обновится сам.',
			'whatsappBot.newCode' => 'Новый код',
			'whatsappBot.linkedNumber' => 'Привязанный номер',
			'whatsappBot.usageTitle' => 'В этом месяце',
			'whatsappBot.usage' => ({required Object used, required Object limit}) => 'Использовано ${used} из ${limit} сообщений в месяц',
			'whatsappBot.premiumTag' => 'Premium',
			'whatsappBot.freeNote' => 'В бесплатном тарифе есть месячный лимит. Сообщение без покупок не засчитывается.',
			'whatsappBot.quotaReached' => 'Лимит месяца исчерпан. Он обнулится в начале следующего месяца, или оформите Premium.',
			'whatsappBot.upgrade' => 'Перейти на Premium',
			'whatsappBot.targetList' => 'В какой список добавлять',
			'whatsappBot.targetAuto' => 'Автоматически (основной список)',
			'whatsappBot.targetHint' => 'Общие списки здесь не показаны — бот добавляет только в ваши списки.',
			'whatsappBot.openChat' => 'Открыть чат с ботом',
			'whatsappBot.unlink' => 'Отвязать номер',
			'whatsappBot.unlinkConfirm' => 'Отвязать номер от бота? Его сообщения больше не будут попадать в список покупок. Привязать снова можно в любой момент.',
			'whatsappBot.unlinked' => 'Номер отвязан',
			'whatsappBot.unavailable' => 'Подключение WhatsApp сейчас недоступно.',
			'whatsappBot.listGone' => 'Этого списка больше нет или его нельзя изменить.',
			'whatsappBot.failed' => 'Что-то пошло не так. Попробуйте ещё раз.',
			'whatsappBot.offline' => 'Нет подключения к интернету. Проверьте его и повторите.',
			'whatsappBot.botNotReady' => 'Бот ещё не настроен. Попробуйте позже.',
			'whatsappBot.cannotOpen' => 'Не удалось открыть WhatsApp. Убедитесь, что он установлен.',
			'whatsappBot.retry' => 'Повторить',
			_ => null,
		};
	}
}
