// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get actionAccept => 'قبول';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionContinue => 'متابعة';

  @override
  String get actionContinueDelivery => 'متابعة التوصيل';

  @override
  String get actionDecline => 'رفض';

  @override
  String get actionDone => 'تم';

  @override
  String get actionGotIt => 'حسنًا';

  @override
  String get actionRetry => 'حاول مرة أخرى';

  @override
  String get actionSignOut => 'تسجيل الخروج';

  @override
  String get actionUpload => 'رفع';

  @override
  String get actionViewRequest => 'عرض الطلب';

  @override
  String get appTitle => 'رابيد مارت للمندوبين';

  @override
  String applicationRejected(String reason) {
    return 'طلبك يحتاج إلى تعديل: $reason';
  }

  @override
  String get authErrorCodeExpired =>
      'انتهت صلاحية هذا الرمز. أرسل رمزًا جديدًا.';

  @override
  String get authErrorGeneric => 'تعذر تسجيل دخولك. حاول مرة أخرى.';

  @override
  String get authErrorInvalidPhone => 'أدخل رقم هاتف صحيحًا.';

  @override
  String get authErrorTooMany =>
      'محاولات كثيرة. انتظر بضع دقائق وحاول مرة أخرى.';

  @override
  String get authErrorWrongAccount =>
      'هذا الرقم مسجل كعميل أو متجر. استخدم رقمًا آخر للعمل كمندوب.';

  @override
  String get authErrorWrongCode =>
      'الرمز غير صحيح. تحقق من الرسالة وحاول مرة أخرى.';

  @override
  String badgeCollect(String amount) {
    return 'تحصيل $amount';
  }

  @override
  String get badgeDelivered => 'تم التوصيل';

  @override
  String get badgeOnTheWay => 'في الطريق';

  @override
  String get badgePrepaid => 'مدفوع مسبقًا';

  @override
  String get cashActivity => 'آخر الحركات النقدية';

  @override
  String get cashEmpty =>
      'لم تحصّل أي نقود بعد. تظهر هنا طلبات الدفع عند الاستلام.';

  @override
  String get cashHolding => 'النقود التي بحوزتك';

  @override
  String get cashHowToSettle => 'كيف تسلّم النقود';

  @override
  String cashLimit(String limit) {
    return 'سلّم النقود قبل أن تصل إلى $limit';
  }

  @override
  String get cashOverLimit =>
      'تجاوزت الحد المسموح للنقود. سلّم النقود قبل قبول طلبات نقدية أخرى.';

  @override
  String cashSupportPhone(String phone) {
    return 'لديك سؤال؟ اتصل على $phone';
  }

  @override
  String get cashTitle => 'النقود بحوزتك';

  @override
  String get customerFallback => 'العميل';

  @override
  String get dashboardActive => 'توصيل جارٍ';

  @override
  String get dashboardAvailable => 'طلبات بالقرب منك';

  @override
  String get dashboardGreeting => 'مرحبًا بعودتك';

  @override
  String get dashboardNoRequests =>
      'لا توجد طلبات قريبة الآن. سنبلغك عند وصول طلب.';

  @override
  String get dashboardRoute => 'المسار';

  @override
  String get dashboardSuspended =>
      'حسابك موقوف ولا يمكنك قبول توصيلات جديدة. تواصل مع الدعم لحل المشكلة.';

  @override
  String get deliveriesNoActive => 'لا توجد توصيلات جارية.';

  @override
  String get deliveriesNone => 'لا توجد توصيلات بعد.';

  @override
  String get docDrivingLicense => 'رخصة القيادة';

  @override
  String get docHintLicense => 'رخصة سارية لمركبتك';

  @override
  String get docHintNationalId => 'الوجه الأمامي مع ظهور جميع الأطراف';

  @override
  String get docHintPhoto => 'صورة واضحة لوجهك دون نظارات شمسية';

  @override
  String get docHintRegistration => 'استمارة المركبة بنفس رقم اللوحة';

  @override
  String get docNationalId => 'الهوية الوطنية';

  @override
  String get docProfilePhoto => 'صورة شخصية';

  @override
  String get docStatusReview => 'قيد المراجعة';

  @override
  String get docVehicleRegistration => 'استمارة المركبة';

  @override
  String get documentMissing => 'غير مرفوع';

  @override
  String get documentUploaded => 'تم الرفع';

  @override
  String get documentsChooseSource => 'أضف صورة';

  @override
  String get documentsIncomplete => 'ارفع جميع المستندات المطلوبة للمتابعة.';

  @override
  String get documentsPrivacy =>
      'تُستخدم مستنداتك للتحقق منك فقط ولا تُعرض على العملاء.';

  @override
  String get documentsSubtitle =>
      'يتم التحقق من كل مندوب قبل بدء العمل. الصور الواضحة تُعتمد أسرع.';

  @override
  String get documentsTitle => 'تحقق من هويتك';

  @override
  String get earningsAllTime => 'الأرباح (الإجمالي)';

  @override
  String get earningsCashHeld => 'النقود بحوزتك';

  @override
  String get earningsNet => 'المستحق لك';

  @override
  String get earningsPerDelivery => 'لكل توصيلة';

  @override
  String get earningsPeriodTotal => 'الأرباح';

  @override
  String get earningsReconciliation => 'الرصيد';

  @override
  String get errorGeneric => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get errorOffline => 'لا يوجد اتصال. تحقق من الإنترنت وحاول مرة أخرى.';

  @override
  String get fieldAccountHolder => 'اسم صاحب الحساب';

  @override
  String get fieldAccountNumber => 'رقم الحساب أو الآيبان';

  @override
  String get fieldBankName => 'البنك';

  @override
  String get fieldCity => 'المدينة';

  @override
  String get fieldEmailOptional => 'البريد الإلكتروني (اختياري)';

  @override
  String get fieldFullName => 'الاسم الكامل';

  @override
  String get fieldLicense => 'رقم رخصة القيادة';

  @override
  String get fieldPhone => 'الهاتف';

  @override
  String get fieldPlate => 'رقم اللوحة';

  @override
  String get fieldVehicleColor => 'اللون (اختياري)';

  @override
  String get fieldVehicleModel => 'النوع والطراز (اختياري)';

  @override
  String get fieldWalletName => 'المحفظة';

  @override
  String get fieldWalletNumber => 'رقم المحفظة';

  @override
  String get flowActionArrived => 'وصلت إلى العميل';

  @override
  String get flowActionHeadToStore => 'التوجه إلى المتجر';

  @override
  String get flowActionPickedUp => 'استلمت الطلب';

  @override
  String get flowActionStartTrip => 'بدء الرحلة إلى العميل';

  @override
  String get flowCall => 'اتصال';

  @override
  String get flowItems => 'المنتجات';

  @override
  String get flowNoLocation =>
      'لا يوجد موقع لهذه المحطة. اتصل لمعرفة الاتجاهات.';

  @override
  String get flowNoPhone => 'لا يوجد رقم هاتف لهذه المحطة.';

  @override
  String get flowStageAssigned => 'مهمة جديدة — توجه إلى المتجر';

  @override
  String get flowStagePickedUp => 'تم استلام الطلب';

  @override
  String get flowStageToCustomer => 'في الطريق إلى العميل';

  @override
  String get flowStageToStore => 'استلم الطلب';

  @override
  String get flowStoreNotReady =>
      'لم يجهّز المتجر الطلب بعد. انتظر قليلًا وحاول مرة أخرى.';

  @override
  String get flowStorePreparing => 'ما زال المتجر يجهّز الطلب.';

  @override
  String get flowStoreReady => 'الطلب جاهز للاستلام.';

  @override
  String get helpCall => 'الاتصال بالدعم';

  @override
  String get helpEmail => 'البريد الإلكتروني';

  @override
  String get helpNoContact => 'لم تُضف بيانات الدعم بعد. اسأل مدير منطقتك.';

  @override
  String get helpPhone => 'الهاتف';

  @override
  String get helpSendEmail => 'إرسال بريد إلكتروني';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج',
      many: '$count منتجًا',
      few: '$count منتجات',
      two: 'منتجان',
      one: 'منتج واحد',
      zero: 'لا منتجات',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'تم تحديث اللغة';

  @override
  String get languageSubtitle => 'اختر اللغة التي تريد استخدامها في التطبيق.';

  @override
  String get navDeliveries => 'التوصيلات';

  @override
  String get navEarnings => 'الأرباح';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navProfile => 'حسابي';

  @override
  String get onlineSubtitle => 'تستقبل الطلبات القريبة';

  @override
  String get payoutBank => 'حساب بنكي';

  @override
  String get payoutMobileWallet => 'محفظة إلكترونية';

  @override
  String get payoutPrivacy =>
      'أرقام الحسابات مشفّرة وتُستخدم لتحويل أرباحك فقط.';

  @override
  String get payoutSubmit => 'إرسال للمراجعة';

  @override
  String get payoutSubtitle => 'أين نرسل أرباحك؟';

  @override
  String get periodMonth => 'الشهر';

  @override
  String get periodWeek => 'الأسبوع';

  @override
  String get personalSubtitle => 'هكذا سيتعرف عليك المتجر والعميل.';

  @override
  String get personalTitle => 'بياناتك';

  @override
  String podCashConfirmed(String amount) {
    return 'تم تحصيل $amount';
  }

  @override
  String get podCollectCashHint => 'حصّل المبلغ كاملًا قبل تسليم الطلب.';

  @override
  String get podComplete => 'إتمام التوصيل';

  @override
  String podCompleted(String amount) {
    return 'تم التوصيل · ربحت $amount';
  }

  @override
  String podConfirmCash(String amount) {
    return 'حصّلت $amount';
  }

  @override
  String get podConfirmCashFirst => 'أكّد أولًا أنك حصّلت النقود.';

  @override
  String get podPhotoHint => 'اختياري — يفيد عند وجود استفسار لاحقًا';

  @override
  String get podPhotoLabel => 'إثبات التوصيل';

  @override
  String get podPhotoTitle => 'التقط صورة عند الباب';

  @override
  String get podRetake => 'إعادة التقاط الصورة';

  @override
  String get podTitle => 'تأكيد التوصيل';

  @override
  String get profileAppSection => 'التطبيق';

  @override
  String get profileApproved => 'مندوب معتمد';

  @override
  String get profileArea => 'المنطقة';

  @override
  String get profileHelp => 'المساعدة والدعم';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get profileRating => 'التقييم';

  @override
  String get profileRiderSection => 'المندوب';

  @override
  String profileSince(String year) {
    return 'منذ $year';
  }

  @override
  String get profileVehicle => 'المركبة والمستندات';

  @override
  String get requestPayout => 'ستربح';

  @override
  String requestSubtitle(String store) {
    return 'الاستلام من $store';
  }

  @override
  String get requestSubtitleGeneric => 'توصيل بالقرب منك';

  @override
  String get requestTitle => 'طلب توصيل جديد';

  @override
  String get reviewCheckStatus => 'تحقق من الحالة';

  @override
  String get reviewEta => 'عادةً خلال يوم إلى يومي عمل';

  @override
  String get reviewNotice => 'سنبلغك فور صدور القرار.';

  @override
  String get reviewStatusLabel => 'حالة الاعتماد';

  @override
  String get reviewStepApproved => 'الاعتماد — ابدأ العمل';

  @override
  String get reviewStepApprovedSub => 'ابدأ بقبول طلبات التوصيل';

  @override
  String get reviewStepDocumentsSub => 'تم الرفع والحفظ';

  @override
  String get reviewStepPending => 'قيد المراجعة';

  @override
  String get reviewStepPendingSub => 'يراجع فريقنا مستنداتك';

  @override
  String get reviewStepProfile => 'الملف والمركبة';

  @override
  String get reviewStepProfileSub => 'بياناتك مكتملة';

  @override
  String get reviewStillPending =>
      'ما زال الطلب قيد المراجعة. سنبلغك عند الانتهاء.';

  @override
  String get reviewSubtitle => 'طلبك لدى فريقنا. سنبلغك فور اعتمادك.';

  @override
  String get reviewTitle => 'الطلب قيد المراجعة';

  @override
  String routeDropTo(String name) {
    return 'التسليم · $name';
  }

  @override
  String get routeJobs => 'المهام';

  @override
  String get routeOpenNext => 'الذهاب إلى المحطة التالية';

  @override
  String routePickupAt(String name) {
    return 'الاستلام · $name';
  }

  @override
  String get routeTitle => 'مسارك';

  @override
  String get signInChangeNumber => 'تغيير الرقم';

  @override
  String signInCodeSubtitle(String phone) {
    return 'أدخل الرمز المكوّن من 6 أرقام المرسل إلى $phone.';
  }

  @override
  String get signInCodeTitle => 'أدخل الرمز';

  @override
  String get signInPhoneHint => 'رقم الهاتف';

  @override
  String get signInPhoneSubtitle => 'سنرسل لك رمزًا من 6 أرقام للتحقق.';

  @override
  String get signInPhoneTitle => 'أدخل رقم هاتفك';

  @override
  String get signInResend => 'إعادة إرسال الرمز';

  @override
  String get signInSendCode => 'إرسال الرمز';

  @override
  String get signInVerify => 'تحقق';

  @override
  String get sourceCamera => 'التقاط صورة';

  @override
  String get sourceGallery => 'اختيار من المعرض';

  @override
  String get statCashHeld => 'النقود بحوزتك';

  @override
  String get statDeliveries => 'التوصيلات';

  @override
  String get statDeliveriesToday => 'اليوم';

  @override
  String get statEarnedToday => 'أرباح اليوم';

  @override
  String get statThisWeek => 'هذا الأسبوع';

  @override
  String get tabActive => 'جارية';

  @override
  String get tabHistory => 'السجل';

  @override
  String get tabToday => 'اليوم';

  @override
  String get vehicleBicycle => 'دراجة هوائية';

  @override
  String get vehicleBike => 'دراجة نارية';

  @override
  String get vehicleCar => 'سيارة';

  @override
  String get vehicleSubtitle => 'كيف ستقوم بالتوصيل؟';

  @override
  String get vehicleTitle => 'مركبتك';

  @override
  String get vehicleType => 'نوع المركبة';

  @override
  String get vehicleWalk => 'سيرًا على الأقدام';

  @override
  String get onbBack => 'رجوع';

  @override
  String get onbCancel => 'إلغاء';

  @override
  String get onbSignOutTitle => 'تسجيل الخروج؟';

  @override
  String get onbSignOutBody =>
      'تم حفظ تقدمك. سجّل الدخول مجددًا بالرقم نفسه للمتابعة.';

  @override
  String onbStep(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get onbFillRequired => 'أضف اسمك ومدينتك ومنطقة التوصيل للمتابعة.';

  @override
  String get onbEmailInvalid => 'أدخل بريدًا إلكترونيًا صحيحًا.';

  @override
  String get onbDateOfBirth => 'تاريخ الميلاد (اختياري)';

  @override
  String get onbDateOfBirthHint => 'اختر التاريخ';

  @override
  String get onbVehicleModelHint => 'مثال: دراجة نارية 125 سي سي';

  @override
  String get onbVehicleFillRequired => 'أضف رقم اللوحة ورقم الرخصة للمتابعة.';

  @override
  String onbCannotOpen(String url) {
    return 'تعذر فتح $url';
  }

  @override
  String get zoneLabel => 'منطقة التوصيل';

  @override
  String get zoneHint => 'اختر منطقتك';

  @override
  String get zonePickerTitle => 'أين ستعمل في التوصيل؟';

  @override
  String get zonePickerSubtitle => 'ستصلك طلبات المتاجر في هذه المنطقة.';

  @override
  String get zoneSearchHint => 'ابحث عن منطقة';

  @override
  String get zoneEmpty =>
      'لا توجد مناطق توصيل متاحة في سوقك بعد. تواصل مع الدعم.';

  @override
  String get zoneNoMatch => 'لا توجد مناطق مطابقة لبحثك.';

  @override
  String get zoneLoadFailed => 'تعذر تحميل مناطق التوصيل.';

  @override
  String get zoneRequired => 'اختر المنطقة التي ستعمل فيها.';

  @override
  String get docStatusApproved => 'مقبول';

  @override
  String get docStatusRejected => 'يحتاج إلى صورة جديدة';

  @override
  String docRejectedReason(String reason) {
    return 'مرفوض: $reason';
  }

  @override
  String get docRejectedNoReason => 'مرفوض. ارفع صورة أوضح.';

  @override
  String get docReplace => 'استبدال';

  @override
  String get docReupload => 'إعادة الرفع';

  @override
  String docUploadingPercent(int percent) {
    return 'جارٍ الرفع $percent٪';
  }

  @override
  String get docSaving => 'جارٍ الحفظ…';

  @override
  String get docContinue => 'المتابعة إلى استلام الأرباح';

  @override
  String get docFixRejected =>
      'بعض المستندات تحتاج إلى صورة جديدة. استبدلها للمتابعة.';

  @override
  String get docManageTitle => 'مستنداتك';

  @override
  String get docManageSubtitle => 'استبدل أي مستند طلب فريقنا تصحيحه.';

  @override
  String get docReplaced => 'تم رفع المستند. سنراجعه قريبًا.';

  @override
  String get payout2Title => 'استلام الأرباح';

  @override
  String get payout2FillRequired => 'أكمل جميع بيانات استلام الأرباح للمتابعة.';

  @override
  String get payout2BankHint => 'اسم البنك';

  @override
  String get payout2WalletHint => 'مزوّد المحفظة الإلكترونية';

  @override
  String get payout2AccountHint => 'رقم الحساب أو الآيبان';

  @override
  String get payout2WalletNumberHint => 'الرقم المرتبط بالمحفظة';

  @override
  String payout2KeepSaved(String masked) {
    return 'اتركه فارغًا للإبقاء على الرقم المحفوظ $masked.';
  }

  @override
  String get payout2Saved => 'تم حفظ بيانات استلام الأرباح.';

  @override
  String get payout2Reverify =>
      'يتحقق فريقنا من البيانات المعدّلة قبل تحويل أرباحك التالية.';

  @override
  String get payout2PendingVerification => 'بانتظار إعادة التحقق';

  @override
  String get payout2Save => 'حفظ التغييرات';

  @override
  String get payout2Change => 'تغيير بيانات الاستلام';

  @override
  String get payout2AccountInvalid => 'أدخل رقم حساب صحيحًا.';

  @override
  String get payout2NoChanges => 'لا توجد تغييرات للحفظ.';

  @override
  String get reviewAutoCheck => 'نتحقق من التحديثات تلقائيًا.';

  @override
  String get reviewRejectedTitle => 'طلبك يحتاج إلى تعديلات';

  @override
  String get reviewRejectedSubtitle => 'صحّح العناصر أدناه ثم أعد الإرسال.';

  @override
  String get reviewRejectedReason => 'ملاحظة من فريقنا';

  @override
  String get reviewFixApplication => 'تعديل طلبي';

  @override
  String get reviewDocumentsToFix => 'مستندات يجب استبدالها';

  @override
  String get reviewSuspendedTitle => 'الحساب موقوف';

  @override
  String get reviewSuspendedSubtitle =>
      'لا يمكنك استلام طلبات التوصيل حاليًا. تواصل مع الدعم لمعرفة المزيد.';

  @override
  String get reviewOpenApp => 'المتابعة إلى التطبيق';

  @override
  String get reviewStepDocuments2 => 'المستندات واستلام الأرباح';

  @override
  String get reviewApproved => 'تم اعتمادك. أهلًا بك!';

  @override
  String get reviewContactSupport => 'تواصل مع الدعم';

  @override
  String get signIn2Subtitle =>
      'ابدأ العمل، واستلم الطلبات القريبة، واحصل على أجرك عن كل توصيلة.';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'بالمتابعة فإنك توافق على $terms و$privacy.';
  }

  @override
  String get signIn2TermsLink => 'شروط المندوبين';

  @override
  String get signIn2PrivacyLink => 'سياسة الخصوصية';

  @override
  String signIn2ResendIn(int seconds) {
    return 'إعادة الإرسال بعد $seconds ث';
  }

  @override
  String get signIn2CodeResent => 'أرسلنا لك رمزًا جديدًا.';

  @override
  String signIn2PhoneDigits(int digits) {
    return 'أدخل رقم هاتف مكوّنًا من $digits أرقام.';
  }

  @override
  String get signIn2LoadFailedTitle => 'تم تسجيل دخولك';

  @override
  String get signIn2LoadFailed =>
      'تعذر تحميل حساب المندوب. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get signIn2PhoneHintIntl => 'رمز الدولة والرقم';

  @override
  String get profile2Payout => 'استلام الأرباح';

  @override
  String get profile2Personal => 'البيانات الشخصية';

  @override
  String get profile2EditTitle => 'تعديل البيانات الشخصية';

  @override
  String get profile2Saved => 'تم تحديث بياناتك.';

  @override
  String get profile2Save => 'حفظ';

  @override
  String get profile2VehicleViaSupport =>
      'لتغيير مركبتك تواصل مع الدعم لإعادة التحقق منها.';

  @override
  String get profile2ManageDocuments => 'إدارة المستندات';

  @override
  String get profile2Legal => 'الشروط والخصوصية';

  @override
  String get profile2SignOutBody =>
      'لن تصلك طلبات التوصيل على هذا الهاتف بعد الآن.';

  @override
  String get coreDocOther => 'مستند';

  @override
  String get coreVehicleOther => 'مركبة';

  @override
  String coreDistanceKm(String value) {
    return '$value كم';
  }

  @override
  String coreDistanceMi(String value) {
    return '$value ميل';
  }

  @override
  String get coreLoadFailed => 'تعذر التحميل. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get coreSessionExpired => 'انتهت جلستك. سجّل الدخول مرة أخرى.';

  @override
  String get authErrorBanned =>
      'لا يمكن استخدام هذا الحساب. تواصل مع الدعم للمساعدة.';

  @override
  String appTitleBrand(String brand) {
    return '$brand للمندوبين';
  }

  @override
  String appSignInHeadline(String brand) {
    return 'وصّل مع $brand';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'سلّم النقود في مركز $brand أو حوّلها حسب تعليمات مدير منطقتك. بعد تسجيلها يتحدّث رصيدك هنا.';
  }

  @override
  String appSplashFailed(String brand) {
    return 'تعذّر الوصول إلى $brand. تحقق من اتصالك بالإنترنت.';
  }

  @override
  String get locBannerDenied =>
      'الموقع غير مفعّل لهذا التطبيق، لذا لا يستطيع العميل متابعة التوصيل.';

  @override
  String get locBannerDeniedForever =>
      'الوصول إلى الموقع محظور. فعّله من الإعدادات ليتمكن العميل من متابعة التوصيل.';

  @override
  String get locBannerServiceOff =>
      'خدمات الموقع متوقفة. شغّلها ليتمكن العميل من متابعة التوصيل.';

  @override
  String get locAllow => 'السماح';

  @override
  String get locOpenSettings => 'فتح الإعدادات';

  @override
  String get locTurnOn => 'تشغيل';

  @override
  String get locTrackingTitle => 'تتم مشاركة موقعك';

  @override
  String get locTrackingText => 'يستطيع العميل متابعة التوصيل حتى اكتماله.';

  @override
  String get locTrackingChannel => 'التتبع المباشر للتوصيل';

  @override
  String get notifChannelJobs => 'طلبات التوصيل';

  @override
  String get notifChannelJobsDesc => 'طلبات التوصيل الجديدة القريبة منك';

  @override
  String get notifChannelUpdates => 'تحديثات التوصيل والحساب';

  @override
  String get notifChannelUpdatesDesc =>
      'التوصيلات الملغاة والتغييرات على حسابك';

  @override
  String get notifJobCancelled => 'أُلغي توصيل كان مسندًا إليك.';

  @override
  String get notifStatusChanged => 'تم تحديث حالة حسابك.';

  @override
  String get themeAppearance => 'المظهر';

  @override
  String get themeAppearanceSubtitle => 'اختر مظهر التطبيق.';

  @override
  String get themeSystem => 'حسب إعداد الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String cashEntryCollected(String number) {
    return 'تحصيل · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'تحصيل نقدي';

  @override
  String get cashEntryHubDeposit => 'تسليم في المركز';

  @override
  String get cashEntryBankTransfer => 'تحويل بنكي';

  @override
  String get cashEntryPayoutDeduction => 'خصم من أرباحك';

  @override
  String get cashEntrySettled => 'تسليم نقدي';

  @override
  String get cashLoadFailed => 'تعذّر تحميل رصيدك النقدي.';

  @override
  String get cashTotalCollected => 'المحصَّل (الإجمالي)';

  @override
  String get cashTotalHandedIn => 'المسلَّم (الإجمالي)';

  @override
  String get chatButton => 'مراسلة';

  @override
  String get chatEmpty =>
      'لا توجد رسائل بعد. ابدأ المحادثة أو اسأل عن الاتجاهات.';

  @override
  String get chatHint => 'اكتب رسالة للعميل';

  @override
  String get chatLoadFailed => 'تعذّر فتح المحادثة.';

  @override
  String get chatSendFailed => 'لم تُرسل الرسالة. حاول مرة أخرى.';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توصيلة جارية',
      many: '$count توصيلة جارية',
      few: '$count توصيلات جارية',
      two: 'توصيلتان جاريتان',
      one: 'توصيلة جارية واحدة',
      zero: 'لا توصيلات جارية',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed => 'تعذّر تحميل أرباح اليوم.';

  @override
  String get dashGoOffline => 'التحول إلى غير متاح';

  @override
  String get dashStayOnline => 'البقاء متاحًا';

  @override
  String get dashOfflineActiveTitle => 'التحول إلى غير متاح أثناء التوصيل؟';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count توصيلة جارية.',
      many: 'لديك $count توصيلة جارية.',
      few: 'لديك $count توصيلات جارية.',
      two: 'لديك توصيلتان جاريتان.',
      one: 'لديك توصيلة جارية.',
      zero: '',
    );
    return '$_temp0 لن تصلك طلبات جديدة، لكن عليك إكمال ما قبلته.';
  }

  @override
  String get dashOfflineEmpty =>
      'أنت غير متاح. فعّل حالة «متاح» لترى طلبات التوصيل وتقبلها.';

  @override
  String get dashOfflineStillDelivering =>
      'أنت غير متاح، لكن توصيلتك الحالية ما زالت جارية. أكملها كالمعتاد.';

  @override
  String get dashProfileFailed =>
      'تعذّر تحميل حسابك. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get dashRequestsFailed => 'تعذّر تحميل الطلبات القريبة.';

  @override
  String distanceKm(String value) {
    return '$value كم';
  }

  @override
  String distanceMi(String value) {
    return '$value ميل';
  }

  @override
  String get earnLoadFailed => 'تعذّر تحميل أرباحك.';

  @override
  String get earnStale => 'تعذّر التحديث — نعرض آخر أرقام محمَّلة.';

  @override
  String get earnPaidOut => 'أرباح مستلمة';

  @override
  String get earnYouOwe => 'مستحق عليك';

  @override
  String get earnNetNote =>
      'المستحق لك = الأرباح − النقود التي بحوزتك − ما استلمته من أرباح. تُحوَّل الأرباح إلى الحساب المسجل في ملفك.';

  @override
  String get earnYouOweNote =>
      'النقود التي بحوزتك أكثر من أرباحك. سلّم النقود لتسوية الفرق.';

  @override
  String get earnPayoutHistory => 'سجل استلام الأرباح';

  @override
  String get earnPayoutsTitle => 'استلام الأرباح';

  @override
  String get earnPayoutsEmpty =>
      'لا توجد عمليات استلام أرباح بعد. تظهر هنا بعد إرسالها.';

  @override
  String get earnPayoutsFailed => 'تعذّر تحميل عمليات استلام الأرباح.';

  @override
  String earnPayoutPeriod(String from, String to) {
    return 'عن الفترة $from – $to';
  }

  @override
  String get earnMethodBank => 'تحويل بنكي';

  @override
  String get earnMethodWallet => 'محفظة إلكترونية';

  @override
  String get earnMethodCash => 'نقدًا';

  @override
  String get earnMethodOther => 'استلام أرباح';

  @override
  String get flowArrivedAtStore => 'وصلت إلى المتجر';

  @override
  String get flowStoreKnowsYoureHere => 'المتجر يعلم بوصولك.';

  @override
  String get flowBackToHome => 'العودة إلى الرئيسية';

  @override
  String get flowCancelledTitle => 'أُلغي هذا الطلب';

  @override
  String get flowCancelledBody =>
      'لا داعي لتوصيله. إن كنت قد استلمته، أعده إلى المتجر أو اتبع تعليمات الدعم.';

  @override
  String flowCancelledToast(String number) {
    return 'أُلغي الطلب $number.';
  }

  @override
  String get flowCollectCashLabel => 'حصّل النقود عند التسليم';

  @override
  String get flowDeliverToLabel => 'التوصيل إلى';

  @override
  String get flowPickupFromLabel => 'الاستلام من';

  @override
  String get flowDirections => 'الاتجاهات';

  @override
  String get flowGaveUp => 'أُعيدت المهمة وعُرضت على مندوبين آخرين.';

  @override
  String get flowGiveUp => 'التخلي عن المهمة';

  @override
  String get flowGiveUpTitle => 'التخلي عن هذه المهمة؟';

  @override
  String get flowGiveUpBody =>
      'سيعود الطلب إلى المندوبين الآخرين. تكرار ذلك قد يؤثر على حسابك.';

  @override
  String get flowGiveUpConfirm => 'تخلَّ عنها';

  @override
  String get flowKeepJob => 'الاحتفاظ بالمهمة';

  @override
  String get flowProblem => 'مشكلة؟';

  @override
  String flowReadySince(String time) {
    return 'الطلب جاهز منذ $time.';
  }

  @override
  String get flowRouteDistanceSum => 'مجموع مسافات الرحلات';

  @override
  String get flowRouteOrderHint =>
      'ترتيب مقترح: استلم كل الطلبات ثم وصّلها. المسافات لكل رحلة على حدة وليست طول المسار الكامل.';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محطة',
      many: '$count محطة',
      few: '$count محطات',
      two: 'محطتان',
      one: 'محطة واحدة',
      zero: 'لا محطات',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'المتجر';

  @override
  String get histCashCollected => 'النقود المحصَّلة';

  @override
  String histDeliveredAt(String time) {
    return 'سُلِّم $time';
  }

  @override
  String get histDeliveredOn => 'وقت التسليم';

  @override
  String get histDistance => 'المسافة';

  @override
  String get histDropoff => 'التسليم';

  @override
  String get histPickup => 'الاستلام';

  @override
  String get histPayment => 'الدفع';

  @override
  String get histNoneToday => 'لم تُكمل أي توصيلة اليوم بعد.';

  @override
  String get issueTitle => 'ما المشكلة؟';

  @override
  String get issueSubtitle => 'يصل هذا إلى الدعم فورًا وسيتواصلون معك.';

  @override
  String get issueCustomerUnreachable => 'لا يمكن الوصول إلى العميل';

  @override
  String get issueWrongAddress => 'العنوان خاطئ أو غير واضح';

  @override
  String get issueStoreClosed => 'المتجر مغلق';

  @override
  String get issueNotReadyLong => 'الطلب غير جاهز بعد انتظار طويل';

  @override
  String get issueVehicleProblem => 'مشكلة في مركبتي';

  @override
  String get issueOther => 'مشكلة أخرى';

  @override
  String get issueNoteHint => 'أضف تفاصيل (اختياري)';

  @override
  String get issueNoteRequired => 'أخبرنا بما حدث';

  @override
  String get issueSend => 'إرسال إلى الدعم';

  @override
  String get issueSent => 'تم الإبلاغ. سيتواصل معك الدعم.';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'ملغى';

  @override
  String get jobCashCapReached =>
      'بحوزتك نقود كثيرة لا تسمح بقبول هذا الطلب النقدي. سلّم النقود أولًا.';

  @override
  String get jobDetailsAfterAccept =>
      'يظهر اسم العميل ورقم هاتفه وعنوانه الدقيق بعد القبول.';

  @override
  String get jobDropArea => 'منطقة التسليم';

  @override
  String jobEtaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: 'أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get jobLoadFailed => 'تعذّر التحميل. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get jobNoLongerAvailable => 'لم يعد هذا الطلب متاحًا.';

  @override
  String get jobPayoutLabel => 'أجرتك';

  @override
  String get jobSecondsShort => 'ث';

  @override
  String get jobShowMore => 'عرض المزيد';

  @override
  String get issueGiveUpTitle => 'لماذا تتخلى عن هذه المهمة؟';

  @override
  String get issueGiveUpSubtitle =>
      'سيعود الطلب إلى المندوبين الآخرين ولن يُعرض عليك مرة أخرى.';

  @override
  String get earnPendingPayout => 'أرباح قيد التحويل';

  @override
  String get earnPayoutPending => 'قيد التحويل';

  @override
  String get coreOnlineTitle => 'أنت متاح';

  @override
  String get coreOfflineTitle => 'أنت غير متاح';

  @override
  String get coreOfflineSubtitle => 'ابدأ العمل لتستقبل الطلبات';

  @override
  String get jobTakenByOther => 'أخذ مندوب آخر هذا الطلب.';

  @override
  String get jobOutOfArea => 'هذا الطلب خارج منطقة توصيلك.';

  @override
  String get jobUnpaidAccept =>
      'لم يُدفع ثمن هذا الطلب بعد. سيعود إلى قائمتك بمجرد تأكيد الدفع.';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك بالفعل $count مهمة جارية. أنهِ إحداها قبل قبول مهمة أخرى.',
      many: 'لديك بالفعل $count مهمة جارية. أنهِ إحداها قبل قبول مهمة أخرى.',
      few: 'لديك بالفعل $count مهام جارية. أنهِ إحداها قبل قبول مهمة أخرى.',
      two: 'لديك بالفعل مهمتان جاريتان. أنهِ إحداهما قبل قبول مهمة أخرى.',
      one: 'لديك بالفعل مهمة جارية. أنهها قبل قبول مهمة أخرى.',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept => 'كن متاحًا لقبول الطلبات الجديدة.';

  @override
  String get jobRemovedTitle => 'أزال الدعم هذه المهمة من قائمتك';

  @override
  String get jobRemovedBody =>
      'لا تستلمها. إذا كان الطلب بحوزتك بالفعل، فاتبع تعليمات الدعم.';

  @override
  String jobRemovedToast(String number) {
    return 'أزال الدعم الطلب $number من قائمتك.';
  }

  @override
  String jobAssignedToast(String number) {
    return 'أسند إليك الدعم الطلب $number.';
  }

  @override
  String get podUnpaid =>
      'لم يُؤكَّد الدفع لهذا الطلب. لا تسلّمه: تواصل مع الدعم.';

  @override
  String get podCashNotConfirmed =>
      'أكّد أنك حصّلت المبلغ النقدي قبل إتمام هذا التسليم.';

  @override
  String get offlineTakenTitle => 'تم إيقاف حالة توفّرك';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'لم يتصل التطبيق لمدة $minutes دقيقة (كان مغلقًا أو فقد الإشارة)، لذا توقفت عن استقبال الطلبات.',
      many:
          'لم يتصل التطبيق لمدة $minutes دقيقة (كان مغلقًا أو فقد الإشارة)، لذا توقفت عن استقبال الطلبات.',
      few:
          'لم يتصل التطبيق لمدة $minutes دقائق (كان مغلقًا أو فقد الإشارة)، لذا توقفت عن استقبال الطلبات.',
      two: 'لم يتصل التطبيق لمدة دقيقتين، لذا توقفت عن استقبال الطلبات.',
      one: 'لم يتصل التطبيق لمدة دقيقة واحدة، لذا توقفت عن استقبال الطلبات.',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'أوقف الدعم حالة توفّرك. كن متاحًا مرة أخرى عندما تكون جاهزًا، أو تواصل مع الدعم.';

  @override
  String get offlineGoOnlineAgain => 'كن متاحًا';

  @override
  String get offlineDismiss => 'إغلاق';

  @override
  String get profileChangedToast => 'تم تحديث تفاصيل حسابك.';

  @override
  String get zoneChangedToast => 'تم تغيير منطقة توصيلك.';

  @override
  String get zoneChangeRejectedToast => 'لم تتم الموافقة على طلب تغيير منطقتك.';

  @override
  String get readyTitle => 'قبل أن تكون متاحًا';

  @override
  String get readySubtitle => 'عالج هذه الأمور حتى لا يفوتك أي طلب.';

  @override
  String get readyNotifTitle => 'الإشعارات';

  @override
  String get readyNotifBody =>
      'مطلوبة لسماع الطلبات الجديدة، حتى عندما يكون التطبيق مغلقًا.';

  @override
  String get readyLocationTitle => 'الموقع';

  @override
  String get readyLocationBody =>
      'مطلوب لاستقبال الطلبات القريبة منك ومشاركة رحلتك مع العملاء.';

  @override
  String get readyLocationServiceBody =>
      'خدمات الموقع مغلقة على هاتفك. فعّلها.';

  @override
  String get readyBackgroundTitle => 'الموقع في الخلفية';

  @override
  String get readyBackgroundBody =>
      'اختر «دائمًا» لتبقى متاحًا أثناء قفل الهاتف.';

  @override
  String get readyBatteryTitle => 'تحسين استهلاك البطارية';

  @override
  String get readyBatteryBody =>
      'اسمح للتطبيق بالعمل في الخلفية لتبقى متاحًا والشاشة مطفأة.';

  @override
  String get readyRequired => 'مطلوب';

  @override
  String get readyRecommended => 'موصى به';

  @override
  String get readyDone => 'تم';

  @override
  String get readyAllow => 'السماح';

  @override
  String get readyGoOnline => 'كن متاحًا';

  @override
  String get readyGoOnlineAnyway => 'كن متاحًا على أي حال';

  @override
  String get onlineServiceTitle => 'أنت متاح';

  @override
  String get onlineServiceText =>
      'بانتظار طلبات التوصيل. أوقف حالة التوفر من التطبيق للتوقف.';

  @override
  String get onlineServiceChannel => 'حالة التوفر';

  @override
  String get navChooseTitle => 'فتح الاتجاهات في';

  @override
  String get navGoogleMaps => 'خرائط جوجل';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'خرائط آبل';

  @override
  String get navRemember => 'تذكّر اختياري';

  @override
  String get navNoApp => 'تعذّر فتح تطبيق خرائط.';

  @override
  String get profileNavApp => 'تطبيق الملاحة';

  @override
  String get profileNavAsk => 'اسأل في كل مرة';

  @override
  String get flowStageAtCustomer => 'عند باب العميل';

  @override
  String get flowActionHandOver => 'تسليم الطلب';

  @override
  String flowWaitingFor(String elapsed) {
    return 'بانتظار العميل · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'إذا لم يأتِ العميل، يمكنك إعادة الطلب بعد $minutes دقيقة.',
      many: 'إذا لم يأتِ العميل، يمكنك إعادة الطلب بعد $minutes دقيقة.',
      few: 'إذا لم يأتِ العميل، يمكنك إعادة الطلب بعد $minutes دقائق.',
      two: 'إذا لم يأتِ العميل، يمكنك إعادة الطلب بعد دقيقتين.',
      one: 'إذا لم يأتِ العميل، يمكنك إعادة الطلب بعد دقيقة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'لقد انتظرت وقتًا كافيًا. إذا لم يأتِ العميل بعد، يمكنك إعادة الطلب.';

  @override
  String get flowCustomerToldArrived => 'تم إبلاغ العميل بأنك عند الباب.';

  @override
  String get flowCouldntDeliver => 'تعذّر التسليم';

  @override
  String get failedTitle => 'لماذا لم تتمكن من التسليم؟';

  @override
  String get failedSubtitle => 'يعود الطلب إلى المتجر. يُبلَّغ الدعم فورًا.';

  @override
  String get failedNoShow => 'العميل غير موجود';

  @override
  String get failedUnreachable => 'تعذّر الوصول إلى العميل';

  @override
  String get failedRefused => 'رفض العميل الطلب';

  @override
  String get failedWrongAddress => 'تعذّر العثور على العنوان';

  @override
  String get failedUnsafe => 'غير آمن للتسليم';

  @override
  String failedAfterWait(String time) {
    return 'متاح عند $time';
  }

  @override
  String get failedArriveFirst => 'اضغط «وصلت إلى نقطة التسليم» أولاً';

  @override
  String get failedSend => 'إعادة إلى المتجر';

  @override
  String get failedNoteHint => 'ماذا حدث؟ (اختياري)';

  @override
  String get flowStageReturning => 'أعد الطلب إلى المتجر';

  @override
  String flowReturningBody(String store) {
    return 'تم إبلاغ الدعم. أعد الطلب إلى $store، ثم أكّد أدناه. قد يطلب منك الدعم أيضًا المحاولة مرة أخرى.';
  }

  @override
  String get flowNoCashToCollect => 'لا تحصّل أي مبلغ نقدي لهذا الطلب.';

  @override
  String get flowActionReturned => 'لقد أعدته إلى المتجر';

  @override
  String flowReturnedToast(String number) {
    return 'أُعيد الطلب $number إلى المتجر.';
  }

  @override
  String get flowReturnedTitle => 'أُعيد إلى المتجر';

  @override
  String get flowReturnedBody =>
      'هذا التوصيل مغلق. لم يُحصَّل أي مبلغ من العميل.';

  @override
  String get flowRetryDelivery => 'طلب منك الدعم إعادة محاولة التسليم.';

  @override
  String flowFailedReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get histReturnedBadge => 'مُعاد';

  @override
  String get histProofPhoto => 'صورة التسليم';

  @override
  String get histAssignedAt => 'تم القبول';

  @override
  String get histPickedUpAt => 'تم الاستلام';

  @override
  String get histCancelledAt => 'تم الإلغاء';

  @override
  String profileZonePending(String zone) {
    return 'بانتظار الموافقة على الانتقال إلى $zone.';
  }

  @override
  String get profileZoneWithdraw => 'سحب الطلب';

  @override
  String get profileZoneRequested =>
      'تم إرسال طلب تغيير المنطقة. سيراجعه الدعم قبل تغيير منطقتك.';

  @override
  String get dashCashCapBanner =>
      'لقد وصلت إلى الحد الأقصى من النقود. سلّم النقود لتتمكن من قبول طلبات نقدية مرة أخرى.';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'لديك أقصى عدد مسموح من المهام ($count). أنهِ إحداها لتقبل مهمة جديدة.',
      many:
          'لديك أقصى عدد مسموح من المهام ($count). أنهِ إحداها لتقبل مهمة جديدة.',
      few:
          'لديك أقصى عدد مسموح من المهام ($count). أنهِ إحداها لتقبل مهمة جديدة.',
      two:
          'لديك أقصى عدد مسموح من المهام ($count). أنهِ إحداها لتقبل مهمة جديدة.',
      one: 'لديك أقصى عدد مسموح من المهام. أنهها لتقبل مهمة جديدة.',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'لم نتلقَّ إشارة من التطبيق منذ فترة. اسحب للتحديث للبقاء متاحًا.';

  @override
  String get accountDeleteTitle => 'حذف الحساب';

  @override
  String accountDeleteIntro(int days) {
    return 'يُحذف حسابك بعد $days يومًا من تأكيدك. يمكنك حتى ذلك الوقت تسجيل الدخول وإلغاء الحذف.';
  }

  @override
  String get accountDeleteIntroNow => 'يُحذف حسابك بعد وقت قصير من تأكيدك.';

  @override
  String get accountDeleteWhatGoes => 'ما الذي نحذفه';

  @override
  String get accountDeleteWhatStays => 'ما الذي نحتفظ به';

  @override
  String get accountDeleteBlockedTitle => 'أكمل هذه الأمور أولاً';

  @override
  String get accountDeleteReasonLabel => 'لماذا تغادر؟ (اختياري)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'اكتب $word للتأكيد';
  }

  @override
  String get accountDeleteConfirmWord => 'حذف';

  @override
  String get accountDeleteButton => 'حذف حسابي';

  @override
  String get accountDeleteCodeTitle => 'تأكيد أنها أنت';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'أدخل الرمز المكوّن من 6 أرقام الذي أرسلناه إلى $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'تأكيد وحذف';

  @override
  String get accountDeletePendingTitle => 'تم جدولة الحذف';

  @override
  String accountDeletePendingBody(String date) {
    return 'سيُحذف حسابك في $date. يمكنك تغيير رأيك حتى ذلك الحين.';
  }

  @override
  String get accountDeleteCancelButton => 'إلغاء الحذف';

  @override
  String get accountDeleteCancelled => 'تم إلغاء الحذف. يبقى حسابك نشطًا.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'سيُحذف حسابك في $date. سجّل الدخول قبل ذلك الموعد لإلغاء الحذف.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'أكّد أنها أنت بتسجيل الدخول مرة أخرى.';

  @override
  String get accountDeletePromptTitle => 'حسابك مُجدوَل للحذف';

  @override
  String accountDeletePromptBody(String date) {
    return 'سيُحذف في $date. هل تريد الاحتفاظ به؟';
  }

  @override
  String get accountDeleteKeepButton => 'الاحتفاظ بحسابي';

  @override
  String get accountDeleteContinueButton => 'المتابعة في الحذف';

  @override
  String get accountDeleteLoadFailed =>
      'تعذّر تحميل تفاصيل حسابك. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get accountDeleteWalletTitle => 'المحفظة';

  @override
  String get pushPrimerTitle => 'لا تفوّت مهام التوصيل';

  @override
  String get pushPrimerBody =>
      'فعّل الإشعارات لتصلك مهام التوصيل الجديدة والتحديثات حتى عندما يكون التطبيق في الخلفية.';

  @override
  String get pushPrimerAllow => 'تفعيل الإشعارات';

  @override
  String get pushPrimerLater => 'ليس الآن';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get profileDeleteAccount => 'حذف الحساب';

  @override
  String get accountDeleteWalletConsent => 'أدرك أنني سأفقد هذا الرصيد';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'لا يزال في حسابك $amount. حذفه يعني التنازل عنه، ولا يمكن صرفه بعد ذلك.';
  }

  @override
  String get parcelBadge => 'طرد';

  @override
  String get parcelRequestTitle => 'طلب طرد جديد';

  @override
  String get parcelSenderFallback => 'المرسل';

  @override
  String get parcelActionHeadToPickup => 'التوجه إلى الاستلام';

  @override
  String get parcelStageToPickup => 'استلم الطرد من المرسل';

  @override
  String get parcelStageReturning => 'أعد الطرد إلى المرسل';

  @override
  String get parcelActionReturned => 'عاد إلى عنوان الاستلام';

  @override
  String get parcelCashAtPickup => 'يدفع المرسل نقدًا عند الاستلام';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'حصّل $amount من المرسل';
  }

  @override
  String get parcelCollectCashBody =>
      'يدفع المرسل ثمن هذا الطرد نقدًا. تأكّد من أن المبلغ بحوزتك قبل المغادرة.';

  @override
  String get parcelCollectCashConfirm => 'المبلغ بحوزتي';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة غير مقروءة',
      many: '$count رسالة غير مقروءة',
      few: '$count رسائل غير مقروءة',
      two: 'رسالتان غير مقروءتين',
      one: 'رسالة واحدة غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'طلبات الدعم الخاصة بي';

  @override
  String get supportNewTicket => 'طلب جديد';

  @override
  String get supportTicketsEmptyBody =>
      'لا توجد طلبات دعم بعد. اسألنا عن توصيلة أو أرباحك أو حسابك — نرد هنا.';

  @override
  String get supportLoadFailed =>
      'تعذّر تحميل هذا. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get supportNewTitle => 'التواصل مع الدعم';

  @override
  String get supportWhatAbout => 'ما الموضوع؟';

  @override
  String supportAboutJob(String number) {
    return 'بخصوص المهمة $number';
  }

  @override
  String get supportMessageLabel => 'صف المشكلة';

  @override
  String get supportMessageHint => 'أخبرنا بما حدث. الصور تساعد.';

  @override
  String get supportAddPhoto => 'إضافة صورة';

  @override
  String get supportRemovePhoto => 'إزالة الصورة';

  @override
  String get supportSend => 'إرسال';

  @override
  String get supportSendRequest => 'إرسال الطلب';

  @override
  String get supportMessageTooShort => 'يرجى كتابة المزيد لنتمكن من المساعدة.';

  @override
  String get supportChooseCategory => 'اختر موضوع طلبك.';

  @override
  String get supportSendFailed => 'تعذّر إرسال ذلك. حاول مرة أخرى.';

  @override
  String get supportReplyHint => 'اكتب ردًا…';

  @override
  String get supportClose => 'إغلاق';

  @override
  String get supportReopen => 'إعادة الفتح';

  @override
  String get supportClosedNote =>
      'هذا الطلب مغلق. أعد فتحه إذا كنت لا تزال بحاجة إلى مساعدة.';

  @override
  String get supportYou => 'أنت';

  @override
  String get supportAgent => 'الدعم';

  @override
  String get supportStatusOpen => 'بانتظار رد الدعم';

  @override
  String get supportStatusPending => 'رد الدعم';

  @override
  String get supportStatusResolved => 'تم الحل';

  @override
  String get supportStatusClosed => 'مغلق';

  @override
  String get offerActionAccept => 'قبول';

  @override
  String get offerActionDecline => 'رفض';

  @override
  String get offerExpiredToast => 'انتهت صلاحية هذا الطلب.';

  @override
  String get watchdogTitle => 'أنت ما زلت متاحًا';

  @override
  String get watchdogBody =>
      'تم إغلاق التطبيق، لذا قد لا تصلك المهام الجديدة. اضغط لمواصلة تلقي المهام.';

  @override
  String get watchdogChannel => 'حالة التوفر';

  @override
  String get readyBatteryStrongBody =>
      'بدون هذا، قد يغلق هاتفك التطبيق عند إطفاء الشاشة: تتوقف عن تلقي المهام وقد يتم نقلك إلى وضع عدم الاتصال.';

  @override
  String get readyJobAlertsTitle => 'صوت تنبيه المهام';

  @override
  String get readyJobAlertsMutedBody =>
      'تنبيهات المهام صامتة. أعد تشغيل صوتها لتسمع الطلبات الجديدة.';

  @override
  String get readyJobAlertsBlockedBody =>
      'تنبيهات المهام متوقفة. فعّلها وإلا لن تعرف بالطلبات الجديدة.';

  @override
  String get readyFullScreenTitle => 'الطلبات على هاتف مقفل';

  @override
  String get readyFullScreenBody =>
      'اسمح بتنبيهات بملء الشاشة حتى يُفتح الطلب الجديد حتى عند قفل هاتفك.';

  @override
  String get readyStronglyRecommended => 'يُنصح به بشدة';

  @override
  String get dashBatteryRisk =>
      'قد يؤدي توفير البطارية إلى إغلاق التطبيق أثناء كونك متاحًا، فتفوتك المهام.';

  @override
  String get dashBatteryFix => 'إصلاح';

  @override
  String get declineOfferTitle => 'هل تريد تجاوز هذه المهمة؟';

  @override
  String get declineOfferBody =>
      'تجاوزها الآن وقد تعود خلال بضع دقائق إذا لم يأخذها أحد. ارفضها ولن تراها مرة أخرى.';

  @override
  String get declineOfferSkip => 'تجاوز الآن';

  @override
  String get declineOfferNever => 'رفض';

  @override
  String get errArriveFirst =>
      'اضغط «لقد وصلت» عند العنوان أولاً، ثم انتظر العميل.';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يُرجى الانتظار $count دقيقة أخرى للعميل قبل التخلي عن المحاولة.',
      many: 'يُرجى الانتظار $count دقيقة أخرى للعميل قبل التخلي عن المحاولة.',
      few: 'يُرجى الانتظار $count دقائق أخرى للعميل قبل التخلي عن المحاولة.',
      two: 'يُرجى الانتظار دقيقتين أخريين للعميل قبل التخلي عن المحاولة.',
      one: 'يُرجى الانتظار دقيقة واحدة أخرى للعميل قبل التخلي عن المحاولة.',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'هذه المهمة منتهية أو ملغاة بالفعل.';

  @override
  String get errReturnNotAllowed => 'يمكن فقط استرجاع مهمة فشل توصيلها.';

  @override
  String get errUnassignNotAllowed => 'لا يمكنك إعادة المهمة إلا قبل استلامها.';

  @override
  String get errZoneRequired => 'اختر المنطقة التي تعمل بها.';

  @override
  String get issueTicketTitle => 'تم الإبلاغ عن المشكلة';

  @override
  String get issueTicketBody =>
      'سيرد الدعم داخل طلب دعم. ستصلك إشعار عند الرد.';

  @override
  String get issueTicketLater => 'لاحقًا';

  @override
  String get issueTicketView => 'عرض الطلب';

  @override
  String get onbMoreOptions => 'خيارات إضافية';

  @override
  String get inboxTitle => 'الإشعارات';

  @override
  String get inboxMarkAllRead => 'تعليم الكل كمقروء';

  @override
  String get inboxEmpty =>
      'تظهر هنا المدفوعات والتسويات النقدية ومراجعات المستندات وردود الدعم.';

  @override
  String inboxUnreadCount(int count) {
    return '$count جديد';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رد',
      many: '$count ردًا',
      few: '$count ردود',
      two: 'ردان',
      one: 'رد واحد',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'تغيّرت هذه المهمة في هذه الأثناء. إليك وضعها الحالي.';

  @override
  String get loadErrorOfflineTitle => 'أنت غير متصل';

  @override
  String get loadErrorOfflineBody => 'تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get loadErrorFailedTitle => 'حدث خطأ ما';

  @override
  String get loadErrorFailedBody => 'تعذّر تحميل هذا. حاول مرة أخرى بعد قليل.';

  @override
  String get loadErrorInlineTitle => 'تعذّر التحميل';

  @override
  String get loadErrorInlineOfflineBody => 'تحقق من اتصالك.';

  @override
  String get loadErrorInlineFailedBody => 'حاول مرة أخرى.';

  @override
  String get loadErrorMore => 'تعذّر تحميل المزيد';

  @override
  String get loadErrorRetry => 'إعادة المحاولة';

  @override
  String get loadErrorTryAgain => 'حاول مرة أخرى';
}
