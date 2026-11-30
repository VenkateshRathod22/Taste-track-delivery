// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get actionAccept => 'स्वीकार करें';

  @override
  String get actionClose => 'बंद करें';

  @override
  String get actionContinue => 'जारी रखें';

  @override
  String get actionContinueDelivery => 'डिलीवरी जारी रखें';

  @override
  String get actionDecline => 'अस्वीकार करें';

  @override
  String get actionDone => 'हो गया';

  @override
  String get actionGotIt => 'समझ गया';

  @override
  String get actionRetry => 'फिर कोशिश करें';

  @override
  String get actionSignOut => 'साइन आउट करें';

  @override
  String get actionUpload => 'अपलोड करें';

  @override
  String get actionViewRequest => 'रिक्वेस्ट देखें';

  @override
  String get appTitle => 'रैपिडमार्ट राइडर';

  @override
  String applicationRejected(String reason) {
    return 'आपके आवेदन में बदलाव ज़रूरी है: $reason';
  }

  @override
  String get authErrorCodeExpired =>
      'यह कोड समय सीमा समाप्त हो चुका है। नया कोड भेजें।';

  @override
  String get authErrorGeneric => 'हम आपको साइन इन नहीं कर सके। फिर कोशिश करें।';

  @override
  String get authErrorInvalidPhone => 'मान्य फ़ोन नंबर डालें।';

  @override
  String get authErrorTooMany =>
      'बहुत ज़्यादा कोशिशें हो चुकी हैं। कुछ मिनट रुकें और फिर कोशिश करें।';

  @override
  String get authErrorWrongAccount =>
      'यह नंबर कस्टमर या स्टोर के रूप में रजिस्टर है। राइडर बनने के लिए दूसरा नंबर इस्तेमाल करें।';

  @override
  String get authErrorWrongCode =>
      'यह कोड सही नहीं है। SMS जांचें और फिर कोशिश करें।';

  @override
  String badgeCollect(String amount) {
    return '$amount वसूलें';
  }

  @override
  String get badgeDelivered => 'डिलीवर हो गया';

  @override
  String get badgeOnTheWay => 'रास्ते में';

  @override
  String get badgePrepaid => 'पहले से भुगतान';

  @override
  String get cashActivity => 'हाल की नकद गतिविधि';

  @override
  String get cashEmpty =>
      'अभी तक कोई नकद नहीं मिला है। कैश-ऑन-डिलीवरी ऑर्डर यहाँ दिखेंगे।';

  @override
  String get cashHolding => 'आपके पास मौजूद नकद';

  @override
  String get cashHowToSettle => 'नकद कैसे जमा करें';

  @override
  String cashLimit(String limit) {
    return '$limit तक पहुंचने से पहले नकद जमा करें';
  }

  @override
  String get cashOverLimit =>
      'आप नकद सीमा पार कर चुके हैं। और कैश ऑर्डर लेने से पहले नकद जमा करें।';

  @override
  String cashSupportPhone(String phone) {
    return 'सवाल है? $phone पर कॉल करें';
  }

  @override
  String get cashTitle => 'हाथ में नकद';

  @override
  String get customerFallback => 'कस्टमर';

  @override
  String get dashboardActive => 'सक्रिय डिलीवरी';

  @override
  String get dashboardAvailable => 'आपके पास की रिक्वेस्ट';

  @override
  String get dashboardGreeting => 'वापसी पर स्वागत है';

  @override
  String get dashboardNoRequests =>
      'अभी आस-पास कोई रिक्वेस्ट नहीं है। नई रिक्वेस्ट आने पर हम आपको बताएंगे।';

  @override
  String get dashboardRoute => 'रूट';

  @override
  String get dashboardSuspended =>
      'आपका अकाउंट सस्पेंड है, इसलिए आप नई डिलीवरी नहीं ले सकते। समस्या सुलझाने के लिए सपोर्ट से संपर्क करें।';

  @override
  String get deliveriesNoActive => 'फ़िलहाल कोई डिलीवरी जारी नहीं है।';

  @override
  String get deliveriesNone => 'अभी तक कोई डिलीवरी नहीं है।';

  @override
  String get docDrivingLicense => 'ड्राइविंग लाइसेंस';

  @override
  String get docHintLicense => 'आपके वाहन के लिए मान्य लाइसेंस';

  @override
  String get docHintNationalId => 'अगला भाग, सभी कोने साफ़ दिखें';

  @override
  String get docHintPhoto => 'आपके चेहरे की साफ़ फोटो, धूप का चश्मा नहीं';

  @override
  String get docHintRegistration =>
      'आपके डाले गए नंबर प्लेट का रजिस्ट्रेशन कार्ड';

  @override
  String get docNationalId => 'राष्ट्रीय पहचान पत्र';

  @override
  String get docProfilePhoto => 'प्रोफ़ाइल फोटो';

  @override
  String get docStatusReview => 'समीक्षा में';

  @override
  String get docVehicleRegistration => 'वाहन पंजीकरण';

  @override
  String get documentMissing => 'गायब';

  @override
  String get documentUploaded => 'अपलोड हो गया';

  @override
  String get documentsChooseSource => 'फोटो जोड़ें';

  @override
  String get documentsIncomplete =>
      'जारी रखने के लिए सभी ज़रूरी दस्तावेज़ अपलोड करें।';

  @override
  String get documentsPrivacy =>
      'आपके दस्तावेज़ सिर्फ़ आपकी पहचान जांचने के लिए इस्तेमाल होते हैं और कभी कस्टमर को नहीं दिखाए जाते।';

  @override
  String get documentsSubtitle =>
      'हर राइडर को लाइव होने से पहले सत्यापित किया जाता है। साफ़ फोटो जल्दी मंज़ूर होती हैं।';

  @override
  String get documentsTitle => 'अपनी पहचान सत्यापित करें';

  @override
  String get earningsAllTime => 'कुल कमाई (हमेशा से)';

  @override
  String get earningsCashHeld => 'आपके पास मौजूद नकद';

  @override
  String get earningsNet => 'आपको मिलने वाला';

  @override
  String get earningsPerDelivery => 'प्रति डिलीवरी';

  @override
  String get earningsPeriodTotal => 'कमाई';

  @override
  String get earningsReconciliation => 'बैलेंस';

  @override
  String get errorGeneric => 'कुछ गड़बड़ हो गई। फिर कोशिश करें।';

  @override
  String get errorOffline =>
      'आप ऑफ़लाइन हैं। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get fieldAccountHolder => 'खाताधारक का नाम';

  @override
  String get fieldAccountNumber => 'खाता नंबर या IBAN';

  @override
  String get fieldBankName => 'बैंक';

  @override
  String get fieldCity => 'शहर';

  @override
  String get fieldEmailOptional => 'ईमेल (वैकल्पिक)';

  @override
  String get fieldFullName => 'पूरा नाम';

  @override
  String get fieldLicense => 'ड्राइविंग लाइसेंस नंबर';

  @override
  String get fieldPhone => 'फ़ोन';

  @override
  String get fieldPlate => 'नंबर प्लेट';

  @override
  String get fieldVehicleColor => 'रंग (वैकल्पिक)';

  @override
  String get fieldVehicleModel => 'मेक और मॉडल (वैकल्पिक)';

  @override
  String get fieldWalletName => 'वॉलेट';

  @override
  String get fieldWalletNumber => 'वॉलेट नंबर';

  @override
  String get flowActionArrived => 'ड्रॉप-ऑफ़ पर पहुंचे';

  @override
  String get flowActionHeadToStore => 'स्टोर की ओर बढ़ें';

  @override
  String get flowActionPickedUp => 'मैंने ऑर्डर उठा लिया है';

  @override
  String get flowActionStartTrip => 'कस्टमर की ओर यात्रा शुरू करें';

  @override
  String get flowCall => 'कॉल करें';

  @override
  String get flowItems => 'आइटम';

  @override
  String get flowNoLocation =>
      'इस स्टॉप के लिए कोई लोकेशन नहीं है। रास्ते के लिए उन्हें कॉल करें।';

  @override
  String get flowNoPhone => 'इस स्टॉप के लिए कोई फ़ोन नंबर नहीं है।';

  @override
  String get flowStageAssigned => 'नई जॉब — स्टोर की ओर बढ़ें';

  @override
  String get flowStagePickedUp => 'ऑर्डर उठाया गया';

  @override
  String get flowStageToCustomer => 'कस्टमर की ओर जा रहे हैं';

  @override
  String get flowStageToStore => 'ऑर्डर उठाएं';

  @override
  String get flowStoreNotReady =>
      'स्टोर ने अभी तक यह ऑर्डर पैक नहीं किया है। थोड़ा रुकें और फिर कोशिश करें।';

  @override
  String get flowStorePreparing => 'स्टोर अभी भी यह ऑर्डर तैयार कर रहा है।';

  @override
  String get flowStoreReady => 'पैक होकर पिकअप के लिए तैयार है।';

  @override
  String get helpCall => 'सपोर्ट को कॉल करें';

  @override
  String get helpEmail => 'ईमेल';

  @override
  String get helpNoContact =>
      'सपोर्ट संपर्क विवरण अभी सेट नहीं हुए हैं। अपने एरिया मैनेजर से पूछें।';

  @override
  String get helpPhone => 'फ़ोन';

  @override
  String get helpSendEmail => 'ईमेल भेजें';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'भाषा अपडेट हो गई';

  @override
  String get languageSubtitle =>
      'वह भाषा चुनें जो आप ऐप में इस्तेमाल करना चाहते हैं।';

  @override
  String get navDeliveries => 'डिलीवरी';

  @override
  String get navEarnings => 'कमाई';

  @override
  String get navHome => 'होम';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get onlineSubtitle => 'आस-पास की रिक्वेस्ट मिल रही हैं';

  @override
  String get payoutBank => 'बैंक खाता';

  @override
  String get payoutMobileWallet => 'मोबाइल वॉलेट';

  @override
  String get payoutPrivacy =>
      'खाता नंबर एन्क्रिप्टेड हैं और सिर्फ़ आपको भुगतान के लिए इस्तेमाल होते हैं।';

  @override
  String get payoutSubmit => 'समीक्षा के लिए भेजें';

  @override
  String get payoutSubtitle => 'हम आपकी कमाई कहाँ भेजें?';

  @override
  String get periodMonth => 'महीना';

  @override
  String get periodWeek => 'हफ़्ता';

  @override
  String get personalSubtitle => 'स्टोर और कस्टमर आपको इसी तरह पहचानेंगे।';

  @override
  String get personalTitle => 'आपकी जानकारी';

  @override
  String podCashConfirmed(String amount) {
    return 'नकद मिला · $amount';
  }

  @override
  String get podCollectCashHint => 'ऑर्डर देने से पहले सही राशि वसूलें।';

  @override
  String get podComplete => 'डिलीवरी पूरी करें';

  @override
  String podCompleted(String amount) {
    return 'डिलीवरी पूरी हुई · आपने $amount कमाए';
  }

  @override
  String podConfirmCash(String amount) {
    return 'मैंने $amount वसूले';
  }

  @override
  String get podConfirmCashFirst => 'पहले पुष्टि करें कि आपने नकद ले लिया है।';

  @override
  String get podPhotoHint => 'वैकल्पिक — बाद में सवाल आने पर मदद करता है';

  @override
  String get podPhotoLabel => 'डिलीवरी का प्रमाण';

  @override
  String get podPhotoTitle => 'दरवाज़े पर फोटो लें';

  @override
  String get podRetake => 'फोटो दोबारा लें';

  @override
  String get podTitle => 'डिलीवरी की पुष्टि करें';

  @override
  String get profileAppSection => 'ऐप';

  @override
  String get profileApproved => 'स्वीकृत राइडर';

  @override
  String get profileArea => 'क्षेत्र';

  @override
  String get profileHelp => 'मदद और सपोर्ट';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileRating => 'रेटिंग';

  @override
  String get profileRiderSection => 'राइडर';

  @override
  String profileSince(String year) {
    return '$year से';
  }

  @override
  String get profileVehicle => 'वाहन और दस्तावेज़';

  @override
  String get requestPayout => 'आप कमाएंगे';

  @override
  String requestSubtitle(String store) {
    return '$store से पिकअप करें';
  }

  @override
  String get requestSubtitleGeneric => 'आपके पास एक डिलीवरी';

  @override
  String get requestTitle => 'नई डिलीवरी रिक्वेस्ट';

  @override
  String get reviewCheckStatus => 'स्टेटस जांचें';

  @override
  String get reviewEta => 'आमतौर पर 1–2 कार्यदिवसों में';

  @override
  String get reviewNotice => 'फ़ैसला होते ही हम आपको बताएंगे।';

  @override
  String get reviewStatusLabel => 'मंज़ूरी की स्थिति';

  @override
  String get reviewStepApproved => 'स्वीकृत — ऑनलाइन जाएं';

  @override
  String get reviewStepApprovedSub => 'डिलीवरी रिक्वेस्ट लेना शुरू करें';

  @override
  String get reviewStepDocumentsSub => 'अपलोड और सेव हो गया';

  @override
  String get reviewStepPending => 'समीक्षा में';

  @override
  String get reviewStepPendingSub => 'हमारी टीम आपके दस्तावेज़ जांच रही है';

  @override
  String get reviewStepProfile => 'प्रोफ़ाइल और वाहन';

  @override
  String get reviewStepProfileSub => 'आपकी जानकारी पूरी है';

  @override
  String get reviewStillPending =>
      'अभी भी समीक्षा में है। पूरा होते ही हम आपको बताएंगे।';

  @override
  String get reviewSubtitle =>
      'आपका आवेदन हमारी टीम के पास है। मंज़ूरी मिलते ही हम आपको बताएंगे।';

  @override
  String get reviewTitle => 'आवेदन समीक्षा में है';

  @override
  String routeDropTo(String name) {
    return 'ड्रॉप · $name';
  }

  @override
  String get routeJobs => 'जॉब्स';

  @override
  String get routeOpenNext => 'अगले स्टॉप पर जाएं';

  @override
  String routePickupAt(String name) {
    return 'पिकअप · $name';
  }

  @override
  String get routeTitle => 'आपका रूट';

  @override
  String get signInChangeNumber => 'नंबर बदलें';

  @override
  String signInCodeSubtitle(String phone) {
    return '$phone पर भेजा गया 6 अंकों का कोड डालें।';
  }

  @override
  String get signInCodeTitle => 'कोड डालें';

  @override
  String get signInPhoneHint => 'फ़ोन नंबर';

  @override
  String get signInPhoneSubtitle =>
      'हम आपको सत्यापन के लिए 6 अंकों का कोड भेजेंगे।';

  @override
  String get signInPhoneTitle => 'अपना फ़ोन नंबर डालें';

  @override
  String get signInResend => 'कोड फिर भेजें';

  @override
  String get signInSendCode => 'कोड भेजें';

  @override
  String get signInVerify => 'सत्यापित करें';

  @override
  String get sourceCamera => 'फोटो लें';

  @override
  String get sourceGallery => 'गैलरी से चुनें';

  @override
  String get statCashHeld => 'रखा गया नकद';

  @override
  String get statDeliveries => 'डिलीवरी';

  @override
  String get statDeliveriesToday => 'आज';

  @override
  String get statEarnedToday => 'आज की कमाई';

  @override
  String get statThisWeek => 'इस हफ़्ते';

  @override
  String get tabActive => 'सक्रिय';

  @override
  String get tabHistory => 'इतिहास';

  @override
  String get tabToday => 'आज';

  @override
  String get vehicleBicycle => 'साइकिल';

  @override
  String get vehicleBike => 'मोटरसाइकिल';

  @override
  String get vehicleCar => 'कार';

  @override
  String get vehicleSubtitle => 'आप कैसे डिलीवर करेंगे?';

  @override
  String get vehicleTitle => 'आपका वाहन';

  @override
  String get vehicleType => 'वाहन का प्रकार';

  @override
  String get vehicleWalk => 'पैदल';

  @override
  String get onbBack => 'वापस';

  @override
  String get onbCancel => 'रद्द करें';

  @override
  String get onbSignOutTitle => 'साइन आउट करें?';

  @override
  String get onbSignOutBody =>
      'आपकी प्रगति सेव है। जारी रखने के लिए उसी नंबर से फिर साइन इन करें।';

  @override
  String onbStep(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get onbFillRequired =>
      'जारी रखने के लिए अपना नाम, शहर और डिलीवरी क्षेत्र जोड़ें।';

  @override
  String get onbEmailInvalid => 'मान्य ईमेल पता डालें।';

  @override
  String get onbDateOfBirth => 'जन्मतिथि (वैकल्पिक)';

  @override
  String get onbDateOfBirthHint => 'तारीख़ चुनें';

  @override
  String get onbVehicleModelHint => 'जैसे 125cc मोटरसाइकिल';

  @override
  String get onbVehicleFillRequired =>
      'जारी रखने के लिए अपनी नंबर प्लेट और लाइसेंस नंबर जोड़ें।';

  @override
  String onbCannotOpen(String url) {
    return '$url नहीं खुल सका';
  }

  @override
  String get zoneLabel => 'डिलीवरी क्षेत्र';

  @override
  String get zoneHint => 'अपना क्षेत्र चुनें';

  @override
  String get zonePickerTitle => 'आप कहाँ डिलीवर करेंगे?';

  @override
  String get zonePickerSubtitle =>
      'आपको इस क्षेत्र के स्टोर से रिक्वेस्ट मिलेंगी।';

  @override
  String get zoneSearchHint => 'क्षेत्र खोजें';

  @override
  String get zoneEmpty =>
      'आपकी मार्केट में अभी कोई डिलीवरी क्षेत्र चालू नहीं है। सपोर्ट से संपर्क करें।';

  @override
  String get zoneNoMatch => 'आपकी खोज से कोई क्षेत्र मेल नहीं खाता।';

  @override
  String get zoneLoadFailed => 'डिलीवरी क्षेत्र लोड नहीं हो सके।';

  @override
  String get zoneRequired => 'वह क्षेत्र चुनें जहाँ आप डिलीवर करेंगे।';

  @override
  String get docStatusApproved => 'स्वीकृत';

  @override
  String get docStatusRejected => 'नई फोटो चाहिए';

  @override
  String docRejectedReason(String reason) {
    return 'अस्वीकृत: $reason';
  }

  @override
  String get docRejectedNoReason => 'अस्वीकृत। साफ़ फोटो अपलोड करें।';

  @override
  String get docReplace => 'बदलें';

  @override
  String get docReupload => 'फिर अपलोड करें';

  @override
  String docUploadingPercent(int percent) {
    return 'अपलोड हो रहा है $percent%';
  }

  @override
  String get docSaving => 'सेव हो रहा है…';

  @override
  String get docContinue => 'कमाई भुगतान की ओर बढ़ें';

  @override
  String get docFixRejected =>
      'कुछ दस्तावेज़ों के लिए नई फोटो चाहिए। जारी रखने के लिए उन्हें बदलें।';

  @override
  String get docManageTitle => 'आपके दस्तावेज़';

  @override
  String get docManageSubtitle =>
      'हमारी टीम ने जो दस्तावेज़ ठीक करने को कहा है, उसे बदलें।';

  @override
  String get docReplaced => 'दस्तावेज़ अपलोड हो गया। हम जल्द समीक्षा करेंगे।';

  @override
  String get payout2Title => 'कमाई भुगतान';

  @override
  String get payout2FillRequired =>
      'जारी रखने के लिए कमाई भुगतान की सारी जानकारी भरें।';

  @override
  String get payout2BankHint => 'आपके बैंक का नाम';

  @override
  String get payout2WalletHint => 'आपका मोबाइल वॉलेट प्रदाता';

  @override
  String get payout2AccountHint => 'खाता नंबर या IBAN';

  @override
  String get payout2WalletNumberHint => 'वॉलेट से जुड़ा नंबर';

  @override
  String payout2KeepSaved(String masked) {
    return 'सेव किया हुआ नंबर $masked रखने के लिए खाली छोड़ें।';
  }

  @override
  String get payout2Saved => 'कमाई भुगतान की जानकारी सेव हो गई।';

  @override
  String get payout2Reverify =>
      'बदली गई जानकारी अगले भुगतान से पहले हमारी टीम फिर जांचती है।';

  @override
  String get payout2PendingVerification => 'फिर से जांच लंबित';

  @override
  String get payout2Save => 'बदलाव सेव करें';

  @override
  String get payout2Change => 'भुगतान जानकारी बदलें';

  @override
  String get payout2AccountInvalid => 'मान्य खाता नंबर डालें।';

  @override
  String get payout2NoChanges => 'सेव करने के लिए कुछ नहीं।';

  @override
  String get reviewAutoCheck => 'हम अपडेट अपने आप जांचते हैं।';

  @override
  String get reviewRejectedTitle => 'आपके आवेदन में बदलाव ज़रूरी है';

  @override
  String get reviewRejectedSubtitle =>
      'नीचे दी गई चीज़ें ठीक करें और फिर भेजें।';

  @override
  String get reviewRejectedReason => 'हमारी टीम का नोट';

  @override
  String get reviewFixApplication => 'मेरा आवेदन ठीक करें';

  @override
  String get reviewDocumentsToFix => 'बदलने वाले दस्तावेज़';

  @override
  String get reviewSuspendedTitle => 'खाता निलंबित';

  @override
  String get reviewSuspendedSubtitle =>
      'आप अभी डिलीवरी नहीं ले सकते। ज़्यादा जानने के लिए सपोर्ट से संपर्क करें।';

  @override
  String get reviewOpenApp => 'ऐप में जारी रखें';

  @override
  String get reviewStepDocuments2 => 'दस्तावेज़ और कमाई भुगतान';

  @override
  String get reviewApproved => 'आप स्वीकृत हो गए। स्वागत है!';

  @override
  String get reviewContactSupport => 'सपोर्ट से संपर्क करें';

  @override
  String get signIn2Subtitle =>
      'काम शुरू करें, आस-पास के ऑर्डर उठाएं, और हर डिलीवरी पर कमाएं।';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'जारी रखकर आप $terms और $privacy से सहमत होते हैं।';
  }

  @override
  String get signIn2TermsLink => 'राइडर शर्तें';

  @override
  String get signIn2PrivacyLink => 'गोपनीयता नीति';

  @override
  String signIn2ResendIn(int seconds) {
    return '$seconds सेकंड में फिर भेजें';
  }

  @override
  String get signIn2CodeResent => 'हमने आपको नया कोड भेज दिया है।';

  @override
  String signIn2PhoneDigits(int digits) {
    return '$digits अंकों का फ़ोन नंबर डालें।';
  }

  @override
  String get signIn2LoadFailedTitle => 'आप साइन इन हैं';

  @override
  String get signIn2LoadFailed =>
      'हम आपका राइडर खाता लोड नहीं कर सके। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get signIn2PhoneHintIntl => 'कंट्री कोड और नंबर';

  @override
  String get profile2Payout => 'कमाई भुगतान';

  @override
  String get profile2Personal => 'व्यक्तिगत जानकारी';

  @override
  String get profile2EditTitle => 'व्यक्तिगत जानकारी बदलें';

  @override
  String get profile2Saved => 'आपकी जानकारी अपडेट हो गई।';

  @override
  String get profile2Save => 'सेव करें';

  @override
  String get profile2VehicleViaSupport =>
      'अपना वाहन बदलने के लिए सपोर्ट से संपर्क करें ताकि हम दोबारा जांच सकें।';

  @override
  String get profile2ManageDocuments => 'दस्तावेज़ प्रबंधित करें';

  @override
  String get profile2Legal => 'शर्तें और गोपनीयता';

  @override
  String get profile2SignOutBody =>
      'इस फ़ोन पर आपको डिलीवरी रिक्वेस्ट मिलना बंद हो जाएंगी।';

  @override
  String get coreDocOther => 'दस्तावेज़';

  @override
  String get coreVehicleOther => 'वाहन';

  @override
  String coreDistanceKm(String value) {
    return '$value किमी';
  }

  @override
  String coreDistanceMi(String value) {
    return '$value मील';
  }

  @override
  String get coreLoadFailed =>
      'यह लोड नहीं हो सका। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get coreSessionExpired => 'आपका सेशन समाप्त हो गया। फिर साइन इन करें।';

  @override
  String get authErrorBanned =>
      'इस खाते का इस्तेमाल नहीं किया जा सकता। मदद के लिए सपोर्ट से संपर्क करें।';

  @override
  String appTitleBrand(String brand) {
    return '$brand राइडर';
  }

  @override
  String appSignInHeadline(String brand) {
    return '$brand के साथ डिलीवर करें';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'नकद अपने $brand हब में ले जाएं या अपने एरिया मैनेजर के निर्देशानुसार ट्रांसफर करें। दर्ज होते ही आपका बैलेंस यहाँ अपडेट हो जाएगा।';
  }

  @override
  String appSplashFailed(String brand) {
    return 'हम $brand तक नहीं पहुँच सके। अपना कनेक्शन जांचें।';
  }

  @override
  String get locBannerDenied =>
      'इस ऐप के लिए लोकेशन बंद है, इसलिए कस्टमर आपकी डिलीवरी फ़ॉलो नहीं कर सकते।';

  @override
  String get locBannerDeniedForever =>
      'लोकेशन एक्सेस बंद है। सेटिंग्स में इसे चालू करें ताकि कस्टमर आपकी डिलीवरी फ़ॉलो कर सकें।';

  @override
  String get locBannerServiceOff =>
      'लोकेशन सेवाएं बंद हैं। इन्हें चालू करें ताकि कस्टमर आपकी डिलीवरी फ़ॉलो कर सकें।';

  @override
  String get locAllow => 'अनुमति दें';

  @override
  String get locOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get locTurnOn => 'चालू करें';

  @override
  String get locTrackingTitle => 'आपकी लोकेशन शेयर हो रही है';

  @override
  String get locTrackingText =>
      'कस्टमर पूरा होने तक आपकी डिलीवरी फ़ॉलो कर सकता है।';

  @override
  String get locTrackingChannel => 'लाइव डिलीवरी ट्रैकिंग';

  @override
  String get notifChannelJobs => 'डिलीवरी रिक्वेस्ट';

  @override
  String get notifChannelJobsDesc => 'आपके पास नई डिलीवरी रिक्वेस्ट';

  @override
  String get notifChannelUpdates => 'डिलीवरी और खाता अपडेट';

  @override
  String get notifChannelUpdatesDesc =>
      'रद्द हुई डिलीवरी और आपके खाते में बदलाव';

  @override
  String get notifJobCancelled => 'आपको सौंपी गई एक डिलीवरी रद्द हो गई।';

  @override
  String get notifStatusChanged => 'आपके खाते की स्थिति अपडेट हुई।';

  @override
  String get themeAppearance => 'दिखावट';

  @override
  String get themeAppearanceSubtitle => 'चुनें कि ऐप कैसा दिखे।';

  @override
  String get themeSystem => 'डिवाइस सेटिंग इस्तेमाल करें';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String cashEntryCollected(String number) {
    return 'मिला · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'नकद मिला';

  @override
  String get cashEntryHubDeposit => 'हब में जमा किया गया';

  @override
  String get cashEntryBankTransfer => 'बैंक ट्रांसफर';

  @override
  String get cashEntryPayoutDeduction => 'आपकी कमाई से काटा गया';

  @override
  String get cashEntrySettled => 'नकद जमा किया गया';

  @override
  String get cashLoadFailed => 'आपका नकद बैलेंस लोड नहीं हो सका।';

  @override
  String get cashTotalCollected => 'वसूला गया (हमेशा से)';

  @override
  String get cashTotalHandedIn => 'जमा किया गया (हमेशा से)';

  @override
  String get chatButton => 'चैट';

  @override
  String get chatEmpty =>
      'अभी तक कोई मैसेज नहीं है। नमस्ते कहें या रास्ता पूछें।';

  @override
  String get chatHint => 'कस्टमर को मैसेज करें';

  @override
  String get chatLoadFailed => 'चैट नहीं खुल सकी।';

  @override
  String get chatSendFailed => 'मैसेज नहीं भेजा गया। फिर कोशिश करें।';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सक्रिय डिलीवरी',
      one: '1 सक्रिय डिलीवरी',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed => 'आज की कमाई लोड नहीं हो सकी।';

  @override
  String get dashGoOffline => 'ऑफ़लाइन जाएं';

  @override
  String get dashStayOnline => 'उपलब्ध रहें';

  @override
  String get dashOfflineActiveTitle => 'डिलीवरी के बीच में ऑफ़लाइन जाएं?';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी अभी $count डिलीवरी जारी हैं।',
      one: 'आपकी अभी एक डिलीवरी जारी है।',
    );
    return '$_temp0 आपको नई रिक्वेस्ट नहीं मिलेंगी, लेकिन स्वीकार की गई डिलीवरी पूरी करनी होगी।';
  }

  @override
  String get dashOfflineEmpty =>
      'आप ऑफ़लाइन हैं। डिलीवरी रिक्वेस्ट देखने और स्वीकार करने के लिए ऑनलाइन जाएं।';

  @override
  String get dashOfflineStillDelivering =>
      'आप ऑफ़लाइन हैं, लेकिन आपकी मौजूदा डिलीवरी अभी भी सक्रिय है। इसे हमेशा की तरह पूरा करें।';

  @override
  String get dashProfileFailed =>
      'आपका खाता लोड नहीं हो सका। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get dashRequestsFailed => 'आस-पास की रिक्वेस्ट लोड नहीं हो सकीं।';

  @override
  String distanceKm(String value) {
    return '$value किमी';
  }

  @override
  String distanceMi(String value) {
    return '$value मील';
  }

  @override
  String get earnLoadFailed => 'आपकी कमाई लोड नहीं हो सकी।';

  @override
  String get earnStale =>
      'रिफ़्रेश नहीं हो सका — आपके आख़िरी लोड किए गए आंकड़े दिखाए जा रहे हैं।';

  @override
  String get earnPaidOut => 'पहले ही भुगतान हो चुका';

  @override
  String get earnYouOwe => 'आपको देना है';

  @override
  String get earnNetNote =>
      'आपको मिलने वाला = कमाई − आपके पास मौजूद नकद − जो पहले ही भुगतान हो चुका। भुगतान आपकी प्रोफ़ाइल में मौजूद खाते में जाता है।';

  @override
  String get earnYouOweNote =>
      'आपके पास कमाई से ज़्यादा नकद है। अंतर पूरा करने के लिए नकद जमा करें।';

  @override
  String get earnPayoutHistory => 'भुगतान इतिहास';

  @override
  String get earnPayoutsTitle => 'भुगतान';

  @override
  String get earnPayoutsEmpty =>
      'अभी तक कोई भुगतान नहीं है। भेजे जाने के बाद यहाँ दिखेंगे।';

  @override
  String get earnPayoutsFailed => 'आपके भुगतान लोड नहीं हो सके।';

  @override
  String earnPayoutPeriod(String from, String to) {
    return '$from से $to तक';
  }

  @override
  String get earnMethodBank => 'बैंक ट्रांसफर';

  @override
  String get earnMethodWallet => 'मोबाइल वॉलेट';

  @override
  String get earnMethodCash => 'नकद';

  @override
  String get earnMethodOther => 'भुगतान';

  @override
  String get flowArrivedAtStore => 'मैं स्टोर पर हूँ';

  @override
  String get flowStoreKnowsYoureHere => 'स्टोर को पता है कि आप यहाँ हैं।';

  @override
  String get flowBackToHome => 'होम पर वापस जाएं';

  @override
  String get flowCancelledTitle => 'यह ऑर्डर रद्द हो गया';

  @override
  String get flowCancelledBody =>
      'आपको इसे डिलीवर करने की ज़रूरत नहीं है। अगर आपने इसे पहले ही उठा लिया है, तो इसे स्टोर को लौटाएं या सपोर्ट के निर्देशों का पालन करें।';

  @override
  String flowCancelledToast(String number) {
    return 'ऑर्डर $number रद्द हो गया।';
  }

  @override
  String get flowCollectCashLabel => 'डिलीवरी पर नकद वसूलें';

  @override
  String get flowDeliverToLabel => 'डिलीवर करें';

  @override
  String get flowPickupFromLabel => 'पिकअप करें';

  @override
  String get flowDirections => 'दिशा-निर्देश';

  @override
  String get flowGaveUp => 'जॉब वापस कर दी गई। यह दूसरे राइडर को दी गई है।';

  @override
  String get flowGiveUp => 'जॉब छोड़ें';

  @override
  String get flowGiveUpTitle => 'यह जॉब छोड़ें?';

  @override
  String get flowGiveUpBody =>
      'ऑर्डर दूसरे राइडर को वापस चला जाता है। बार-बार ऐसा करने से आपका खाता प्रभावित हो सकता है।';

  @override
  String get flowGiveUpConfirm => 'छोड़ें';

  @override
  String get flowKeepJob => 'जॉब रखें';

  @override
  String get flowProblem => 'समस्या है?';

  @override
  String flowReadySince(String time) {
    return '$time से पैक होकर तैयार है।';
  }

  @override
  String get flowRouteDistanceSum => 'यात्रा दूरी (कुल)';

  @override
  String get flowRouteOrderHint =>
      'सुझाया गया क्रम: पहले सब कुछ उठाएं, फिर डिलीवर करें। दूरी हर यात्रा की अपनी है, मिले-जुले रूट की नहीं।';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टॉप',
      one: '1 स्टॉप',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'स्टोर';

  @override
  String get histCashCollected => 'नकद मिला';

  @override
  String histDeliveredAt(String time) {
    return '$time डिलीवर हुआ';
  }

  @override
  String get histDeliveredOn => 'डिलीवर हुआ';

  @override
  String get histDistance => 'दूरी';

  @override
  String get histDropoff => 'ड्रॉप-ऑफ़';

  @override
  String get histPickup => 'पिकअप';

  @override
  String get histPayment => 'भुगतान';

  @override
  String get histNoneToday => 'आज तक कोई डिलीवरी पूरी नहीं हुई।';

  @override
  String get issueTitle => 'समस्या क्या है?';

  @override
  String get issueSubtitle =>
      'सपोर्ट को यह तुरंत मिलेगा और वे आपसे संपर्क करेंगे।';

  @override
  String get issueCustomerUnreachable => 'कस्टमर से संपर्क नहीं हो सका';

  @override
  String get issueWrongAddress => 'गलत या अस्पष्ट पता';

  @override
  String get issueStoreClosed => 'स्टोर बंद है';

  @override
  String get issueNotReadyLong => 'लंबे इंतज़ार के बाद भी ऑर्डर तैयार नहीं';

  @override
  String get issueVehicleProblem => 'मेरे वाहन में समस्या';

  @override
  String get issueOther => 'कुछ और';

  @override
  String get issueNoteHint => 'जानकारी जोड़ें (वैकल्पिक)';

  @override
  String get issueNoteRequired => 'हमें बताएं क्या हुआ';

  @override
  String get issueSend => 'सपोर्ट को भेजें';

  @override
  String get issueSent => 'रिपोर्ट हो गई। सपोर्ट संपर्क करेगा।';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'रद्द';

  @override
  String get jobCashCapReached =>
      'यह कैश ऑर्डर लेने के लिए आपके पास ज़रूरत से ज़्यादा नकद है। पहले नकद जमा करें।';

  @override
  String get jobDetailsAfterAccept =>
      'स्वीकार करने के बाद कस्टमर का नाम, फ़ोन और पूरा पता दिखेगा।';

  @override
  String get jobDropArea => 'ड्रॉप-ऑफ़ क्षेत्र';

  @override
  String jobEtaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get jobLoadFailed =>
      'यह लोड नहीं हो सका। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get jobNoLongerAvailable => 'यह रिक्वेस्ट अब उपलब्ध नहीं है।';

  @override
  String get jobPayoutLabel => 'आपकी कमाई';

  @override
  String get jobSecondsShort => 'सेकंड';

  @override
  String get jobShowMore => 'और दिखाएं';

  @override
  String get issueGiveUpTitle => 'आप यह जॉब क्यों छोड़ रहे हैं?';

  @override
  String get issueGiveUpSubtitle =>
      'ऑर्डर दूसरे राइडर को वापस चला जाता है और दोबारा आपको नहीं दिया जाएगा।';

  @override
  String get earnPendingPayout => 'भुगतान रास्ते में है';

  @override
  String get earnPayoutPending => 'लंबित';

  @override
  String get coreOnlineTitle => 'आप ऑनलाइन हैं';

  @override
  String get coreOfflineTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get coreOfflineSubtitle => 'रिक्वेस्ट पाने के लिए ऑनलाइन जाएं';

  @override
  String get jobTakenByOther => 'किसी और राइडर ने यह ऑर्डर ले लिया।';

  @override
  String get jobOutOfArea => 'यह ऑर्डर आपके डिलीवरी क्षेत्र के बाहर है।';

  @override
  String get jobUnpaidAccept =>
      'इस ऑर्डर का भुगतान अभी नहीं हुआ है। भुगतान कन्फर्म होते ही यह आपकी लिस्ट में वापस आ जाएगा।';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आपके पास पहले से $count सक्रिय जॉब हैं। दूसरी लेने से पहले एक पूरी करें।',
      one:
          'आपके पास पहले से एक सक्रिय जॉब है। दूसरी लेने से पहले इसे पूरा करें।',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept =>
      'नई रिक्वेस्ट स्वीकार करने के लिए ऑनलाइन जाएं।';

  @override
  String get jobRemovedTitle => 'सपोर्ट ने यह जॉब आपकी लिस्ट से हटा दी';

  @override
  String get jobRemovedBody =>
      'इसे न उठाएं। अगर आपके पास पहले से ऑर्डर है, तो सपोर्ट के निर्देशों का पालन करें।';

  @override
  String jobRemovedToast(String number) {
    return 'ऑर्डर $number को सपोर्ट ने आपकी लिस्ट से हटा दिया।';
  }

  @override
  String jobAssignedToast(String number) {
    return 'सपोर्ट ने आपको ऑर्डर $number सौंपा।';
  }

  @override
  String get podUnpaid =>
      'इस ऑर्डर का भुगतान कन्फर्म नहीं है। इसे न सौंपें: सपोर्ट से संपर्क करें।';

  @override
  String get podCashNotConfirmed =>
      'इस डिलीवरी को पूरा करने से पहले पुष्टि करें कि आपने नकद ले लिया है।';

  @override
  String get offlineTakenTitle => 'आपको ऑफ़लाइन कर दिया गया';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'ऐप ने $minutes मिनट तक चेक-इन नहीं किया (यह बंद था या सिग्नल चला गया), इसलिए आपको रिक्वेस्ट मिलनी बंद हो गई।',
      one:
          'ऐप ने 1 मिनट तक चेक-इन नहीं किया, इसलिए आपको रिक्वेस्ट मिलनी बंद हो गई।',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'सपोर्ट ने आपको ऑफ़लाइन कर दिया। तैयार होने पर फिर से ऑनलाइन जाएं, या सपोर्ट से संपर्क करें।';

  @override
  String get offlineGoOnlineAgain => 'ऑनलाइन जाएं';

  @override
  String get offlineDismiss => 'खारिज करें';

  @override
  String get profileChangedToast => 'आपके खाते का विवरण अपडेट हो गया।';

  @override
  String get zoneChangedToast => 'आपका डिलीवरी क्षेत्र बदल दिया गया।';

  @override
  String get zoneChangeRejectedToast =>
      'आपका क्षेत्र बदलने का अनुरोध स्वीकृत नहीं हुआ।';

  @override
  String get readyTitle => 'ऑनलाइन जाने से पहले';

  @override
  String get readySubtitle => 'ये ठीक करें ताकि आप रिक्वेस्ट न चूकें।';

  @override
  String get readyNotifTitle => 'सूचनाएं';

  @override
  String get readyNotifBody =>
      'ऐप बंद होने पर भी नई रिक्वेस्ट जानने के लिए ज़रूरी।';

  @override
  String get readyLocationTitle => 'लोकेशन';

  @override
  String get readyLocationBody =>
      'आपके पास की रिक्वेस्ट पाने और कस्टमर के साथ अपनी यात्रा शेयर करने के लिए ज़रूरी।';

  @override
  String get readyLocationServiceBody =>
      'आपके फ़ोन पर लोकेशन सेवाएं बंद हैं। इन्हें चालू करें।';

  @override
  String get readyBackgroundTitle => 'बैकग्राउंड में लोकेशन';

  @override
  String get readyBackgroundBody =>
      'फ़ोन लॉक होने पर भी ऑनलाइन रहने के लिए “हमेशा” चुनें।';

  @override
  String get readyBatteryTitle => 'बैटरी ऑप्टिमाइज़ेशन';

  @override
  String get readyBatteryBody =>
      'स्क्रीन बंद होने पर भी ऑनलाइन रहने के लिए ऐप को बैकग्राउंड में चलने दें।';

  @override
  String get readyRequired => 'ज़रूरी';

  @override
  String get readyRecommended => 'सुझाया गया';

  @override
  String get readyDone => 'हो गया';

  @override
  String get readyAllow => 'अनुमति दें';

  @override
  String get readyGoOnline => 'ऑनलाइन जाएं';

  @override
  String get readyGoOnlineAnyway => 'फिर भी ऑनलाइन जाएं';

  @override
  String get onlineServiceTitle => 'आप ऑनलाइन हैं';

  @override
  String get onlineServiceText =>
      'डिलीवरी रिक्वेस्ट का इंतज़ार। रोकने के लिए ऐप में ऑफ़लाइन जाएं।';

  @override
  String get onlineServiceChannel => 'ऑनलाइन स्टेटस';

  @override
  String get navChooseTitle => 'दिशा-निर्देश किसमें खोलें';

  @override
  String get navGoogleMaps => 'Google Maps';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'Apple Maps';

  @override
  String get navRemember => 'मेरी पसंद याद रखें';

  @override
  String get navNoApp => 'मैप्स ऐप नहीं खुल सका।';

  @override
  String get profileNavApp => 'नेविगेशन ऐप';

  @override
  String get profileNavAsk => 'हर बार पूछें';

  @override
  String get flowStageAtCustomer => 'कस्टमर के दरवाज़े पर';

  @override
  String get flowActionHandOver => 'ऑर्डर सौंपें';

  @override
  String flowWaitingFor(String elapsed) {
    return 'कस्टमर का इंतज़ार · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'अगर कस्टमर नहीं आता, तो आप $minutes मिनट बाद ऑर्डर वापस कर सकते हैं।',
      one: 'अगर कस्टमर नहीं आता, तो आप 1 मिनट बाद ऑर्डर वापस कर सकते हैं।',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'आपने काफी देर इंतज़ार कर लिया। अगर कस्टमर अब भी नहीं आया, तो आप ऑर्डर वापस कर सकते हैं।';

  @override
  String get flowCustomerToldArrived =>
      'कस्टमर को बता दिया गया है कि आप दरवाज़े पर हैं।';

  @override
  String get flowCouldntDeliver => 'डिलीवर नहीं हो सका';

  @override
  String get failedTitle => 'आप डिलीवर क्यों नहीं कर सके?';

  @override
  String get failedSubtitle =>
      'ऑर्डर स्टोर वापस चला जाता है। सपोर्ट को तुरंत बता दिया जाता है।';

  @override
  String get failedNoShow => 'कस्टमर वहां नहीं है';

  @override
  String get failedUnreachable => 'कस्टमर से संपर्क नहीं हो सका';

  @override
  String get failedRefused => 'कस्टमर ने ऑर्डर लेने से मना किया';

  @override
  String get failedWrongAddress => 'पता नहीं मिल सका';

  @override
  String get failedUnsafe => 'डिलीवर करना असुरक्षित है';

  @override
  String failedAfterWait(String time) {
    return '$time पर उपलब्ध';
  }

  @override
  String get failedArriveFirst => 'पहले “ड्रॉप-ऑफ़ पर पहुंचे” पर टैप करें';

  @override
  String get failedSend => 'स्टोर वापस करें';

  @override
  String get failedNoteHint => 'क्या हुआ? (वैकल्पिक)';

  @override
  String get flowStageReturning => 'ऑर्डर स्टोर वापस ले जाएं';

  @override
  String flowReturningBody(String store) {
    return 'सपोर्ट को बता दिया गया है। ऑर्डर $store को वापस करें, फिर नीचे पुष्टि करें। सपोर्ट आपसे फिर से कोशिश करने को भी कह सकता है।';
  }

  @override
  String get flowNoCashToCollect => 'इस ऑर्डर के लिए कोई नकद न लें।';

  @override
  String get flowActionReturned => 'मैंने इसे स्टोर वापस कर दिया है';

  @override
  String flowReturnedToast(String number) {
    return 'ऑर्डर $number स्टोर वापस कर दिया गया।';
  }

  @override
  String get flowReturnedTitle => 'स्टोर को वापस कर दिया गया';

  @override
  String get flowReturnedBody =>
      'यह डिलीवरी बंद हो चुकी है। कस्टमर से कुछ भी नहीं लिया गया।';

  @override
  String get flowRetryDelivery =>
      'सपोर्ट ने आपसे डिलीवरी फिर से कोशिश करने को कहा है।';

  @override
  String flowFailedReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get histReturnedBadge => 'वापस किया गया';

  @override
  String get histProofPhoto => 'डिलीवरी फोटो';

  @override
  String get histAssignedAt => 'स्वीकृत';

  @override
  String get histPickedUpAt => 'पिकअप हुआ';

  @override
  String get histCancelledAt => 'रद्द';

  @override
  String profileZonePending(String zone) {
    return '$zone में जाने की मंज़ूरी का इंतज़ार।';
  }

  @override
  String get profileZoneWithdraw => 'वापस लें';

  @override
  String get profileZoneRequested =>
      'क्षेत्र बदलने का अनुरोध भेजा गया। आपका क्षेत्र बदलने से पहले सपोर्ट इसकी समीक्षा करेगा।';

  @override
  String get dashCashCapBanner =>
      'आप अपनी नकद सीमा तक पहुंच गए हैं। फिर से कैश ऑर्डर लेने के लिए नकद जमा करें।';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आप जितने जॉब ले सकते हैं उतने आपके पास पहले से हैं ($count)। नई लेने के लिए एक पूरी करें।',
      one:
          'आप जितने जॉब ले सकते हैं उतने आपके पास पहले से हैं। नई लेने के लिए इसे पूरा करें।',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'काफी समय से ऐप से कोई जानकारी नहीं मिली। ऑनलाइन बने रहने के लिए रीफ्रेश करने को नीचे खींचें।';

  @override
  String get accountDeleteTitle => 'खाता हटाएं';

  @override
  String accountDeleteIntro(int days) {
    return 'पुष्टि करने के $days दिन बाद आपका खाता हटा दिया जाता है। तब तक आप साइन इन करके इसे रद्द कर सकते हैं।';
  }

  @override
  String get accountDeleteIntroNow =>
      'पुष्टि करने के कुछ समय बाद आपका खाता हटा दिया जाता है।';

  @override
  String get accountDeleteWhatGoes => 'हम क्या हटाते हैं';

  @override
  String get accountDeleteWhatStays => 'हम क्या रखते हैं';

  @override
  String get accountDeleteBlockedTitle => 'पहले इन्हें पूरा करें';

  @override
  String get accountDeleteReasonLabel => 'आप क्यों जा रहे हैं? (वैकल्पिक)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'पुष्टि के लिए $word टाइप करें';
  }

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteButton => 'मेरा खाता हटाएं';

  @override
  String get accountDeleteCodeTitle => 'पुष्टि करें कि यह आप हैं';

  @override
  String accountDeleteCodeBody(String phone) {
    return '$phone पर भेजा गया 6 अंकों का कोड डालें।';
  }

  @override
  String get accountDeleteCodeButton => 'पुष्टि करें और हटाएं';

  @override
  String get accountDeletePendingTitle => 'हटाने की प्रक्रिया तय हो गई';

  @override
  String accountDeletePendingBody(String date) {
    return 'आपका खाता $date को हटा दिया जाएगा। तब तक आप अपना मन बदल सकते हैं।';
  }

  @override
  String get accountDeleteCancelButton => 'हटाना रद्द करें';

  @override
  String get accountDeleteCancelled =>
      'हटाना रद्द कर दिया गया। आपका खाता सक्रिय रहेगा।';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'आपका खाता $date को हटा दिया जाएगा। रद्द करने के लिए उससे पहले साइन इन करें।';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'दोबारा साइन इन करके पुष्टि करें कि यह आप हैं।';

  @override
  String get accountDeletePromptTitle => 'आपका खाता हटाने के लिए तय है';

  @override
  String accountDeletePromptBody(String date) {
    return 'इसे $date को हटा दिया जाएगा। क्या आप इसे रखना चाहते हैं?';
  }

  @override
  String get accountDeleteKeepButton => 'मेरा खाता रखें';

  @override
  String get accountDeleteContinueButton => 'हटाना जारी रखें';

  @override
  String get accountDeleteLoadFailed =>
      'आपके खाते का विवरण लोड नहीं हो सका। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get accountDeleteWalletTitle => 'वॉलेट';

  @override
  String get pushPrimerTitle => 'डिलीवरी जॉब न चूकें';

  @override
  String get pushPrimerBody =>
      'सूचनाएं चालू करें ताकि ऐप बैकग्राउंड में होने पर भी नई डिलीवरी जॉब और अपडेट आप तक पहुंचें।';

  @override
  String get pushPrimerAllow => 'सूचनाएं चालू करें';

  @override
  String get pushPrimerLater => 'अभी नहीं';

  @override
  String get commonRetry => 'फिर कोशिश करें';

  @override
  String get profileDeleteAccount => 'खाता हटाएं';

  @override
  String get accountDeleteWalletConsent =>
      'मुझे पता है कि यह बैलेंस खत्म हो जाएगा';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'आपके खाते में अभी भी $amount है। इसे हटाने पर यह राशि खत्म हो जाएगी और बाद में इसका भुगतान नहीं किया जा सकता।';
  }

  @override
  String get parcelBadge => 'पार्सल';

  @override
  String get parcelRequestTitle => 'नया पार्सल अनुरोध';

  @override
  String get parcelSenderFallback => 'भेजने वाला';

  @override
  String get parcelActionHeadToPickup => 'पिकअप की ओर बढ़ें';

  @override
  String get parcelStageToPickup => 'भेजने वाले से पार्सल लें';

  @override
  String get parcelStageReturning => 'पार्सल भेजने वाले को वापस ले जाएं';

  @override
  String get parcelActionReturned => 'पिकअप पते पर वापस';

  @override
  String get parcelCashAtPickup => 'भेजने वाला पिकअप पर नकद भुगतान करता है';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'भेजने वाले से $amount वसूलें';
  }

  @override
  String get parcelCollectCashBody =>
      'भेजने वाला इस पार्सल के लिए नकद भुगतान करता है। जाने से पहले पुष्टि करें कि आपके पास पैसे हैं।';

  @override
  String get parcelCollectCashConfirm => 'मेरे पास नकद है';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count न पढ़े गए मैसेज',
      one: '1 न पढ़ा गया मैसेज',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'मेरे सपोर्ट अनुरोध';

  @override
  String get supportNewTicket => 'नया अनुरोध';

  @override
  String get supportTicketsEmptyBody =>
      'अभी तक कोई सपोर्ट अनुरोध नहीं है। किसी डिलीवरी, अपनी कमाई या अपने खाते के बारे में हमसे पूछें — हम यहीं जवाब देंगे।';

  @override
  String get supportLoadFailed =>
      'हम इसे लोड नहीं कर सके। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get supportNewTitle => 'सपोर्ट से संपर्क करें';

  @override
  String get supportWhatAbout => 'यह किस बारे में है?';

  @override
  String supportAboutJob(String number) {
    return 'जॉब $number के बारे में';
  }

  @override
  String get supportMessageLabel => 'समस्या बताएं';

  @override
  String get supportMessageHint => 'हमें बताएं क्या हुआ। फोटो मदद करती हैं।';

  @override
  String get supportAddPhoto => 'फोटो जोड़ें';

  @override
  String get supportRemovePhoto => 'फोटो हटाएं';

  @override
  String get supportSend => 'भेजें';

  @override
  String get supportSendRequest => 'अनुरोध भेजें';

  @override
  String get supportMessageTooShort =>
      'कृपया थोड़ा और लिखें ताकि हम मदद कर सकें।';

  @override
  String get supportChooseCategory => 'चुनें कि आपका अनुरोध किस बारे में है।';

  @override
  String get supportSendFailed => 'हम वह नहीं भेज सके। फिर कोशिश करें।';

  @override
  String get supportReplyHint => 'जवाब लिखें…';

  @override
  String get supportClose => 'बंद करें';

  @override
  String get supportReopen => 'फिर से खोलें';

  @override
  String get supportClosedNote =>
      'यह अनुरोध बंद है। अगर अब भी मदद चाहिए तो इसे फिर से खोलें।';

  @override
  String get supportYou => 'आप';

  @override
  String get supportAgent => 'सपोर्ट';

  @override
  String get supportStatusOpen => 'सपोर्ट का इंतज़ार';

  @override
  String get supportStatusPending => 'सपोर्ट ने जवाब दिया';

  @override
  String get supportStatusResolved => 'हल हो गया';

  @override
  String get supportStatusClosed => 'बंद';

  @override
  String get offerActionAccept => 'स्वीकार करें';

  @override
  String get offerActionDecline => 'अस्वीकार करें';

  @override
  String get offerExpiredToast => 'इस अनुरोध की समय सीमा समाप्त हो गई है।';

  @override
  String get watchdogTitle => 'आप अब भी ऑनलाइन हैं';

  @override
  String get watchdogBody =>
      'ऐप बंद हो गया था, इसलिए नए जॉब आप तक न पहुंच पाए हों। जॉब मिलते रहने के लिए टैप करें।';

  @override
  String get watchdogChannel => 'ऑनलाइन स्टेटस';

  @override
  String get readyBatteryStrongBody =>
      'इसके बिना, आपका फ़ोन स्क्रीन बंद होने पर ऐप बंद कर सकता है: आपको जॉब मिलना बंद हो जाएगा और आपको ऑफ़लाइन किया जा सकता है।';

  @override
  String get readyJobAlertsTitle => 'जॉब अलर्ट की आवाज़';

  @override
  String get readyJobAlertsMutedBody =>
      'जॉब अलर्ट साइलेंट पर सेट हैं। नई रिक्वेस्ट सुनने के लिए उनकी आवाज़ फिर से चालू करें।';

  @override
  String get readyJobAlertsBlockedBody =>
      'जॉब अलर्ट बंद हैं। उन्हें चालू करें वरना आपको नई रिक्वेस्ट के बारे में पता नहीं चलेगा।';

  @override
  String get readyFullScreenTitle => 'लॉक फ़ोन पर रिक्वेस्ट';

  @override
  String get readyFullScreenBody =>
      'फुल-स्क्रीन अलर्ट की अनुमति दें ताकि फ़ोन लॉक होने पर भी नई रिक्वेस्ट खुले।';

  @override
  String get readyStronglyRecommended => 'अत्यधिक अनुशंसित';

  @override
  String get dashBatteryRisk =>
      'बैटरी सेविंग आपके ऑनलाइन रहने के दौरान ऐप बंद कर सकती है, जिससे आपके जॉब छूट सकते हैं।';

  @override
  String get dashBatteryFix => 'ठीक करें';

  @override
  String get declineOfferTitle => 'क्या इस जॉब को छोड़ना चाहते हैं?';

  @override
  String get declineOfferBody =>
      'अभी इसे छोड़ें और अगर कोई इसे नहीं लेता है तो यह कुछ मिनटों में वापस आ सकती है। इसे अस्वीकार करें और आप इसे फिर नहीं देखेंगे।';

  @override
  String get declineOfferSkip => 'अभी छोड़ें';

  @override
  String get declineOfferNever => 'अस्वीकार करें';

  @override
  String get errArriveFirst =>
      'पहले पते पर \"मैं पहुंच गया\" पर टैप करें, फिर ग्राहक का इंतज़ार करें।';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हार मानने से पहले ग्राहक के लिए $count और मिनट प्रतीक्षा करें।',
      one: 'हार मानने से पहले ग्राहक के लिए 1 और मिनट प्रतीक्षा करें।',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'यह जॉब पहले से ही पूरी या रद्द हो चुकी है।';

  @override
  String get errReturnNotAllowed =>
      'केवल वह जॉब वापस ली जा सकती है जिसकी डिलीवरी विफल हुई हो।';

  @override
  String get errUnassignNotAllowed =>
      'आप जॉब केवल उसे उठाने से पहले ही वापस दे सकते हैं।';

  @override
  String get errZoneRequired => 'वह क्षेत्र चुनें जिसमें आप काम करते हैं।';

  @override
  String get issueTicketTitle => 'समस्या की सूचना दी गई';

  @override
  String get issueTicketBody =>
      'सपोर्ट एक हेल्प अनुरोध में जवाब देगा। जवाब मिलने पर आपको सूचना मिलेगी।';

  @override
  String get issueTicketLater => 'बाद में';

  @override
  String get issueTicketView => 'अनुरोध देखें';

  @override
  String get onbMoreOptions => 'और विकल्प';

  @override
  String get inboxTitle => 'सूचनाएं';

  @override
  String get inboxMarkAllRead => 'सभी को पढ़ा हुआ चिह्नित करें';

  @override
  String get inboxEmpty =>
      'भुगतान, नकद निपटान, दस्तावेज़ समीक्षा और सपोर्ट के जवाब यहां दिखते हैं।';

  @override
  String inboxUnreadCount(int count) {
    return '$count नए';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जवाब',
      one: '1 जवाब',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'इस बीच यह जॉब बदल गई। यहां इसकी मौजूदा स्थिति है।';

  @override
  String get loadErrorOfflineTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get loadErrorOfflineBody =>
      'अपना इंटरनेट कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get loadErrorFailedTitle => 'कुछ गलत हो गया';

  @override
  String get loadErrorFailedBody =>
      'हम इसे लोड नहीं कर सके। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get loadErrorInlineTitle => 'लोड नहीं हो सका';

  @override
  String get loadErrorInlineOfflineBody => 'अपना कनेक्शन जाँचें।';

  @override
  String get loadErrorInlineFailedBody => 'फिर से कोशिश करें।';

  @override
  String get loadErrorMore => 'और लोड नहीं हो सका';

  @override
  String get loadErrorRetry => 'फिर से कोशिश करें';

  @override
  String get loadErrorTryAgain => 'फिर से कोशिश करें';
}
