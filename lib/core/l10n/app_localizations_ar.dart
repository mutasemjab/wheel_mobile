// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'WHEEL FC';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navStandings => 'الترتيب';

  @override
  String get navMatches => 'المباريات';

  @override
  String get navStats => 'الإحصائيات';

  @override
  String get navMore => 'المزيد';

  @override
  String lastUpdated(String date) {
    return 'آخر تحديث: $date';
  }

  @override
  String get offlineBanner => 'غير متصل — آخر بيانات محفوظة';

  @override
  String get liveNow => 'مباشر هلأ';

  @override
  String liveVs(String opponent) {
    return 'WHEEL FC ضد $opponent';
  }

  @override
  String get tapToWatch => 'اضغط عشان تتابع';

  @override
  String get teamRecord => 'سجل الفريق';

  @override
  String get awards => 'الجوائز';

  @override
  String get retry => 'جرّب مرة ثانية';

  @override
  String get emptyList => 'ما في إشي لهلأ';

  @override
  String get loading => 'عم نحمّل…';

  @override
  String get errorNetwork => 'ما في اتصال بالإنترنت';

  @override
  String get errorUnauthorized => 'لازم تسجّل دخول من جديد';

  @override
  String get errorForbidden => 'ما عندك صلاحية لهاد الإشي';

  @override
  String get errorNotFound => 'مش موجود';

  @override
  String get errorConflict => 'في تعارض مع بيانات موجودة';

  @override
  String get errorValidation => 'في بيانات مش صحيحة';

  @override
  String get errorRateLimit => 'كثير محاولات، استنى دقيقة';

  @override
  String get errorServer => 'صار خطأ بالسيرفر، جرّب بعدين';

  @override
  String get errorParsing => 'وصلت بيانات مش مفهومة من السيرفر';

  @override
  String get errorCache => 'ما في بيانات محفوظة، اتصل بالإنترنت';

  @override
  String get resultWin => 'فوز';

  @override
  String get resultDraw => 'تعادل';

  @override
  String get resultLoss => 'خسارة';

  @override
  String get recordWins => 'فوز';

  @override
  String get recordDraws => 'تعادل';

  @override
  String get recordLosses => 'خسارة';

  @override
  String get recordGoalsFor => 'سجّلنا';

  @override
  String get recordGoalsAgainst => 'استقبلنا';

  @override
  String get recordCleanSheets => 'شباك نظيفة';

  @override
  String get movedUp => 'صعد';

  @override
  String get movedDown => 'نزل';

  @override
  String rankLabel(int rank) {
    return '#$rank';
  }

  @override
  String shirtNumber(int number) {
    return 'رقم $number';
  }

  @override
  String get goalkeeper => 'حارس';

  @override
  String get viewCards => 'بطاقات';

  @override
  String get viewTable => 'جدول';

  @override
  String get sortRating => 'التقييم';

  @override
  String get sortGoals => 'الأهداف';

  @override
  String get sortAssists => 'الصناعة';

  @override
  String get sortMatches => 'المباريات';

  @override
  String get playerColumn => 'اللاعب';

  @override
  String get statMatches => 'مباريات';

  @override
  String get statGoals => 'أهداف';

  @override
  String get statAssists => 'صناعة';

  @override
  String get statSaves => 'تصديات';

  @override
  String get statTackles => 'افتكاك';

  @override
  String get statWins => 'فوز';

  @override
  String get statDraws => 'تعادل';

  @override
  String get statLosses => 'خسارة';

  @override
  String get statMotm => 'نجم المباراة';

  @override
  String get statCleanSheets => 'شباك نظيفة';

  @override
  String get statFairPlay => 'لعب نظيف';

  @override
  String get statValues => 'قيم الشركة';

  @override
  String get statExcused => 'اعتذار';

  @override
  String get statLate => 'تأخير';

  @override
  String get statCaused => 'تسبّب بهدف';

  @override
  String get rating => 'التقييم';

  @override
  String ratingExact(String value) {
    return 'التقييم الدقيق: $value';
  }

  @override
  String get ratingChart => 'تطور التقييم';

  @override
  String get insights => 'ملاحظات';

  @override
  String get nextTarget => 'المطلوب بالمباراة الجاية';

  @override
  String pointsValue(String points) {
    return '$points نقطة';
  }

  @override
  String gapToNextTier(String gap) {
    return 'باقي $gap للفئة اللي فوق';
  }

  @override
  String get matchLog => 'سجل المباريات';

  @override
  String get excusedRow => 'اعتذر عن المباراة';

  @override
  String get lateRow => 'متأخر';

  @override
  String get deltaLabel => 'التغيير';

  @override
  String get matchesTitle => 'المباريات';

  @override
  String get matchDetail => 'تفاصيل المباراة';

  @override
  String get motm => 'نجم المباراة';

  @override
  String get scorers => 'الأهداف';

  @override
  String assistBy(String name) {
    return 'صناعة $name';
  }

  @override
  String minuteLabel(int minute) {
    return '$minute\'';
  }

  @override
  String get savesTitle => 'التصديات';

  @override
  String get tacklesTitle => 'الافتكاك';

  @override
  String get opponentOwnGoals => 'أهداف عكسية من الخصم';

  @override
  String get causedGoals => 'تسبّب بأهداف علينا';

  @override
  String get lateTitle => 'المتأخرين';

  @override
  String get excusedTitle => 'المعتذرين';

  @override
  String get unfairTitle => 'خسروا اللعب النظيف';

  @override
  String get valuesTitle => 'قيم الشركة';

  @override
  String get noteTitle => 'ملاحظة';

  @override
  String get playedTitle => 'اللي لعبوا';

  @override
  String get everyonePlayed => 'الكل لعب';

  @override
  String get leaderboards => 'المتصدرين';

  @override
  String get boardGoals => 'الأهداف';

  @override
  String get boardAssists => 'الصناعة';

  @override
  String get boardGa => 'أهداف + صناعة';

  @override
  String get boardSaves => 'التصديات';

  @override
  String get boardTackles => 'الافتكاك';

  @override
  String get boardAppearances => 'المشاركات';

  @override
  String get teamAverages => 'معدلات الفريق';

  @override
  String get goalsPerMatch => 'أهداف بالمباراة';

  @override
  String get concededPerMatch => 'استقبلنا بالمباراة';

  @override
  String get appsPerPlayer => 'مشاركات لكل لاعب';

  @override
  String get goalsChart => 'الأهداف بآخر ١٠ مباريات';

  @override
  String get us => 'إحنا';

  @override
  String get them => 'الخصم';

  @override
  String get awardOpen => 'لسا مفتوح';

  @override
  String get teamTitle => 'الفريق';

  @override
  String get winPct => 'نسبة الفوز';

  @override
  String get last5 => 'آخر ٥ مباريات';

  @override
  String get rulesTitle => 'القوانين';

  @override
  String get pointsTable => 'جدول النقاط';

  @override
  String get examples => 'أمثلة';

  @override
  String get walkExamples => 'كيف بتحرك التقييم';

  @override
  String get walkRating => 'التقييم';

  @override
  String get walkPoints => 'النقاط';

  @override
  String get walkStep => 'الخطوة';

  @override
  String get walkNewRating => 'الجديد';

  @override
  String get total => 'المجموع';

  @override
  String get liveTitle => 'المباراة المباشرة';

  @override
  String get noLiveMatch => 'ما في مباراة هلأ';

  @override
  String get clockNotStarted => 'قبل البداية';

  @override
  String get clockBreak => 'استراحة';

  @override
  String get eventsFeed => 'الأحداث';

  @override
  String get playerStatsLive => 'إحصائيات اللاعبين';

  @override
  String get eventGoal => 'هدف';

  @override
  String get eventOwnGoal => 'هدف عكسي من الخصم';

  @override
  String get eventAgainst => 'هدف علينا';

  @override
  String get eventSave => 'تصدي';

  @override
  String get eventTackle => 'افتكاك';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get teamInfo => 'عن الفريق';

  @override
  String get adminLogin => 'دخول الإدارة';

  @override
  String get adminPanel => 'لوحة الإدارة';

  @override
  String get about => 'عن التطبيق';

  @override
  String get aboutText =>
      'تطبيق WHEEL Football: أخبار الشركة وعالم الكرة، نصائح اللياقة، جدول المباريات، ترتيب وتقييم اللاعبين، النتائج والإحصائيات، ومتابعة المباريات مباشرة.';

  @override
  String get publicSite => 'الموقع العام';

  @override
  String get loginTitle => 'دخول الإدارة';

  @override
  String get tabEmail => 'إيميل';

  @override
  String get tabPin => 'رمز PIN';

  @override
  String get email => 'الإيميل';

  @override
  String get password => 'كلمة السر';

  @override
  String get login => 'دخول';

  @override
  String get pinHint => 'دخّل الرمز (٤–٦ أرقام)';

  @override
  String get pinClear => 'مسح';

  @override
  String get pinDelete => 'حذف رقم';

  @override
  String get requiredField => 'هاد الحقل مطلوب';

  @override
  String get logout => 'تسجيل خروج';

  @override
  String adminHello(String name) {
    return 'أهلين $name';
  }

  @override
  String get liveDesk => 'مكتب المباراة المباشرة';

  @override
  String get finishedMatches => 'المباريات المنتهية';

  @override
  String get playersAdmin => 'اللاعبين';

  @override
  String get settings => 'الإعدادات';

  @override
  String get noPermissions => 'ما عندك صلاحيات إدارة';

  @override
  String get setupTitle => 'مباراة جديدة';

  @override
  String get opponent => 'الخصم';

  @override
  String get date => 'التاريخ';

  @override
  String get squad => 'التشكيلة';

  @override
  String get squadHint => 'اضغط على اللاعب: لعب ← معتذر ← مش مستدعى';

  @override
  String get statusPlayed => 'لعب';

  @override
  String get statusExcused => 'معتذر';

  @override
  String get statusNotCalled => 'مش مستدعى';

  @override
  String get minPlayed => 'لازم يلعب لاعبين ٢ على الأقل';

  @override
  String playedCount(int count) {
    return 'لعب: $count';
  }

  @override
  String get startMatch => 'ابدأ المباراة';

  @override
  String get resumePrompt => 'في مباراة شغالة — تكمل عليها؟';

  @override
  String get resume => 'كمّل عليها';

  @override
  String get discard => 'احذفها';

  @override
  String get discardConfirm => 'متأكد بدك تحذف المباراة المباشرة؟ ما بترجع.';

  @override
  String get discardMatch => 'حذف المباراة المباشرة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get clockStart => 'شغّل';

  @override
  String get clockPause => 'وقّف';

  @override
  String get goalForUs => 'هدف لنا';

  @override
  String get ownGoalOpponent => 'هدف عكسي من الخصم';

  @override
  String get goalAgainstUs => 'هدف علينا';

  @override
  String get whoAssisted => 'مين صنع؟';

  @override
  String get noAssist => 'بدون صناعة';

  @override
  String get whoScored => 'مين سجّل؟';

  @override
  String get whoCaused => 'مين تسبب؟';

  @override
  String get nobody => 'ولا حدا';

  @override
  String get makeMotm => 'نجم المباراة';

  @override
  String get removeMotm => 'شيل نجم المباراة';

  @override
  String get valuesPlus => 'قيم الشركة +';

  @override
  String get valuesMinus => 'قيم الشركة −';

  @override
  String get toggleUnfair => 'خسر اللعب النظيف';

  @override
  String get toggleLate => 'متأخر';

  @override
  String get addEmergency => 'لاعب طوارئ';

  @override
  String get noEmergencyPlayers => 'ما في لاعبين برا التشكيلة';

  @override
  String get eventLog => 'سجل الأحداث';

  @override
  String get undo => 'تراجع';

  @override
  String get undone => 'انشالت آخر حركة';

  @override
  String get redo => 'رجّعها';

  @override
  String get editEvent => 'تعديل الحدث';

  @override
  String get deleteEvent => 'حذف';

  @override
  String get save => 'حفظ';

  @override
  String get syncSynced => 'متزامن';

  @override
  String get syncPending => 'عم يزامن';

  @override
  String get syncOffline => 'غير متصل';

  @override
  String get syncError => 'فشلت المزامنة';

  @override
  String get finishMatch => 'إنهاء المباراة';

  @override
  String get finishConfirm => 'متأكد بدك تنهي المباراة؟';

  @override
  String get pickMotm => 'اختار نجم المباراة';

  @override
  String get waitingSync => 'عم نستنى المزامنة…';

  @override
  String get syncFailedRetry =>
      'ما زبطت المزامنة، تأكد من النت وجرّب مرة ثانية';

  @override
  String get summaryTitle => 'ملخص المباراة';

  @override
  String get copy => 'نسخ';

  @override
  String get share => 'مشاركة';

  @override
  String get copied => 'انْسَخ';

  @override
  String get publish => 'نشر المباراة';

  @override
  String get publishConfirm => 'النشر رح يحدّث تقييمات كل اللاعبين. متأكد؟';

  @override
  String get published => 'انْشرت المباراة';

  @override
  String get minuteField => 'الدقيقة';

  @override
  String get scorer => 'اللاعب';

  @override
  String get assistField => 'الصانع';

  @override
  String get eventType => 'النوع';

  @override
  String get noMinute => 'بدون دقيقة';

  @override
  String get eventsLimit => 'وصلت للحد الأقصى من الأحداث';

  @override
  String get pendingCreate =>
      'المباراة محفوظة عالجهاز، رح تنبعت أول ما يرجع النت';

  @override
  String get editMatch => 'تعديل المباراة';

  @override
  String get deleteMatch => 'حذف المباراة';

  @override
  String get deleteMatchConfirm =>
      'متأكد بدك تحذف هاي المباراة؟ رح ينعاد حساب التقييمات.';

  @override
  String get whatsappSummary => 'نسخ ملخص واتساب';

  @override
  String get saved => 'انحفظ';

  @override
  String get deleted => 'انحذف';

  @override
  String get noteField => 'ملاحظة';

  @override
  String get newPlayer => 'لاعب جديد';

  @override
  String get editPlayer => 'تعديل لاعب';

  @override
  String get slugField => 'المعرّف (slug)';

  @override
  String get slugHint => 'حروف إنجليزية صغيرة، أرقام، - أو _';

  @override
  String get invalidSlug =>
      'المعرّف لازم يكون حروف إنجليزية صغيرة وأرقام و - _ بس';

  @override
  String get nameField => 'الاسم';

  @override
  String get nameEnField => 'الاسم بالإنجليزي';

  @override
  String get numberField => 'الرقم';

  @override
  String get invalidNumber => 'الرقم لازم يكون من ١ لـ ٩٩';

  @override
  String get roleField => 'الدور';

  @override
  String get isGoalkeeper => 'حارس مرمى';

  @override
  String get startTier => 'الفئة البدائية';

  @override
  String get isActive => 'فعّال';

  @override
  String get inactive => 'مش فعّال';

  @override
  String get uploadPhoto => 'رفع صورة';

  @override
  String get photoUploaded => 'انرفعت الصورة';

  @override
  String get deletePlayer => 'حذف اللاعب';

  @override
  String deletePlayerConfirm(String name) {
    return 'متأكد بدك تحذف $name؟';
  }

  @override
  String get reorderHint => 'اسحب اللاعب عشان تغيّر الترتيب';

  @override
  String get ratingConfig => 'إعدادات التقييم';

  @override
  String get pointsSection => 'النقاط';

  @override
  String get startSection => 'التقييم البدائي لكل فئة';

  @override
  String get boundsSection => 'حدود التقييم';

  @override
  String get bandsSection => 'حدود الفئات';

  @override
  String get moveSection => 'حركة التقييم';

  @override
  String get recomputeWarning => 'الحفظ رح يعيد حساب كل التقييمات';

  @override
  String get teamSettings => 'إعدادات الفريق';

  @override
  String get teamName => 'اسم الفريق';

  @override
  String get slogan => 'الشعار';

  @override
  String get publicSiteUrl => 'رابط الموقع العام';

  @override
  String get recompute => 'إعادة الحساب';

  @override
  String recomputeDone(int version) {
    return 'انعاد الحساب (النسخة $version)';
  }

  @override
  String get errBands => 'حد الفئة A لازم يكون أكبر من حد B';

  @override
  String get errBounds => 'الحد الأدنى لازم يكون أقل من الحد الأعلى';

  @override
  String get errBrakeBottom => 'brakeBottom لازم يكون أكبر من الحد الأدنى';

  @override
  String get errBrakeTop => 'brakeTop لازم يكون أقل من 100';

  @override
  String get invalidNumberField => 'رقم مش صحيح';

  @override
  String get ratingsTitle => 'النقاط والتقييم';

  @override
  String get alreadyPublished =>
      'هاي المباراة انْشرت قبل هيك، ما بنقدر نكمل عليها. رح تنحذف من الجهاز.';

  @override
  String get backup => 'نسخة احتياطية';

  @override
  String get pinAdminHint =>
      'الدخول بالرمز لمدير المباراة بس. الإعدادات بدها دخول بالإيميل.';

  @override
  String get navNews => 'الأخبار';

  @override
  String get newsTitle => 'الأخبار';

  @override
  String get newsAll => 'الكل';

  @override
  String get newsPinned => 'مثبّت';

  @override
  String newsReadMinutes(int minutes) {
    return '$minutes د قراءة';
  }

  @override
  String get newsRelated => 'اقرأ كمان';

  @override
  String get newsEmpty => 'ما في أخبار بهاد التصنيف لهلأ';

  @override
  String get latestNews => 'آخر الأخبار';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get resultsTab => 'النتائج';

  @override
  String get fixturesTab => 'المواعيد';

  @override
  String get fixturesUpcoming => 'المباريات القادمة';

  @override
  String get fixturesRecent => 'مواعيد سابقة';

  @override
  String get noFixtures => 'ما في مباريات مجدولة حالياً';

  @override
  String get nextMatch => 'المباراة القادمة';

  @override
  String get countdownStarted => 'بلشت';

  @override
  String countdownMinutes(int n) {
    return 'بعد $n دقيقة';
  }

  @override
  String countdownHours(int n) {
    return 'بعد $n ساعة';
  }

  @override
  String countdownDays(int n) {
    return 'بعد $n يوم';
  }

  @override
  String get openInMaps => 'افتح الموقع على الخريطة';

  @override
  String get compareTitle => 'مقارنة لاعبين';

  @override
  String get comparePick => 'اختار لاعب';

  @override
  String get compareHint => 'اختار لاعبين عشان تقارن بين أرقامهم';

  @override
  String get statGoalsAssists => 'أهداف + صناعة';

  @override
  String get statGoalsPerMatch => 'أهداف بالمباراة';

  @override
  String get myAccount => 'حسابي';

  @override
  String get signInOrRegister => 'سجّل دخول أو اعمل حساب';

  @override
  String get createAccount => 'حساب جديد';

  @override
  String get displayName => 'الاسم';

  @override
  String get passwordHint => '8 أحرف على الأقل';

  @override
  String get confirmPassword => 'أكّد كلمة السر';

  @override
  String get passwordsDontMatch => 'كلمتين السر مش متطابقات';

  @override
  String get currentPassword => 'كلمة السر الحالية';

  @override
  String get newPassword => 'كلمة السر الجديدة';

  @override
  String get registerAgreement => 'بإنشاء حساب بتوافق على سياسة الخصوصية';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get accountBenefitsTitle => 'شو بتستفيد من الحساب؟';

  @override
  String get accountBenefitPredict =>
      'توقّع نتائج المباريات واجمع نقاط بترتيب المتوقعين';

  @override
  String get accountBenefitGames =>
      'سجّل مبارياتك وشوف إحصائياتك: أهداف، صناعة، نسبة فوز';

  @override
  String get accountBenefitSave => 'احفظ المقالات عشان ترجعلها بعدين';

  @override
  String get accountBenefitFavorite => 'تابع لاعبك المفضّل';

  @override
  String get editProfile => 'تعديل الملف';

  @override
  String get favoritePlayer => 'اللاعب المفضّل';

  @override
  String get noFavorite => 'بدون';

  @override
  String get changePassword => 'تغيير كلمة السر';

  @override
  String get passwordChanged => 'تم تغيير كلمة السر';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountWarning =>
      'رح ينحذف حسابك نهائياً مع كل بياناتك: التوقعات، مبارياتك، والمقالات المحفوظة. ما في تراجع. اكتب كلمة السر للتأكيد.';

  @override
  String get deleteForever => 'احذف نهائياً';

  @override
  String get accountDeleted => 'تم حذف حسابك وكل بياناتك';

  @override
  String get signedOut => 'تم تسجيل الخروج';

  @override
  String get you => 'إنت';

  @override
  String get predictionsTitle => 'توقّع وكسب';

  @override
  String get myPredictions => 'توقعاتي';

  @override
  String get leaderboardTab => 'الترتيب';

  @override
  String get predictScore => 'توقّع النتيجة';

  @override
  String yourPrediction(String score) {
    return 'توقعك $score';
  }

  @override
  String pointsEarned(int points) {
    return '$points نقطة';
  }

  @override
  String get predictionSaved => 'تم حفظ توقعك';

  @override
  String get predictionRules =>
      'النتيجة الدقيقة = 3 نقاط · الفائز أو التعادل صح = نقطة · التوقع بيسكّر لما تبلش المباراة';

  @override
  String get totalPoints => 'مجموع نقاطك';

  @override
  String get noPredictionsYet => 'لسا ما توقعت ولا مباراة';

  @override
  String finalScore(String score) {
    return 'النتيجة النهائية: $score';
  }

  @override
  String get predictUpcoming => 'توقّع المباريات القادمة';

  @override
  String exactHits(int count) {
    return '$count نتيجة دقيقة';
  }

  @override
  String get myGamesTitle => 'مبارياتي';

  @override
  String get addGame => 'أضف مباراة';

  @override
  String get editGame => 'تعديل المباراة';

  @override
  String get deleteGame => 'حذف المباراة';

  @override
  String get noGamesYet => 'سجّل أول مباراة لعبتها وتابع أرقامك';

  @override
  String get friendlyGame => 'مباراة ودية';

  @override
  String get opponentOptional => 'الخصم (اختياري)';

  @override
  String get myTeam => 'فريقي';

  @override
  String get savedPostsTitle => 'المحفوظة';

  @override
  String get savePost => 'احفظ';

  @override
  String get unsavePost => 'شيل من المحفوظة';

  @override
  String get postSaved => 'انحفظ المقال';

  @override
  String get postUnsaved => 'انشال من المحفوظة';

  @override
  String get noSavedPosts => 'ما حفظت أي مقال لهلأ';

  @override
  String get toolsTitle => 'أدوات الملعب';

  @override
  String get teamPickerTitle => 'تقسيم الفرق';

  @override
  String get teamPickerSubtitle => 'قسّم اللاعبين لفرق متوازنة بثواني';

  @override
  String get matchTimerTitle => 'ساعة المباراة';

  @override
  String get matchTimerSubtitle => 'مؤقت ولوحة نتيجة لأي مباراة';

  @override
  String get coinTossTitle => 'القرعة';

  @override
  String get coinTossSubtitle => 'مين بيبلش؟ ارمي العملة';

  @override
  String get coinHeads => 'وجه';

  @override
  String get coinTails => 'كتابة';

  @override
  String get tossAgain => 'ارمي مرة ثانية';

  @override
  String teamN(String name) {
    return 'فريق $name';
  }

  @override
  String get playerNameField => 'اسم اللاعب';

  @override
  String get levelHint =>
      'اضغط على اللاعب لتغيير مستواه (★ إلى ★★★)، وعلى × لحذفه';

  @override
  String get teamCount => 'عدد الفرق';

  @override
  String get splitTeams => 'قسّم الفرق';

  @override
  String get reshuffle => 'قسّم من جديد';

  @override
  String addMorePlayers(int count) {
    return 'أضف $count لاعبين على الأقل';
  }

  @override
  String get teamLevel => 'القوة';

  @override
  String get goalPlus => '+ هدف';

  @override
  String get reset => 'إعادة';

  @override
  String get resetTimerConfirm => 'تصفير الساعة والنتيجة؟';

  @override
  String get halfTimeReached => 'خلص الشوط';

  @override
  String get halfLength => 'مدة الشوط';

  @override
  String minutesShort(int minutes) {
    return '$minutes د';
  }
}
