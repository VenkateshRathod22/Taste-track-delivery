// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get actionAccept => 'Accept';

  @override
  String get actionClose => 'Close';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionContinueDelivery => 'Continue delivery';

  @override
  String get actionDecline => 'Decline';

  @override
  String get actionDone => 'Done';

  @override
  String get actionGotIt => 'Got it';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionSignOut => 'Sign out';

  @override
  String get actionUpload => 'Upload';

  @override
  String get actionViewRequest => 'View request';

  @override
  String get appTitle => 'Taste Delivary Rider';

  @override
  String applicationRejected(String reason) {
    return 'Your application needs changes: $reason';
  }

  @override
  String get authErrorCodeExpired => 'This code has expired. Send a new one.';

  @override
  String get authErrorGeneric => 'We couldn\'t sign you in. Try again.';

  @override
  String get authErrorInvalidPhone => 'Enter a valid phone number.';

  @override
  String get authErrorTooMany =>
      'Too many attempts. Wait a few minutes and try again.';

  @override
  String get authErrorWrongAccount =>
      'This number is registered as a customer or store. Use a different number to ride.';

  @override
  String get authErrorWrongCode =>
      'That code isn\'t right. Check the SMS and try again.';

  @override
  String badgeCollect(String amount) {
    return 'Collect $amount';
  }

  @override
  String get badgeDelivered => 'Delivered';

  @override
  String get badgeOnTheWay => 'On the way';

  @override
  String get badgePrepaid => 'Prepaid';

  @override
  String get cashActivity => 'Recent cash activity';

  @override
  String get cashEmpty =>
      'No cash collected yet. Cash-on-delivery orders show up here.';

  @override
  String get cashHolding => 'Cash you\'re holding';

  @override
  String get cashHowToSettle => 'How to hand in cash';

  @override
  String cashLimit(String limit) {
    return 'Hand in cash before you reach $limit';
  }

  @override
  String get cashOverLimit =>
      'You\'re over the cash limit. Hand in cash before taking more cash orders.';

  @override
  String cashSupportPhone(String phone) {
    return 'Questions? Call $phone';
  }

  @override
  String get cashTitle => 'Cash in hand';

  @override
  String get customerFallback => 'Customer';

  @override
  String get dashboardActive => 'Active delivery';

  @override
  String get dashboardAvailable => 'Requests near you';

  @override
  String get dashboardGreeting => 'Welcome back';

  @override
  String get dashboardNoRequests =>
      'No requests nearby right now. We\'ll notify you when one comes in.';

  @override
  String get dashboardRoute => 'Route';

  @override
  String get dashboardSuspended =>
      'Your account is suspended, so you can\'t take new deliveries. Contact support to sort it out.';

  @override
  String get deliveriesNoActive => 'No deliveries in progress.';

  @override
  String get deliveriesNone => 'No deliveries yet.';

  @override
  String get docDrivingLicense => 'Driving licence';

  @override
  String get docHintLicense => 'Valid licence for your vehicle';

  @override
  String get docHintNationalId => 'Front side, all corners visible';

  @override
  String get docHintPhoto => 'A clear photo of your face, no sunglasses';

  @override
  String get docHintRegistration =>
      'Registration card for the plate you entered';

  @override
  String get docNationalId => 'National ID';

  @override
  String get docProfilePhoto => 'Profile photo';

  @override
  String get docStatusReview => 'In review';

  @override
  String get docVehicleRegistration => 'Vehicle registration';

  @override
  String get documentMissing => 'Missing';

  @override
  String get documentUploaded => 'Uploaded';

  @override
  String get documentsChooseSource => 'Add a photo';

  @override
  String get documentsIncomplete =>
      'Upload every required document to continue.';

  @override
  String get documentsPrivacy =>
      'Your documents are used only to verify you and are never shown to customers.';

  @override
  String get documentsSubtitle =>
      'Every rider is verified before going live. Clear photos get approved faster.';

  @override
  String get documentsTitle => 'Verify your identity';

  @override
  String get earningsAllTime => 'Earned (all time)';

  @override
  String get earningsCashHeld => 'Cash you\'re holding';

  @override
  String get earningsNet => 'Owed to you';

  @override
  String get earningsPerDelivery => 'Per delivery';

  @override
  String get earningsPeriodTotal => 'Earned';

  @override
  String get earningsReconciliation => 'Balance';

  @override
  String get errorGeneric => 'Something went wrong. Try again.';

  @override
  String get errorOffline =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get fieldAccountHolder => 'Account holder name';

  @override
  String get fieldAccountNumber => 'Account number or IBAN';

  @override
  String get fieldBankName => 'Bank';

  @override
  String get fieldCity => 'City';

  @override
  String get fieldEmailOptional => 'Email (optional)';

  @override
  String get fieldFullName => 'Full name';

  @override
  String get fieldLicense => 'Driving licence number';

  @override
  String get fieldPhone => 'Phone';

  @override
  String get fieldPlate => 'Plate number';

  @override
  String get fieldVehicleColor => 'Colour (optional)';

  @override
  String get fieldVehicleModel => 'Make & model (optional)';

  @override
  String get fieldWalletName => 'Wallet';

  @override
  String get fieldWalletNumber => 'Wallet number';

  @override
  String get flowActionArrived => 'Arrived at drop-off';

  @override
  String get flowActionHeadToStore => 'Head to the store';

  @override
  String get flowActionPickedUp => 'I\'ve picked up the order';

  @override
  String get flowActionStartTrip => 'Start trip to customer';

  @override
  String get flowCall => 'Call';

  @override
  String get flowItems => 'Items';

  @override
  String get flowNoLocation =>
      'No location for this stop. Call them for directions.';

  @override
  String get flowNoPhone => 'No phone number for this stop.';

  @override
  String get flowStageAssigned => 'New job — head to the store';

  @override
  String get flowStagePickedUp => 'Order collected';

  @override
  String get flowStageToCustomer => 'On the way to the customer';

  @override
  String get flowStageToStore => 'Collect the order';

  @override
  String get flowStoreNotReady =>
      'The store hasn\'t packed this order yet. Wait a moment and try again.';

  @override
  String get flowStorePreparing => 'The store is still preparing this order.';

  @override
  String get flowStoreReady => 'Packed and ready for pickup.';

  @override
  String get helpCall => 'Call support';

  @override
  String get helpEmail => 'Email';

  @override
  String get helpNoContact =>
      'Support contact details haven\'t been set up yet. Ask your area manager.';

  @override
  String get helpPhone => 'Phone';

  @override
  String get helpSendEmail => 'Send an email';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'Language updated';

  @override
  String get languageSubtitle =>
      'Choose the language you want to use in the app.';

  @override
  String get navDeliveries => 'Deliveries';

  @override
  String get navEarnings => 'Earnings';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profile';

  @override
  String get onlineSubtitle => 'Receiving nearby requests';

  @override
  String get payoutBank => 'Bank account';

  @override
  String get payoutMobileWallet => 'Mobile wallet';

  @override
  String get payoutPrivacy =>
      'Account numbers are encrypted and only used to pay you.';

  @override
  String get payoutSubmit => 'Submit for review';

  @override
  String get payoutSubtitle => 'Where should we send your earnings?';

  @override
  String get periodMonth => 'Month';

  @override
  String get periodWeek => 'Week';

  @override
  String get personalSubtitle =>
      'This is how stores and customers will recognise you.';

  @override
  String get personalTitle => 'Your details';

  @override
  String podCashConfirmed(String amount) {
    return 'Cash collected · $amount';
  }

  @override
  String get podCollectCashHint =>
      'Collect the exact amount before handing over the order.';

  @override
  String get podComplete => 'Complete delivery';

  @override
  String podCompleted(String amount) {
    return 'Delivery complete · you earned $amount';
  }

  @override
  String podConfirmCash(String amount) {
    return 'I collected $amount';
  }

  @override
  String get podConfirmCashFirst => 'Confirm you collected the cash first.';

  @override
  String get podPhotoHint => 'Optional — helps if there\'s a question later';

  @override
  String get podPhotoLabel => 'Proof of delivery';

  @override
  String get podPhotoTitle => 'Take a photo at the door';

  @override
  String get podRetake => 'Retake photo';

  @override
  String get podTitle => 'Confirm delivery';

  @override
  String get profileAppSection => 'App';

  @override
  String get profileApproved => 'Approved rider';

  @override
  String get profileArea => 'Area';

  @override
  String get profileHelp => 'Help & support';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileRating => 'Rating';

  @override
  String get profileRiderSection => 'Rider';

  @override
  String profileSince(String year) {
    return 'Since $year';
  }

  @override
  String get profileVehicle => 'Vehicle & documents';

  @override
  String get requestPayout => 'You\'ll earn';

  @override
  String requestSubtitle(String store) {
    return 'Pick up at $store';
  }

  @override
  String get requestSubtitleGeneric => 'A delivery near you';

  @override
  String get requestTitle => 'New delivery request';

  @override
  String get reviewCheckStatus => 'Check status';

  @override
  String get reviewEta => 'Usually within 1–2 business days';

  @override
  String get reviewNotice =>
      'We\'ll notify you as soon as there\'s a decision.';

  @override
  String get reviewStatusLabel => 'Approval status';

  @override
  String get reviewStepApproved => 'Approved — go online';

  @override
  String get reviewStepApprovedSub => 'Start accepting delivery requests';

  @override
  String get reviewStepDocumentsSub => 'Uploaded and saved';

  @override
  String get reviewStepPending => 'Under review';

  @override
  String get reviewStepPendingSub => 'Our team is checking your documents';

  @override
  String get reviewStepProfile => 'Profile & vehicle';

  @override
  String get reviewStepProfileSub => 'Your details are complete';

  @override
  String get reviewStillPending =>
      'Still under review. We\'ll notify you when it\'s done.';

  @override
  String get reviewSubtitle =>
      'Your application is with our team. We\'ll let you know the moment you\'re approved.';

  @override
  String get reviewTitle => 'Application under review';

  @override
  String routeDropTo(String name) {
    return 'Drop · $name';
  }

  @override
  String get routeJobs => 'Jobs';

  @override
  String get routeOpenNext => 'Go to next stop';

  @override
  String routePickupAt(String name) {
    return 'Pick up · $name';
  }

  @override
  String get routeTitle => 'Your route';

  @override
  String get signInChangeNumber => 'Change number';

  @override
  String signInCodeSubtitle(String phone) {
    return 'Enter the 6-digit code we sent to $phone.';
  }

  @override
  String get signInCodeTitle => 'Enter the code';

  @override
  String get signInPhoneHint => 'Phone number';

  @override
  String get signInPhoneSubtitle =>
      'We\'ll text you a 6-digit code to verify it.';

  @override
  String get signInPhoneTitle => 'Enter your phone';

  @override
  String get signInResend => 'Resend code';

  @override
  String get signInSendCode => 'Send code';

  @override
  String get signInVerify => 'Verify';

  @override
  String get sourceCamera => 'Take a photo';

  @override
  String get sourceGallery => 'Choose from gallery';

  @override
  String get statCashHeld => 'Cash held';

  @override
  String get statDeliveries => 'Deliveries';

  @override
  String get statDeliveriesToday => 'Today';

  @override
  String get statEarnedToday => 'Earned today';

  @override
  String get statThisWeek => 'This week';

  @override
  String get tabActive => 'Active';

  @override
  String get tabHistory => 'History';

  @override
  String get tabToday => 'Today';

  @override
  String get vehicleBicycle => 'Bicycle';

  @override
  String get vehicleBike => 'Motorbike';

  @override
  String get vehicleCar => 'Car';

  @override
  String get vehicleSubtitle => 'How will you be delivering?';

  @override
  String get vehicleTitle => 'Your vehicle';

  @override
  String get vehicleType => 'Vehicle type';

  @override
  String get vehicleWalk => 'On foot';

  @override
  String get onbBack => 'Back';

  @override
  String get onbCancel => 'Cancel';

  @override
  String get onbSignOutTitle => 'Sign out?';

  @override
  String get onbSignOutBody =>
      'Your progress is saved. Sign in again with the same number to continue.';

  @override
  String onbStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onbFillRequired =>
      'Add your name, city and delivery area to continue.';

  @override
  String get onbEmailInvalid => 'Enter a valid email address.';

  @override
  String get onbDateOfBirth => 'Date of birth (optional)';

  @override
  String get onbDateOfBirthHint => 'Select a date';

  @override
  String get onbVehicleModelHint => 'e.g. 125cc motorbike';

  @override
  String get onbVehicleFillRequired =>
      'Add your plate and licence number to continue.';

  @override
  String onbCannotOpen(String url) {
    return 'Couldn\'t open $url';
  }

  @override
  String get zoneLabel => 'Delivery area';

  @override
  String get zoneHint => 'Choose your area';

  @override
  String get zonePickerTitle => 'Where will you deliver?';

  @override
  String get zonePickerSubtitle =>
      'You\'ll get requests from stores in this area.';

  @override
  String get zoneSearchHint => 'Search areas';

  @override
  String get zoneEmpty =>
      'No delivery areas are open in your market yet. Contact support.';

  @override
  String get zoneNoMatch => 'No areas match your search.';

  @override
  String get zoneLoadFailed => 'Couldn\'t load delivery areas.';

  @override
  String get zoneRequired => 'Choose the area you\'ll deliver in.';

  @override
  String get docStatusApproved => 'Approved';

  @override
  String get docStatusRejected => 'Needs a new photo';

  @override
  String docRejectedReason(String reason) {
    return 'Rejected: $reason';
  }

  @override
  String get docRejectedNoReason => 'Rejected. Upload a clearer photo.';

  @override
  String get docReplace => 'Replace';

  @override
  String get docReupload => 'Re-upload';

  @override
  String docUploadingPercent(int percent) {
    return 'Uploading $percent%';
  }

  @override
  String get docSaving => 'Saving…';

  @override
  String get docContinue => 'Continue to earnings payout';

  @override
  String get docFixRejected =>
      'Some documents need a new photo. Replace them to continue.';

  @override
  String get docManageTitle => 'Your documents';

  @override
  String get docManageSubtitle =>
      'Replace any document our team asked you to fix.';

  @override
  String get docReplaced => 'Document uploaded. We\'ll review it shortly.';

  @override
  String get payout2Title => 'Earnings payout';

  @override
  String get payout2FillRequired =>
      'Fill in all earnings payout details to continue.';

  @override
  String get payout2BankHint => 'Your bank\'s name';

  @override
  String get payout2WalletHint => 'Your mobile wallet provider';

  @override
  String get payout2AccountHint => 'Account number or IBAN';

  @override
  String get payout2WalletNumberHint => 'Number linked to the wallet';

  @override
  String payout2KeepSaved(String masked) {
    return 'Leave blank to keep the saved number $masked.';
  }

  @override
  String get payout2Saved => 'Earnings payout details saved.';

  @override
  String get payout2Reverify =>
      'Changed details are re-verified by our team before your next payout.';

  @override
  String get payout2PendingVerification => 'Re-verification pending';

  @override
  String get payout2Save => 'Save changes';

  @override
  String get payout2Change => 'Change payout details';

  @override
  String get payout2AccountInvalid => 'Enter a valid account number.';

  @override
  String get payout2NoChanges => 'Nothing to save.';

  @override
  String get reviewAutoCheck => 'We check for updates automatically.';

  @override
  String get reviewRejectedTitle => 'Your application needs changes';

  @override
  String get reviewRejectedSubtitle => 'Fix the items below and submit again.';

  @override
  String get reviewRejectedReason => 'Note from our team';

  @override
  String get reviewFixApplication => 'Fix my application';

  @override
  String get reviewDocumentsToFix => 'Documents to replace';

  @override
  String get reviewSuspendedTitle => 'Account suspended';

  @override
  String get reviewSuspendedSubtitle =>
      'You can\'t take deliveries right now. Contact support to find out more.';

  @override
  String get reviewOpenApp => 'Continue to the app';

  @override
  String get reviewStepDocuments2 => 'Documents & earnings payout';

  @override
  String get reviewApproved => 'You\'re approved. Welcome aboard!';

  @override
  String get reviewContactSupport => 'Contact support';

  @override
  String get signIn2Subtitle =>
      'Start working, pick up nearby orders, and get paid for every drop.';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'By continuing you agree to the $terms and $privacy.';
  }

  @override
  String get signIn2TermsLink => 'Rider Terms';

  @override
  String get signIn2PrivacyLink => 'Privacy Policy';

  @override
  String signIn2ResendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get signIn2CodeResent => 'We sent you a new code.';

  @override
  String signIn2PhoneDigits(int digits) {
    return 'Enter a $digits-digit phone number.';
  }

  @override
  String get signIn2LoadFailedTitle => 'You\'re signed in';

  @override
  String get signIn2LoadFailed =>
      'We couldn\'t load your rider account. Check your connection and try again.';

  @override
  String get signIn2PhoneHintIntl => 'Country code and number';

  @override
  String get profile2Payout => 'Earnings payout';

  @override
  String get profile2Personal => 'Personal details';

  @override
  String get profile2EditTitle => 'Edit personal details';

  @override
  String get profile2Saved => 'Your details were updated.';

  @override
  String get profile2Save => 'Save';

  @override
  String get profile2VehicleViaSupport =>
      'To change your vehicle, contact support so we can re-verify it.';

  @override
  String get profile2ManageDocuments => 'Manage documents';

  @override
  String get profile2Legal => 'Terms & privacy';

  @override
  String get profile2SignOutBody =>
      'You\'ll stop receiving delivery requests on this phone.';

  @override
  String get coreDocOther => 'Document';

  @override
  String get coreVehicleOther => 'Vehicle';

  @override
  String coreDistanceKm(String value) {
    return '$value km';
  }

  @override
  String coreDistanceMi(String value) {
    return '$value mi';
  }

  @override
  String get coreLoadFailed =>
      'Couldn\'t load this. Check your connection and try again.';

  @override
  String get coreSessionExpired => 'Your session has ended. Sign in again.';

  @override
  String get authErrorBanned =>
      'This account can\'t be used. Contact support for help.';

  @override
  String appTitleBrand(String brand) {
    return '$brand Rider';
  }

  @override
  String appSignInHeadline(String brand) {
    return 'Deliver with $brand';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'Take the cash to your $brand hub or transfer it as your area manager instructs. Once it\'s recorded, your balance updates here.';
  }

  @override
  String appSplashFailed(String brand) {
    return 'We couldn\'t reach $brand. Check your connection.';
  }

  @override
  String get locBannerDenied =>
      'Location is off for this app, so customers can\'t follow your delivery.';

  @override
  String get locBannerDeniedForever =>
      'Location access is blocked. Turn it on in Settings so customers can follow your delivery.';

  @override
  String get locBannerServiceOff =>
      'Location services are off. Turn them on so customers can follow your delivery.';

  @override
  String get locAllow => 'Allow';

  @override
  String get locOpenSettings => 'Open settings';

  @override
  String get locTurnOn => 'Turn on';

  @override
  String get locTrackingTitle => 'Sharing your location';

  @override
  String get locTrackingText =>
      'The customer can follow your delivery until it\'s done.';

  @override
  String get locTrackingChannel => 'Live delivery tracking';

  @override
  String get notifChannelJobs => 'Delivery requests';

  @override
  String get notifChannelJobsDesc => 'New delivery requests near you';

  @override
  String get notifChannelUpdates => 'Delivery and account updates';

  @override
  String get notifChannelUpdatesDesc =>
      'Cancelled deliveries and changes to your account';

  @override
  String get notifJobCancelled => 'A delivery assigned to you was cancelled.';

  @override
  String get notifStatusChanged => 'Your account status was updated.';

  @override
  String get themeAppearance => 'Appearance';

  @override
  String get themeAppearanceSubtitle => 'Choose how the app looks.';

  @override
  String get themeSystem => 'Use device setting';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String cashEntryCollected(String number) {
    return 'Collected · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'Cash collected';

  @override
  String get cashEntryHubDeposit => 'Handed in at the hub';

  @override
  String get cashEntryBankTransfer => 'Bank transfer';

  @override
  String get cashEntryPayoutDeduction => 'Deducted from your earnings';

  @override
  String get cashEntrySettled => 'Cash handed in';

  @override
  String get cashLoadFailed => 'Couldn\'t load your cash balance.';

  @override
  String get cashTotalCollected => 'Collected (all time)';

  @override
  String get cashTotalHandedIn => 'Handed in (all time)';

  @override
  String get chatButton => 'Chat';

  @override
  String get chatEmpty => 'No messages yet. Say hello or ask for directions.';

  @override
  String get chatHint => 'Message the customer';

  @override
  String get chatLoadFailed => 'Couldn\'t open the chat.';

  @override
  String get chatSendFailed => 'Message not sent. Try again.';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active deliveries',
      one: '1 active delivery',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed => 'Couldn\'t load today\'s earnings.';

  @override
  String get dashGoOffline => 'Go offline';

  @override
  String get dashStayOnline => 'Stay available';

  @override
  String get dashOfflineActiveTitle => 'Go offline mid-delivery?';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You still have $count deliveries in progress.',
      one: 'You still have a delivery in progress.',
    );
    return '$_temp0 You won\'t get new requests, but you must finish what you\'ve accepted.';
  }

  @override
  String get dashOfflineEmpty =>
      'You\'re offline. Go online to see and accept delivery requests.';

  @override
  String get dashOfflineStillDelivering =>
      'You\'re offline, but your current delivery is still active. Finish it as usual.';

  @override
  String get dashProfileFailed =>
      'Couldn\'t load your account. Check your connection and try again.';

  @override
  String get dashRequestsFailed => 'Couldn\'t load nearby requests.';

  @override
  String distanceKm(String value) {
    return '$value km';
  }

  @override
  String distanceMi(String value) {
    return '$value mi';
  }

  @override
  String get earnLoadFailed => 'Couldn\'t load your earnings.';

  @override
  String get earnStale =>
      'Couldn\'t refresh — showing your last loaded numbers.';

  @override
  String get earnPaidOut => 'Already paid out';

  @override
  String get earnYouOwe => 'You owe';

  @override
  String get earnNetNote =>
      'Owed to you = earned − cash you\'re holding − what\'s already been paid out. Payouts go to the account in your profile.';

  @override
  String get earnYouOweNote =>
      'You\'re holding more cash than you\'ve earned. Hand in cash to settle the difference.';

  @override
  String get earnPayoutHistory => 'Payout history';

  @override
  String get earnPayoutsTitle => 'Payouts';

  @override
  String get earnPayoutsEmpty =>
      'No payouts yet. They show up here once they\'ve been sent.';

  @override
  String get earnPayoutsFailed => 'Couldn\'t load your payouts.';

  @override
  String earnPayoutPeriod(String from, String to) {
    return 'for $from – $to';
  }

  @override
  String get earnMethodBank => 'Bank transfer';

  @override
  String get earnMethodWallet => 'Mobile wallet';

  @override
  String get earnMethodCash => 'Cash';

  @override
  String get earnMethodOther => 'Payout';

  @override
  String get flowArrivedAtStore => 'I\'m at the store';

  @override
  String get flowStoreKnowsYoureHere => 'The store knows you\'re here.';

  @override
  String get flowBackToHome => 'Back to home';

  @override
  String get flowCancelledTitle => 'This order was cancelled';

  @override
  String get flowCancelledBody =>
      'You don\'t need to deliver it. If you\'ve already picked it up, return it to the store or follow support\'s instructions.';

  @override
  String flowCancelledToast(String number) {
    return 'Order $number was cancelled.';
  }

  @override
  String get flowCollectCashLabel => 'Collect cash on delivery';

  @override
  String get flowDeliverToLabel => 'Deliver to';

  @override
  String get flowPickupFromLabel => 'Pick up from';

  @override
  String get flowDirections => 'Directions';

  @override
  String get flowGaveUp => 'Job returned. It\'s been offered to other riders.';

  @override
  String get flowGiveUp => 'Give up job';

  @override
  String get flowGiveUpTitle => 'Give up this job?';

  @override
  String get flowGiveUpBody =>
      'The order goes back to other riders. Doing this often can affect your account.';

  @override
  String get flowGiveUpConfirm => 'Give up';

  @override
  String get flowKeepJob => 'Keep job';

  @override
  String get flowProblem => 'Problem?';

  @override
  String flowReadySince(String time) {
    return 'Packed and ready since $time.';
  }

  @override
  String get flowRouteDistanceSum => 'Trip distances (sum)';

  @override
  String get flowRouteOrderHint =>
      'Suggested order: collect everything, then deliver. Distances are each trip\'s own, not the combined route.';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'Store';

  @override
  String get histCashCollected => 'Cash collected';

  @override
  String histDeliveredAt(String time) {
    return 'Delivered $time';
  }

  @override
  String get histDeliveredOn => 'Delivered';

  @override
  String get histDistance => 'Distance';

  @override
  String get histDropoff => 'Drop-off';

  @override
  String get histPickup => 'Pickup';

  @override
  String get histPayment => 'Payment';

  @override
  String get histNoneToday => 'No deliveries completed today yet.';

  @override
  String get issueTitle => 'What\'s the problem?';

  @override
  String get issueSubtitle =>
      'Support gets this straight away and will contact you.';

  @override
  String get issueCustomerUnreachable => 'Can\'t reach the customer';

  @override
  String get issueWrongAddress => 'Wrong or unclear address';

  @override
  String get issueStoreClosed => 'Store is closed';

  @override
  String get issueNotReadyLong => 'Order not ready after a long wait';

  @override
  String get issueVehicleProblem => 'Problem with my vehicle';

  @override
  String get issueOther => 'Something else';

  @override
  String get issueNoteHint => 'Add details (optional)';

  @override
  String get issueNoteRequired => 'Tell us what happened';

  @override
  String get issueSend => 'Send to support';

  @override
  String get issueSent => 'Reported. Support will be in touch.';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'Cancelled';

  @override
  String get jobCashCapReached =>
      'You\'re holding too much cash to take this cash order. Hand in cash first.';

  @override
  String get jobDetailsAfterAccept =>
      'Customer name, phone and exact address appear after you accept.';

  @override
  String get jobDropArea => 'Drop-off area';

  @override
  String jobEtaMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get jobLoadFailed =>
      'Couldn\'t load this. Check your connection and try again.';

  @override
  String get jobNoLongerAvailable => 'This request is no longer available.';

  @override
  String get jobPayoutLabel => 'Your pay';

  @override
  String get jobSecondsShort => 'sec';

  @override
  String get jobShowMore => 'Show more';

  @override
  String get issueGiveUpTitle => 'Why are you giving up this job?';

  @override
  String get issueGiveUpSubtitle =>
      'The order goes back to other riders and won\'t be offered to you again.';

  @override
  String get earnPendingPayout => 'Payout on the way';

  @override
  String get earnPayoutPending => 'Pending';

  @override
  String get coreOnlineTitle => 'You\'re online';

  @override
  String get coreOfflineTitle => 'You\'re offline';

  @override
  String get coreOfflineSubtitle => 'Go online to receive requests';

  @override
  String get jobTakenByOther => 'Another rider took this order.';

  @override
  String get jobOutOfArea => 'This order is outside your delivery zone.';

  @override
  String get jobUnpaidAccept =>
      'This order hasn\'t been paid yet. It comes back to your list once the payment is confirmed.';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You already have $count active jobs. Finish one before taking another.',
      one: 'You already have an active job. Finish it before taking another.',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept => 'Go online to accept new requests.';

  @override
  String get jobRemovedTitle => 'Support took this job off your list';

  @override
  String get jobRemovedBody =>
      'Don\'t pick it up. If you already have the order, follow support\'s instructions.';

  @override
  String jobRemovedToast(String number) {
    return 'Order $number was taken off your list by support.';
  }

  @override
  String jobAssignedToast(String number) {
    return 'Support assigned you order $number.';
  }

  @override
  String get podUnpaid =>
      'The payment for this order isn\'t confirmed. Don\'t hand it over: contact support.';

  @override
  String get podCashNotConfirmed =>
      'Confirm you collected the cash before completing this delivery.';

  @override
  String get offlineTakenTitle => 'You were taken offline';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'The app didn\'t check in for $minutes minutes (it was closed or lost signal), so you stopped getting requests.',
      one:
          'The app didn\'t check in for 1 minute, so you stopped getting requests.',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'Support took you offline. Go online again when you\'re ready, or contact support.';

  @override
  String get offlineGoOnlineAgain => 'Go online';

  @override
  String get offlineDismiss => 'Dismiss';

  @override
  String get profileChangedToast => 'Your account details were updated.';

  @override
  String get zoneChangedToast => 'Your delivery zone was changed.';

  @override
  String get zoneChangeRejectedToast =>
      'Your zone change request was not approved.';

  @override
  String get readyTitle => 'Before you go online';

  @override
  String get readySubtitle => 'Fix these so you don\'t miss requests.';

  @override
  String get readyNotifTitle => 'Notifications';

  @override
  String get readyNotifBody =>
      'Needed to hear new requests, even when the app is closed.';

  @override
  String get readyLocationTitle => 'Location';

  @override
  String get readyLocationBody =>
      'Needed to get requests near you and share your trip with customers.';

  @override
  String get readyLocationServiceBody =>
      'Location services are off on your phone. Turn them on.';

  @override
  String get readyBackgroundTitle => 'Location in the background';

  @override
  String get readyBackgroundBody =>
      'Choose \"Always\" so you stay online while the phone is locked.';

  @override
  String get readyBatteryTitle => 'Battery optimisation';

  @override
  String get readyBatteryBody =>
      'Let the app run in the background so you stay online with the screen off.';

  @override
  String get readyRequired => 'Required';

  @override
  String get readyRecommended => 'Recommended';

  @override
  String get readyDone => 'Done';

  @override
  String get readyAllow => 'Allow';

  @override
  String get readyGoOnline => 'Go online';

  @override
  String get readyGoOnlineAnyway => 'Go online anyway';

  @override
  String get onlineServiceTitle => 'You\'re online';

  @override
  String get onlineServiceText =>
      'Waiting for delivery requests. Go offline in the app to stop.';

  @override
  String get onlineServiceChannel => 'Online status';

  @override
  String get navChooseTitle => 'Open directions in';

  @override
  String get navGoogleMaps => 'Google Maps';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'Apple Maps';

  @override
  String get navRemember => 'Remember my choice';

  @override
  String get navNoApp => 'Couldn\'t open a maps app.';

  @override
  String get profileNavApp => 'Navigation app';

  @override
  String get profileNavAsk => 'Ask every time';

  @override
  String get flowStageAtCustomer => 'At the customer\'s door';

  @override
  String get flowActionHandOver => 'Hand over the order';

  @override
  String flowWaitingFor(String elapsed) {
    return 'Waiting for the customer · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'If the customer doesn\'t come, you can return the order after $minutes minutes.',
      one:
          'If the customer doesn\'t come, you can return the order after 1 minute.',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'You\'ve waited long enough. If the customer still hasn\'t come, you can return the order.';

  @override
  String get flowCustomerToldArrived =>
      'The customer was told you\'re at the door.';

  @override
  String get flowCouldntDeliver => 'Couldn\'t deliver';

  @override
  String get failedTitle => 'Why couldn\'t you deliver?';

  @override
  String get failedSubtitle =>
      'The order goes back to the store. Support is told straight away.';

  @override
  String get failedNoShow => 'Customer isn\'t there';

  @override
  String get failedUnreachable => 'Can\'t reach the customer';

  @override
  String get failedRefused => 'Customer refused the order';

  @override
  String get failedWrongAddress => 'Can\'t find the address';

  @override
  String get failedUnsafe => 'Unsafe to deliver';

  @override
  String failedAfterWait(String time) {
    return 'Available at $time';
  }

  @override
  String get failedArriveFirst => 'Tap \"Arrived at drop-off\" first';

  @override
  String get failedSend => 'Return to store';

  @override
  String get failedNoteHint => 'What happened? (optional)';

  @override
  String get flowStageReturning => 'Take the order back to the store';

  @override
  String flowReturningBody(String store) {
    return 'Support has been told. Return the order to $store, then confirm below. Support may also ask you to try again.';
  }

  @override
  String get flowNoCashToCollect => 'Don\'t collect any cash for this order.';

  @override
  String get flowActionReturned => 'I\'ve returned it to the store';

  @override
  String flowReturnedToast(String number) {
    return 'Order $number returned to the store.';
  }

  @override
  String get flowReturnedTitle => 'Returned to the store';

  @override
  String get flowReturnedBody =>
      'This delivery is closed. Nothing was collected from the customer.';

  @override
  String get flowRetryDelivery =>
      'Support asked you to try the delivery again.';

  @override
  String flowFailedReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get histReturnedBadge => 'Returned';

  @override
  String get histProofPhoto => 'Delivery photo';

  @override
  String get histAssignedAt => 'Accepted';

  @override
  String get histPickedUpAt => 'Picked up';

  @override
  String get histCancelledAt => 'Cancelled';

  @override
  String profileZonePending(String zone) {
    return 'Waiting for approval to move to $zone.';
  }

  @override
  String get profileZoneWithdraw => 'Withdraw';

  @override
  String get profileZoneRequested =>
      'Zone change sent. Support will review it before your zone changes.';

  @override
  String get dashCashCapBanner =>
      'You\'ve reached your cash limit. Hand in cash to take cash orders again.';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You\'re carrying the most jobs allowed ($count). Finish one to take a new one.',
      one:
          'You\'re carrying the most jobs allowed. Finish it to take a new one.',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'We haven\'t heard from the app for a while. Pull to refresh to stay online.';

  @override
  String get accountDeleteTitle => 'Delete account';

  @override
  String accountDeleteIntro(int days) {
    return 'Your account is deleted $days days after you confirm. Until then you can sign in and cancel.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Your account is deleted shortly after you confirm.';

  @override
  String get accountDeleteWhatGoes => 'What we delete';

  @override
  String get accountDeleteWhatStays => 'What we keep';

  @override
  String get accountDeleteBlockedTitle => 'Finish these first';

  @override
  String get accountDeleteReasonLabel => 'Why are you leaving? (optional)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteButton => 'Delete my account';

  @override
  String get accountDeleteCodeTitle => 'Confirm it\'s you';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'Enter the 6-digit code we sent to $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'Confirm and delete';

  @override
  String get accountDeletePendingTitle => 'Deletion scheduled';

  @override
  String accountDeletePendingBody(String date) {
    return 'Your account will be deleted on $date. You can still change your mind until then.';
  }

  @override
  String get accountDeleteCancelButton => 'Cancel deletion';

  @override
  String get accountDeleteCancelled =>
      'Deletion cancelled. Your account stays active.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Your account will be deleted on $date. Sign in before then to cancel.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Confirm it\'s you by signing in again.';

  @override
  String get accountDeletePromptTitle =>
      'Your account is scheduled for deletion';

  @override
  String accountDeletePromptBody(String date) {
    return 'It will be deleted on $date. Do you want to keep it?';
  }

  @override
  String get accountDeleteKeepButton => 'Keep my account';

  @override
  String get accountDeleteContinueButton => 'Continue with deletion';

  @override
  String get accountDeleteLoadFailed =>
      'Couldn\'t load your account details. Check your connection and try again.';

  @override
  String get accountDeleteWalletTitle => 'Wallet';

  @override
  String get pushPrimerTitle => 'Don\'t miss delivery jobs';

  @override
  String get pushPrimerBody =>
      'Turn on notifications so new delivery jobs and updates reach you even when the app is in the background.';

  @override
  String get pushPrimerAllow => 'Turn on notifications';

  @override
  String get pushPrimerLater => 'Not now';

  @override
  String get commonRetry => 'Retry';

  @override
  String get profileDeleteAccount => 'Delete account';

  @override
  String get accountDeleteWalletConsent => 'I understand I lose this balance';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Your account still has $amount. Deleting it gives that up, and it can\'t be paid out afterwards.';
  }

  @override
  String get parcelBadge => 'Parcel';

  @override
  String get parcelRequestTitle => 'New parcel request';

  @override
  String get parcelSenderFallback => 'Sender';

  @override
  String get parcelActionHeadToPickup => 'Head to pickup';

  @override
  String get parcelStageToPickup => 'Collect the parcel from the sender';

  @override
  String get parcelStageReturning => 'Take the parcel back to the sender';

  @override
  String get parcelActionReturned => 'Back at the pickup address';

  @override
  String get parcelCashAtPickup => 'Sender pays cash at pickup';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'Collect $amount from the sender';
  }

  @override
  String get parcelCollectCashBody =>
      'The sender pays this parcel in cash. Confirm you have the money before you leave.';

  @override
  String get parcelCollectCashConfirm => 'I have the cash';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'My support requests';

  @override
  String get supportNewTicket => 'New request';

  @override
  String get supportTicketsEmptyBody =>
      'No support requests yet. Ask us about a delivery, your earnings or your account — we reply here.';

  @override
  String get supportLoadFailed =>
      'We couldn\'t load this. Check your connection and try again.';

  @override
  String get supportNewTitle => 'Contact support';

  @override
  String get supportWhatAbout => 'What is it about?';

  @override
  String supportAboutJob(String number) {
    return 'About job $number';
  }

  @override
  String get supportMessageLabel => 'Describe the problem';

  @override
  String get supportMessageHint => 'Tell us what happened. Photos help.';

  @override
  String get supportAddPhoto => 'Add photo';

  @override
  String get supportRemovePhoto => 'Remove photo';

  @override
  String get supportSend => 'Send';

  @override
  String get supportSendRequest => 'Send request';

  @override
  String get supportMessageTooShort =>
      'Please write a little more so we can help.';

  @override
  String get supportChooseCategory => 'Choose what your request is about.';

  @override
  String get supportSendFailed => 'We couldn\'t send that. Try again.';

  @override
  String get supportReplyHint => 'Write a reply…';

  @override
  String get supportClose => 'Close';

  @override
  String get supportReopen => 'Reopen';

  @override
  String get supportClosedNote =>
      'This request is closed. Reopen it if you still need help.';

  @override
  String get supportYou => 'You';

  @override
  String get supportAgent => 'Support';

  @override
  String get supportStatusOpen => 'Waiting for support';

  @override
  String get supportStatusPending => 'Support replied';

  @override
  String get supportStatusResolved => 'Resolved';

  @override
  String get supportStatusClosed => 'Closed';

  @override
  String get offerActionAccept => 'Accept';

  @override
  String get offerActionDecline => 'Decline';

  @override
  String get offerExpiredToast => 'This request has expired.';

  @override
  String get watchdogTitle => 'You\'re still online';

  @override
  String get watchdogBody =>
      'The app was closed, so new jobs may not reach you. Tap to keep getting jobs.';

  @override
  String get watchdogChannel => 'Online status';

  @override
  String get readyBatteryStrongBody =>
      'Without this, your phone can close the app with the screen off: you stop getting jobs and may be taken offline.';

  @override
  String get readyJobAlertsTitle => 'Job alert sound';

  @override
  String get readyJobAlertsMutedBody =>
      'Job alerts are set to silent. Turn their sound back on so you hear new requests.';

  @override
  String get readyJobAlertsBlockedBody =>
      'Job alerts are turned off. Turn them on or you won\'t know about new requests.';

  @override
  String get readyFullScreenTitle => 'Requests on a locked phone';

  @override
  String get readyFullScreenBody =>
      'Allow full-screen alerts so a new request opens even when your phone is locked.';

  @override
  String get readyStronglyRecommended => 'Strongly recommended';

  @override
  String get dashBatteryRisk =>
      'Battery saving can close the app while you\'re online, and you\'d miss jobs.';

  @override
  String get dashBatteryFix => 'Fix';

  @override
  String get declineOfferTitle => 'Pass on this job?';

  @override
  String get declineOfferBody =>
      'Skip it for now and it may come back in a few minutes if no one takes it. Decline it and you won\'t see it again.';

  @override
  String get declineOfferSkip => 'Skip for now';

  @override
  String get declineOfferNever => 'Decline';

  @override
  String get errArriveFirst =>
      'Tap \"I\'ve arrived\" at the address first, then wait for the customer.';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Please wait $count more minutes for the customer before giving up.',
      one: 'Please wait 1 more minute for the customer before giving up.',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'This job is already finished or cancelled.';

  @override
  String get errReturnNotAllowed =>
      'Only a job whose delivery failed can be taken back.';

  @override
  String get errUnassignNotAllowed =>
      'You can only give a job back before you pick it up.';

  @override
  String get errZoneRequired => 'Choose the zone you work in.';

  @override
  String get issueTicketTitle => 'Problem reported';

  @override
  String get issueTicketBody =>
      'Support will reply in a help ticket. You\'ll get a notification when they do.';

  @override
  String get issueTicketLater => 'Later';

  @override
  String get issueTicketView => 'View ticket';

  @override
  String get onbMoreOptions => 'More options';

  @override
  String get inboxTitle => 'Notifications';

  @override
  String get inboxMarkAllRead => 'Mark all read';

  @override
  String get inboxEmpty =>
      'Payouts, cash settlements, document reviews and support replies show up here.';

  @override
  String inboxUnreadCount(int count) {
    return '$count new';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'This job changed in the meantime. Here\'s where it stands now.';

  @override
  String get loadErrorOfflineTitle => 'You\'re offline';

  @override
  String get loadErrorOfflineBody =>
      'Check your internet connection and try again.';

  @override
  String get loadErrorFailedTitle => 'Something went wrong';

  @override
  String get loadErrorFailedBody =>
      'We couldn\'t load this. Please try again in a moment.';

  @override
  String get loadErrorInlineTitle => 'Couldn\'t load this';

  @override
  String get loadErrorInlineOfflineBody => 'Check your connection.';

  @override
  String get loadErrorInlineFailedBody => 'Please try again.';

  @override
  String get loadErrorMore => 'Couldn\'t load more';

  @override
  String get loadErrorRetry => 'Retry';

  @override
  String get loadErrorTryAgain => 'Try again';
}
