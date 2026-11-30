// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get actionAccept => 'قبول کریں';

  @override
  String get actionClose => 'بند کریں';

  @override
  String get actionContinue => 'جاری رکھیں';

  @override
  String get actionContinueDelivery => 'ڈیلیوری جاری رکھیں';

  @override
  String get actionDecline => 'مسترد کریں';

  @override
  String get actionDone => 'ہو گیا';

  @override
  String get actionGotIt => 'سمجھ گیا';

  @override
  String get actionRetry => 'دوبارہ کوشش کریں';

  @override
  String get actionSignOut => 'سائن آؤٹ کریں';

  @override
  String get actionUpload => 'اپ لوڈ کریں';

  @override
  String get actionViewRequest => 'درخواست دیکھیں';

  @override
  String get appTitle => 'ریپڈ مارٹ رائیڈر';

  @override
  String applicationRejected(String reason) {
    return 'آپ کی درخواست میں تبدیلی درکار ہے: $reason';
  }

  @override
  String get authErrorCodeExpired =>
      'یہ کوڈ کی میعاد ختم ہو چکی ہے۔ نیا کوڈ بھیجیں۔';

  @override
  String get authErrorGeneric =>
      'ہم آپ کو سائن ان نہیں کر سکے۔ دوبارہ کوشش کریں۔';

  @override
  String get authErrorInvalidPhone => 'درست فون نمبر درج کریں۔';

  @override
  String get authErrorTooMany =>
      'بہت زیادہ کوششیں ہو چکیں۔ چند منٹ انتظار کریں اور دوبارہ کوشش کریں۔';

  @override
  String get authErrorWrongAccount =>
      'یہ نمبر بطور کسٹمر یا اسٹور رجسٹرڈ ہے۔ رائیڈر بننے کے لیے دوسرا نمبر استعمال کریں۔';

  @override
  String get authErrorWrongCode =>
      'یہ کوڈ درست نہیں ہے۔ ایس ایم ایس چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String badgeCollect(String amount) {
    return '$amount وصول کریں';
  }

  @override
  String get badgeDelivered => 'ڈیلیور ہو گیا';

  @override
  String get badgeOnTheWay => 'راستے میں';

  @override
  String get badgePrepaid => 'پیشگی ادا شدہ';

  @override
  String get cashActivity => 'حالیہ نقدی سرگرمی';

  @override
  String get cashEmpty =>
      'ابھی تک کوئی نقدی وصول نہیں کی گئی۔ کیش آن ڈیلیوری آرڈرز یہاں نظر آئیں گے۔';

  @override
  String get cashHolding => 'آپ کے پاس موجود نقدی';

  @override
  String get cashHowToSettle => 'نقدی کیسے جمع کرائیں';

  @override
  String cashLimit(String limit) {
    return '$limit تک پہنچنے سے پہلے نقدی جمع کرائیں';
  }

  @override
  String get cashOverLimit =>
      'آپ نقدی کی حد سے تجاوز کر چکے ہیں۔ مزید کیش آرڈرز لینے سے پہلے نقدی جمع کرائیں۔';

  @override
  String cashSupportPhone(String phone) {
    return 'سوالات ہیں؟ $phone پر کال کریں';
  }

  @override
  String get cashTitle => 'ہاتھ میں نقدی';

  @override
  String get customerFallback => 'کسٹمر';

  @override
  String get dashboardActive => 'جاری ڈیلیوری';

  @override
  String get dashboardAvailable => 'آپ کے قریب درخواستیں';

  @override
  String get dashboardGreeting => 'خوش آمدید';

  @override
  String get dashboardNoRequests =>
      'ابھی قریب کوئی درخواست نہیں۔ نئی درخواست آنے پر ہم آپ کو مطلع کریں گے۔';

  @override
  String get dashboardRoute => 'روٹ';

  @override
  String get dashboardSuspended =>
      'آپ کا اکاؤنٹ معطل ہے، اس لیے آپ نئی ڈیلیوری نہیں لے سکتے۔ مسئلہ حل کرنے کے لیے سپورٹ سے رابطہ کریں۔';

  @override
  String get deliveriesNoActive => 'فی الحال کوئی ڈیلیوری جاری نہیں۔';

  @override
  String get deliveriesNone => 'ابھی تک کوئی ڈیلیوری نہیں۔';

  @override
  String get docDrivingLicense => 'ڈرائیونگ لائسنس';

  @override
  String get docHintLicense => 'آپ کی گاڑی کے لیے درست لائسنس';

  @override
  String get docHintNationalId => 'اگلا رخ، تمام کونے نظر آنے چاہئیں';

  @override
  String get docHintPhoto => 'آپ کے چہرے کی واضح تصویر، دھوپ کا چشمہ نہیں';

  @override
  String get docHintRegistration => 'آپ کے درج کردہ نمبر پلیٹ کا رجسٹریشن کارڈ';

  @override
  String get docNationalId => 'قومی شناختی کارڈ';

  @override
  String get docProfilePhoto => 'پروفائل تصویر';

  @override
  String get docStatusReview => 'زیر جائزہ';

  @override
  String get docVehicleRegistration => 'گاڑی کی رجسٹریشن';

  @override
  String get documentMissing => 'غائب';

  @override
  String get documentUploaded => 'اپ لوڈ ہو گیا';

  @override
  String get documentsChooseSource => 'تصویر شامل کریں';

  @override
  String get documentsIncomplete =>
      'جاری رکھنے کے لیے تمام مطلوبہ دستاویزات اپ لوڈ کریں۔';

  @override
  String get documentsPrivacy =>
      'آپ کی دستاویزات صرف آپ کی تصدیق کے لیے استعمال ہوتی ہیں اور کبھی کسٹمرز کو نہیں دکھائی جاتیں۔';

  @override
  String get documentsSubtitle =>
      'ہر رائیڈر کو فعال ہونے سے پہلے تصدیق کی جاتی ہے۔ واضح تصاویر جلدی منظور ہوتی ہیں۔';

  @override
  String get documentsTitle => 'اپنی شناخت کی تصدیق کریں';

  @override
  String get earningsAllTime => 'کل کمائی (ہمیشہ سے)';

  @override
  String get earningsCashHeld => 'آپ کے پاس موجود نقدی';

  @override
  String get earningsNet => 'آپ کو واجب الادا';

  @override
  String get earningsPerDelivery => 'فی ڈیلیوری';

  @override
  String get earningsPeriodTotal => 'کمائی';

  @override
  String get earningsReconciliation => 'بیلنس';

  @override
  String get errorGeneric => 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get errorOffline =>
      'آپ آف لائن ہیں۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get fieldAccountHolder => 'اکاؤنٹ ہولڈر کا نام';

  @override
  String get fieldAccountNumber => 'اکاؤنٹ نمبر یا آئی بین';

  @override
  String get fieldBankName => 'بینک';

  @override
  String get fieldCity => 'شہر';

  @override
  String get fieldEmailOptional => 'ای میل (اختیاری)';

  @override
  String get fieldFullName => 'پورا نام';

  @override
  String get fieldLicense => 'ڈرائیونگ لائسنس نمبر';

  @override
  String get fieldPhone => 'فون';

  @override
  String get fieldPlate => 'نمبر پلیٹ';

  @override
  String get fieldVehicleColor => 'رنگ (اختیاری)';

  @override
  String get fieldVehicleModel => 'میک اور ماڈل (اختیاری)';

  @override
  String get fieldWalletName => 'والٹ';

  @override
  String get fieldWalletNumber => 'والٹ نمبر';

  @override
  String get flowActionArrived => 'ڈراپ آف پر پہنچ گئے';

  @override
  String get flowActionHeadToStore => 'اسٹور کی طرف روانہ ہوں';

  @override
  String get flowActionPickedUp => 'میں نے آرڈر وصول کر لیا ہے';

  @override
  String get flowActionStartTrip => 'کسٹمر کے لیے سفر شروع کریں';

  @override
  String get flowCall => 'کال کریں';

  @override
  String get flowItems => 'اشیاء';

  @override
  String get flowNoLocation =>
      'اس اسٹاپ کے لیے کوئی لوکیشن نہیں۔ راستے کے لیے انہیں کال کریں۔';

  @override
  String get flowNoPhone => 'اس اسٹاپ کے لیے کوئی فون نمبر نہیں۔';

  @override
  String get flowStageAssigned => 'نئی جاب — اسٹور کی طرف روانہ ہوں';

  @override
  String get flowStagePickedUp => 'آرڈر وصول کر لیا گیا';

  @override
  String get flowStageToCustomer => 'کسٹمر کی طرف روانہ';

  @override
  String get flowStageToStore => 'آرڈر وصول کریں';

  @override
  String get flowStoreNotReady =>
      'اسٹور نے ابھی تک یہ آرڈر پیک نہیں کیا۔ تھوڑا انتظار کریں اور دوبارہ کوشش کریں۔';

  @override
  String get flowStorePreparing => 'اسٹور ابھی بھی یہ آرڈر تیار کر رہا ہے۔';

  @override
  String get flowStoreReady => 'پیک ہو کر پک اپ کے لیے تیار ہے۔';

  @override
  String get helpCall => 'سپورٹ کو کال کریں';

  @override
  String get helpEmail => 'ای میل';

  @override
  String get helpNoContact =>
      'سپورٹ رابطہ کی تفصیلات ابھی سیٹ نہیں ہوئیں۔ اپنے ایریا مینیجر سے پوچھیں۔';

  @override
  String get helpPhone => 'فون';

  @override
  String get helpSendEmail => 'ای میل بھیجیں';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز',
      one: '1 آئٹم',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'زبان اپ ڈیٹ ہو گئی';

  @override
  String get languageSubtitle =>
      'وہ زبان منتخب کریں جو آپ ایپ میں استعمال کرنا چاہتے ہیں۔';

  @override
  String get navDeliveries => 'ڈیلیوریز';

  @override
  String get navEarnings => 'کمائی';

  @override
  String get navHome => 'ہوم';

  @override
  String get navProfile => 'پروفائل';

  @override
  String get onlineSubtitle => 'قریبی درخواستیں موصول ہو رہی ہیں';

  @override
  String get payoutBank => 'بینک اکاؤنٹ';

  @override
  String get payoutMobileWallet => 'موبائل والٹ';

  @override
  String get payoutPrivacy =>
      'اکاؤنٹ نمبرز خفیہ کردہ ہیں اور صرف آپ کو ادائیگی کے لیے استعمال ہوتے ہیں۔';

  @override
  String get payoutSubmit => 'جائزے کے لیے جمع کرائیں';

  @override
  String get payoutSubtitle => 'ہم آپ کی کمائی کہاں بھیجیں؟';

  @override
  String get periodMonth => 'مہینہ';

  @override
  String get periodWeek => 'ہفتہ';

  @override
  String get personalSubtitle => 'اسٹورز اور کسٹمرز آپ کو اسی طرح پہچانیں گے۔';

  @override
  String get personalTitle => 'آپ کی تفصیلات';

  @override
  String podCashConfirmed(String amount) {
    return 'نقدی وصول ہوئی · $amount';
  }

  @override
  String get podCollectCashHint => 'آرڈر دینے سے پہلے درست رقم وصول کریں۔';

  @override
  String get podComplete => 'ڈیلیوری مکمل کریں';

  @override
  String podCompleted(String amount) {
    return 'ڈیلیوری مکمل · آپ نے $amount کمائے';
  }

  @override
  String podConfirmCash(String amount) {
    return 'میں نے $amount وصول کیے';
  }

  @override
  String get podConfirmCashFirst =>
      'پہلے تصدیق کریں کہ آپ نے نقدی وصول کر لی ہے۔';

  @override
  String get podPhotoHint => 'اختیاری — بعد میں سوال آنے پر مددگار';

  @override
  String get podPhotoLabel => 'ڈیلیوری کا ثبوت';

  @override
  String get podPhotoTitle => 'دروازے پر تصویر لیں';

  @override
  String get podRetake => 'تصویر دوبارہ لیں';

  @override
  String get podTitle => 'ڈیلیوری کی تصدیق کریں';

  @override
  String get profileAppSection => 'ایپ';

  @override
  String get profileApproved => 'منظور شدہ رائیڈر';

  @override
  String get profileArea => 'علاقہ';

  @override
  String get profileHelp => 'مدد اور سپورٹ';

  @override
  String get profileLanguage => 'زبان';

  @override
  String get profileRating => 'ریٹنگ';

  @override
  String get profileRiderSection => 'رائیڈر';

  @override
  String profileSince(String year) {
    return '$year سے';
  }

  @override
  String get profileVehicle => 'گاڑی اور دستاویزات';

  @override
  String get requestPayout => 'آپ کمائیں گے';

  @override
  String requestSubtitle(String store) {
    return '$store سے پک اپ کریں';
  }

  @override
  String get requestSubtitleGeneric => 'آپ کے قریب ایک ڈیلیوری';

  @override
  String get requestTitle => 'نئی ڈیلیوری درخواست';

  @override
  String get reviewCheckStatus => 'اسٹیٹس چیک کریں';

  @override
  String get reviewEta => 'عام طور پر 1 سے 2 کاروباری دنوں میں';

  @override
  String get reviewNotice => 'فیصلہ ہوتے ہی ہم آپ کو مطلع کریں گے۔';

  @override
  String get reviewStatusLabel => 'منظوری کی حیثیت';

  @override
  String get reviewStepApproved => 'منظور — آن لائن جائیں';

  @override
  String get reviewStepApprovedSub => 'ڈیلیوری درخواستیں قبول کرنا شروع کریں';

  @override
  String get reviewStepDocumentsSub => 'اپ لوڈ اور محفوظ ہو گیا';

  @override
  String get reviewStepPending => 'زیر جائزہ';

  @override
  String get reviewStepPendingSub => 'ہماری ٹیم آپ کی دستاویزات چیک کر رہی ہے';

  @override
  String get reviewStepProfile => 'پروفائل اور گاڑی';

  @override
  String get reviewStepProfileSub => 'آپ کی تفصیلات مکمل ہیں';

  @override
  String get reviewStillPending =>
      'ابھی بھی زیر جائزہ ہے۔ مکمل ہوتے ہی ہم آپ کو مطلع کریں گے۔';

  @override
  String get reviewSubtitle =>
      'آپ کی درخواست ہماری ٹیم کے پاس ہے۔ منظوری ملتے ہی ہم آپ کو بتائیں گے۔';

  @override
  String get reviewTitle => 'درخواست زیر جائزہ';

  @override
  String routeDropTo(String name) {
    return 'ڈراپ · $name';
  }

  @override
  String get routeJobs => 'جابز';

  @override
  String get routeOpenNext => 'اگلے اسٹاپ پر جائیں';

  @override
  String routePickupAt(String name) {
    return 'پک اپ · $name';
  }

  @override
  String get routeTitle => 'آپ کا روٹ';

  @override
  String get signInChangeNumber => 'نمبر تبدیل کریں';

  @override
  String signInCodeSubtitle(String phone) {
    return '$phone پر بھیجا گیا 6 ہندسوں کا کوڈ درج کریں۔';
  }

  @override
  String get signInCodeTitle => 'کوڈ درج کریں';

  @override
  String get signInPhoneHint => 'فون نمبر';

  @override
  String get signInPhoneSubtitle =>
      'ہم آپ کو تصدیق کے لیے 6 ہندسوں کا کوڈ بھیجیں گے۔';

  @override
  String get signInPhoneTitle => 'اپنا فون نمبر درج کریں';

  @override
  String get signInResend => 'کوڈ دوبارہ بھیجیں';

  @override
  String get signInSendCode => 'کوڈ بھیجیں';

  @override
  String get signInVerify => 'تصدیق کریں';

  @override
  String get sourceCamera => 'تصویر لیں';

  @override
  String get sourceGallery => 'گیلری سے منتخب کریں';

  @override
  String get statCashHeld => 'موجود نقدی';

  @override
  String get statDeliveries => 'ڈیلیوریز';

  @override
  String get statDeliveriesToday => 'آج';

  @override
  String get statEarnedToday => 'آج کی کمائی';

  @override
  String get statThisWeek => 'اس ہفتے';

  @override
  String get tabActive => 'جاری';

  @override
  String get tabHistory => 'تاریخ';

  @override
  String get tabToday => 'آج';

  @override
  String get vehicleBicycle => 'سائیکل';

  @override
  String get vehicleBike => 'موٹر سائیکل';

  @override
  String get vehicleCar => 'گاڑی';

  @override
  String get vehicleSubtitle => 'آپ کس طرح ڈیلیور کریں گے؟';

  @override
  String get vehicleTitle => 'آپ کی گاڑی';

  @override
  String get vehicleType => 'گاڑی کی قسم';

  @override
  String get vehicleWalk => 'پیدل';

  @override
  String get onbBack => 'پیچھے';

  @override
  String get onbCancel => 'منسوخ کریں';

  @override
  String get onbSignOutTitle => 'سائن آؤٹ کریں؟';

  @override
  String get onbSignOutBody =>
      'آپ کی پیش رفت محفوظ ہے۔ جاری رکھنے کے لیے اسی نمبر سے دوبارہ سائن ان کریں۔';

  @override
  String onbStep(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get onbFillRequired =>
      'جاری رکھنے کے لیے اپنا نام، شہر اور ڈیلیوری ایریا شامل کریں۔';

  @override
  String get onbEmailInvalid => 'درست ای میل ایڈریس درج کریں۔';

  @override
  String get onbDateOfBirth => 'تاریخ پیدائش (اختیاری)';

  @override
  String get onbDateOfBirthHint => 'تاریخ منتخب کریں';

  @override
  String get onbVehicleModelHint => 'مثلاً 125cc موٹر سائیکل';

  @override
  String get onbVehicleFillRequired =>
      'جاری رکھنے کے لیے اپنی نمبر پلیٹ اور لائسنس نمبر شامل کریں۔';

  @override
  String onbCannotOpen(String url) {
    return '$url کھولا نہیں جا سکا';
  }

  @override
  String get zoneLabel => 'ڈیلیوری ایریا';

  @override
  String get zoneHint => 'اپنا ایریا منتخب کریں';

  @override
  String get zonePickerTitle => 'آپ کہاں ڈیلیور کریں گے؟';

  @override
  String get zonePickerSubtitle =>
      'آپ کو اس علاقے کے اسٹورز سے درخواستیں ملیں گی۔';

  @override
  String get zoneSearchHint => 'علاقے تلاش کریں';

  @override
  String get zoneEmpty =>
      'آپ کی مارکیٹ میں ابھی کوئی ڈیلیوری ایریا فعال نہیں۔ سپورٹ سے رابطہ کریں۔';

  @override
  String get zoneNoMatch => 'آپ کی تلاش سے کوئی علاقہ میل نہیں کھاتا۔';

  @override
  String get zoneLoadFailed => 'ڈیلیوری ایریاز لوڈ نہیں ہو سکے۔';

  @override
  String get zoneRequired => 'وہ ایریا منتخب کریں جہاں آپ ڈیلیور کریں گے۔';

  @override
  String get docStatusApproved => 'منظور شدہ';

  @override
  String get docStatusRejected => 'نئی تصویر درکار ہے';

  @override
  String docRejectedReason(String reason) {
    return 'مسترد: $reason';
  }

  @override
  String get docRejectedNoReason => 'مسترد۔ واضح تصویر اپ لوڈ کریں۔';

  @override
  String get docReplace => 'تبدیل کریں';

  @override
  String get docReupload => 'دوبارہ اپ لوڈ کریں';

  @override
  String docUploadingPercent(int percent) {
    return 'اپ لوڈ ہو رہا ہے $percent%';
  }

  @override
  String get docSaving => 'محفوظ ہو رہا ہے…';

  @override
  String get docContinue => 'کمائی کی ادائیگی کی طرف جاری رکھیں';

  @override
  String get docFixRejected =>
      'کچھ دستاویزات کو نئی تصویر درکار ہے۔ جاری رکھنے کے لیے انہیں تبدیل کریں۔';

  @override
  String get docManageTitle => 'آپ کی دستاویزات';

  @override
  String get docManageSubtitle =>
      'ہماری ٹیم نے جو دستاویز ٹھیک کرنے کو کہا، اسے تبدیل کریں۔';

  @override
  String get docReplaced => 'دستاویز اپ لوڈ ہو گئی۔ ہم جلد جائزہ لیں گے۔';

  @override
  String get payout2Title => 'کمائی کی ادائیگی';

  @override
  String get payout2FillRequired =>
      'جاری رکھنے کے لیے کمائی کی ادائیگی کی تمام تفصیلات بھریں۔';

  @override
  String get payout2BankHint => 'آپ کے بینک کا نام';

  @override
  String get payout2WalletHint => 'آپ کا موبائل والٹ فراہم کنندہ';

  @override
  String get payout2AccountHint => 'اکاؤنٹ نمبر یا آئی بین';

  @override
  String get payout2WalletNumberHint => 'والٹ سے منسلک نمبر';

  @override
  String payout2KeepSaved(String masked) {
    return 'محفوظ شدہ نمبر $masked رکھنے کے لیے خالی چھوڑیں۔';
  }

  @override
  String get payout2Saved => 'کمائی کی ادائیگی کی تفصیلات محفوظ ہو گئیں۔';

  @override
  String get payout2Reverify =>
      'تبدیل شدہ تفصیلات اگلی ادائیگی سے پہلے ہماری ٹیم دوبارہ تصدیق کرتی ہے۔';

  @override
  String get payout2PendingVerification => 'دوبارہ تصدیق زیر التوا';

  @override
  String get payout2Save => 'تبدیلیاں محفوظ کریں';

  @override
  String get payout2Change => 'ادائیگی کی تفصیلات تبدیل کریں';

  @override
  String get payout2AccountInvalid => 'درست اکاؤنٹ نمبر درج کریں۔';

  @override
  String get payout2NoChanges => 'محفوظ کرنے کے لیے کچھ نہیں۔';

  @override
  String get reviewAutoCheck => 'ہم خودکار طور پر اپ ڈیٹس چیک کرتے ہیں۔';

  @override
  String get reviewRejectedTitle => 'آپ کی درخواست میں تبدیلی درکار ہے';

  @override
  String get reviewRejectedSubtitle =>
      'نیچے دی گئی اشیاء ٹھیک کریں اور دوبارہ جمع کرائیں۔';

  @override
  String get reviewRejectedReason => 'ہماری ٹیم کا نوٹ';

  @override
  String get reviewFixApplication => 'میری درخواست ٹھیک کریں';

  @override
  String get reviewDocumentsToFix => 'تبدیل کرنے والی دستاویزات';

  @override
  String get reviewSuspendedTitle => 'اکاؤنٹ معطل';

  @override
  String get reviewSuspendedSubtitle =>
      'آپ ابھی ڈیلیوری نہیں لے سکتے۔ مزید جاننے کے لیے سپورٹ سے رابطہ کریں۔';

  @override
  String get reviewOpenApp => 'ایپ میں جاری رکھیں';

  @override
  String get reviewStepDocuments2 => 'دستاویزات اور کمائی کی ادائیگی';

  @override
  String get reviewApproved => 'آپ منظور ہو گئے۔ خوش آمدید!';

  @override
  String get reviewContactSupport => 'سپورٹ سے رابطہ کریں';

  @override
  String get signIn2Subtitle =>
      'کام شروع کریں، قریبی آرڈر اٹھائیں، اور ہر ڈیلیوری پر ادائیگی پائیں۔';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'جاری رکھ کر آپ $terms اور $privacy سے اتفاق کرتے ہیں۔';
  }

  @override
  String get signIn2TermsLink => 'رائیڈر کی شرائط';

  @override
  String get signIn2PrivacyLink => 'پرائیویسی پالیسی';

  @override
  String signIn2ResendIn(int seconds) {
    return '$seconds سیکنڈ میں دوبارہ بھیجیں';
  }

  @override
  String get signIn2CodeResent => 'ہم نے آپ کو نیا کوڈ بھیج دیا ہے۔';

  @override
  String signIn2PhoneDigits(int digits) {
    return '$digits ہندسوں کا فون نمبر درج کریں۔';
  }

  @override
  String get signIn2LoadFailedTitle => 'آپ سائن ان ہیں';

  @override
  String get signIn2LoadFailed =>
      'ہم آپ کا رائیڈر اکاؤنٹ لوڈ نہیں کر سکے۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get signIn2PhoneHintIntl => 'کنٹری کوڈ اور نمبر';

  @override
  String get profile2Payout => 'کمائی کی ادائیگی';

  @override
  String get profile2Personal => 'ذاتی تفصیلات';

  @override
  String get profile2EditTitle => 'ذاتی تفصیلات میں ترمیم کریں';

  @override
  String get profile2Saved => 'آپ کی تفصیلات اپ ڈیٹ ہو گئیں۔';

  @override
  String get profile2Save => 'محفوظ کریں';

  @override
  String get profile2VehicleViaSupport =>
      'اپنی گاڑی تبدیل کرنے کے لیے سپورٹ سے رابطہ کریں تاکہ ہم دوبارہ تصدیق کر سکیں۔';

  @override
  String get profile2ManageDocuments => 'دستاویزات کا انتظام کریں';

  @override
  String get profile2Legal => 'شرائط اور رازداری';

  @override
  String get profile2SignOutBody =>
      'اس فون پر آپ کو ڈیلیوری درخواستیں ملنا بند ہو جائیں گی۔';

  @override
  String get coreDocOther => 'دستاویز';

  @override
  String get coreVehicleOther => 'گاڑی';

  @override
  String coreDistanceKm(String value) {
    return '$value کلومیٹر';
  }

  @override
  String coreDistanceMi(String value) {
    return '$value میل';
  }

  @override
  String get coreLoadFailed =>
      'یہ لوڈ نہیں ہو سکا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get coreSessionExpired =>
      'آپ کا سیشن ختم ہو گیا۔ دوبارہ سائن ان کریں۔';

  @override
  String get authErrorBanned =>
      'یہ اکاؤنٹ استعمال نہیں کیا جا سکتا۔ مدد کے لیے سپورٹ سے رابطہ کریں۔';

  @override
  String appTitleBrand(String brand) {
    return '$brand رائیڈر';
  }

  @override
  String appSignInHeadline(String brand) {
    return '$brand کے ساتھ ڈیلیور کریں';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'نقدی اپنے $brand ہب میں لے جائیں یا اپنے ایریا مینیجر کی ہدایت کے مطابق منتقل کریں۔ ریکارڈ ہونے کے بعد، آپ کا بیلنس یہاں اپ ڈیٹ ہو جائے گا۔';
  }

  @override
  String appSplashFailed(String brand) {
    return 'ہم $brand تک نہیں پہنچ سکے۔ اپنا کنکشن چیک کریں۔';
  }

  @override
  String get locBannerDenied =>
      'اس ایپ کے لیے لوکیشن بند ہے، اس لیے کسٹمرز آپ کی ڈیلیوری فالو نہیں کر سکتے۔';

  @override
  String get locBannerDeniedForever =>
      'لوکیشن تک رسائی مسدود ہے۔ کسٹمرز کو آپ کی ڈیلیوری فالو کرنے دینے کے لیے سیٹنگز میں اسے آن کریں۔';

  @override
  String get locBannerServiceOff =>
      'لوکیشن سروسز بند ہیں۔ انہیں آن کریں تاکہ کسٹمرز آپ کی ڈیلیوری فالو کر سکیں۔';

  @override
  String get locAllow => 'اجازت دیں';

  @override
  String get locOpenSettings => 'سیٹنگز کھولیں';

  @override
  String get locTurnOn => 'آن کریں';

  @override
  String get locTrackingTitle => 'آپ کی لوکیشن شیئر ہو رہی ہے';

  @override
  String get locTrackingText =>
      'کسٹمر مکمل ہونے تک آپ کی ڈیلیوری فالو کر سکتا ہے۔';

  @override
  String get locTrackingChannel => 'لائیو ڈیلیوری ٹریکنگ';

  @override
  String get notifChannelJobs => 'ڈیلیوری درخواستیں';

  @override
  String get notifChannelJobsDesc => 'آپ کے قریب نئی ڈیلیوری درخواستیں';

  @override
  String get notifChannelUpdates => 'ڈیلیوری اور اکاؤنٹ اپ ڈیٹس';

  @override
  String get notifChannelUpdatesDesc =>
      'منسوخ شدہ ڈیلیوریز اور آپ کے اکاؤنٹ میں تبدیلیاں';

  @override
  String get notifJobCancelled => 'آپ کو تفویض کردہ ایک ڈیلیوری منسوخ ہو گئی۔';

  @override
  String get notifStatusChanged => 'آپ کے اکاؤنٹ کی حیثیت اپ ڈیٹ ہوئی۔';

  @override
  String get themeAppearance => 'ظاہری شکل';

  @override
  String get themeAppearanceSubtitle => 'منتخب کریں کہ ایپ کیسی نظر آئے۔';

  @override
  String get themeSystem => 'ڈیوائس کی سیٹنگ استعمال کریں';

  @override
  String get themeLight => 'لائٹ';

  @override
  String get themeDark => 'ڈارک';

  @override
  String cashEntryCollected(String number) {
    return 'وصول ہوئی · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'نقدی وصول ہوئی';

  @override
  String get cashEntryHubDeposit => 'ہب میں جمع کرائی گئی';

  @override
  String get cashEntryBankTransfer => 'بینک ٹرانسفر';

  @override
  String get cashEntryPayoutDeduction => 'آپ کی کمائی سے منہا کی گئی';

  @override
  String get cashEntrySettled => 'نقدی جمع کرائی گئی';

  @override
  String get cashLoadFailed => 'آپ کا نقدی بیلنس لوڈ نہیں ہو سکا۔';

  @override
  String get cashTotalCollected => 'وصول شدہ (ہمیشہ سے)';

  @override
  String get cashTotalHandedIn => 'جمع کرائی گئی (ہمیشہ سے)';

  @override
  String get chatButton => 'چیٹ';

  @override
  String get chatEmpty =>
      'ابھی تک کوئی پیغام نہیں۔ سلام کہیں یا راستے کے بارے میں پوچھیں۔';

  @override
  String get chatHint => 'کسٹمر کو پیغام بھیجیں';

  @override
  String get chatLoadFailed => 'چیٹ کھل نہیں سکی۔';

  @override
  String get chatSendFailed => 'پیغام نہیں بھیجا گیا۔ دوبارہ کوشش کریں۔';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جاری ڈیلیوریز',
      one: '1 جاری ڈیلیوری',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed => 'آج کی کمائی لوڈ نہیں ہو سکی۔';

  @override
  String get dashGoOffline => 'آف لائن جائیں';

  @override
  String get dashStayOnline => 'دستیاب رہیں';

  @override
  String get dashOfflineActiveTitle => 'ڈیلیوری کے دوران آف لائن جائیں؟';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کی ابھی $count ڈیلیوریز جاری ہیں۔',
      one: 'آپ کی ابھی ایک ڈیلیوری جاری ہے۔',
    );
    return '$_temp0 آپ کو نئی درخواستیں نہیں ملیں گی، لیکن آپ کو قبول کی گئی ڈیلیوری مکمل کرنی ہوگی۔';
  }

  @override
  String get dashOfflineEmpty =>
      'آپ آف لائن ہیں۔ ڈیلیوری درخواستیں دیکھنے اور قبول کرنے کے لیے آن لائن جائیں۔';

  @override
  String get dashOfflineStillDelivering =>
      'آپ آف لائن ہیں، لیکن آپ کی موجودہ ڈیلیوری اب بھی جاری ہے۔ اسے معمول کے مطابق مکمل کریں۔';

  @override
  String get dashProfileFailed =>
      'آپ کا اکاؤنٹ لوڈ نہیں ہو سکا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get dashRequestsFailed => 'قریبی درخواستیں لوڈ نہیں ہو سکیں۔';

  @override
  String distanceKm(String value) {
    return '$value کلومیٹر';
  }

  @override
  String distanceMi(String value) {
    return '$value میل';
  }

  @override
  String get earnLoadFailed => 'آپ کی کمائی لوڈ نہیں ہو سکی۔';

  @override
  String get earnStale =>
      'تازہ نہیں ہو سکا — آپ کے آخری لوڈ شدہ نمبر دکھائے جا رہے ہیں۔';

  @override
  String get earnPaidOut => 'پہلے ہی ادا کر دیا گیا';

  @override
  String get earnYouOwe => 'آپ کے ذمے';

  @override
  String get earnNetNote =>
      'آپ کو واجب الادا = کمائی − آپ کے پاس موجود نقدی − جو پہلے ہی ادا ہو چکا۔ ادائیگیاں آپ کے پروفائل میں موجود اکاؤنٹ میں جاتی ہیں۔';

  @override
  String get earnYouOweNote =>
      'آپ کے پاس کمائی سے زیادہ نقدی موجود ہے۔ فرق پورا کرنے کے لیے نقدی جمع کرائیں۔';

  @override
  String get earnPayoutHistory => 'ادائیگی کی تاریخ';

  @override
  String get earnPayoutsTitle => 'ادائیگیاں';

  @override
  String get earnPayoutsEmpty =>
      'ابھی تک کوئی ادائیگی نہیں۔ بھیجے جانے کے بعد یہاں نظر آئیں گی۔';

  @override
  String get earnPayoutsFailed => 'آپ کی ادائیگیاں لوڈ نہیں ہو سکیں۔';

  @override
  String earnPayoutPeriod(String from, String to) {
    return '$from سے $to تک';
  }

  @override
  String get earnMethodBank => 'بینک ٹرانسفر';

  @override
  String get earnMethodWallet => 'موبائل والٹ';

  @override
  String get earnMethodCash => 'نقدی';

  @override
  String get earnMethodOther => 'ادائیگی';

  @override
  String get flowArrivedAtStore => 'میں اسٹور پر ہوں';

  @override
  String get flowStoreKnowsYoureHere => 'اسٹور کو معلوم ہے کہ آپ یہاں ہیں۔';

  @override
  String get flowBackToHome => 'ہوم پر واپس جائیں';

  @override
  String get flowCancelledTitle => 'یہ آرڈر منسوخ ہو گیا';

  @override
  String get flowCancelledBody =>
      'آپ کو یہ ڈیلیور کرنے کی ضرورت نہیں۔ اگر آپ پہلے ہی اسے اٹھا چکے ہیں، تو اسے اسٹور کو واپس کریں یا سپورٹ کی ہدایات پر عمل کریں۔';

  @override
  String flowCancelledToast(String number) {
    return 'آرڈر $number منسوخ ہو گیا۔';
  }

  @override
  String get flowCollectCashLabel => 'ڈیلیوری پر نقدی وصول کریں';

  @override
  String get flowDeliverToLabel => 'ڈیلیور کریں';

  @override
  String get flowPickupFromLabel => 'پک اپ کریں';

  @override
  String get flowDirections => 'راستہ';

  @override
  String get flowGaveUp =>
      'جاب واپس کر دی گئی۔ یہ دوسرے رائیڈرز کو پیش کی گئی ہے۔';

  @override
  String get flowGiveUp => 'جاب چھوڑ دیں';

  @override
  String get flowGiveUpTitle => 'یہ جاب چھوڑ دیں؟';

  @override
  String get flowGiveUpBody =>
      'آرڈر دوسرے رائیڈرز کو واپس چلا جاتا ہے۔ ایسا بار بار کرنا آپ کے اکاؤنٹ کو متاثر کر سکتا ہے۔';

  @override
  String get flowGiveUpConfirm => 'چھوڑ دیں';

  @override
  String get flowKeepJob => 'جاب رکھیں';

  @override
  String get flowProblem => 'مسئلہ ہے؟';

  @override
  String flowReadySince(String time) {
    return '$time سے پیک ہو کر تیار ہے۔';
  }

  @override
  String get flowRouteDistanceSum => 'سفر کی مجموعی مسافت';

  @override
  String get flowRouteOrderHint =>
      'تجویز کردہ ترتیب: پہلے سب کچھ اٹھائیں، پھر ڈیلیور کریں۔ فاصلے ہر سفر کے اپنے ہیں، مشترکہ روٹ کے نہیں۔';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اسٹاپس',
      one: '1 اسٹاپ',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'اسٹور';

  @override
  String get histCashCollected => 'نقدی وصول ہوئی';

  @override
  String histDeliveredAt(String time) {
    return '$time ڈیلیور ہوا';
  }

  @override
  String get histDeliveredOn => 'ڈیلیور ہوا';

  @override
  String get histDistance => 'فاصلہ';

  @override
  String get histDropoff => 'ڈراپ آف';

  @override
  String get histPickup => 'پک اپ';

  @override
  String get histPayment => 'ادائیگی';

  @override
  String get histNoneToday => 'آج تک کوئی ڈیلیوری مکمل نہیں ہوئی۔';

  @override
  String get issueTitle => 'مسئلہ کیا ہے؟';

  @override
  String get issueSubtitle =>
      'سپورٹ کو یہ فوراً مل جائے گا اور وہ آپ سے رابطہ کریں گے۔';

  @override
  String get issueCustomerUnreachable => 'کسٹمر تک رسائی نہیں ہو سکی';

  @override
  String get issueWrongAddress => 'غلط یا غیر واضح پتہ';

  @override
  String get issueStoreClosed => 'اسٹور بند ہے';

  @override
  String get issueNotReadyLong => 'طویل انتظار کے بعد بھی آرڈر تیار نہیں';

  @override
  String get issueVehicleProblem => 'میری گاڑی میں مسئلہ';

  @override
  String get issueOther => 'کچھ اور';

  @override
  String get issueNoteHint => 'تفصیلات شامل کریں (اختیاری)';

  @override
  String get issueNoteRequired => 'ہمیں بتائیں کیا ہوا';

  @override
  String get issueSend => 'سپورٹ کو بھیجیں';

  @override
  String get issueSent => 'رپورٹ ہو گئی۔ سپورٹ رابطہ کرے گی۔';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'منسوخ شدہ';

  @override
  String get jobCashCapReached =>
      'یہ کیش آرڈر لینے کے لیے آپ کے پاس نقدی کی حد سے زیادہ موجود ہے۔ پہلے نقدی جمع کرائیں۔';

  @override
  String get jobDetailsAfterAccept =>
      'قبول کرنے کے بعد کسٹمر کا نام، فون اور مکمل پتہ ظاہر ہوگا۔';

  @override
  String get jobDropArea => 'ڈراپ آف ایریا';

  @override
  String jobEtaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes منٹ',
      one: '1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String get jobLoadFailed =>
      'یہ لوڈ نہیں ہو سکا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get jobNoLongerAvailable => 'یہ درخواست اب دستیاب نہیں ہے۔';

  @override
  String get jobPayoutLabel => 'آپ کی ادائیگی';

  @override
  String get jobSecondsShort => 'سیکنڈ';

  @override
  String get jobShowMore => 'مزید دکھائیں';

  @override
  String get issueGiveUpTitle => 'آپ یہ جاب کیوں چھوڑ رہے ہیں؟';

  @override
  String get issueGiveUpSubtitle =>
      'آرڈر دوسرے رائیڈرز کو واپس چلا جاتا ہے اور دوبارہ آپ کو پیش نہیں کیا جائے گا۔';

  @override
  String get earnPendingPayout => 'ادائیگی راستے میں ہے';

  @override
  String get earnPayoutPending => 'زیر التوا';

  @override
  String get coreOnlineTitle => 'آپ آن لائن ہیں';

  @override
  String get coreOfflineTitle => 'آپ آف لائن ہیں';

  @override
  String get coreOfflineSubtitle => 'درخواستیں وصول کرنے کے لیے آن لائن جائیں';

  @override
  String get jobTakenByOther => 'کسی دوسرے رائیڈر نے یہ آرڈر لے لیا۔';

  @override
  String get jobOutOfArea => 'یہ آرڈر آپ کے ڈیلیوری زون سے باہر ہے۔';

  @override
  String get jobUnpaidAccept =>
      'اس آرڈر کی ادائیگی ابھی نہیں ہوئی۔ ادائیگی کی تصدیق ہوتے ہی یہ آپ کی فہرست میں واپس آ جائے گا۔';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'آپ کے پاس پہلے ہی $count فعال جابز موجود ہیں۔ نیا لینے سے پہلے ایک مکمل کریں۔',
      one:
          'آپ کے پاس پہلے ہی ایک فعال جاب موجود ہے۔ نیا لینے سے پہلے اسے مکمل کریں۔',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept =>
      'نئی درخواستیں قبول کرنے کے لیے آن لائن ہوں۔';

  @override
  String get jobRemovedTitle => 'سپورٹ نے یہ جاب آپ کی فہرست سے ہٹا دیا';

  @override
  String get jobRemovedBody =>
      'اسے پک اپ نہ کریں۔ اگر آپ کے پاس آرڈر پہلے سے ہے تو سپورٹ کی ہدایات پر عمل کریں۔';

  @override
  String jobRemovedToast(String number) {
    return 'آرڈر $number سپورٹ نے آپ کی فہرست سے ہٹا دیا۔';
  }

  @override
  String jobAssignedToast(String number) {
    return 'سپورٹ نے آپ کو آرڈر $number تفویض کیا۔';
  }

  @override
  String get podUnpaid =>
      'اس آرڈر کی ادائیگی کی تصدیق نہیں ہوئی۔ اسے حوالے نہ کریں: سپورٹ سے رابطہ کریں۔';

  @override
  String get podCashNotConfirmed =>
      'یہ ڈیلیوری مکمل کرنے سے پہلے تصدیق کریں کہ آپ نے نقدی وصول کر لی ہے۔';

  @override
  String get offlineTakenTitle => 'آپ کو آف لائن کر دیا گیا';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'ایپ نے $minutes منٹ تک چیک ان نہیں کیا (یہ بند تھی یا سگنل نہیں تھا)، اس لیے آپ کو درخواستیں ملنا بند ہو گئیں۔',
      one:
          'ایپ نے 1 منٹ تک چیک ان نہیں کیا، اس لیے آپ کو درخواستیں ملنا بند ہو گئیں۔',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'سپورٹ نے آپ کو آف لائن کر دیا۔ تیار ہونے پر دوبارہ آن لائن ہوں، یا سپورٹ سے رابطہ کریں۔';

  @override
  String get offlineGoOnlineAgain => 'آن لائن ہوں';

  @override
  String get offlineDismiss => 'رد کریں';

  @override
  String get profileChangedToast => 'آپ کی اکاؤنٹ تفصیلات اپ ڈیٹ کر دی گئیں۔';

  @override
  String get zoneChangedToast => 'آپ کا ڈیلیوری زون تبدیل کر دیا گیا۔';

  @override
  String get zoneChangeRejectedToast =>
      'آپ کی زون تبدیلی کی درخواست منظور نہیں ہوئی۔';

  @override
  String get readyTitle => 'آن لائن ہونے سے پہلے';

  @override
  String get readySubtitle => 'درخواستیں مس نہ کرنے کے لیے انہیں ٹھیک کریں۔';

  @override
  String get readyNotifTitle => 'اطلاعات';

  @override
  String get readyNotifBody =>
      'ایپ بند ہونے پر بھی نئی درخواستیں سننے کے لیے ضروری۔';

  @override
  String get readyLocationTitle => 'مقام';

  @override
  String get readyLocationBody =>
      'آپ کے قریب درخواستیں لینے اور کسٹمرز کے ساتھ اپنا سفر شیئر کرنے کے لیے ضروری۔';

  @override
  String get readyLocationServiceBody =>
      'آپ کے فون پر لوکیشن سروسز بند ہیں۔ انہیں آن کریں۔';

  @override
  String get readyBackgroundTitle => 'بیک گراؤنڈ میں مقام';

  @override
  String get readyBackgroundBody =>
      '\"ہمیشہ\" منتخب کریں تاکہ فون لاک ہونے پر بھی آپ آن لائن رہیں۔';

  @override
  String get readyBatteryTitle => 'بیٹری کی اصلاح';

  @override
  String get readyBatteryBody =>
      'ایپ کو بیک گراؤنڈ میں چلنے دیں تاکہ اسکرین بند ہونے پر بھی آپ آن لائن رہیں۔';

  @override
  String get readyRequired => 'لازمی';

  @override
  String get readyRecommended => 'تجویز کردہ';

  @override
  String get readyDone => 'مکمل';

  @override
  String get readyAllow => 'اجازت دیں';

  @override
  String get readyGoOnline => 'آن لائن ہوں';

  @override
  String get readyGoOnlineAnyway => 'بہرحال آن لائن ہوں';

  @override
  String get onlineServiceTitle => 'آپ آن لائن ہیں';

  @override
  String get onlineServiceText =>
      'ڈیلیوری درخواستوں کا انتظار ہے۔ روکنے کے لیے ایپ میں آف لائن ہوں۔';

  @override
  String get onlineServiceChannel => 'آن لائن حیثیت';

  @override
  String get navChooseTitle => 'ہدایات کس میں کھولیں';

  @override
  String get navGoogleMaps => 'Google Maps';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'Apple Maps';

  @override
  String get navRemember => 'میرا انتخاب یاد رکھیں';

  @override
  String get navNoApp => 'میپس ایپ نہیں کھل سکی۔';

  @override
  String get profileNavApp => 'نیویگیشن ایپ';

  @override
  String get profileNavAsk => 'ہر بار پوچھیں';

  @override
  String get flowStageAtCustomer => 'کسٹمر کے دروازے پر';

  @override
  String get flowActionHandOver => 'آرڈر حوالے کریں';

  @override
  String flowWaitingFor(String elapsed) {
    return 'کسٹمر کا انتظار · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'اگر کسٹمر نہ آئے تو آپ $minutes منٹ بعد آرڈر واپس کر سکتے ہیں۔',
      one: 'اگر کسٹمر نہ آئے تو آپ 1 منٹ بعد آرڈر واپس کر سکتے ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'آپ کافی دیر انتظار کر چکے۔ اگر کسٹمر اب بھی نہیں آیا تو آپ آرڈر واپس کر سکتے ہیں۔';

  @override
  String get flowCustomerToldArrived =>
      'کسٹمر کو بتا دیا گیا ہے کہ آپ دروازے پر ہیں۔';

  @override
  String get flowCouldntDeliver => 'ڈیلیور نہیں کر سکے';

  @override
  String get failedTitle => 'آپ ڈیلیور کیوں نہیں کر سکے؟';

  @override
  String get failedSubtitle =>
      'آرڈر اسٹور کو واپس چلا جاتا ہے۔ سپورٹ کو فوراً بتا دیا جاتا ہے۔';

  @override
  String get failedNoShow => 'کسٹمر وہاں نہیں ہے';

  @override
  String get failedUnreachable => 'کسٹمر تک رسائی نہیں ہو سکتی';

  @override
  String get failedRefused => 'کسٹمر نے آرڈر لینے سے انکار کیا';

  @override
  String get failedWrongAddress => 'پتہ نہیں مل رہا';

  @override
  String get failedUnsafe => 'ڈیلیور کرنا غیر محفوظ ہے';

  @override
  String failedAfterWait(String time) {
    return '$time پر دستیاب';
  }

  @override
  String get failedArriveFirst => 'پہلے \"ڈراپ آف پر پہنچ گئے\" پر تھپتھپائیں';

  @override
  String get failedSend => 'اسٹور کو واپس کریں';

  @override
  String get failedNoteHint => 'کیا ہوا؟ (اختیاری)';

  @override
  String get flowStageReturning => 'آرڈر اسٹور کو واپس لے جائیں';

  @override
  String flowReturningBody(String store) {
    return 'سپورٹ کو بتا دیا گیا ہے۔ آرڈر $store کو واپس کریں، پھر نیچے تصدیق کریں۔ سپورٹ آپ سے دوبارہ کوشش کرنے کو بھی کہہ سکتی ہے۔';
  }

  @override
  String get flowNoCashToCollect => 'اس آرڈر کے لیے کوئی نقدی وصول نہ کریں۔';

  @override
  String get flowActionReturned => 'میں نے اسے اسٹور کو واپس کر دیا ہے';

  @override
  String flowReturnedToast(String number) {
    return 'آرڈر $number اسٹور کو واپس کر دیا گیا۔';
  }

  @override
  String get flowReturnedTitle => 'اسٹور کو واپس کر دیا گیا';

  @override
  String get flowReturnedBody =>
      'یہ ڈیلیوری بند ہے۔ کسٹمر سے کچھ بھی وصول نہیں کیا گیا۔';

  @override
  String get flowRetryDelivery =>
      'سپورٹ نے آپ سے ڈیلیوری دوبارہ کوشش کرنے کو کہا ہے۔';

  @override
  String flowFailedReason(String reason) {
    return 'وجہ: $reason';
  }

  @override
  String get histReturnedBadge => 'واپس کر دیا گیا';

  @override
  String get histProofPhoto => 'ڈیلیوری کی تصویر';

  @override
  String get histAssignedAt => 'قبول شدہ';

  @override
  String get histPickedUpAt => 'پک اپ ہوا';

  @override
  String get histCancelledAt => 'منسوخ شدہ';

  @override
  String profileZonePending(String zone) {
    return '$zone میں منتقل ہونے کی منظوری کا انتظار۔';
  }

  @override
  String get profileZoneWithdraw => 'واپس لیں';

  @override
  String get profileZoneRequested =>
      'زون تبدیلی بھیج دی گئی۔ آپ کا زون تبدیل ہونے سے پہلے سپورٹ اس کا جائزہ لے گی۔';

  @override
  String get dashCashCapBanner =>
      'آپ اپنی نقدی کی حد تک پہنچ گئے ہیں۔ کیش آرڈرز دوبارہ لینے کے لیے نقدی جمع کرائیں۔';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'آپ کے پاس زیادہ سے زیادہ اجازت شدہ جابز ($count) موجود ہیں۔ نیا لینے کے لیے ایک مکمل کریں۔',
      one:
          'آپ کے پاس زیادہ سے زیادہ اجازت شدہ جاب موجود ہے۔ نیا لینے کے لیے اسے مکمل کریں۔',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'کچھ دیر سے ایپ کی طرف سے کوئی اطلاع نہیں ملی۔ آن لائن رہنے کے لیے نیچے کھینچ کر ریفریش کریں۔';

  @override
  String get accountDeleteTitle => 'اکاؤنٹ حذف کریں';

  @override
  String accountDeleteIntro(int days) {
    return 'تصدیق کرنے کے $days دن بعد آپ کا اکاؤنٹ حذف کر دیا جاتا ہے۔ اس دوران آپ سائن ان کر کے اسے منسوخ کر سکتے ہیں۔';
  }

  @override
  String get accountDeleteIntroNow =>
      'تصدیق کرنے کے فوراً بعد آپ کا اکاؤنٹ حذف کر دیا جاتا ہے۔';

  @override
  String get accountDeleteWhatGoes => 'ہم کیا حذف کرتے ہیں';

  @override
  String get accountDeleteWhatStays => 'ہم کیا رکھتے ہیں';

  @override
  String get accountDeleteBlockedTitle => 'پہلے یہ مکمل کریں';

  @override
  String get accountDeleteReasonLabel => 'آپ کیوں جا رہے ہیں؟ (اختیاری)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'تصدیق کے لیے $word ٹائپ کریں';
  }

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteButton => 'میرا اکاؤنٹ حذف کریں';

  @override
  String get accountDeleteCodeTitle => 'تصدیق کریں کہ یہ آپ ہیں';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'وہ 6 ہندسوں کا کوڈ درج کریں جو ہم نے $phone پر بھیجا ہے۔';
  }

  @override
  String get accountDeleteCodeButton => 'تصدیق کریں اور حذف کریں';

  @override
  String get accountDeletePendingTitle => 'حذف کرنے کا وقت طے ہو گیا';

  @override
  String accountDeletePendingBody(String date) {
    return 'آپ کا اکاؤنٹ $date کو حذف کر دیا جائے گا۔ تب تک آپ اپنا ارادہ بدل سکتے ہیں۔';
  }

  @override
  String get accountDeleteCancelButton => 'حذف کرنا منسوخ کریں';

  @override
  String get accountDeleteCancelled =>
      'حذف کرنا منسوخ کر دیا گیا۔ آپ کا اکاؤنٹ فعال رہے گا۔';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'آپ کا اکاؤنٹ $date کو حذف کر دیا جائے گا۔ منسوخ کرنے کے لیے اس سے پہلے سائن ان کریں۔';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'دوبارہ سائن ان کر کے تصدیق کریں کہ یہ آپ ہیں۔';

  @override
  String get accountDeletePromptTitle =>
      'آپ کا اکاؤنٹ حذف کرنے کے لیے شیڈول ہے';

  @override
  String accountDeletePromptBody(String date) {
    return 'یہ $date کو حذف کر دیا جائے گا۔ کیا آپ اسے رکھنا چاہتے ہیں؟';
  }

  @override
  String get accountDeleteKeepButton => 'میرا اکاؤنٹ رکھیں';

  @override
  String get accountDeleteContinueButton => 'حذف کرنے کے ساتھ جاری رکھیں';

  @override
  String get accountDeleteLoadFailed =>
      'آپ کی اکاؤنٹ تفصیلات لوڈ نہیں ہو سکیں۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get accountDeleteWalletTitle => 'والٹ';

  @override
  String get pushPrimerTitle => 'ڈیلیوری جابز مس نہ کریں';

  @override
  String get pushPrimerBody =>
      'اطلاعات آن کریں تاکہ ایپ بیک گراؤنڈ میں ہونے پر بھی نئی ڈیلیوری جابز اور اپ ڈیٹس آپ تک پہنچیں۔';

  @override
  String get pushPrimerAllow => 'اطلاعات آن کریں';

  @override
  String get pushPrimerLater => 'ابھی نہیں';

  @override
  String get commonRetry => 'دوبارہ کوشش کریں';

  @override
  String get profileDeleteAccount => 'اکاؤنٹ حذف کریں';

  @override
  String get accountDeleteWalletConsent =>
      'میں متفق ہوں کہ یہ بیلنس ختم ہو جائے گا';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'آپ کے اکاؤنٹ میں ابھی بھی $amount موجود ہیں۔ اسے حذف کرنے سے یہ رقم ختم ہو جائے گی اور بعد میں اس کی ادائیگی ممکن نہیں ہوگی۔';
  }

  @override
  String get parcelBadge => 'پارسل';

  @override
  String get parcelRequestTitle => 'نئی پارسل درخواست';

  @override
  String get parcelSenderFallback => 'بھیجنے والا';

  @override
  String get parcelActionHeadToPickup => 'پک اپ کی طرف روانہ ہوں';

  @override
  String get parcelStageToPickup => 'بھیجنے والے سے پارسل وصول کریں';

  @override
  String get parcelStageReturning => 'پارسل بھیجنے والے کو واپس لے جائیں';

  @override
  String get parcelActionReturned => 'پک اپ پتے پر واپس پہنچ گئے';

  @override
  String get parcelCashAtPickup => 'بھیجنے والا پک اپ پر نقد ادا کرتا ہے';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'بھیجنے والے سے $amount وصول کریں';
  }

  @override
  String get parcelCollectCashBody =>
      'بھیجنے والا اس پارسل کی ادائیگی نقد میں کرتا ہے۔ جانے سے پہلے تصدیق کریں کہ آپ کے پاس رقم موجود ہے۔';

  @override
  String get parcelCollectCashConfirm => 'میرے پاس نقدی ہے';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غیر پڑھے پیغامات',
      one: '1 غیر پڑھا پیغام',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'میری سپورٹ درخواستیں';

  @override
  String get supportNewTicket => 'نئی درخواست';

  @override
  String get supportTicketsEmptyBody =>
      'ابھی تک کوئی سپورٹ درخواست نہیں۔ ہم سے کسی ڈیلیوری، اپنی آمدنی یا اپنے اکاؤنٹ کے بارے میں پوچھیں — ہم یہیں جواب دیتے ہیں۔';

  @override
  String get supportLoadFailed =>
      'ہم یہ لوڈ نہیں کر سکے۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get supportNewTitle => 'سپورٹ سے رابطہ کریں';

  @override
  String get supportWhatAbout => 'یہ کس بارے میں ہے؟';

  @override
  String supportAboutJob(String number) {
    return 'جاب $number کے بارے میں';
  }

  @override
  String get supportMessageLabel => 'مسئلہ بیان کریں';

  @override
  String get supportMessageHint =>
      'ہمیں بتائیں کیا ہوا۔ تصاویر مددگار ثابت ہوتی ہیں۔';

  @override
  String get supportAddPhoto => 'تصویر شامل کریں';

  @override
  String get supportRemovePhoto => 'تصویر ہٹائیں';

  @override
  String get supportSend => 'بھیجیں';

  @override
  String get supportSendRequest => 'درخواست بھیجیں';

  @override
  String get supportMessageTooShort =>
      'براہ کرم تھوڑا مزید لکھیں تاکہ ہم مدد کر سکیں۔';

  @override
  String get supportChooseCategory =>
      'منتخب کریں کہ آپ کی درخواست کس بارے میں ہے۔';

  @override
  String get supportSendFailed => 'ہم وہ بھیج نہیں سکے۔ دوبارہ کوشش کریں۔';

  @override
  String get supportReplyHint => 'جواب لکھیں…';

  @override
  String get supportClose => 'بند کریں';

  @override
  String get supportReopen => 'دوبارہ کھولیں';

  @override
  String get supportClosedNote =>
      'یہ درخواست بند ہے۔ اگر آپ کو اب بھی مدد چاہیے تو اسے دوبارہ کھولیں۔';

  @override
  String get supportYou => 'آپ';

  @override
  String get supportAgent => 'سپورٹ';

  @override
  String get supportStatusOpen => 'سپورٹ کا انتظار';

  @override
  String get supportStatusPending => 'سپورٹ نے جواب دیا';

  @override
  String get supportStatusResolved => 'حل شدہ';

  @override
  String get supportStatusClosed => 'بند';

  @override
  String get offerActionAccept => 'قبول کریں';

  @override
  String get offerActionDecline => 'مسترد کریں';

  @override
  String get offerExpiredToast => 'اس درخواست کی میعاد ختم ہو گئی ہے۔';

  @override
  String get watchdogTitle => 'آپ اب بھی آن لائن ہیں';

  @override
  String get watchdogBody =>
      'ایپ بند ہو گئی تھی، اس لیے نئی جابز آپ تک نہیں پہنچ سکتیں۔ جابز ملتے رہنے کے لیے تھپتھپائیں۔';

  @override
  String get watchdogChannel => 'آن لائن حیثیت';

  @override
  String get readyBatteryStrongBody =>
      'اس کے بغیر، آپ کا فون اسکرین بند ہونے پر ایپ بند کر سکتا ہے: آپ کو جابز ملنا بند ہو جائیں گی اور آپ کو آف لائن کیا جا سکتا ہے۔';

  @override
  String get readyJobAlertsTitle => 'جاب الرٹ کی آواز';

  @override
  String get readyJobAlertsMutedBody =>
      'جاب الرٹس خاموش پر سیٹ ہیں۔ نئی درخواستیں سننے کے لیے ان کی آواز دوبارہ آن کریں۔';

  @override
  String get readyJobAlertsBlockedBody =>
      'جاب الرٹس بند ہیں۔ انہیں آن کریں ورنہ آپ کو نئی درخواستوں کا پتہ نہیں چلے گا۔';

  @override
  String get readyFullScreenTitle => 'لاک فون پر درخواستیں';

  @override
  String get readyFullScreenBody =>
      'فل اسکرین الرٹس کی اجازت دیں تاکہ فون لاک ہونے پر بھی نئی درخواست کھلے۔';

  @override
  String get readyStronglyRecommended => 'سختی سے تجویز کردہ';

  @override
  String get dashBatteryRisk =>
      'بیٹری سیونگ آپ کے آن لائن ہونے کے دوران ایپ بند کر سکتی ہے، جس سے آپ کی جابز چھوٹ سکتی ہیں۔';

  @override
  String get dashBatteryFix => 'ٹھیک کریں';

  @override
  String get declineOfferTitle => 'کیا اس جاب کو چھوڑنا چاہتے ہیں؟';

  @override
  String get declineOfferBody =>
      'ابھی اسے چھوڑ دیں اور اگر کوئی اسے نہ لے تو یہ چند منٹوں میں واپس آ سکتی ہے۔ اسے مسترد کریں اور آپ اسے دوبارہ نہیں دیکھیں گے۔';

  @override
  String get declineOfferSkip => 'ابھی چھوڑیں';

  @override
  String get declineOfferNever => 'مسترد کریں';

  @override
  String get errArriveFirst =>
      'پہلے پتے پر \"میں پہنچ گیا\" پر تھپتھپائیں، پھر کسٹمر کا انتظار کریں۔';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہار ماننے سے پہلے کسٹمر کے لیے مزید $count منٹ انتظار کریں۔',
      one: 'ہار ماننے سے پہلے کسٹمر کے لیے مزید 1 منٹ انتظار کریں۔',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'یہ جاب پہلے ہی مکمل یا منسوخ ہو چکی ہے۔';

  @override
  String get errReturnNotAllowed =>
      'صرف وہ جاب واپس لی جا سکتی ہے جس کی ڈیلیوری ناکام ہوئی ہو۔';

  @override
  String get errUnassignNotAllowed =>
      'آپ جاب صرف اسے پک اپ کرنے سے پہلے واپس دے سکتے ہیں۔';

  @override
  String get errZoneRequired => 'وہ زون منتخب کریں جس میں آپ کام کرتے ہیں۔';

  @override
  String get issueTicketTitle => 'مسئلے کی اطلاع دی گئی';

  @override
  String get issueTicketBody =>
      'سپورٹ ایک ہیلپ درخواست میں جواب دے گی۔ جواب ملنے پر آپ کو اطلاع ملے گی۔';

  @override
  String get issueTicketLater => 'بعد میں';

  @override
  String get issueTicketView => 'درخواست دیکھیں';

  @override
  String get onbMoreOptions => 'مزید اختیارات';

  @override
  String get inboxTitle => 'اطلاعات';

  @override
  String get inboxMarkAllRead => 'سب کو پڑھا ہوا نشان زد کریں';

  @override
  String get inboxEmpty =>
      'ادائیگیاں، نقدی تصفیے، دستاویز کے جائزے اور سپورٹ کے جوابات یہاں دکھائی دیتے ہیں۔';

  @override
  String inboxUnreadCount(int count) {
    return '$count نئے';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جوابات',
      one: '1 جواب',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'اس دوران یہ جاب تبدیل ہو گئی۔ یہ ہے اس کی موجودہ صورتحال۔';

  @override
  String get loadErrorOfflineTitle => 'آپ آف لائن ہیں';

  @override
  String get loadErrorOfflineBody =>
      'اپنا انٹرنیٹ کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get loadErrorFailedTitle => 'کچھ غلط ہو گیا';

  @override
  String get loadErrorFailedBody =>
      'ہم اسے لوڈ نہیں کر سکے۔ تھوڑی دیر بعد دوبارہ کوشش کریں۔';

  @override
  String get loadErrorInlineTitle => 'لوڈ نہیں ہو سکا';

  @override
  String get loadErrorInlineOfflineBody => 'اپنا کنکشن چیک کریں۔';

  @override
  String get loadErrorInlineFailedBody => 'دوبارہ کوشش کریں۔';

  @override
  String get loadErrorMore => 'مزید لوڈ نہیں ہو سکا';

  @override
  String get loadErrorRetry => 'دوبارہ کوشش';

  @override
  String get loadErrorTryAgain => 'دوبارہ کوشش کریں';
}
