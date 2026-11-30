// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get actionAccept => 'Kabul et';

  @override
  String get actionClose => 'Kapat';

  @override
  String get actionContinue => 'Devam et';

  @override
  String get actionContinueDelivery => 'Teslimata devam et';

  @override
  String get actionDecline => 'Reddet';

  @override
  String get actionDone => 'Tamam';

  @override
  String get actionGotIt => 'Anladım';

  @override
  String get actionRetry => 'Tekrar dene';

  @override
  String get actionSignOut => 'Çıkış yap';

  @override
  String get actionUpload => 'Yükle';

  @override
  String get actionViewRequest => 'Talebi görüntüle';

  @override
  String get appTitle => 'Taste Delivary Kurye';

  @override
  String applicationRejected(String reason) {
    return 'Başvurunuzda değişiklik gerekiyor: $reason';
  }

  @override
  String get authErrorCodeExpired =>
      'Bu kodun süresi doldu. Yeni bir kod gönderin.';

  @override
  String get authErrorGeneric => 'Giriş yapamadık. Tekrar deneyin.';

  @override
  String get authErrorInvalidPhone => 'Geçerli bir telefon numarası girin.';

  @override
  String get authErrorTooMany =>
      'Çok fazla deneme yapıldı. Birkaç dakika bekleyip tekrar deneyin.';

  @override
  String get authErrorWrongAccount =>
      'Bu numara müşteri veya mağaza olarak kayıtlı. Kurye olmak için farklı bir numara kullanın.';

  @override
  String get authErrorWrongCode =>
      'Bu kod doğru değil. SMS\'i kontrol edip tekrar deneyin.';

  @override
  String badgeCollect(String amount) {
    return '$amount tahsil et';
  }

  @override
  String get badgeDelivered => 'Teslim edildi';

  @override
  String get badgeOnTheWay => 'Yolda';

  @override
  String get badgePrepaid => 'Ön ödemeli';

  @override
  String get cashActivity => 'Son nakit hareketleri';

  @override
  String get cashEmpty =>
      'Henüz nakit tahsilatı yok. Kapıda ödemeli siparişler burada görünür.';

  @override
  String get cashHolding => 'Üzerinizdeki nakit';

  @override
  String get cashHowToSettle => 'Nakit nasıl teslim edilir';

  @override
  String cashLimit(String limit) {
    return '$limit değerine ulaşmadan önce nakdi teslim edin';
  }

  @override
  String get cashOverLimit =>
      'Nakit limitini aştınız. Başka nakit sipariş almadan önce nakdi teslim edin.';

  @override
  String cashSupportPhone(String phone) {
    return 'Sorunuz mu var? $phone numarasını arayın';
  }

  @override
  String get cashTitle => 'Eldeki nakit';

  @override
  String get customerFallback => 'Müşteri';

  @override
  String get dashboardActive => 'Aktif teslimat';

  @override
  String get dashboardAvailable => 'Yakınınızdaki talepler';

  @override
  String get dashboardGreeting => 'Tekrar hoş geldiniz';

  @override
  String get dashboardNoRequests =>
      'Şu anda yakınınızda talep yok. Bir talep geldiğinde sizi bilgilendireceğiz.';

  @override
  String get dashboardRoute => 'Rota';

  @override
  String get dashboardSuspended =>
      'Hesabınız askıya alındı, bu nedenle yeni teslimat alamazsınız. Çözmek için destek ile iletişime geçin.';

  @override
  String get deliveriesNoActive => 'Devam eden teslimat yok.';

  @override
  String get deliveriesNone => 'Henüz teslimat yok.';

  @override
  String get docDrivingLicense => 'Sürücü belgesi';

  @override
  String get docHintLicense => 'Aracınız için geçerli ehliyet';

  @override
  String get docHintNationalId => 'Ön yüz, tüm köşeler görünür olmalı';

  @override
  String get docHintPhoto =>
      'Yüzünüzün net bir fotoğrafı, güneş gözlüğü olmadan';

  @override
  String get docHintRegistration => 'Girdiğiniz plakaya ait ruhsat';

  @override
  String get docNationalId => 'Kimlik belgesi';

  @override
  String get docProfilePhoto => 'Profil fotoğrafı';

  @override
  String get docStatusReview => 'İnceleniyor';

  @override
  String get docVehicleRegistration => 'Araç ruhsatı';

  @override
  String get documentMissing => 'Eksik';

  @override
  String get documentUploaded => 'Yüklendi';

  @override
  String get documentsChooseSource => 'Fotoğraf ekle';

  @override
  String get documentsIncomplete =>
      'Devam etmek için gerekli tüm belgeleri yükleyin.';

  @override
  String get documentsPrivacy =>
      'Belgeleriniz yalnızca kimliğinizi doğrulamak için kullanılır ve müşterilere asla gösterilmez.';

  @override
  String get documentsSubtitle =>
      'Her kurye, hizmete başlamadan önce doğrulanır. Net fotoğraflar daha hızlı onaylanır.';

  @override
  String get documentsTitle => 'Kimliğinizi doğrulayın';

  @override
  String get earningsAllTime => 'Toplam kazanç';

  @override
  String get earningsCashHeld => 'Üzerinizdeki nakit';

  @override
  String get earningsNet => 'Size borçlu olunan';

  @override
  String get earningsPerDelivery => 'Teslimat başına';

  @override
  String get earningsPeriodTotal => 'Kazanç';

  @override
  String get earningsReconciliation => 'Bakiye';

  @override
  String get errorGeneric => 'Bir şeyler ters gitti. Tekrar deneyin.';

  @override
  String get errorOffline =>
      'Çevrimdışısınız. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get fieldAccountHolder => 'Hesap sahibinin adı';

  @override
  String get fieldAccountNumber => 'Hesap numarası veya IBAN';

  @override
  String get fieldBankName => 'Banka';

  @override
  String get fieldCity => 'Şehir';

  @override
  String get fieldEmailOptional => 'E-posta (isteğe bağlı)';

  @override
  String get fieldFullName => 'Ad soyad';

  @override
  String get fieldLicense => 'Sürücü belgesi numarası';

  @override
  String get fieldPhone => 'Telefon';

  @override
  String get fieldPlate => 'Plaka numarası';

  @override
  String get fieldVehicleColor => 'Renk (isteğe bağlı)';

  @override
  String get fieldVehicleModel => 'Marka ve model (isteğe bağlı)';

  @override
  String get fieldWalletName => 'Cüzdan';

  @override
  String get fieldWalletNumber => 'Cüzdan numarası';

  @override
  String get flowActionArrived => 'Teslimat noktasına varıldı';

  @override
  String get flowActionHeadToStore => 'Mağazaya git';

  @override
  String get flowActionPickedUp => 'Siparişi aldım';

  @override
  String get flowActionStartTrip => 'Müşteriye doğru yola çık';

  @override
  String get flowCall => 'Ara';

  @override
  String get flowItems => 'Ürünler';

  @override
  String get flowNoLocation =>
      'Bu durak için konum yok. Yol tarifi için onları arayın.';

  @override
  String get flowNoPhone => 'Bu durak için telefon numarası yok.';

  @override
  String get flowStageAssigned => 'Yeni iş — mağazaya gidin';

  @override
  String get flowStagePickedUp => 'Sipariş alındı';

  @override
  String get flowStageToCustomer => 'Müşteriye doğru yolda';

  @override
  String get flowStageToStore => 'Siparişi al';

  @override
  String get flowStoreNotReady =>
      'Mağaza bu siparişi henüz hazırlamadı. Biraz bekleyip tekrar deneyin.';

  @override
  String get flowStorePreparing => 'Mağaza bu siparişi hâlâ hazırlıyor.';

  @override
  String get flowStoreReady => 'Paketlendi ve teslim alınmaya hazır.';

  @override
  String get helpCall => 'Destek hattını ara';

  @override
  String get helpEmail => 'E-posta';

  @override
  String get helpNoContact =>
      'Destek iletişim bilgileri henüz ayarlanmadı. Bölge yöneticinize sorun.';

  @override
  String get helpPhone => 'Telefon';

  @override
  String get helpSendEmail => 'E-posta gönder';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün',
      one: '1 ürün',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'Dil güncellendi';

  @override
  String get languageSubtitle => 'Uygulamada kullanmak istediğiniz dili seçin.';

  @override
  String get navDeliveries => 'Teslimatlar';

  @override
  String get navEarnings => 'Kazançlar';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navProfile => 'Profil';

  @override
  String get onlineSubtitle => 'Yakındaki talepler alınıyor';

  @override
  String get payoutBank => 'Banka hesabı';

  @override
  String get payoutMobileWallet => 'Mobil cüzdan';

  @override
  String get payoutPrivacy =>
      'Hesap numaraları şifrelenir ve yalnızca size ödeme yapmak için kullanılır.';

  @override
  String get payoutSubmit => 'İnceleme için gönder';

  @override
  String get payoutSubtitle => 'Kazancınızı nereye göndermemizi istersiniz?';

  @override
  String get periodMonth => 'Ay';

  @override
  String get periodWeek => 'Hafta';

  @override
  String get personalSubtitle =>
      'Mağazalar ve müşteriler sizi bu şekilde tanıyacak.';

  @override
  String get personalTitle => 'Bilgileriniz';

  @override
  String podCashConfirmed(String amount) {
    return 'Nakit tahsil edildi · $amount';
  }

  @override
  String get podCollectCashHint =>
      'Siparişi teslim etmeden önce tam tutarı tahsil edin.';

  @override
  String get podComplete => 'Teslimatı tamamla';

  @override
  String podCompleted(String amount) {
    return 'Teslimat tamamlandı · $amount kazandınız';
  }

  @override
  String podConfirmCash(String amount) {
    return '$amount tahsil ettim';
  }

  @override
  String get podConfirmCashFirst => 'Önce nakdi tahsil ettiğinizi onaylayın.';

  @override
  String get podPhotoHint =>
      'İsteğe bağlı — daha sonra bir sorun olursa yardımcı olur';

  @override
  String get podPhotoLabel => 'Teslimat kanıtı';

  @override
  String get podPhotoTitle => 'Kapıda bir fotoğraf çekin';

  @override
  String get podRetake => 'Fotoğrafı yeniden çek';

  @override
  String get podTitle => 'Teslimatı onayla';

  @override
  String get profileAppSection => 'Uygulama';

  @override
  String get profileApproved => 'Onaylı kurye';

  @override
  String get profileArea => 'Bölge';

  @override
  String get profileHelp => 'Yardım ve destek';

  @override
  String get profileLanguage => 'Dil';

  @override
  String get profileRating => 'Puan';

  @override
  String get profileRiderSection => 'Kurye';

  @override
  String profileSince(String year) {
    return '$year yılından beri';
  }

  @override
  String get profileVehicle => 'Araç ve belgeler';

  @override
  String get requestPayout => 'Kazanacağınız tutar';

  @override
  String requestSubtitle(String store) {
    return '$store konumundan teslim al';
  }

  @override
  String get requestSubtitleGeneric => 'Yakınınızda bir teslimat';

  @override
  String get requestTitle => 'Yeni teslimat talebi';

  @override
  String get reviewCheckStatus => 'Durumu kontrol et';

  @override
  String get reviewEta => 'Genellikle 1-2 iş günü içinde';

  @override
  String get reviewNotice =>
      'Bir karar verilir verilmez sizi bilgilendireceğiz.';

  @override
  String get reviewStatusLabel => 'Onay durumu';

  @override
  String get reviewStepApproved => 'Onaylandı — çevrimiçi olun';

  @override
  String get reviewStepApprovedSub =>
      'Teslimat taleplerini kabul etmeye başlayın';

  @override
  String get reviewStepDocumentsSub => 'Yüklendi ve kaydedildi';

  @override
  String get reviewStepPending => 'İnceleniyor';

  @override
  String get reviewStepPendingSub => 'Ekibimiz belgelerinizi kontrol ediyor';

  @override
  String get reviewStepProfile => 'Profil ve araç';

  @override
  String get reviewStepProfileSub => 'Bilgileriniz tamam';

  @override
  String get reviewStillPending =>
      'Hâlâ inceleniyor. Tamamlandığında sizi bilgilendireceğiz.';

  @override
  String get reviewSubtitle =>
      'Başvurunuz ekibimizde. Onaylandığı anda size haber vereceğiz.';

  @override
  String get reviewTitle => 'Başvuru inceleniyor';

  @override
  String routeDropTo(String name) {
    return 'Teslimat · $name';
  }

  @override
  String get routeJobs => 'İşler';

  @override
  String get routeOpenNext => 'Sonraki durağa git';

  @override
  String routePickupAt(String name) {
    return 'Teslim alma · $name';
  }

  @override
  String get routeTitle => 'Rotanız';

  @override
  String get signInChangeNumber => 'Numarayı değiştir';

  @override
  String signInCodeSubtitle(String phone) {
    return '$phone numarasına gönderilen 6 haneli kodu girin.';
  }

  @override
  String get signInCodeTitle => 'Kodu girin';

  @override
  String get signInPhoneHint => 'Telefon numarası';

  @override
  String get signInPhoneSubtitle =>
      'Doğrulamak için size 6 haneli bir kod göndereceğiz.';

  @override
  String get signInPhoneTitle => 'Telefon numaranızı girin';

  @override
  String get signInResend => 'Kodu yeniden gönder';

  @override
  String get signInSendCode => 'Kod gönder';

  @override
  String get signInVerify => 'Doğrula';

  @override
  String get sourceCamera => 'Fotoğraf çek';

  @override
  String get sourceGallery => 'Galeriden seç';

  @override
  String get statCashHeld => 'Tutulan nakit';

  @override
  String get statDeliveries => 'Teslimatlar';

  @override
  String get statDeliveriesToday => 'Bugün';

  @override
  String get statEarnedToday => 'Bugün kazanılan';

  @override
  String get statThisWeek => 'Bu hafta';

  @override
  String get tabActive => 'Aktif';

  @override
  String get tabHistory => 'Geçmiş';

  @override
  String get tabToday => 'Bugün';

  @override
  String get vehicleBicycle => 'Bisiklet';

  @override
  String get vehicleBike => 'Motosiklet';

  @override
  String get vehicleCar => 'Araba';

  @override
  String get vehicleSubtitle => 'Nasıl teslimat yapacaksınız?';

  @override
  String get vehicleTitle => 'Aracınız';

  @override
  String get vehicleType => 'Araç türü';

  @override
  String get vehicleWalk => 'Yürüyerek';

  @override
  String get onbBack => 'Geri';

  @override
  String get onbCancel => 'İptal';

  @override
  String get onbSignOutTitle => 'Çıkış yapılsın mı?';

  @override
  String get onbSignOutBody =>
      'İlerlemeniz kaydedildi. Devam etmek için aynı numarayla tekrar giriş yapın.';

  @override
  String onbStep(int step, int total) {
    return 'Adım $step/$total';
  }

  @override
  String get onbFillRequired =>
      'Devam etmek için adınızı, şehrinizi ve teslimat bölgenizi ekleyin.';

  @override
  String get onbEmailInvalid => 'Geçerli bir e-posta adresi girin.';

  @override
  String get onbDateOfBirth => 'Doğum tarihi (isteğe bağlı)';

  @override
  String get onbDateOfBirthHint => 'Bir tarih seçin';

  @override
  String get onbVehicleModelHint => 'örn. 125cc motosiklet';

  @override
  String get onbVehicleFillRequired =>
      'Devam etmek için plaka ve ehliyet numaranızı ekleyin.';

  @override
  String onbCannotOpen(String url) {
    return '$url açılamadı';
  }

  @override
  String get zoneLabel => 'Teslimat bölgesi';

  @override
  String get zoneHint => 'Bölgenizi seçin';

  @override
  String get zonePickerTitle => 'Nereye teslimat yapacaksınız?';

  @override
  String get zonePickerSubtitle =>
      'Bu bölgedeki mağazalardan talep alacaksınız.';

  @override
  String get zoneSearchHint => 'Bölge ara';

  @override
  String get zoneEmpty =>
      'Pazarınızda henüz açık bir teslimat bölgesi yok. Destek ile iletişime geçin.';

  @override
  String get zoneNoMatch => 'Aramanızla eşleşen bölge yok.';

  @override
  String get zoneLoadFailed => 'Teslimat bölgeleri yüklenemedi.';

  @override
  String get zoneRequired => 'Teslimat yapacağınız bölgeyi seçin.';

  @override
  String get docStatusApproved => 'Onaylandı';

  @override
  String get docStatusRejected => 'Yeni fotoğraf gerekiyor';

  @override
  String docRejectedReason(String reason) {
    return 'Reddedildi: $reason';
  }

  @override
  String get docRejectedNoReason =>
      'Reddedildi. Daha net bir fotoğraf yükleyin.';

  @override
  String get docReplace => 'Değiştir';

  @override
  String get docReupload => 'Yeniden yükle';

  @override
  String docUploadingPercent(int percent) {
    return 'Yükleniyor %$percent';
  }

  @override
  String get docSaving => 'Kaydediliyor…';

  @override
  String get docContinue => 'Kazanç ödeme bilgilerine geç';

  @override
  String get docFixRejected =>
      'Bazı belgeler için yeni fotoğraf gerekiyor. Devam etmek için onları değiştirin.';

  @override
  String get docManageTitle => 'Belgeleriniz';

  @override
  String get docManageSubtitle =>
      'Ekibimizin düzeltmenizi istediği belgeyi değiştirin.';

  @override
  String get docReplaced => 'Belge yüklendi. Kısa süre içinde inceleyeceğiz.';

  @override
  String get payout2Title => 'Kazanç ödemesi';

  @override
  String get payout2FillRequired =>
      'Devam etmek için tüm kazanç ödeme bilgilerini doldurun.';

  @override
  String get payout2BankHint => 'Bankanızın adı';

  @override
  String get payout2WalletHint => 'Mobil cüzdan sağlayıcınız';

  @override
  String get payout2AccountHint => 'Hesap numarası veya IBAN';

  @override
  String get payout2WalletNumberHint => 'Cüzdana bağlı numara';

  @override
  String payout2KeepSaved(String masked) {
    return 'Kayıtlı $masked numarasını korumak için boş bırakın.';
  }

  @override
  String get payout2Saved => 'Kazanç ödeme bilgileri kaydedildi.';

  @override
  String get payout2Reverify =>
      'Değiştirilen bilgiler, bir sonraki ödemenizden önce ekibimiz tarafından yeniden doğrulanır.';

  @override
  String get payout2PendingVerification => 'Yeniden doğrulama bekleniyor';

  @override
  String get payout2Save => 'Değişiklikleri kaydet';

  @override
  String get payout2Change => 'Ödeme bilgilerini değiştir';

  @override
  String get payout2AccountInvalid => 'Geçerli bir hesap numarası girin.';

  @override
  String get payout2NoChanges => 'Kaydedilecek bir şey yok.';

  @override
  String get reviewAutoCheck =>
      'Güncellemeleri otomatik olarak kontrol ediyoruz.';

  @override
  String get reviewRejectedTitle => 'Başvurunuzda değişiklik gerekiyor';

  @override
  String get reviewRejectedSubtitle =>
      'Aşağıdaki öğeleri düzeltip tekrar gönderin.';

  @override
  String get reviewRejectedReason => 'Ekibimizden not';

  @override
  String get reviewFixApplication => 'Başvurumu düzelt';

  @override
  String get reviewDocumentsToFix => 'Değiştirilecek belgeler';

  @override
  String get reviewSuspendedTitle => 'Hesap askıya alındı';

  @override
  String get reviewSuspendedSubtitle =>
      'Şu anda teslimat alamazsınız. Daha fazla bilgi için destek ile iletişime geçin.';

  @override
  String get reviewOpenApp => 'Uygulamaya devam et';

  @override
  String get reviewStepDocuments2 => 'Belgeler ve kazanç ödemesi';

  @override
  String get reviewApproved => 'Onaylandınız. Aramıza hoş geldiniz!';

  @override
  String get reviewContactSupport => 'Destek ile iletişime geç';

  @override
  String get signIn2Subtitle =>
      'Çalışmaya başlayın, yakınınızdaki siparişleri alın ve her teslimat için ödeme kazanın.';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'Devam ederek $terms ve $privacy kabul etmiş olursunuz.';
  }

  @override
  String get signIn2TermsLink => 'Kurye Şartları';

  @override
  String get signIn2PrivacyLink => 'Gizlilik Politikası';

  @override
  String signIn2ResendIn(int seconds) {
    return '$seconds saniye içinde yeniden gönder';
  }

  @override
  String get signIn2CodeResent => 'Size yeni bir kod gönderdik.';

  @override
  String signIn2PhoneDigits(int digits) {
    return '$digits haneli bir telefon numarası girin.';
  }

  @override
  String get signIn2LoadFailedTitle => 'Giriş yaptınız';

  @override
  String get signIn2LoadFailed =>
      'Kurye hesabınızı yükleyemedik. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get signIn2PhoneHintIntl => 'Ülke kodu ve numara';

  @override
  String get profile2Payout => 'Kazanç ödemesi';

  @override
  String get profile2Personal => 'Kişisel bilgiler';

  @override
  String get profile2EditTitle => 'Kişisel bilgileri düzenle';

  @override
  String get profile2Saved => 'Bilgileriniz güncellendi.';

  @override
  String get profile2Save => 'Kaydet';

  @override
  String get profile2VehicleViaSupport =>
      'Aracınızı değiştirmek için yeniden doğrulayabilmemiz adına destek ile iletişime geçin.';

  @override
  String get profile2ManageDocuments => 'Belgeleri yönet';

  @override
  String get profile2Legal => 'Şartlar ve gizlilik';

  @override
  String get profile2SignOutBody =>
      'Bu telefonda teslimat talepleri almayı durduracaksınız.';

  @override
  String get coreDocOther => 'Belge';

  @override
  String get coreVehicleOther => 'Araç';

  @override
  String coreDistanceKm(String value) {
    return '$value km';
  }

  @override
  String coreDistanceMi(String value) {
    return '$value mil';
  }

  @override
  String get coreLoadFailed =>
      'Yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get coreSessionExpired => 'Oturumunuz sona erdi. Tekrar giriş yapın.';

  @override
  String get authErrorBanned =>
      'Bu hesap kullanılamaz. Yardım için destek ile iletişime geçin.';

  @override
  String appTitleBrand(String brand) {
    return '$brand Kurye';
  }

  @override
  String appSignInHeadline(String brand) {
    return '$brand ile teslimat yapın';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'Nakdi $brand merkezinize götürün veya bölge yöneticinizin talimatına göre transfer edin. Kaydedildiğinde bakiyeniz burada güncellenir.';
  }

  @override
  String appSplashFailed(String brand) {
    return '$brand hizmetine ulaşamadık. Bağlantınızı kontrol edin.';
  }

  @override
  String get locBannerDenied =>
      'Bu uygulama için konum kapalı, bu yüzden müşteriler teslimatınızı takip edemez.';

  @override
  String get locBannerDeniedForever =>
      'Konum erişimi engellendi. Müşterilerin teslimatınızı takip edebilmesi için Ayarlar\'dan açın.';

  @override
  String get locBannerServiceOff =>
      'Konum hizmetleri kapalı. Müşterilerin teslimatınızı takip edebilmesi için bunları açın.';

  @override
  String get locAllow => 'İzin ver';

  @override
  String get locOpenSettings => 'Ayarları aç';

  @override
  String get locTurnOn => 'Aç';

  @override
  String get locTrackingTitle => 'Konumunuz paylaşılıyor';

  @override
  String get locTrackingText =>
      'Müşteri, tamamlanana kadar teslimatınızı takip edebilir.';

  @override
  String get locTrackingChannel => 'Canlı teslimat takibi';

  @override
  String get notifChannelJobs => 'Teslimat talepleri';

  @override
  String get notifChannelJobsDesc => 'Yakınınızdaki yeni teslimat talepleri';

  @override
  String get notifChannelUpdates => 'Teslimat ve hesap güncellemeleri';

  @override
  String get notifChannelUpdatesDesc =>
      'İptal edilen teslimatlar ve hesabınızdaki değişiklikler';

  @override
  String get notifJobCancelled => 'Size atanan bir teslimat iptal edildi.';

  @override
  String get notifStatusChanged => 'Hesap durumunuz güncellendi.';

  @override
  String get themeAppearance => 'Görünüm';

  @override
  String get themeAppearanceSubtitle => 'Uygulamanın nasıl görüneceğini seçin.';

  @override
  String get themeSystem => 'Cihaz ayarını kullan';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String cashEntryCollected(String number) {
    return 'Tahsil edildi · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'Nakit tahsil edildi';

  @override
  String get cashEntryHubDeposit => 'Merkeze teslim edildi';

  @override
  String get cashEntryBankTransfer => 'Banka havalesi';

  @override
  String get cashEntryPayoutDeduction => 'Kazancınızdan düşüldü';

  @override
  String get cashEntrySettled => 'Nakit teslim edildi';

  @override
  String get cashLoadFailed => 'Nakit bakiyeniz yüklenemedi.';

  @override
  String get cashTotalCollected => 'Tahsil edilen (toplam)';

  @override
  String get cashTotalHandedIn => 'Teslim edilen (toplam)';

  @override
  String get chatButton => 'Sohbet';

  @override
  String get chatEmpty =>
      'Henüz mesaj yok. Merhaba deyin veya yol tarifi isteyin.';

  @override
  String get chatHint => 'Müşteriye mesaj gönder';

  @override
  String get chatLoadFailed => 'Sohbet açılamadı.';

  @override
  String get chatSendFailed => 'Mesaj gönderilemedi. Tekrar deneyin.';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktif teslimat',
      one: '1 aktif teslimat',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed => 'Bugünün kazancı yüklenemedi.';

  @override
  String get dashGoOffline => 'Çevrimdışı ol';

  @override
  String get dashStayOnline => 'Müsait kal';

  @override
  String get dashOfflineActiveTitle =>
      'Teslimat sırasında çevrimdışı mı olunsun?';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hâlâ devam eden $count teslimatınız var.',
      one: 'Hâlâ devam eden bir teslimatınız var.',
    );
    return '$_temp0 Yeni talep almazsınız, ancak kabul ettiklerinizi tamamlamanız gerekir.';
  }

  @override
  String get dashOfflineEmpty =>
      'Çevrimdışısınız. Teslimat taleplerini görmek ve kabul etmek için çevrimiçi olun.';

  @override
  String get dashOfflineStillDelivering =>
      'Çevrimdışısınız ama mevcut teslimatınız hâlâ aktif. Her zamanki gibi tamamlayın.';

  @override
  String get dashProfileFailed =>
      'Hesabınız yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get dashRequestsFailed => 'Yakındaki talepler yüklenemedi.';

  @override
  String distanceKm(String value) {
    return '$value km';
  }

  @override
  String distanceMi(String value) {
    return '$value mil';
  }

  @override
  String get earnLoadFailed => 'Kazançlarınız yüklenemedi.';

  @override
  String get earnStale => 'Yenilenemedi — son yüklenen değerler gösteriliyor.';

  @override
  String get earnPaidOut => 'Zaten ödendi';

  @override
  String get earnYouOwe => 'Borcunuz';

  @override
  String get earnNetNote =>
      'Size borçlu olunan = kazanç − elinizdeki nakit − zaten ödenen tutar. Ödemeler profilinizdeki hesaba gönderilir.';

  @override
  String get earnYouOweNote =>
      'Kazandığınızdan daha fazla nakit tutuyorsunuz. Farkı kapatmak için nakit teslim edin.';

  @override
  String get earnPayoutHistory => 'Ödeme geçmişi';

  @override
  String get earnPayoutsTitle => 'Ödemeler';

  @override
  String get earnPayoutsEmpty =>
      'Henüz ödeme yok. Gönderildiklerinde burada görünecekler.';

  @override
  String get earnPayoutsFailed => 'Ödemeleriniz yüklenemedi.';

  @override
  String earnPayoutPeriod(String from, String to) {
    return '$from – $to için';
  }

  @override
  String get earnMethodBank => 'Banka havalesi';

  @override
  String get earnMethodWallet => 'Mobil cüzdan';

  @override
  String get earnMethodCash => 'Nakit';

  @override
  String get earnMethodOther => 'Ödeme';

  @override
  String get flowArrivedAtStore => 'Mağazadayım';

  @override
  String get flowStoreKnowsYoureHere => 'Mağaza burada olduğunuzu biliyor.';

  @override
  String get flowBackToHome => 'Ana sayfaya dön';

  @override
  String get flowCancelledTitle => 'Bu sipariş iptal edildi';

  @override
  String get flowCancelledBody =>
      'Teslim etmenize gerek yok. Zaten teslim aldıysanız mağazaya iade edin veya destek talimatlarını izleyin.';

  @override
  String flowCancelledToast(String number) {
    return '$number numaralı sipariş iptal edildi.';
  }

  @override
  String get flowCollectCashLabel => 'Kapıda nakit tahsil et';

  @override
  String get flowDeliverToLabel => 'Teslim edilecek adres';

  @override
  String get flowPickupFromLabel => 'Teslim alınacak yer';

  @override
  String get flowDirections => 'Yol tarifi';

  @override
  String get flowGaveUp => 'İş iade edildi. Diğer kuryelere sunuldu.';

  @override
  String get flowGiveUp => 'İşi bırak';

  @override
  String get flowGiveUpTitle => 'Bu iş bırakılsın mı?';

  @override
  String get flowGiveUpBody =>
      'Sipariş diğer kuryelere geri döner. Bunu sık yapmak hesabınızı etkileyebilir.';

  @override
  String get flowGiveUpConfirm => 'Bırak';

  @override
  String get flowKeepJob => 'İşi tut';

  @override
  String get flowProblem => 'Sorun mu var?';

  @override
  String flowReadySince(String time) {
    return '$time itibarıyla paketlendi ve hazır.';
  }

  @override
  String get flowRouteDistanceSum => 'Toplam sefer mesafesi';

  @override
  String get flowRouteOrderHint =>
      'Önerilen sıra: önce her şeyi teslim alın, sonra teslim edin. Mesafeler, birleşik rota değil her seferin kendi mesafesidir.';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count durak',
      one: '1 durak',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'Mağaza';

  @override
  String get histCashCollected => 'Nakit tahsil edildi';

  @override
  String histDeliveredAt(String time) {
    return '$time teslim edildi';
  }

  @override
  String get histDeliveredOn => 'Teslim edildi';

  @override
  String get histDistance => 'Mesafe';

  @override
  String get histDropoff => 'Teslimat noktası';

  @override
  String get histPickup => 'Teslim alma';

  @override
  String get histPayment => 'Ödeme';

  @override
  String get histNoneToday => 'Bugün henüz tamamlanan teslimat yok.';

  @override
  String get issueTitle => 'Sorun nedir?';

  @override
  String get issueSubtitle =>
      'Destek bunu hemen alır ve sizinle iletişime geçer.';

  @override
  String get issueCustomerUnreachable => 'Müşteriye ulaşılamıyor';

  @override
  String get issueWrongAddress => 'Yanlış veya belirsiz adres';

  @override
  String get issueStoreClosed => 'Mağaza kapalı';

  @override
  String get issueNotReadyLong => 'Uzun bekleyişe rağmen sipariş hazır değil';

  @override
  String get issueVehicleProblem => 'Aracımla ilgili sorun';

  @override
  String get issueOther => 'Başka bir şey';

  @override
  String get issueNoteHint => 'Ayrıntı ekleyin (isteğe bağlı)';

  @override
  String get issueNoteRequired => 'Ne olduğunu bize anlatın';

  @override
  String get issueSend => 'Desteğe gönder';

  @override
  String get issueSent => 'Bildirildi. Destek sizinle iletişime geçecek.';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'İptal edildi';

  @override
  String get jobCashCapReached =>
      'Bu nakit siparişi almak için fazla nakit tutuyorsunuz. Önce nakdi teslim edin.';

  @override
  String get jobDetailsAfterAccept =>
      'Müşteri adı, telefonu ve tam adresi kabul ettikten sonra görünür.';

  @override
  String get jobDropArea => 'Teslimat bölgesi';

  @override
  String jobEtaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk',
      one: '1 dk',
    );
    return '$_temp0';
  }

  @override
  String get jobLoadFailed =>
      'Yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get jobNoLongerAvailable => 'Bu talep artık mevcut değil.';

  @override
  String get jobPayoutLabel => 'Kazancınız';

  @override
  String get jobSecondsShort => 'sn';

  @override
  String get jobShowMore => 'Daha fazla göster';

  @override
  String get issueGiveUpTitle => 'Bu işi neden bırakıyorsunuz?';

  @override
  String get issueGiveUpSubtitle =>
      'Sipariş diğer kuryelere geri döner ve size tekrar sunulmaz.';

  @override
  String get earnPendingPayout => 'Ödeme yolda';

  @override
  String get earnPayoutPending => 'Beklemede';

  @override
  String get coreOnlineTitle => 'Çevrimiçisiniz';

  @override
  String get coreOfflineTitle => 'Çevrimdışısınız';

  @override
  String get coreOfflineSubtitle => 'Talep almak için çevrimiçi olun';

  @override
  String get jobTakenByOther => 'Bu siparişi başka bir kurye aldı.';

  @override
  String get jobOutOfArea => 'Bu sipariş teslimat bölgenizin dışında.';

  @override
  String get jobUnpaidAccept =>
      'Bu siparişin ödemesi henüz yapılmadı. Ödeme onaylandığında listenize geri döner.';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Zaten $count aktif işiniz var. Başka bir tane almadan önce birini tamamlayın.',
      one:
          'Zaten aktif bir işiniz var. Başka bir tane almadan önce onu tamamlayın.',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept =>
      'Yeni talepleri kabul etmek için çevrimiçi olun.';

  @override
  String get jobRemovedTitle => 'Destek bu işi listenizden kaldırdı';

  @override
  String get jobRemovedBody =>
      'Teslim almayın. Siparişi zaten aldıysanız destek ekibinin talimatlarını izleyin.';

  @override
  String jobRemovedToast(String number) {
    return '$number numaralı sipariş destek tarafından listenizden kaldırıldı.';
  }

  @override
  String jobAssignedToast(String number) {
    return 'Destek size $number numaralı siparişi atadı.';
  }

  @override
  String get podUnpaid =>
      'Bu siparişin ödemesi onaylanmadı. Teslim etmeyin: destek ekibiyle iletişime geçin.';

  @override
  String get podCashNotConfirmed =>
      'Bu teslimatı tamamlamadan önce nakdi aldığınızı onaylayın.';

  @override
  String get offlineTakenTitle => 'Çevrimdışına alındınız';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Uygulama $minutes dakikadır bağlantı kurmadı (kapandı veya sinyal kaybetti), bu yüzden talep almayı bıraktınız.',
      one:
          'Uygulama 1 dakikadır bağlantı kurmadı, bu yüzden talep almayı bıraktınız.',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'Destek sizi çevrimdışı yaptı. Hazır olduğunuzda tekrar çevrimiçi olun veya destek ekibiyle iletişime geçin.';

  @override
  String get offlineGoOnlineAgain => 'Çevrimiçi ol';

  @override
  String get offlineDismiss => 'Kapat';

  @override
  String get profileChangedToast => 'Hesap bilgileriniz güncellendi.';

  @override
  String get zoneChangedToast => 'Teslimat bölgeniz değiştirildi.';

  @override
  String get zoneChangeRejectedToast =>
      'Bölge değişikliği talebiniz onaylanmadı.';

  @override
  String get readyTitle => 'Çevrimiçi olmadan önce';

  @override
  String get readySubtitle => 'Talepleri kaçırmamak için bunları düzeltin.';

  @override
  String get readyNotifTitle => 'Bildirimler';

  @override
  String get readyNotifBody =>
      'Uygulama kapalıyken bile yeni talepleri duymak için gerekli.';

  @override
  String get readyLocationTitle => 'Konum';

  @override
  String get readyLocationBody =>
      'Yakınınızdaki talepleri almak ve yolculuğunuzu müşterilerle paylaşmak için gerekli.';

  @override
  String get readyLocationServiceBody =>
      'Telefonunuzda konum servisleri kapalı. Açın.';

  @override
  String get readyBackgroundTitle => 'Arka planda konum';

  @override
  String get readyBackgroundBody =>
      'Telefon kilitliyken çevrimiçi kalmak için \"Her zaman\" seçeneğini seçin.';

  @override
  String get readyBatteryTitle => 'Pil optimizasyonu';

  @override
  String get readyBatteryBody =>
      'Ekran kapalıyken çevrimiçi kalabilmeniz için uygulamanın arka planda çalışmasına izin verin.';

  @override
  String get readyRequired => 'Zorunlu';

  @override
  String get readyRecommended => 'Önerilir';

  @override
  String get readyDone => 'Tamam';

  @override
  String get readyAllow => 'İzin ver';

  @override
  String get readyGoOnline => 'Çevrimiçi ol';

  @override
  String get readyGoOnlineAnyway => 'Yine de çevrimiçi ol';

  @override
  String get onlineServiceTitle => 'Çevrimiçisiniz';

  @override
  String get onlineServiceText =>
      'Teslimat talepleri bekleniyor. Durdurmak için uygulamadan çevrimdışı olun.';

  @override
  String get onlineServiceChannel => 'Çevrimiçi durumu';

  @override
  String get navChooseTitle => 'Yol tarifini şurada aç';

  @override
  String get navGoogleMaps => 'Google Maps';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'Apple Maps';

  @override
  String get navRemember => 'Seçimimi hatırla';

  @override
  String get navNoApp => 'Bir harita uygulaması açılamadı.';

  @override
  String get profileNavApp => 'Navigasyon uygulaması';

  @override
  String get profileNavAsk => 'Her seferinde sor';

  @override
  String get flowStageAtCustomer => 'Müşterinin kapısında';

  @override
  String get flowActionHandOver => 'Siparişi teslim et';

  @override
  String flowWaitingFor(String elapsed) {
    return 'Müşteri bekleniyor · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Müşteri gelmezse siparişi $minutes dakika sonra iade edebilirsiniz.',
      one: 'Müşteri gelmezse siparişi 1 dakika sonra iade edebilirsiniz.',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'Yeterince beklediniz. Müşteri hâlâ gelmediyse siparişi iade edebilirsiniz.';

  @override
  String get flowCustomerToldArrived =>
      'Müşteriye kapıda olduğunuz bildirildi.';

  @override
  String get flowCouldntDeliver => 'Teslim edilemedi';

  @override
  String get failedTitle => 'Neden teslim edemediniz?';

  @override
  String get failedSubtitle =>
      'Sipariş mağazaya geri döner. Destek ekibine hemen haber verilir.';

  @override
  String get failedNoShow => 'Müşteri orada değil';

  @override
  String get failedUnreachable => 'Müşteriye ulaşılamıyor';

  @override
  String get failedRefused => 'Müşteri siparişi reddetti';

  @override
  String get failedWrongAddress => 'Adres bulunamıyor';

  @override
  String get failedUnsafe => 'Teslimat güvenli değil';

  @override
  String failedAfterWait(String time) {
    return '$time itibarıyla kullanılabilir';
  }

  @override
  String get failedArriveFirst =>
      'Önce \"Teslimat noktasına vardım\" seçeneğine dokunun';

  @override
  String get failedSend => 'Mağazaya iade et';

  @override
  String get failedNoteHint => 'Ne oldu? (isteğe bağlı)';

  @override
  String get flowStageReturning => 'Siparişi mağazaya geri götürün';

  @override
  String flowReturningBody(String store) {
    return 'Destek bilgilendirildi. Siparişi $store adresine geri götürün, ardından aşağıdan onaylayın. Destek sizden tekrar denemenizi de isteyebilir.';
  }

  @override
  String get flowNoCashToCollect => 'Bu sipariş için nakit tahsil etmeyin.';

  @override
  String get flowActionReturned => 'Mağazaya geri götürdüm';

  @override
  String flowReturnedToast(String number) {
    return '$number numaralı sipariş mağazaya iade edildi.';
  }

  @override
  String get flowReturnedTitle => 'Mağazaya iade edildi';

  @override
  String get flowReturnedBody =>
      'Bu teslimat kapatıldı. Müşteriden hiçbir ücret tahsil edilmedi.';

  @override
  String get flowRetryDelivery => 'Destek, teslimatı tekrar denemenizi istedi.';

  @override
  String flowFailedReason(String reason) {
    return 'Neden: $reason';
  }

  @override
  String get histReturnedBadge => 'İade edildi';

  @override
  String get histProofPhoto => 'Teslimat fotoğrafı';

  @override
  String get histAssignedAt => 'Kabul edildi';

  @override
  String get histPickedUpAt => 'Teslim alındı';

  @override
  String get histCancelledAt => 'İptal edildi';

  @override
  String profileZonePending(String zone) {
    return '$zone bölgesine geçiş için onay bekleniyor.';
  }

  @override
  String get profileZoneWithdraw => 'Geri çek';

  @override
  String get profileZoneRequested =>
      'Bölge değişikliği gönderildi. Bölgeniz değişmeden önce destek ekibi inceleyecek.';

  @override
  String get dashCashCapBanner =>
      'Nakit limitinize ulaştınız. Nakit sipariş almaya devam etmek için nakdi teslim edin.';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'İzin verilen en fazla iş sayısını ($count) taşıyorsunuz. Yeni bir tane almak için birini tamamlayın.',
      one:
          'İzin verilen en fazla iş sayısını taşıyorsunuz. Yeni bir tane almak için onu tamamlayın.',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'Uygulamadan bir süredir veri alamadık. Çevrimiçi kalmak için aşağı çekip yenileyin.';

  @override
  String get accountDeleteTitle => 'Hesabı sil';

  @override
  String accountDeleteIntro(int days) {
    return 'Onayladıktan $days gün sonra hesabınız silinir. O zamana kadar giriş yapıp iptal edebilirsiniz.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Onayladıktan kısa bir süre sonra hesabınız silinir.';

  @override
  String get accountDeleteWhatGoes => 'Neleri sileriz';

  @override
  String get accountDeleteWhatStays => 'Neleri saklarız';

  @override
  String get accountDeleteBlockedTitle => 'Önce bunları tamamlayın';

  @override
  String get accountDeleteReasonLabel => 'Neden ayrılıyorsunuz? (isteğe bağlı)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Onaylamak için $word yazın';
  }

  @override
  String get accountDeleteConfirmWord => 'SİL';

  @override
  String get accountDeleteButton => 'Hesabımı sil';

  @override
  String get accountDeleteCodeTitle => 'Sizin olduğunuzu onaylayın';

  @override
  String accountDeleteCodeBody(String phone) {
    return '$phone numarasına gönderdiğimiz 6 haneli kodu girin.';
  }

  @override
  String get accountDeleteCodeButton => 'Onayla ve sil';

  @override
  String get accountDeletePendingTitle => 'Silme işlemi planlandı';

  @override
  String accountDeletePendingBody(String date) {
    return 'Hesabınız $date tarihinde silinecek. O zamana kadar fikrinizi değiştirebilirsiniz.';
  }

  @override
  String get accountDeleteCancelButton => 'Silme işlemini iptal et';

  @override
  String get accountDeleteCancelled =>
      'Silme işlemi iptal edildi. Hesabınız aktif kalmaya devam ediyor.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Hesabınız $date tarihinde silinecek. İptal etmek için o tarihten önce giriş yapın.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Tekrar giriş yaparak sizin olduğunuzu onaylayın.';

  @override
  String get accountDeletePromptTitle => 'Hesabınızın silinmesi planlandı';

  @override
  String accountDeletePromptBody(String date) {
    return '$date tarihinde silinecek. Hesabınızı tutmak ister misiniz?';
  }

  @override
  String get accountDeleteKeepButton => 'Hesabımı tut';

  @override
  String get accountDeleteContinueButton => 'Silme işlemine devam et';

  @override
  String get accountDeleteLoadFailed =>
      'Hesap bilgileriniz yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get accountDeleteWalletTitle => 'Cüzdan';

  @override
  String get pushPrimerTitle => 'Teslimat işlerini kaçırmayın';

  @override
  String get pushPrimerBody =>
      'Uygulama arka plandayken bile yeni teslimat işlerinin ve güncellemelerin size ulaşması için bildirimleri açın.';

  @override
  String get pushPrimerAllow => 'Bildirimleri aç';

  @override
  String get pushPrimerLater => 'Şimdi değil';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get profileDeleteAccount => 'Hesabı sil';

  @override
  String get accountDeleteWalletConsent =>
      'Bu bakiyeyi kaybedeceğimi anlıyorum';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Hesabınızda hâlâ $amount var. Hesabı silmek bu tutardan vazgeçmeniz anlamına gelir ve sonrasında ödemesi yapılamaz.';
  }

  @override
  String get parcelBadge => 'Paket';

  @override
  String get parcelRequestTitle => 'Yeni paket talebi';

  @override
  String get parcelSenderFallback => 'Gönderen';

  @override
  String get parcelActionHeadToPickup => 'Teslim alma noktasına git';

  @override
  String get parcelStageToPickup => 'Paketi göndericiden teslim alın';

  @override
  String get parcelStageReturning => 'Paketi göndericiye geri götürün';

  @override
  String get parcelActionReturned => 'Teslim alma adresine geri döndüm';

  @override
  String get parcelCashAtPickup => 'Gönderici teslim almada nakit öder';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'Göndericiden $amount tahsil edin';
  }

  @override
  String get parcelCollectCashBody =>
      'Gönderici bu paket için nakit ödeme yapıyor. Ayrılmadan önce parayı aldığınızı onaylayın.';

  @override
  String get parcelCollectCashConfirm => 'Nakdi aldım';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count okunmamış mesaj',
      one: '1 okunmamış mesaj',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'Destek taleplerim';

  @override
  String get supportNewTicket => 'Yeni talep';

  @override
  String get supportTicketsEmptyBody =>
      'Henüz destek talebi yok. Bir teslimat, kazançlarınız veya hesabınız hakkında bize sorun — buradan yanıtlarız.';

  @override
  String get supportLoadFailed =>
      'Bu yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get supportNewTitle => 'Destekle iletişime geç';

  @override
  String get supportWhatAbout => 'Ne hakkında?';

  @override
  String supportAboutJob(String number) {
    return '$number numaralı iş hakkında';
  }

  @override
  String get supportMessageLabel => 'Sorunu açıklayın';

  @override
  String get supportMessageHint =>
      'Ne olduğunu anlatın. Fotoğraflar yardımcı olur.';

  @override
  String get supportAddPhoto => 'Fotoğraf ekle';

  @override
  String get supportRemovePhoto => 'Fotoğrafı kaldır';

  @override
  String get supportSend => 'Gönder';

  @override
  String get supportSendRequest => 'Talebi gönder';

  @override
  String get supportMessageTooShort =>
      'Yardımcı olabilmemiz için lütfen biraz daha yazın.';

  @override
  String get supportChooseCategory => 'Talebinizin ne hakkında olduğunu seçin.';

  @override
  String get supportSendFailed => 'Bu gönderilemedi. Tekrar deneyin.';

  @override
  String get supportReplyHint => 'Bir yanıt yazın…';

  @override
  String get supportClose => 'Kapat';

  @override
  String get supportReopen => 'Yeniden aç';

  @override
  String get supportClosedNote =>
      'Bu talep kapatıldı. Hâlâ yardıma ihtiyacınız varsa yeniden açın.';

  @override
  String get supportYou => 'Siz';

  @override
  String get supportAgent => 'Destek';

  @override
  String get supportStatusOpen => 'Destek bekleniyor';

  @override
  String get supportStatusPending => 'Destek yanıtladı';

  @override
  String get supportStatusResolved => 'Çözüldü';

  @override
  String get supportStatusClosed => 'Kapatıldı';

  @override
  String get offerActionAccept => 'Kabul et';

  @override
  String get offerActionDecline => 'Reddet';

  @override
  String get offerExpiredToast => 'Bu talebin süresi doldu.';

  @override
  String get watchdogTitle => 'Hâlâ çevrimiçisiniz';

  @override
  String get watchdogBody =>
      'Uygulama kapandığı için yeni işler size ulaşmayabilir. İşleri almaya devam etmek için dokunun.';

  @override
  String get watchdogChannel => 'Çevrimiçi durumu';

  @override
  String get readyBatteryStrongBody =>
      'Bu olmadan, telefonunuz ekran kapalıyken uygulamayı kapatabilir: iş almayı durdurursunuz ve çevrimdışı bırakılabilirsiniz.';

  @override
  String get readyJobAlertsTitle => 'İş uyarı sesi';

  @override
  String get readyJobAlertsMutedBody =>
      'İş uyarıları sessize alınmış. Yeni talepleri duyabilmek için seslerini tekrar açın.';

  @override
  String get readyJobAlertsBlockedBody =>
      'İş uyarıları kapalı. Açın, yoksa yeni taleplerden haberdar olamazsınız.';

  @override
  String get readyFullScreenTitle => 'Kilitli telefonda talepler';

  @override
  String get readyFullScreenBody =>
      'Telefonunuz kilitliyken bile yeni bir talebin açılabilmesi için tam ekran uyarılara izin verin.';

  @override
  String get readyStronglyRecommended => 'Kesinlikle önerilir';

  @override
  String get dashBatteryRisk =>
      'Pil tasarrufu, siz çevrimiçiyken uygulamayı kapatabilir ve işleri kaçırabilirsiniz.';

  @override
  String get dashBatteryFix => 'Düzelt';

  @override
  String get declineOfferTitle => 'Bu iş atlansın mı?';

  @override
  String get declineOfferBody =>
      'Şimdilik atlayın, kimse almazsa birkaç dakika içinde geri gelebilir. Reddederseniz bir daha görmezsiniz.';

  @override
  String get declineOfferSkip => 'Şimdilik atla';

  @override
  String get declineOfferNever => 'Reddet';

  @override
  String get errArriveFirst =>
      'Önce adreste \"Vardım\" seçeneğine dokunun, ardından müşteriyi bekleyin.';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vazgeçmeden önce müşteri için $count dakika daha bekleyin.',
      one: 'Vazgeçmeden önce müşteri için 1 dakika daha bekleyin.',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'Bu iş zaten tamamlandı veya iptal edildi.';

  @override
  String get errReturnNotAllowed =>
      'Yalnızca teslimatı başarısız olan bir iş geri alınabilir.';

  @override
  String get errUnassignNotAllowed =>
      'Bir işi yalnızca teslim almadan önce geri verebilirsiniz.';

  @override
  String get errZoneRequired => 'Çalıştığınız bölgeyi seçin.';

  @override
  String get issueTicketTitle => 'Sorun bildirildi';

  @override
  String get issueTicketBody =>
      'Destek bir yardım talebi üzerinden yanıt verecek. Yanıtladıklarında bir bildirim alacaksınız.';

  @override
  String get issueTicketLater => 'Daha sonra';

  @override
  String get issueTicketView => 'Talebi görüntüle';

  @override
  String get onbMoreOptions => 'Daha fazla seçenek';

  @override
  String get inboxTitle => 'Bildirimler';

  @override
  String get inboxMarkAllRead => 'Tümünü okundu olarak işaretle';

  @override
  String get inboxEmpty =>
      'Ödemeler, nakit mutabakatları, belge incelemeleri ve destek yanıtları burada görünür.';

  @override
  String inboxUnreadCount(int count) {
    return '$count yeni';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yanıt',
      one: '1 yanıt',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'Bu iş bu süre zarfında değişti. İşte şu anki durumu.';

  @override
  String get loadErrorOfflineTitle => 'Çevrimdışısınız';

  @override
  String get loadErrorOfflineBody =>
      'İnternet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get loadErrorFailedTitle => 'Bir şeyler ters gitti';

  @override
  String get loadErrorFailedBody =>
      'Bu yüklenemedi. Lütfen birazdan tekrar deneyin.';

  @override
  String get loadErrorInlineTitle => 'Yüklenemedi';

  @override
  String get loadErrorInlineOfflineBody => 'Bağlantınızı kontrol edin.';

  @override
  String get loadErrorInlineFailedBody => 'Lütfen tekrar deneyin.';

  @override
  String get loadErrorMore => 'Daha fazlası yüklenemedi';

  @override
  String get loadErrorRetry => 'Tekrar dene';

  @override
  String get loadErrorTryAgain => 'Tekrar dene';
}
