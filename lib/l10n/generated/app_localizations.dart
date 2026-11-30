import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('tr'),
    Locale('ur')
  ];

  /// No description provided for @actionAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get actionAccept;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @actionContinueDelivery.
  ///
  /// In en, this message translates to:
  /// **'Continue delivery'**
  String get actionContinueDelivery;

  /// No description provided for @actionDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get actionDecline;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @actionGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get actionGotIt;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get actionSignOut;

  /// No description provided for @actionUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get actionUpload;

  /// No description provided for @actionViewRequest.
  ///
  /// In en, this message translates to:
  /// **'View request'**
  String get actionViewRequest;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Taste Delivary Rider'**
  String get appTitle;

  /// No description provided for @applicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Your application needs changes: {reason}'**
  String applicationRejected(String reason);

  /// No description provided for @authErrorCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Send a new one.'**
  String get authErrorCodeExpired;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t sign you in. Try again.'**
  String get authErrorGeneric;

  /// No description provided for @authErrorInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get authErrorInvalidPhone;

  /// No description provided for @authErrorTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a few minutes and try again.'**
  String get authErrorTooMany;

  /// No description provided for @authErrorWrongAccount.
  ///
  /// In en, this message translates to:
  /// **'This number is registered as a customer or store. Use a different number to ride.'**
  String get authErrorWrongAccount;

  /// No description provided for @authErrorWrongCode.
  ///
  /// In en, this message translates to:
  /// **'That code isn\'t right. Check the SMS and try again.'**
  String get authErrorWrongCode;

  /// No description provided for @badgeCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect {amount}'**
  String badgeCollect(String amount);

  /// No description provided for @badgeDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get badgeDelivered;

  /// No description provided for @badgeOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get badgeOnTheWay;

  /// No description provided for @badgePrepaid.
  ///
  /// In en, this message translates to:
  /// **'Prepaid'**
  String get badgePrepaid;

  /// No description provided for @cashActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent cash activity'**
  String get cashActivity;

  /// No description provided for @cashEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cash collected yet. Cash-on-delivery orders show up here.'**
  String get cashEmpty;

  /// No description provided for @cashHolding.
  ///
  /// In en, this message translates to:
  /// **'Cash you\'re holding'**
  String get cashHolding;

  /// No description provided for @cashHowToSettle.
  ///
  /// In en, this message translates to:
  /// **'How to hand in cash'**
  String get cashHowToSettle;

  /// No description provided for @cashLimit.
  ///
  /// In en, this message translates to:
  /// **'Hand in cash before you reach {limit}'**
  String cashLimit(String limit);

  /// No description provided for @cashOverLimit.
  ///
  /// In en, this message translates to:
  /// **'You\'re over the cash limit. Hand in cash before taking more cash orders.'**
  String get cashOverLimit;

  /// No description provided for @cashSupportPhone.
  ///
  /// In en, this message translates to:
  /// **'Questions? Call {phone}'**
  String cashSupportPhone(String phone);

  /// No description provided for @cashTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash in hand'**
  String get cashTitle;

  /// No description provided for @customerFallback.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customerFallback;

  /// No description provided for @dashboardActive.
  ///
  /// In en, this message translates to:
  /// **'Active delivery'**
  String get dashboardActive;

  /// No description provided for @dashboardAvailable.
  ///
  /// In en, this message translates to:
  /// **'Requests near you'**
  String get dashboardAvailable;

  /// No description provided for @dashboardGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get dashboardGreeting;

  /// No description provided for @dashboardNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests nearby right now. We\'ll notify you when one comes in.'**
  String get dashboardNoRequests;

  /// No description provided for @dashboardRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get dashboardRoute;

  /// No description provided for @dashboardSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your account is suspended, so you can\'t take new deliveries. Contact support to sort it out.'**
  String get dashboardSuspended;

  /// No description provided for @deliveriesNoActive.
  ///
  /// In en, this message translates to:
  /// **'No deliveries in progress.'**
  String get deliveriesNoActive;

  /// No description provided for @deliveriesNone.
  ///
  /// In en, this message translates to:
  /// **'No deliveries yet.'**
  String get deliveriesNone;

  /// No description provided for @docDrivingLicense.
  ///
  /// In en, this message translates to:
  /// **'Driving licence'**
  String get docDrivingLicense;

  /// No description provided for @docHintLicense.
  ///
  /// In en, this message translates to:
  /// **'Valid licence for your vehicle'**
  String get docHintLicense;

  /// No description provided for @docHintNationalId.
  ///
  /// In en, this message translates to:
  /// **'Front side, all corners visible'**
  String get docHintNationalId;

  /// No description provided for @docHintPhoto.
  ///
  /// In en, this message translates to:
  /// **'A clear photo of your face, no sunglasses'**
  String get docHintPhoto;

  /// No description provided for @docHintRegistration.
  ///
  /// In en, this message translates to:
  /// **'Registration card for the plate you entered'**
  String get docHintRegistration;

  /// No description provided for @docNationalId.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get docNationalId;

  /// No description provided for @docProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get docProfilePhoto;

  /// No description provided for @docStatusReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get docStatusReview;

  /// No description provided for @docVehicleRegistration.
  ///
  /// In en, this message translates to:
  /// **'Vehicle registration'**
  String get docVehicleRegistration;

  /// No description provided for @documentMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get documentMissing;

  /// No description provided for @documentUploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get documentUploaded;

  /// No description provided for @documentsChooseSource.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get documentsChooseSource;

  /// No description provided for @documentsIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Upload every required document to continue.'**
  String get documentsIncomplete;

  /// No description provided for @documentsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your documents are used only to verify you and are never shown to customers.'**
  String get documentsPrivacy;

  /// No description provided for @documentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every rider is verified before going live. Clear photos get approved faster.'**
  String get documentsSubtitle;

  /// No description provided for @documentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity'**
  String get documentsTitle;

  /// No description provided for @earningsAllTime.
  ///
  /// In en, this message translates to:
  /// **'Earned (all time)'**
  String get earningsAllTime;

  /// No description provided for @earningsCashHeld.
  ///
  /// In en, this message translates to:
  /// **'Cash you\'re holding'**
  String get earningsCashHeld;

  /// No description provided for @earningsNet.
  ///
  /// In en, this message translates to:
  /// **'Owed to you'**
  String get earningsNet;

  /// No description provided for @earningsPerDelivery.
  ///
  /// In en, this message translates to:
  /// **'Per delivery'**
  String get earningsPerDelivery;

  /// No description provided for @earningsPeriodTotal.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get earningsPeriodTotal;

  /// No description provided for @earningsReconciliation.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get earningsReconciliation;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errorGeneric;

  /// No description provided for @errorOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and try again.'**
  String get errorOffline;

  /// No description provided for @fieldAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder name'**
  String get fieldAccountHolder;

  /// No description provided for @fieldAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number or IBAN'**
  String get fieldAccountNumber;

  /// No description provided for @fieldBankName.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get fieldBankName;

  /// No description provided for @fieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get fieldCity;

  /// No description provided for @fieldEmailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get fieldEmailOptional;

  /// No description provided for @fieldFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fieldFullName;

  /// No description provided for @fieldLicense.
  ///
  /// In en, this message translates to:
  /// **'Driving licence number'**
  String get fieldLicense;

  /// No description provided for @fieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get fieldPhone;

  /// No description provided for @fieldPlate.
  ///
  /// In en, this message translates to:
  /// **'Plate number'**
  String get fieldPlate;

  /// No description provided for @fieldVehicleColor.
  ///
  /// In en, this message translates to:
  /// **'Colour (optional)'**
  String get fieldVehicleColor;

  /// No description provided for @fieldVehicleModel.
  ///
  /// In en, this message translates to:
  /// **'Make & model (optional)'**
  String get fieldVehicleModel;

  /// No description provided for @fieldWalletName.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get fieldWalletName;

  /// No description provided for @fieldWalletNumber.
  ///
  /// In en, this message translates to:
  /// **'Wallet number'**
  String get fieldWalletNumber;

  /// No description provided for @flowActionArrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived at drop-off'**
  String get flowActionArrived;

  /// No description provided for @flowActionHeadToStore.
  ///
  /// In en, this message translates to:
  /// **'Head to the store'**
  String get flowActionHeadToStore;

  /// No description provided for @flowActionPickedUp.
  ///
  /// In en, this message translates to:
  /// **'I\'ve picked up the order'**
  String get flowActionPickedUp;

  /// No description provided for @flowActionStartTrip.
  ///
  /// In en, this message translates to:
  /// **'Start trip to customer'**
  String get flowActionStartTrip;

  /// No description provided for @flowCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get flowCall;

  /// No description provided for @flowItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get flowItems;

  /// No description provided for @flowNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No location for this stop. Call them for directions.'**
  String get flowNoLocation;

  /// No description provided for @flowNoPhone.
  ///
  /// In en, this message translates to:
  /// **'No phone number for this stop.'**
  String get flowNoPhone;

  /// No description provided for @flowStageAssigned.
  ///
  /// In en, this message translates to:
  /// **'New job — head to the store'**
  String get flowStageAssigned;

  /// No description provided for @flowStagePickedUp.
  ///
  /// In en, this message translates to:
  /// **'Order collected'**
  String get flowStagePickedUp;

  /// No description provided for @flowStageToCustomer.
  ///
  /// In en, this message translates to:
  /// **'On the way to the customer'**
  String get flowStageToCustomer;

  /// No description provided for @flowStageToStore.
  ///
  /// In en, this message translates to:
  /// **'Collect the order'**
  String get flowStageToStore;

  /// No description provided for @flowStoreNotReady.
  ///
  /// In en, this message translates to:
  /// **'The store hasn\'t packed this order yet. Wait a moment and try again.'**
  String get flowStoreNotReady;

  /// No description provided for @flowStorePreparing.
  ///
  /// In en, this message translates to:
  /// **'The store is still preparing this order.'**
  String get flowStorePreparing;

  /// No description provided for @flowStoreReady.
  ///
  /// In en, this message translates to:
  /// **'Packed and ready for pickup.'**
  String get flowStoreReady;

  /// No description provided for @helpCall.
  ///
  /// In en, this message translates to:
  /// **'Call support'**
  String get helpCall;

  /// No description provided for @helpEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get helpEmail;

  /// No description provided for @helpNoContact.
  ///
  /// In en, this message translates to:
  /// **'Support contact details haven\'t been set up yet. Ask your area manager.'**
  String get helpNoContact;

  /// No description provided for @helpPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get helpPhone;

  /// No description provided for @helpSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Send an email'**
  String get helpSendEmail;

  /// No description provided for @itemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemCount(int count);

  /// No description provided for @languageApplied.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get languageApplied;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the language you want to use in the app.'**
  String get languageSubtitle;

  /// No description provided for @navDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get navDeliveries;

  /// No description provided for @navEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get navEarnings;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @onlineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Receiving nearby requests'**
  String get onlineSubtitle;

  /// No description provided for @payoutBank.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get payoutBank;

  /// No description provided for @payoutMobileWallet.
  ///
  /// In en, this message translates to:
  /// **'Mobile wallet'**
  String get payoutMobileWallet;

  /// No description provided for @payoutPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Account numbers are encrypted and only used to pay you.'**
  String get payoutPrivacy;

  /// No description provided for @payoutSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get payoutSubmit;

  /// No description provided for @payoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where should we send your earnings?'**
  String get payoutSubtitle;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get periodMonth;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get periodWeek;

  /// No description provided for @personalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This is how stores and customers will recognise you.'**
  String get personalSubtitle;

  /// No description provided for @personalTitle.
  ///
  /// In en, this message translates to:
  /// **'Your details'**
  String get personalTitle;

  /// No description provided for @podCashConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Cash collected · {amount}'**
  String podCashConfirmed(String amount);

  /// No description provided for @podCollectCashHint.
  ///
  /// In en, this message translates to:
  /// **'Collect the exact amount before handing over the order.'**
  String get podCollectCashHint;

  /// No description provided for @podComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete delivery'**
  String get podComplete;

  /// No description provided for @podCompleted.
  ///
  /// In en, this message translates to:
  /// **'Delivery complete · you earned {amount}'**
  String podCompleted(String amount);

  /// No description provided for @podConfirmCash.
  ///
  /// In en, this message translates to:
  /// **'I collected {amount}'**
  String podConfirmCash(String amount);

  /// No description provided for @podConfirmCashFirst.
  ///
  /// In en, this message translates to:
  /// **'Confirm you collected the cash first.'**
  String get podConfirmCashFirst;

  /// No description provided for @podPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — helps if there\'s a question later'**
  String get podPhotoHint;

  /// No description provided for @podPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Proof of delivery'**
  String get podPhotoLabel;

  /// No description provided for @podPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a photo at the door'**
  String get podPhotoTitle;

  /// No description provided for @podRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get podRetake;

  /// No description provided for @podTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm delivery'**
  String get podTitle;

  /// No description provided for @profileAppSection.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get profileAppSection;

  /// No description provided for @profileApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved rider'**
  String get profileApproved;

  /// No description provided for @profileArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get profileArea;

  /// No description provided for @profileHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get profileHelp;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get profileRating;

  /// No description provided for @profileRiderSection.
  ///
  /// In en, this message translates to:
  /// **'Rider'**
  String get profileRiderSection;

  /// No description provided for @profileSince.
  ///
  /// In en, this message translates to:
  /// **'Since {year}'**
  String profileSince(String year);

  /// No description provided for @profileVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle & documents'**
  String get profileVehicle;

  /// No description provided for @requestPayout.
  ///
  /// In en, this message translates to:
  /// **'You\'ll earn'**
  String get requestPayout;

  /// No description provided for @requestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up at {store}'**
  String requestSubtitle(String store);

  /// No description provided for @requestSubtitleGeneric.
  ///
  /// In en, this message translates to:
  /// **'A delivery near you'**
  String get requestSubtitleGeneric;

  /// No description provided for @requestTitle.
  ///
  /// In en, this message translates to:
  /// **'New delivery request'**
  String get requestTitle;

  /// No description provided for @reviewCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get reviewCheckStatus;

  /// No description provided for @reviewEta.
  ///
  /// In en, this message translates to:
  /// **'Usually within 1–2 business days'**
  String get reviewEta;

  /// No description provided for @reviewNotice.
  ///
  /// In en, this message translates to:
  /// **'We\'ll notify you as soon as there\'s a decision.'**
  String get reviewNotice;

  /// No description provided for @reviewStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Approval status'**
  String get reviewStatusLabel;

  /// No description provided for @reviewStepApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved — go online'**
  String get reviewStepApproved;

  /// No description provided for @reviewStepApprovedSub.
  ///
  /// In en, this message translates to:
  /// **'Start accepting delivery requests'**
  String get reviewStepApprovedSub;

  /// No description provided for @reviewStepDocumentsSub.
  ///
  /// In en, this message translates to:
  /// **'Uploaded and saved'**
  String get reviewStepDocumentsSub;

  /// No description provided for @reviewStepPending.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get reviewStepPending;

  /// No description provided for @reviewStepPendingSub.
  ///
  /// In en, this message translates to:
  /// **'Our team is checking your documents'**
  String get reviewStepPendingSub;

  /// No description provided for @reviewStepProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile & vehicle'**
  String get reviewStepProfile;

  /// No description provided for @reviewStepProfileSub.
  ///
  /// In en, this message translates to:
  /// **'Your details are complete'**
  String get reviewStepProfileSub;

  /// No description provided for @reviewStillPending.
  ///
  /// In en, this message translates to:
  /// **'Still under review. We\'ll notify you when it\'s done.'**
  String get reviewStillPending;

  /// No description provided for @reviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your application is with our team. We\'ll let you know the moment you\'re approved.'**
  String get reviewSubtitle;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Application under review'**
  String get reviewTitle;

  /// No description provided for @routeDropTo.
  ///
  /// In en, this message translates to:
  /// **'Drop · {name}'**
  String routeDropTo(String name);

  /// No description provided for @routeJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get routeJobs;

  /// No description provided for @routeOpenNext.
  ///
  /// In en, this message translates to:
  /// **'Go to next stop'**
  String get routeOpenNext;

  /// No description provided for @routePickupAt.
  ///
  /// In en, this message translates to:
  /// **'Pick up · {name}'**
  String routePickupAt(String name);

  /// No description provided for @routeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your route'**
  String get routeTitle;

  /// No description provided for @signInChangeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get signInChangeNumber;

  /// No description provided for @signInCodeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent to {phone}.'**
  String signInCodeSubtitle(String phone);

  /// No description provided for @signInCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get signInCodeTitle;

  /// No description provided for @signInPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get signInPhoneHint;

  /// No description provided for @signInPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll text you a 6-digit code to verify it.'**
  String get signInPhoneSubtitle;

  /// No description provided for @signInPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone'**
  String get signInPhoneTitle;

  /// No description provided for @signInResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get signInResend;

  /// No description provided for @signInSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get signInSendCode;

  /// No description provided for @signInVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get signInVerify;

  /// No description provided for @sourceCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get sourceCamera;

  /// No description provided for @sourceGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get sourceGallery;

  /// No description provided for @statCashHeld.
  ///
  /// In en, this message translates to:
  /// **'Cash held'**
  String get statCashHeld;

  /// No description provided for @statDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get statDeliveries;

  /// No description provided for @statDeliveriesToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get statDeliveriesToday;

  /// No description provided for @statEarnedToday.
  ///
  /// In en, this message translates to:
  /// **'Earned today'**
  String get statEarnedToday;

  /// No description provided for @statThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get statThisWeek;

  /// No description provided for @tabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tabActive;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @vehicleBicycle.
  ///
  /// In en, this message translates to:
  /// **'Bicycle'**
  String get vehicleBicycle;

  /// No description provided for @vehicleBike.
  ///
  /// In en, this message translates to:
  /// **'Motorbike'**
  String get vehicleBike;

  /// No description provided for @vehicleCar.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get vehicleCar;

  /// No description provided for @vehicleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How will you be delivering?'**
  String get vehicleSubtitle;

  /// No description provided for @vehicleTitle.
  ///
  /// In en, this message translates to:
  /// **'Your vehicle'**
  String get vehicleTitle;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get vehicleType;

  /// No description provided for @vehicleWalk.
  ///
  /// In en, this message translates to:
  /// **'On foot'**
  String get vehicleWalk;

  /// No description provided for @onbBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onbBack;

  /// No description provided for @onbCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get onbCancel;

  /// No description provided for @onbSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get onbSignOutTitle;

  /// No description provided for @onbSignOutBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress is saved. Sign in again with the same number to continue.'**
  String get onbSignOutBody;

  /// No description provided for @onbStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String onbStep(int step, int total);

  /// No description provided for @onbFillRequired.
  ///
  /// In en, this message translates to:
  /// **'Add your name, city and delivery area to continue.'**
  String get onbFillRequired;

  /// No description provided for @onbEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get onbEmailInvalid;

  /// No description provided for @onbDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (optional)'**
  String get onbDateOfBirth;

  /// No description provided for @onbDateOfBirthHint.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get onbDateOfBirthHint;

  /// No description provided for @onbVehicleModelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 125cc motorbike'**
  String get onbVehicleModelHint;

  /// No description provided for @onbVehicleFillRequired.
  ///
  /// In en, this message translates to:
  /// **'Add your plate and licence number to continue.'**
  String get onbVehicleFillRequired;

  /// No description provided for @onbCannotOpen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open {url}'**
  String onbCannotOpen(String url);

  /// No description provided for @zoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery area'**
  String get zoneLabel;

  /// No description provided for @zoneHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your area'**
  String get zoneHint;

  /// No description provided for @zonePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Where will you deliver?'**
  String get zonePickerTitle;

  /// No description provided for @zonePickerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ll get requests from stores in this area.'**
  String get zonePickerSubtitle;

  /// No description provided for @zoneSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search areas'**
  String get zoneSearchHint;

  /// No description provided for @zoneEmpty.
  ///
  /// In en, this message translates to:
  /// **'No delivery areas are open in your market yet. Contact support.'**
  String get zoneEmpty;

  /// No description provided for @zoneNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No areas match your search.'**
  String get zoneNoMatch;

  /// No description provided for @zoneLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load delivery areas.'**
  String get zoneLoadFailed;

  /// No description provided for @zoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the area you\'ll deliver in.'**
  String get zoneRequired;

  /// No description provided for @docStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get docStatusApproved;

  /// No description provided for @docStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Needs a new photo'**
  String get docStatusRejected;

  /// No description provided for @docRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Rejected: {reason}'**
  String docRejectedReason(String reason);

  /// No description provided for @docRejectedNoReason.
  ///
  /// In en, this message translates to:
  /// **'Rejected. Upload a clearer photo.'**
  String get docRejectedNoReason;

  /// No description provided for @docReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get docReplace;

  /// No description provided for @docReupload.
  ///
  /// In en, this message translates to:
  /// **'Re-upload'**
  String get docReupload;

  /// No description provided for @docUploadingPercent.
  ///
  /// In en, this message translates to:
  /// **'Uploading {percent}%'**
  String docUploadingPercent(int percent);

  /// No description provided for @docSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get docSaving;

  /// No description provided for @docContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to earnings payout'**
  String get docContinue;

  /// No description provided for @docFixRejected.
  ///
  /// In en, this message translates to:
  /// **'Some documents need a new photo. Replace them to continue.'**
  String get docFixRejected;

  /// No description provided for @docManageTitle.
  ///
  /// In en, this message translates to:
  /// **'Your documents'**
  String get docManageTitle;

  /// No description provided for @docManageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replace any document our team asked you to fix.'**
  String get docManageSubtitle;

  /// No description provided for @docReplaced.
  ///
  /// In en, this message translates to:
  /// **'Document uploaded. We\'ll review it shortly.'**
  String get docReplaced;

  /// No description provided for @payout2Title.
  ///
  /// In en, this message translates to:
  /// **'Earnings payout'**
  String get payout2Title;

  /// No description provided for @payout2FillRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill in all earnings payout details to continue.'**
  String get payout2FillRequired;

  /// No description provided for @payout2BankHint.
  ///
  /// In en, this message translates to:
  /// **'Your bank\'s name'**
  String get payout2BankHint;

  /// No description provided for @payout2WalletHint.
  ///
  /// In en, this message translates to:
  /// **'Your mobile wallet provider'**
  String get payout2WalletHint;

  /// No description provided for @payout2AccountHint.
  ///
  /// In en, this message translates to:
  /// **'Account number or IBAN'**
  String get payout2AccountHint;

  /// No description provided for @payout2WalletNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Number linked to the wallet'**
  String get payout2WalletNumberHint;

  /// No description provided for @payout2KeepSaved.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to keep the saved number {masked}.'**
  String payout2KeepSaved(String masked);

  /// No description provided for @payout2Saved.
  ///
  /// In en, this message translates to:
  /// **'Earnings payout details saved.'**
  String get payout2Saved;

  /// No description provided for @payout2Reverify.
  ///
  /// In en, this message translates to:
  /// **'Changed details are re-verified by our team before your next payout.'**
  String get payout2Reverify;

  /// No description provided for @payout2PendingVerification.
  ///
  /// In en, this message translates to:
  /// **'Re-verification pending'**
  String get payout2PendingVerification;

  /// No description provided for @payout2Save.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get payout2Save;

  /// No description provided for @payout2Change.
  ///
  /// In en, this message translates to:
  /// **'Change payout details'**
  String get payout2Change;

  /// No description provided for @payout2AccountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid account number.'**
  String get payout2AccountInvalid;

  /// No description provided for @payout2NoChanges.
  ///
  /// In en, this message translates to:
  /// **'Nothing to save.'**
  String get payout2NoChanges;

  /// No description provided for @reviewAutoCheck.
  ///
  /// In en, this message translates to:
  /// **'We check for updates automatically.'**
  String get reviewAutoCheck;

  /// No description provided for @reviewRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your application needs changes'**
  String get reviewRejectedTitle;

  /// No description provided for @reviewRejectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fix the items below and submit again.'**
  String get reviewRejectedSubtitle;

  /// No description provided for @reviewRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Note from our team'**
  String get reviewRejectedReason;

  /// No description provided for @reviewFixApplication.
  ///
  /// In en, this message translates to:
  /// **'Fix my application'**
  String get reviewFixApplication;

  /// No description provided for @reviewDocumentsToFix.
  ///
  /// In en, this message translates to:
  /// **'Documents to replace'**
  String get reviewDocumentsToFix;

  /// No description provided for @reviewSuspendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account suspended'**
  String get reviewSuspendedTitle;

  /// No description provided for @reviewSuspendedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can\'t take deliveries right now. Contact support to find out more.'**
  String get reviewSuspendedSubtitle;

  /// No description provided for @reviewOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Continue to the app'**
  String get reviewOpenApp;

  /// No description provided for @reviewStepDocuments2.
  ///
  /// In en, this message translates to:
  /// **'Documents & earnings payout'**
  String get reviewStepDocuments2;

  /// No description provided for @reviewApproved.
  ///
  /// In en, this message translates to:
  /// **'You\'re approved. Welcome aboard!'**
  String get reviewApproved;

  /// No description provided for @reviewContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get reviewContactSupport;

  /// No description provided for @signIn2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Start working, pick up nearby orders, and get paid for every drop.'**
  String get signIn2Subtitle;

  /// No description provided for @signIn2Terms.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the {terms} and {privacy}.'**
  String signIn2Terms(String terms, String privacy);

  /// No description provided for @signIn2TermsLink.
  ///
  /// In en, this message translates to:
  /// **'Rider Terms'**
  String get signIn2TermsLink;

  /// No description provided for @signIn2PrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get signIn2PrivacyLink;

  /// No description provided for @signIn2ResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String signIn2ResendIn(int seconds);

  /// No description provided for @signIn2CodeResent.
  ///
  /// In en, this message translates to:
  /// **'We sent you a new code.'**
  String get signIn2CodeResent;

  /// No description provided for @signIn2PhoneDigits.
  ///
  /// In en, this message translates to:
  /// **'Enter a {digits}-digit phone number.'**
  String signIn2PhoneDigits(int digits);

  /// No description provided for @signIn2LoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re signed in'**
  String get signIn2LoadFailedTitle;

  /// No description provided for @signIn2LoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your rider account. Check your connection and try again.'**
  String get signIn2LoadFailed;

  /// No description provided for @signIn2PhoneHintIntl.
  ///
  /// In en, this message translates to:
  /// **'Country code and number'**
  String get signIn2PhoneHintIntl;

  /// No description provided for @profile2Payout.
  ///
  /// In en, this message translates to:
  /// **'Earnings payout'**
  String get profile2Payout;

  /// No description provided for @profile2Personal.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get profile2Personal;

  /// No description provided for @profile2EditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit personal details'**
  String get profile2EditTitle;

  /// No description provided for @profile2Saved.
  ///
  /// In en, this message translates to:
  /// **'Your details were updated.'**
  String get profile2Saved;

  /// No description provided for @profile2Save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profile2Save;

  /// No description provided for @profile2VehicleViaSupport.
  ///
  /// In en, this message translates to:
  /// **'To change your vehicle, contact support so we can re-verify it.'**
  String get profile2VehicleViaSupport;

  /// No description provided for @profile2ManageDocuments.
  ///
  /// In en, this message translates to:
  /// **'Manage documents'**
  String get profile2ManageDocuments;

  /// No description provided for @profile2Legal.
  ///
  /// In en, this message translates to:
  /// **'Terms & privacy'**
  String get profile2Legal;

  /// No description provided for @profile2SignOutBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll stop receiving delivery requests on this phone.'**
  String get profile2SignOutBody;

  /// No description provided for @coreDocOther.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get coreDocOther;

  /// No description provided for @coreVehicleOther.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get coreVehicleOther;

  /// No description provided for @coreDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String coreDistanceKm(String value);

  /// No description provided for @coreDistanceMi.
  ///
  /// In en, this message translates to:
  /// **'{value} mi'**
  String coreDistanceMi(String value);

  /// No description provided for @coreLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this. Check your connection and try again.'**
  String get coreLoadFailed;

  /// No description provided for @coreSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Sign in again.'**
  String get coreSessionExpired;

  /// No description provided for @authErrorBanned.
  ///
  /// In en, this message translates to:
  /// **'This account can\'t be used. Contact support for help.'**
  String get authErrorBanned;

  /// No description provided for @appTitleBrand.
  ///
  /// In en, this message translates to:
  /// **'{brand} Rider'**
  String appTitleBrand(String brand);

  /// No description provided for @appSignInHeadline.
  ///
  /// In en, this message translates to:
  /// **'Deliver with {brand}'**
  String appSignInHeadline(String brand);

  /// No description provided for @appCashSettleSteps.
  ///
  /// In en, this message translates to:
  /// **'Take the cash to your {brand} hub or transfer it as your area manager instructs. Once it\'s recorded, your balance updates here.'**
  String appCashSettleSteps(String brand);

  /// No description provided for @appSplashFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach {brand}. Check your connection.'**
  String appSplashFailed(String brand);

  /// No description provided for @locBannerDenied.
  ///
  /// In en, this message translates to:
  /// **'Location is off for this app, so customers can\'t follow your delivery.'**
  String get locBannerDenied;

  /// No description provided for @locBannerDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location access is blocked. Turn it on in Settings so customers can follow your delivery.'**
  String get locBannerDeniedForever;

  /// No description provided for @locBannerServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location services are off. Turn them on so customers can follow your delivery.'**
  String get locBannerServiceOff;

  /// No description provided for @locAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get locAllow;

  /// No description provided for @locOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get locOpenSettings;

  /// No description provided for @locTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get locTurnOn;

  /// No description provided for @locTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Sharing your location'**
  String get locTrackingTitle;

  /// No description provided for @locTrackingText.
  ///
  /// In en, this message translates to:
  /// **'The customer can follow your delivery until it\'s done.'**
  String get locTrackingText;

  /// No description provided for @locTrackingChannel.
  ///
  /// In en, this message translates to:
  /// **'Live delivery tracking'**
  String get locTrackingChannel;

  /// No description provided for @notifChannelJobs.
  ///
  /// In en, this message translates to:
  /// **'Delivery requests'**
  String get notifChannelJobs;

  /// No description provided for @notifChannelJobsDesc.
  ///
  /// In en, this message translates to:
  /// **'New delivery requests near you'**
  String get notifChannelJobsDesc;

  /// No description provided for @notifChannelUpdates.
  ///
  /// In en, this message translates to:
  /// **'Delivery and account updates'**
  String get notifChannelUpdates;

  /// No description provided for @notifChannelUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'Cancelled deliveries and changes to your account'**
  String get notifChannelUpdatesDesc;

  /// No description provided for @notifJobCancelled.
  ///
  /// In en, this message translates to:
  /// **'A delivery assigned to you was cancelled.'**
  String get notifJobCancelled;

  /// No description provided for @notifStatusChanged.
  ///
  /// In en, this message translates to:
  /// **'Your account status was updated.'**
  String get notifStatusChanged;

  /// No description provided for @themeAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeAppearance;

  /// No description provided for @themeAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how the app looks.'**
  String get themeAppearanceSubtitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Use device setting'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @cashEntryCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected · {number}'**
  String cashEntryCollected(String number);

  /// No description provided for @cashEntryCollectedPlain.
  ///
  /// In en, this message translates to:
  /// **'Cash collected'**
  String get cashEntryCollectedPlain;

  /// No description provided for @cashEntryHubDeposit.
  ///
  /// In en, this message translates to:
  /// **'Handed in at the hub'**
  String get cashEntryHubDeposit;

  /// No description provided for @cashEntryBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get cashEntryBankTransfer;

  /// No description provided for @cashEntryPayoutDeduction.
  ///
  /// In en, this message translates to:
  /// **'Deducted from your earnings'**
  String get cashEntryPayoutDeduction;

  /// No description provided for @cashEntrySettled.
  ///
  /// In en, this message translates to:
  /// **'Cash handed in'**
  String get cashEntrySettled;

  /// No description provided for @cashLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your cash balance.'**
  String get cashLoadFailed;

  /// No description provided for @cashTotalCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected (all time)'**
  String get cashTotalCollected;

  /// No description provided for @cashTotalHandedIn.
  ///
  /// In en, this message translates to:
  /// **'Handed in (all time)'**
  String get cashTotalHandedIn;

  /// No description provided for @chatButton.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatButton;

  /// No description provided for @chatEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages yet. Say hello or ask for directions.'**
  String get chatEmpty;

  /// No description provided for @chatHint.
  ///
  /// In en, this message translates to:
  /// **'Message the customer'**
  String get chatHint;

  /// No description provided for @chatLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the chat.'**
  String get chatLoadFailed;

  /// No description provided for @chatSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Message not sent. Try again.'**
  String get chatSendFailed;

  /// No description provided for @dashActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active delivery} other{{count} active deliveries}}'**
  String dashActiveCount(int count);

  /// No description provided for @dashEarningsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load today\'s earnings.'**
  String get dashEarningsFailed;

  /// No description provided for @dashGoOffline.
  ///
  /// In en, this message translates to:
  /// **'Go offline'**
  String get dashGoOffline;

  /// No description provided for @dashStayOnline.
  ///
  /// In en, this message translates to:
  /// **'Stay available'**
  String get dashStayOnline;

  /// No description provided for @dashOfflineActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Go offline mid-delivery?'**
  String get dashOfflineActiveTitle;

  /// No description provided for @dashOfflineActiveBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You still have a delivery in progress.} other{You still have {count} deliveries in progress.}} You won\'t get new requests, but you must finish what you\'ve accepted.'**
  String dashOfflineActiveBody(int count);

  /// No description provided for @dashOfflineEmpty.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Go online to see and accept delivery requests.'**
  String get dashOfflineEmpty;

  /// No description provided for @dashOfflineStillDelivering.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline, but your current delivery is still active. Finish it as usual.'**
  String get dashOfflineStillDelivering;

  /// No description provided for @dashProfileFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your account. Check your connection and try again.'**
  String get dashProfileFailed;

  /// No description provided for @dashRequestsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load nearby requests.'**
  String get dashRequestsFailed;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String distanceKm(String value);

  /// No description provided for @distanceMi.
  ///
  /// In en, this message translates to:
  /// **'{value} mi'**
  String distanceMi(String value);

  /// No description provided for @earnLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your earnings.'**
  String get earnLoadFailed;

  /// No description provided for @earnStale.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh — showing your last loaded numbers.'**
  String get earnStale;

  /// No description provided for @earnPaidOut.
  ///
  /// In en, this message translates to:
  /// **'Already paid out'**
  String get earnPaidOut;

  /// No description provided for @earnYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get earnYouOwe;

  /// No description provided for @earnNetNote.
  ///
  /// In en, this message translates to:
  /// **'Owed to you = earned − cash you\'re holding − what\'s already been paid out. Payouts go to the account in your profile.'**
  String get earnNetNote;

  /// No description provided for @earnYouOweNote.
  ///
  /// In en, this message translates to:
  /// **'You\'re holding more cash than you\'ve earned. Hand in cash to settle the difference.'**
  String get earnYouOweNote;

  /// No description provided for @earnPayoutHistory.
  ///
  /// In en, this message translates to:
  /// **'Payout history'**
  String get earnPayoutHistory;

  /// No description provided for @earnPayoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get earnPayoutsTitle;

  /// No description provided for @earnPayoutsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet. They show up here once they\'ve been sent.'**
  String get earnPayoutsEmpty;

  /// No description provided for @earnPayoutsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your payouts.'**
  String get earnPayoutsFailed;

  /// No description provided for @earnPayoutPeriod.
  ///
  /// In en, this message translates to:
  /// **'for {from} – {to}'**
  String earnPayoutPeriod(String from, String to);

  /// No description provided for @earnMethodBank.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get earnMethodBank;

  /// No description provided for @earnMethodWallet.
  ///
  /// In en, this message translates to:
  /// **'Mobile wallet'**
  String get earnMethodWallet;

  /// No description provided for @earnMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get earnMethodCash;

  /// No description provided for @earnMethodOther.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get earnMethodOther;

  /// No description provided for @flowArrivedAtStore.
  ///
  /// In en, this message translates to:
  /// **'I\'m at the store'**
  String get flowArrivedAtStore;

  /// No description provided for @flowStoreKnowsYoureHere.
  ///
  /// In en, this message translates to:
  /// **'The store knows you\'re here.'**
  String get flowStoreKnowsYoureHere;

  /// No description provided for @flowBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get flowBackToHome;

  /// No description provided for @flowCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'This order was cancelled'**
  String get flowCancelledTitle;

  /// No description provided for @flowCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'You don\'t need to deliver it. If you\'ve already picked it up, return it to the store or follow support\'s instructions.'**
  String get flowCancelledBody;

  /// No description provided for @flowCancelledToast.
  ///
  /// In en, this message translates to:
  /// **'Order {number} was cancelled.'**
  String flowCancelledToast(String number);

  /// No description provided for @flowCollectCashLabel.
  ///
  /// In en, this message translates to:
  /// **'Collect cash on delivery'**
  String get flowCollectCashLabel;

  /// No description provided for @flowDeliverToLabel.
  ///
  /// In en, this message translates to:
  /// **'Deliver to'**
  String get flowDeliverToLabel;

  /// No description provided for @flowPickupFromLabel.
  ///
  /// In en, this message translates to:
  /// **'Pick up from'**
  String get flowPickupFromLabel;

  /// No description provided for @flowDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get flowDirections;

  /// No description provided for @flowGaveUp.
  ///
  /// In en, this message translates to:
  /// **'Job returned. It\'s been offered to other riders.'**
  String get flowGaveUp;

  /// No description provided for @flowGiveUp.
  ///
  /// In en, this message translates to:
  /// **'Give up job'**
  String get flowGiveUp;

  /// No description provided for @flowGiveUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Give up this job?'**
  String get flowGiveUpTitle;

  /// No description provided for @flowGiveUpBody.
  ///
  /// In en, this message translates to:
  /// **'The order goes back to other riders. Doing this often can affect your account.'**
  String get flowGiveUpBody;

  /// No description provided for @flowGiveUpConfirm.
  ///
  /// In en, this message translates to:
  /// **'Give up'**
  String get flowGiveUpConfirm;

  /// No description provided for @flowKeepJob.
  ///
  /// In en, this message translates to:
  /// **'Keep job'**
  String get flowKeepJob;

  /// No description provided for @flowProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem?'**
  String get flowProblem;

  /// No description provided for @flowReadySince.
  ///
  /// In en, this message translates to:
  /// **'Packed and ready since {time}.'**
  String flowReadySince(String time);

  /// No description provided for @flowRouteDistanceSum.
  ///
  /// In en, this message translates to:
  /// **'Trip distances (sum)'**
  String get flowRouteDistanceSum;

  /// No description provided for @flowRouteOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Suggested order: collect everything, then deliver. Distances are each trip\'s own, not the combined route.'**
  String get flowRouteOrderHint;

  /// No description provided for @flowRouteStops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stop} other{{count} stops}}'**
  String flowRouteStops(int count);

  /// No description provided for @flowStoreFallback.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get flowStoreFallback;

  /// No description provided for @histCashCollected.
  ///
  /// In en, this message translates to:
  /// **'Cash collected'**
  String get histCashCollected;

  /// No description provided for @histDeliveredAt.
  ///
  /// In en, this message translates to:
  /// **'Delivered {time}'**
  String histDeliveredAt(String time);

  /// No description provided for @histDeliveredOn.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get histDeliveredOn;

  /// No description provided for @histDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get histDistance;

  /// No description provided for @histDropoff.
  ///
  /// In en, this message translates to:
  /// **'Drop-off'**
  String get histDropoff;

  /// No description provided for @histPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get histPickup;

  /// No description provided for @histPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get histPayment;

  /// No description provided for @histNoneToday.
  ///
  /// In en, this message translates to:
  /// **'No deliveries completed today yet.'**
  String get histNoneToday;

  /// No description provided for @issueTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s the problem?'**
  String get issueTitle;

  /// No description provided for @issueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Support gets this straight away and will contact you.'**
  String get issueSubtitle;

  /// No description provided for @issueCustomerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the customer'**
  String get issueCustomerUnreachable;

  /// No description provided for @issueWrongAddress.
  ///
  /// In en, this message translates to:
  /// **'Wrong or unclear address'**
  String get issueWrongAddress;

  /// No description provided for @issueStoreClosed.
  ///
  /// In en, this message translates to:
  /// **'Store is closed'**
  String get issueStoreClosed;

  /// No description provided for @issueNotReadyLong.
  ///
  /// In en, this message translates to:
  /// **'Order not ready after a long wait'**
  String get issueNotReadyLong;

  /// No description provided for @issueVehicleProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem with my vehicle'**
  String get issueVehicleProblem;

  /// No description provided for @issueOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get issueOther;

  /// No description provided for @issueNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add details (optional)'**
  String get issueNoteHint;

  /// No description provided for @issueNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened'**
  String get issueNoteRequired;

  /// No description provided for @issueSend.
  ///
  /// In en, this message translates to:
  /// **'Send to support'**
  String get issueSend;

  /// No description provided for @issueSent.
  ///
  /// In en, this message translates to:
  /// **'Reported. Support will be in touch.'**
  String get issueSent;

  /// No description provided for @jobApproxDistance.
  ///
  /// In en, this message translates to:
  /// **'≈ {distance}'**
  String jobApproxDistance(String distance);

  /// No description provided for @jobCancelledBadge.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get jobCancelledBadge;

  /// No description provided for @jobCashCapReached.
  ///
  /// In en, this message translates to:
  /// **'You\'re holding too much cash to take this cash order. Hand in cash first.'**
  String get jobCashCapReached;

  /// No description provided for @jobDetailsAfterAccept.
  ///
  /// In en, this message translates to:
  /// **'Customer name, phone and exact address appear after you accept.'**
  String get jobDetailsAfterAccept;

  /// No description provided for @jobDropArea.
  ///
  /// In en, this message translates to:
  /// **'Drop-off area'**
  String get jobDropArea;

  /// No description provided for @jobEtaMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 min} other{{minutes} min}}'**
  String jobEtaMinutes(int minutes);

  /// No description provided for @jobLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this. Check your connection and try again.'**
  String get jobLoadFailed;

  /// No description provided for @jobNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available.'**
  String get jobNoLongerAvailable;

  /// No description provided for @jobPayoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Your pay'**
  String get jobPayoutLabel;

  /// No description provided for @jobSecondsShort.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get jobSecondsShort;

  /// No description provided for @jobShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get jobShowMore;

  /// No description provided for @issueGiveUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Why are you giving up this job?'**
  String get issueGiveUpTitle;

  /// No description provided for @issueGiveUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The order goes back to other riders and won\'t be offered to you again.'**
  String get issueGiveUpSubtitle;

  /// No description provided for @earnPendingPayout.
  ///
  /// In en, this message translates to:
  /// **'Payout on the way'**
  String get earnPendingPayout;

  /// No description provided for @earnPayoutPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get earnPayoutPending;

  /// No description provided for @coreOnlineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re online'**
  String get coreOnlineTitle;

  /// No description provided for @coreOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get coreOfflineTitle;

  /// No description provided for @coreOfflineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Go online to receive requests'**
  String get coreOfflineSubtitle;

  /// No description provided for @jobTakenByOther.
  ///
  /// In en, this message translates to:
  /// **'Another rider took this order.'**
  String get jobTakenByOther;

  /// No description provided for @jobOutOfArea.
  ///
  /// In en, this message translates to:
  /// **'This order is outside your delivery zone.'**
  String get jobOutOfArea;

  /// No description provided for @jobUnpaidAccept.
  ///
  /// In en, this message translates to:
  /// **'This order hasn\'t been paid yet. It comes back to your list once the payment is confirmed.'**
  String get jobUnpaidAccept;

  /// No description provided for @jobMaxActive.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You already have an active job. Finish it before taking another.} other{You already have {count} active jobs. Finish one before taking another.}}'**
  String jobMaxActive(int count);

  /// No description provided for @jobGoOnlineToAccept.
  ///
  /// In en, this message translates to:
  /// **'Go online to accept new requests.'**
  String get jobGoOnlineToAccept;

  /// No description provided for @jobRemovedTitle.
  ///
  /// In en, this message translates to:
  /// **'Support took this job off your list'**
  String get jobRemovedTitle;

  /// No description provided for @jobRemovedBody.
  ///
  /// In en, this message translates to:
  /// **'Don\'t pick it up. If you already have the order, follow support\'s instructions.'**
  String get jobRemovedBody;

  /// No description provided for @jobRemovedToast.
  ///
  /// In en, this message translates to:
  /// **'Order {number} was taken off your list by support.'**
  String jobRemovedToast(String number);

  /// No description provided for @jobAssignedToast.
  ///
  /// In en, this message translates to:
  /// **'Support assigned you order {number}.'**
  String jobAssignedToast(String number);

  /// No description provided for @podUnpaid.
  ///
  /// In en, this message translates to:
  /// **'The payment for this order isn\'t confirmed. Don\'t hand it over: contact support.'**
  String get podUnpaid;

  /// No description provided for @podCashNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm you collected the cash before completing this delivery.'**
  String get podCashNotConfirmed;

  /// No description provided for @offlineTakenTitle.
  ///
  /// In en, this message translates to:
  /// **'You were taken offline'**
  String get offlineTakenTitle;

  /// No description provided for @offlineInactiveBody.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{The app didn\'t check in for 1 minute, so you stopped getting requests.} other{The app didn\'t check in for {minutes} minutes (it was closed or lost signal), so you stopped getting requests.}}'**
  String offlineInactiveBody(int minutes);

  /// No description provided for @offlineForcedBody.
  ///
  /// In en, this message translates to:
  /// **'Support took you offline. Go online again when you\'re ready, or contact support.'**
  String get offlineForcedBody;

  /// No description provided for @offlineGoOnlineAgain.
  ///
  /// In en, this message translates to:
  /// **'Go online'**
  String get offlineGoOnlineAgain;

  /// No description provided for @offlineDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get offlineDismiss;

  /// No description provided for @profileChangedToast.
  ///
  /// In en, this message translates to:
  /// **'Your account details were updated.'**
  String get profileChangedToast;

  /// No description provided for @zoneChangedToast.
  ///
  /// In en, this message translates to:
  /// **'Your delivery zone was changed.'**
  String get zoneChangedToast;

  /// No description provided for @zoneChangeRejectedToast.
  ///
  /// In en, this message translates to:
  /// **'Your zone change request was not approved.'**
  String get zoneChangeRejectedToast;

  /// No description provided for @readyTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you go online'**
  String get readyTitle;

  /// No description provided for @readySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fix these so you don\'t miss requests.'**
  String get readySubtitle;

  /// No description provided for @readyNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get readyNotifTitle;

  /// No description provided for @readyNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Needed to hear new requests, even when the app is closed.'**
  String get readyNotifBody;

  /// No description provided for @readyLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get readyLocationTitle;

  /// No description provided for @readyLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Needed to get requests near you and share your trip with customers.'**
  String get readyLocationBody;

  /// No description provided for @readyLocationServiceBody.
  ///
  /// In en, this message translates to:
  /// **'Location services are off on your phone. Turn them on.'**
  String get readyLocationServiceBody;

  /// No description provided for @readyBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Location in the background'**
  String get readyBackgroundTitle;

  /// No description provided for @readyBackgroundBody.
  ///
  /// In en, this message translates to:
  /// **'Choose \"Always\" so you stay online while the phone is locked.'**
  String get readyBackgroundBody;

  /// No description provided for @readyBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation'**
  String get readyBatteryTitle;

  /// No description provided for @readyBatteryBody.
  ///
  /// In en, this message translates to:
  /// **'Let the app run in the background so you stay online with the screen off.'**
  String get readyBatteryBody;

  /// No description provided for @readyRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get readyRequired;

  /// No description provided for @readyRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get readyRecommended;

  /// No description provided for @readyDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get readyDone;

  /// No description provided for @readyAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get readyAllow;

  /// No description provided for @readyGoOnline.
  ///
  /// In en, this message translates to:
  /// **'Go online'**
  String get readyGoOnline;

  /// No description provided for @readyGoOnlineAnyway.
  ///
  /// In en, this message translates to:
  /// **'Go online anyway'**
  String get readyGoOnlineAnyway;

  /// No description provided for @onlineServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re online'**
  String get onlineServiceTitle;

  /// No description provided for @onlineServiceText.
  ///
  /// In en, this message translates to:
  /// **'Waiting for delivery requests. Go offline in the app to stop.'**
  String get onlineServiceText;

  /// No description provided for @onlineServiceChannel.
  ///
  /// In en, this message translates to:
  /// **'Online status'**
  String get onlineServiceChannel;

  /// No description provided for @navChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Open directions in'**
  String get navChooseTitle;

  /// No description provided for @navGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Google Maps'**
  String get navGoogleMaps;

  /// No description provided for @navWaze.
  ///
  /// In en, this message translates to:
  /// **'Waze'**
  String get navWaze;

  /// No description provided for @navAppleMaps.
  ///
  /// In en, this message translates to:
  /// **'Apple Maps'**
  String get navAppleMaps;

  /// No description provided for @navRemember.
  ///
  /// In en, this message translates to:
  /// **'Remember my choice'**
  String get navRemember;

  /// No description provided for @navNoApp.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open a maps app.'**
  String get navNoApp;

  /// No description provided for @profileNavApp.
  ///
  /// In en, this message translates to:
  /// **'Navigation app'**
  String get profileNavApp;

  /// No description provided for @profileNavAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask every time'**
  String get profileNavAsk;

  /// No description provided for @flowStageAtCustomer.
  ///
  /// In en, this message translates to:
  /// **'At the customer\'s door'**
  String get flowStageAtCustomer;

  /// No description provided for @flowActionHandOver.
  ///
  /// In en, this message translates to:
  /// **'Hand over the order'**
  String get flowActionHandOver;

  /// No description provided for @flowWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the customer · {elapsed}'**
  String flowWaitingFor(String elapsed);

  /// No description provided for @flowWaitHint.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{If the customer doesn\'t come, you can return the order after 1 minute.} other{If the customer doesn\'t come, you can return the order after {minutes} minutes.}}'**
  String flowWaitHint(int minutes);

  /// No description provided for @flowWaitOver.
  ///
  /// In en, this message translates to:
  /// **'You\'ve waited long enough. If the customer still hasn\'t come, you can return the order.'**
  String get flowWaitOver;

  /// No description provided for @flowCustomerToldArrived.
  ///
  /// In en, this message translates to:
  /// **'The customer was told you\'re at the door.'**
  String get flowCustomerToldArrived;

  /// No description provided for @flowCouldntDeliver.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t deliver'**
  String get flowCouldntDeliver;

  /// No description provided for @failedTitle.
  ///
  /// In en, this message translates to:
  /// **'Why couldn\'t you deliver?'**
  String get failedTitle;

  /// No description provided for @failedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The order goes back to the store. Support is told straight away.'**
  String get failedSubtitle;

  /// No description provided for @failedNoShow.
  ///
  /// In en, this message translates to:
  /// **'Customer isn\'t there'**
  String get failedNoShow;

  /// No description provided for @failedUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the customer'**
  String get failedUnreachable;

  /// No description provided for @failedRefused.
  ///
  /// In en, this message translates to:
  /// **'Customer refused the order'**
  String get failedRefused;

  /// No description provided for @failedWrongAddress.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find the address'**
  String get failedWrongAddress;

  /// No description provided for @failedUnsafe.
  ///
  /// In en, this message translates to:
  /// **'Unsafe to deliver'**
  String get failedUnsafe;

  /// No description provided for @failedAfterWait.
  ///
  /// In en, this message translates to:
  /// **'Available at {time}'**
  String failedAfterWait(String time);

  /// No description provided for @failedArriveFirst.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Arrived at drop-off\" first'**
  String get failedArriveFirst;

  /// No description provided for @failedSend.
  ///
  /// In en, this message translates to:
  /// **'Return to store'**
  String get failedSend;

  /// No description provided for @failedNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What happened? (optional)'**
  String get failedNoteHint;

  /// No description provided for @flowStageReturning.
  ///
  /// In en, this message translates to:
  /// **'Take the order back to the store'**
  String get flowStageReturning;

  /// No description provided for @flowReturningBody.
  ///
  /// In en, this message translates to:
  /// **'Support has been told. Return the order to {store}, then confirm below. Support may also ask you to try again.'**
  String flowReturningBody(String store);

  /// No description provided for @flowNoCashToCollect.
  ///
  /// In en, this message translates to:
  /// **'Don\'t collect any cash for this order.'**
  String get flowNoCashToCollect;

  /// No description provided for @flowActionReturned.
  ///
  /// In en, this message translates to:
  /// **'I\'ve returned it to the store'**
  String get flowActionReturned;

  /// No description provided for @flowReturnedToast.
  ///
  /// In en, this message translates to:
  /// **'Order {number} returned to the store.'**
  String flowReturnedToast(String number);

  /// No description provided for @flowReturnedTitle.
  ///
  /// In en, this message translates to:
  /// **'Returned to the store'**
  String get flowReturnedTitle;

  /// No description provided for @flowReturnedBody.
  ///
  /// In en, this message translates to:
  /// **'This delivery is closed. Nothing was collected from the customer.'**
  String get flowReturnedBody;

  /// No description provided for @flowRetryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Support asked you to try the delivery again.'**
  String get flowRetryDelivery;

  /// No description provided for @flowFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String flowFailedReason(String reason);

  /// No description provided for @histReturnedBadge.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get histReturnedBadge;

  /// No description provided for @histProofPhoto.
  ///
  /// In en, this message translates to:
  /// **'Delivery photo'**
  String get histProofPhoto;

  /// No description provided for @histAssignedAt.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get histAssignedAt;

  /// No description provided for @histPickedUpAt.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get histPickedUpAt;

  /// No description provided for @histCancelledAt.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get histCancelledAt;

  /// No description provided for @profileZonePending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval to move to {zone}.'**
  String profileZonePending(String zone);

  /// No description provided for @profileZoneWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get profileZoneWithdraw;

  /// No description provided for @profileZoneRequested.
  ///
  /// In en, this message translates to:
  /// **'Zone change sent. Support will review it before your zone changes.'**
  String get profileZoneRequested;

  /// No description provided for @dashCashCapBanner.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached your cash limit. Hand in cash to take cash orders again.'**
  String get dashCashCapBanner;

  /// No description provided for @dashAtJobLimit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You\'re carrying the most jobs allowed. Finish it to take a new one.} other{You\'re carrying the most jobs allowed ({count}). Finish one to take a new one.}}'**
  String dashAtJobLimit(int count);

  /// No description provided for @dashNotDispatchable.
  ///
  /// In en, this message translates to:
  /// **'We haven\'t heard from the app for a while. Pull to refresh to stay online.'**
  String get dashNotDispatchable;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In en, this message translates to:
  /// **'Your account is deleted {days} days after you confirm. Until then you can sign in and cancel.'**
  String accountDeleteIntro(int days);

  /// No description provided for @accountDeleteIntroNow.
  ///
  /// In en, this message translates to:
  /// **'Your account is deleted shortly after you confirm.'**
  String get accountDeleteIntroNow;

  /// No description provided for @accountDeleteWhatGoes.
  ///
  /// In en, this message translates to:
  /// **'What we delete'**
  String get accountDeleteWhatGoes;

  /// No description provided for @accountDeleteWhatStays.
  ///
  /// In en, this message translates to:
  /// **'What we keep'**
  String get accountDeleteWhatStays;

  /// No description provided for @accountDeleteBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish these first'**
  String get accountDeleteBlockedTitle;

  /// No description provided for @accountDeleteReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Why are you leaving? (optional)'**
  String get accountDeleteReasonLabel;

  /// No description provided for @accountDeleteTypeToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String accountDeleteTypeToConfirm(String word);

  /// No description provided for @accountDeleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get accountDeleteConfirmWord;

  /// No description provided for @accountDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get accountDeleteButton;

  /// No description provided for @accountDeleteCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you'**
  String get accountDeleteCodeTitle;

  /// No description provided for @accountDeleteCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent to {phone}.'**
  String accountDeleteCodeBody(String phone);

  /// No description provided for @accountDeleteCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm and delete'**
  String get accountDeleteCodeButton;

  /// No description provided for @accountDeletePendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Deletion scheduled'**
  String get accountDeletePendingTitle;

  /// No description provided for @accountDeletePendingBody.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted on {date}. You can still change your mind until then.'**
  String accountDeletePendingBody(String date);

  /// No description provided for @accountDeleteCancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel deletion'**
  String get accountDeleteCancelButton;

  /// No description provided for @accountDeleteCancelled.
  ///
  /// In en, this message translates to:
  /// **'Deletion cancelled. Your account stays active.'**
  String get accountDeleteCancelled;

  /// No description provided for @accountDeleteScheduledToast.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted on {date}. Sign in before then to cancel.'**
  String accountDeleteScheduledToast(String date);

  /// No description provided for @accountDeleteReauthNeeded.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you by signing in again.'**
  String get accountDeleteReauthNeeded;

  /// No description provided for @accountDeletePromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account is scheduled for deletion'**
  String get accountDeletePromptTitle;

  /// No description provided for @accountDeletePromptBody.
  ///
  /// In en, this message translates to:
  /// **'It will be deleted on {date}. Do you want to keep it?'**
  String accountDeletePromptBody(String date);

  /// No description provided for @accountDeleteKeepButton.
  ///
  /// In en, this message translates to:
  /// **'Keep my account'**
  String get accountDeleteKeepButton;

  /// No description provided for @accountDeleteContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue with deletion'**
  String get accountDeleteContinueButton;

  /// No description provided for @accountDeleteLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your account details. Check your connection and try again.'**
  String get accountDeleteLoadFailed;

  /// No description provided for @accountDeleteWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get accountDeleteWalletTitle;

  /// No description provided for @pushPrimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t miss delivery jobs'**
  String get pushPrimerTitle;

  /// No description provided for @pushPrimerBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications so new delivery jobs and updates reach you even when the app is in the background.'**
  String get pushPrimerBody;

  /// No description provided for @pushPrimerAllow.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get pushPrimerAllow;

  /// No description provided for @pushPrimerLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get pushPrimerLater;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDeleteAccount;

  /// No description provided for @accountDeleteWalletConsent.
  ///
  /// In en, this message translates to:
  /// **'I understand I lose this balance'**
  String get accountDeleteWalletConsent;

  /// No description provided for @accountDeleteWalletWarning.
  ///
  /// In en, this message translates to:
  /// **'Your account still has {amount}. Deleting it gives that up, and it can\'t be paid out afterwards.'**
  String accountDeleteWalletWarning(String amount);

  /// No description provided for @parcelBadge.
  ///
  /// In en, this message translates to:
  /// **'Parcel'**
  String get parcelBadge;

  /// No description provided for @parcelRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'New parcel request'**
  String get parcelRequestTitle;

  /// No description provided for @parcelSenderFallback.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get parcelSenderFallback;

  /// No description provided for @parcelActionHeadToPickup.
  ///
  /// In en, this message translates to:
  /// **'Head to pickup'**
  String get parcelActionHeadToPickup;

  /// No description provided for @parcelStageToPickup.
  ///
  /// In en, this message translates to:
  /// **'Collect the parcel from the sender'**
  String get parcelStageToPickup;

  /// No description provided for @parcelStageReturning.
  ///
  /// In en, this message translates to:
  /// **'Take the parcel back to the sender'**
  String get parcelStageReturning;

  /// No description provided for @parcelActionReturned.
  ///
  /// In en, this message translates to:
  /// **'Back at the pickup address'**
  String get parcelActionReturned;

  /// No description provided for @parcelCashAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Sender pays cash at pickup'**
  String get parcelCashAtPickup;

  /// No description provided for @parcelCollectCashTitle.
  ///
  /// In en, this message translates to:
  /// **'Collect {amount} from the sender'**
  String parcelCollectCashTitle(String amount);

  /// No description provided for @parcelCollectCashBody.
  ///
  /// In en, this message translates to:
  /// **'The sender pays this parcel in cash. Confirm you have the money before you leave.'**
  String get parcelCollectCashBody;

  /// No description provided for @parcelCollectCashConfirm.
  ///
  /// In en, this message translates to:
  /// **'I have the cash'**
  String get parcelCollectCashConfirm;

  /// No description provided for @chatUnreadBadge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unread message} other{{count} unread messages}}'**
  String chatUnreadBadge(int count);

  /// No description provided for @supportTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'My support requests'**
  String get supportTicketsTitle;

  /// No description provided for @supportNewTicket.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get supportNewTicket;

  /// No description provided for @supportTicketsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No support requests yet. Ask us about a delivery, your earnings or your account — we reply here.'**
  String get supportTicketsEmptyBody;

  /// No description provided for @supportLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this. Check your connection and try again.'**
  String get supportLoadFailed;

  /// No description provided for @supportNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get supportNewTitle;

  /// No description provided for @supportWhatAbout.
  ///
  /// In en, this message translates to:
  /// **'What is it about?'**
  String get supportWhatAbout;

  /// No description provided for @supportAboutJob.
  ///
  /// In en, this message translates to:
  /// **'About job {number}'**
  String supportAboutJob(String number);

  /// No description provided for @supportMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem'**
  String get supportMessageLabel;

  /// No description provided for @supportMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened. Photos help.'**
  String get supportMessageHint;

  /// No description provided for @supportAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get supportAddPhoto;

  /// No description provided for @supportRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get supportRemovePhoto;

  /// No description provided for @supportSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get supportSend;

  /// No description provided for @supportSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get supportSendRequest;

  /// No description provided for @supportMessageTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please write a little more so we can help.'**
  String get supportMessageTooShort;

  /// No description provided for @supportChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose what your request is about.'**
  String get supportChooseCategory;

  /// No description provided for @supportSendFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t send that. Try again.'**
  String get supportSendFailed;

  /// No description provided for @supportReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a reply…'**
  String get supportReplyHint;

  /// No description provided for @supportClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get supportClose;

  /// No description provided for @supportReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get supportReopen;

  /// No description provided for @supportClosedNote.
  ///
  /// In en, this message translates to:
  /// **'This request is closed. Reopen it if you still need help.'**
  String get supportClosedNote;

  /// No description provided for @supportYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get supportYou;

  /// No description provided for @supportAgent.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportAgent;

  /// No description provided for @supportStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Waiting for support'**
  String get supportStatusOpen;

  /// No description provided for @supportStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Support replied'**
  String get supportStatusPending;

  /// No description provided for @supportStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get supportStatusResolved;

  /// No description provided for @supportStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get supportStatusClosed;

  /// No description provided for @offerActionAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get offerActionAccept;

  /// No description provided for @offerActionDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get offerActionDecline;

  /// No description provided for @offerExpiredToast.
  ///
  /// In en, this message translates to:
  /// **'This request has expired.'**
  String get offerExpiredToast;

  /// No description provided for @watchdogTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re still online'**
  String get watchdogTitle;

  /// No description provided for @watchdogBody.
  ///
  /// In en, this message translates to:
  /// **'The app was closed, so new jobs may not reach you. Tap to keep getting jobs.'**
  String get watchdogBody;

  /// No description provided for @watchdogChannel.
  ///
  /// In en, this message translates to:
  /// **'Online status'**
  String get watchdogChannel;

  /// No description provided for @readyBatteryStrongBody.
  ///
  /// In en, this message translates to:
  /// **'Without this, your phone can close the app with the screen off: you stop getting jobs and may be taken offline.'**
  String get readyBatteryStrongBody;

  /// No description provided for @readyJobAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Job alert sound'**
  String get readyJobAlertsTitle;

  /// No description provided for @readyJobAlertsMutedBody.
  ///
  /// In en, this message translates to:
  /// **'Job alerts are set to silent. Turn their sound back on so you hear new requests.'**
  String get readyJobAlertsMutedBody;

  /// No description provided for @readyJobAlertsBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Job alerts are turned off. Turn them on or you won\'t know about new requests.'**
  String get readyJobAlertsBlockedBody;

  /// No description provided for @readyFullScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Requests on a locked phone'**
  String get readyFullScreenTitle;

  /// No description provided for @readyFullScreenBody.
  ///
  /// In en, this message translates to:
  /// **'Allow full-screen alerts so a new request opens even when your phone is locked.'**
  String get readyFullScreenBody;

  /// No description provided for @readyStronglyRecommended.
  ///
  /// In en, this message translates to:
  /// **'Strongly recommended'**
  String get readyStronglyRecommended;

  /// No description provided for @dashBatteryRisk.
  ///
  /// In en, this message translates to:
  /// **'Battery saving can close the app while you\'re online, and you\'d miss jobs.'**
  String get dashBatteryRisk;

  /// No description provided for @dashBatteryFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get dashBatteryFix;

  /// No description provided for @declineOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Pass on this job?'**
  String get declineOfferTitle;

  /// No description provided for @declineOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Skip it for now and it may come back in a few minutes if no one takes it. Decline it and you won\'t see it again.'**
  String get declineOfferBody;

  /// No description provided for @declineOfferSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get declineOfferSkip;

  /// No description provided for @declineOfferNever.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineOfferNever;

  /// No description provided for @errArriveFirst.
  ///
  /// In en, this message translates to:
  /// **'Tap \"I\'ve arrived\" at the address first, then wait for the customer.'**
  String get errArriveFirst;

  /// No description provided for @errDoorstepWait.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Please wait 1 more minute for the customer before giving up.} other{Please wait {count} more minutes for the customer before giving up.}}'**
  String errDoorstepWait(int count);

  /// No description provided for @errOrderClosed.
  ///
  /// In en, this message translates to:
  /// **'This job is already finished or cancelled.'**
  String get errOrderClosed;

  /// No description provided for @errReturnNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Only a job whose delivery failed can be taken back.'**
  String get errReturnNotAllowed;

  /// No description provided for @errUnassignNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You can only give a job back before you pick it up.'**
  String get errUnassignNotAllowed;

  /// No description provided for @errZoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the zone you work in.'**
  String get errZoneRequired;

  /// No description provided for @issueTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Problem reported'**
  String get issueTicketTitle;

  /// No description provided for @issueTicketBody.
  ///
  /// In en, this message translates to:
  /// **'Support will reply in a help ticket. You\'ll get a notification when they do.'**
  String get issueTicketBody;

  /// No description provided for @issueTicketLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get issueTicketLater;

  /// No description provided for @issueTicketView.
  ///
  /// In en, this message translates to:
  /// **'View ticket'**
  String get issueTicketView;

  /// No description provided for @onbMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get onbMoreOptions;

  /// No description provided for @inboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get inboxTitle;

  /// No description provided for @inboxMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get inboxMarkAllRead;

  /// No description provided for @inboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'Payouts, cash settlements, document reviews and support replies show up here.'**
  String get inboxEmpty;

  /// No description provided for @inboxUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String inboxUnreadCount(int count);

  /// No description provided for @supportUnreadReplies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reply} other{{count} replies}}'**
  String supportUnreadReplies(int count);

  /// No description provided for @errJobChanged.
  ///
  /// In en, this message translates to:
  /// **'This job changed in the meantime. Here\'s where it stands now.'**
  String get errJobChanged;

  /// No description provided for @loadErrorOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get loadErrorOfflineTitle;

  /// No description provided for @loadErrorOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get loadErrorOfflineBody;

  /// No description provided for @loadErrorFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get loadErrorFailedTitle;

  /// No description provided for @loadErrorFailedBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this. Please try again in a moment.'**
  String get loadErrorFailedBody;

  /// No description provided for @loadErrorInlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this'**
  String get loadErrorInlineTitle;

  /// No description provided for @loadErrorInlineOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection.'**
  String get loadErrorInlineOfflineBody;

  /// No description provided for @loadErrorInlineFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get loadErrorInlineFailedBody;

  /// No description provided for @loadErrorMore.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more'**
  String get loadErrorMore;

  /// No description provided for @loadErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get loadErrorRetry;

  /// No description provided for @loadErrorTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get loadErrorTryAgain;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'en',
        'es',
        'fr',
        'hi',
        'tr',
        'ur'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
