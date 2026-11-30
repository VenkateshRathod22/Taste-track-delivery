// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get actionAccept => 'Accepter';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionContinueDelivery => 'Continuer la livraison';

  @override
  String get actionDecline => 'Refuser';

  @override
  String get actionDone => 'Terminé';

  @override
  String get actionGotIt => 'Compris';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionSignOut => 'Se déconnecter';

  @override
  String get actionUpload => 'Téléverser';

  @override
  String get actionViewRequest => 'Voir la demande';

  @override
  String get appTitle => 'Taste Delivary Livreur';

  @override
  String applicationRejected(String reason) {
    return 'Votre candidature doit être modifiée : $reason';
  }

  @override
  String get authErrorCodeExpired => 'Ce code a expiré. Envoyez-en un nouveau.';

  @override
  String get authErrorGeneric => 'Impossible de vous connecter. Réessayez.';

  @override
  String get authErrorInvalidPhone => 'Entrez un numéro de téléphone valide.';

  @override
  String get authErrorTooMany =>
      'Trop de tentatives. Attendez quelques minutes et réessayez.';

  @override
  String get authErrorWrongAccount =>
      'Ce numéro est enregistré comme client ou magasin. Utilisez un autre numéro pour livrer.';

  @override
  String get authErrorWrongCode =>
      'Ce code est incorrect. Vérifiez le SMS et réessayez.';

  @override
  String badgeCollect(String amount) {
    return 'Encaisser $amount';
  }

  @override
  String get badgeDelivered => 'Livré';

  @override
  String get badgeOnTheWay => 'En route';

  @override
  String get badgePrepaid => 'Prépayé';

  @override
  String get cashActivity => 'Activité en espèces récente';

  @override
  String get cashEmpty =>
      'Aucun paiement en espèces encore. Les commandes payées à la livraison s\'affichent ici.';

  @override
  String get cashHolding => 'Espèces en votre possession';

  @override
  String get cashHowToSettle => 'Comment remettre les espèces';

  @override
  String cashLimit(String limit) {
    return 'Remettez les espèces avant d\'atteindre $limit';
  }

  @override
  String get cashOverLimit =>
      'Vous avez dépassé la limite d\'espèces. Remettez les espèces avant d\'accepter d\'autres commandes en espèces.';

  @override
  String cashSupportPhone(String phone) {
    return 'Des questions ? Appelez le $phone';
  }

  @override
  String get cashTitle => 'Espèces en main';

  @override
  String get customerFallback => 'Client';

  @override
  String get dashboardActive => 'Livraison en cours';

  @override
  String get dashboardAvailable => 'Demandes près de vous';

  @override
  String get dashboardGreeting => 'Content de vous revoir';

  @override
  String get dashboardNoRequests =>
      'Aucune demande à proximité pour le moment. Nous vous préviendrons dès qu\'il y en aura une.';

  @override
  String get dashboardRoute => 'Itinéraire';

  @override
  String get dashboardSuspended =>
      'Votre compte est suspendu, vous ne pouvez donc pas accepter de nouvelles livraisons. Contactez le support pour régler cela.';

  @override
  String get deliveriesNoActive => 'Aucune livraison en cours.';

  @override
  String get deliveriesNone => 'Aucune livraison pour l\'instant.';

  @override
  String get docDrivingLicense => 'Permis de conduire';

  @override
  String get docHintLicense => 'Permis valide pour votre véhicule';

  @override
  String get docHintNationalId => 'Recto, tous les coins visibles';

  @override
  String get docHintPhoto =>
      'Une photo nette de votre visage, sans lunettes de soleil';

  @override
  String get docHintRegistration =>
      'Carte grise correspondant à la plaque saisie';

  @override
  String get docNationalId => 'Carte d\'identité nationale';

  @override
  String get docProfilePhoto => 'Photo de profil';

  @override
  String get docStatusReview => 'En cours d\'examen';

  @override
  String get docVehicleRegistration => 'Carte grise du véhicule';

  @override
  String get documentMissing => 'Manquant';

  @override
  String get documentUploaded => 'Téléversé';

  @override
  String get documentsChooseSource => 'Ajouter une photo';

  @override
  String get documentsIncomplete =>
      'Téléversez tous les documents requis pour continuer.';

  @override
  String get documentsPrivacy =>
      'Vos documents servent uniquement à vous vérifier et ne sont jamais montrés aux clients.';

  @override
  String get documentsSubtitle =>
      'Chaque livreur est vérifié avant son activation. Des photos nettes sont approuvées plus vite.';

  @override
  String get documentsTitle => 'Vérifiez votre identité';

  @override
  String get earningsAllTime => 'Gains (total)';

  @override
  String get earningsCashHeld => 'Espèces en votre possession';

  @override
  String get earningsNet => 'Montant qui vous est dû';

  @override
  String get earningsPerDelivery => 'Par livraison';

  @override
  String get earningsPeriodTotal => 'Gains';

  @override
  String get earningsReconciliation => 'Solde';

  @override
  String get errorGeneric => 'Une erreur est survenue. Réessayez.';

  @override
  String get errorOffline =>
      'Vous êtes hors ligne. Vérifiez votre connexion et réessayez.';

  @override
  String get fieldAccountHolder => 'Nom du titulaire du compte';

  @override
  String get fieldAccountNumber => 'Numéro de compte ou IBAN';

  @override
  String get fieldBankName => 'Banque';

  @override
  String get fieldCity => 'Ville';

  @override
  String get fieldEmailOptional => 'E-mail (facultatif)';

  @override
  String get fieldFullName => 'Nom complet';

  @override
  String get fieldLicense => 'Numéro de permis de conduire';

  @override
  String get fieldPhone => 'Téléphone';

  @override
  String get fieldPlate => 'Numéro de plaque';

  @override
  String get fieldVehicleColor => 'Couleur (facultatif)';

  @override
  String get fieldVehicleModel => 'Marque et modèle (facultatif)';

  @override
  String get fieldWalletName => 'Portefeuille';

  @override
  String get fieldWalletNumber => 'Numéro de portefeuille';

  @override
  String get flowActionArrived => 'Arrivé au point de dépôt';

  @override
  String get flowActionHeadToStore => 'Se rendre au magasin';

  @override
  String get flowActionPickedUp => 'J\'ai récupéré la commande';

  @override
  String get flowActionStartTrip => 'Démarrer le trajet vers le client';

  @override
  String get flowCall => 'Appeler';

  @override
  String get flowItems => 'Articles';

  @override
  String get flowNoLocation =>
      'Aucune localisation pour cet arrêt. Appelez-les pour l\'itinéraire.';

  @override
  String get flowNoPhone => 'Aucun numéro de téléphone pour cet arrêt.';

  @override
  String get flowStageAssigned => 'Nouvelle mission — rendez-vous au magasin';

  @override
  String get flowStagePickedUp => 'Commande récupérée';

  @override
  String get flowStageToCustomer => 'En route vers le client';

  @override
  String get flowStageToStore => 'Récupérer la commande';

  @override
  String get flowStoreNotReady =>
      'Le magasin n\'a pas encore préparé cette commande. Patientez un instant et réessayez.';

  @override
  String get flowStorePreparing => 'Le magasin prépare encore cette commande.';

  @override
  String get flowStoreReady => 'Emballée et prête à être récupérée.';

  @override
  String get helpCall => 'Appeler le support';

  @override
  String get helpEmail => 'E-mail';

  @override
  String get helpNoContact =>
      'Les coordonnées du support n\'ont pas encore été configurées. Demandez à votre responsable de zone.';

  @override
  String get helpPhone => 'Téléphone';

  @override
  String get helpSendEmail => 'Envoyer un e-mail';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'Langue mise à jour';

  @override
  String get languageSubtitle =>
      'Choisissez la langue que vous voulez utiliser dans l\'application.';

  @override
  String get navDeliveries => 'Livraisons';

  @override
  String get navEarnings => 'Gains';

  @override
  String get navHome => 'Accueil';

  @override
  String get navProfile => 'Profil';

  @override
  String get onlineSubtitle => 'Réception des demandes à proximité';

  @override
  String get payoutBank => 'Compte bancaire';

  @override
  String get payoutMobileWallet => 'Portefeuille mobile';

  @override
  String get payoutPrivacy =>
      'Les numéros de compte sont chiffrés et utilisés uniquement pour vous payer.';

  @override
  String get payoutSubmit => 'Soumettre pour examen';

  @override
  String get payoutSubtitle => 'Où devons-nous envoyer vos gains ?';

  @override
  String get periodMonth => 'Mois';

  @override
  String get periodWeek => 'Semaine';

  @override
  String get personalSubtitle =>
      'C\'est ainsi que les magasins et les clients vous reconnaîtront.';

  @override
  String get personalTitle => 'Vos informations';

  @override
  String podCashConfirmed(String amount) {
    return 'Espèces encaissées · $amount';
  }

  @override
  String get podCollectCashHint =>
      'Encaissez le montant exact avant de remettre la commande.';

  @override
  String get podComplete => 'Terminer la livraison';

  @override
  String podCompleted(String amount) {
    return 'Livraison terminée · vous avez gagné $amount';
  }

  @override
  String podConfirmCash(String amount) {
    return 'J\'ai encaissé $amount';
  }

  @override
  String get podConfirmCashFirst =>
      'Confirmez d\'abord que vous avez encaissé les espèces.';

  @override
  String get podPhotoHint => 'Facultatif — utile en cas de litige ultérieur';

  @override
  String get podPhotoLabel => 'Preuve de livraison';

  @override
  String get podPhotoTitle => 'Prenez une photo à la porte';

  @override
  String get podRetake => 'Reprendre la photo';

  @override
  String get podTitle => 'Confirmer la livraison';

  @override
  String get profileAppSection => 'Application';

  @override
  String get profileApproved => 'Livreur approuvé';

  @override
  String get profileArea => 'Zone';

  @override
  String get profileHelp => 'Aide et support';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileRating => 'Note';

  @override
  String get profileRiderSection => 'Livreur';

  @override
  String profileSince(String year) {
    return 'Depuis $year';
  }

  @override
  String get profileVehicle => 'Véhicule et documents';

  @override
  String get requestPayout => 'Vous gagnerez';

  @override
  String requestSubtitle(String store) {
    return 'À récupérer chez $store';
  }

  @override
  String get requestSubtitleGeneric => 'Une livraison près de vous';

  @override
  String get requestTitle => 'Nouvelle demande de livraison';

  @override
  String get reviewCheckStatus => 'Vérifier le statut';

  @override
  String get reviewEta => 'Généralement sous 1 à 2 jours ouvrés';

  @override
  String get reviewNotice =>
      'Nous vous préviendrons dès qu\'une décision sera prise.';

  @override
  String get reviewStatusLabel => 'Statut d\'approbation';

  @override
  String get reviewStepApproved => 'Approuvé — passez en ligne';

  @override
  String get reviewStepApprovedSub =>
      'Commencez à accepter des demandes de livraison';

  @override
  String get reviewStepDocumentsSub => 'Téléversés et enregistrés';

  @override
  String get reviewStepPending => 'En cours d\'examen';

  @override
  String get reviewStepPendingSub => 'Notre équipe vérifie vos documents';

  @override
  String get reviewStepProfile => 'Profil et véhicule';

  @override
  String get reviewStepProfileSub => 'Vos informations sont complètes';

  @override
  String get reviewStillPending =>
      'Toujours en cours d\'examen. Nous vous préviendrons une fois terminé.';

  @override
  String get reviewSubtitle =>
      'Votre candidature est entre les mains de notre équipe. Nous vous informerons dès votre approbation.';

  @override
  String get reviewTitle => 'Candidature en cours d\'examen';

  @override
  String routeDropTo(String name) {
    return 'Dépôt · $name';
  }

  @override
  String get routeJobs => 'Missions';

  @override
  String get routeOpenNext => 'Aller au prochain arrêt';

  @override
  String routePickupAt(String name) {
    return 'Récupération · $name';
  }

  @override
  String get routeTitle => 'Votre itinéraire';

  @override
  String get signInChangeNumber => 'Changer de numéro';

  @override
  String signInCodeSubtitle(String phone) {
    return 'Entrez le code à 6 chiffres envoyé au $phone.';
  }

  @override
  String get signInCodeTitle => 'Entrez le code';

  @override
  String get signInPhoneHint => 'Numéro de téléphone';

  @override
  String get signInPhoneSubtitle =>
      'Nous vous enverrons un code à 6 chiffres par SMS pour le vérifier.';

  @override
  String get signInPhoneTitle => 'Entrez votre numéro de téléphone';

  @override
  String get signInResend => 'Renvoyer le code';

  @override
  String get signInSendCode => 'Envoyer le code';

  @override
  String get signInVerify => 'Vérifier';

  @override
  String get sourceCamera => 'Prendre une photo';

  @override
  String get sourceGallery => 'Choisir dans la galerie';

  @override
  String get statCashHeld => 'Espèces détenues';

  @override
  String get statDeliveries => 'Livraisons';

  @override
  String get statDeliveriesToday => 'Aujourd\'hui';

  @override
  String get statEarnedToday => 'Gagné aujourd\'hui';

  @override
  String get statThisWeek => 'Cette semaine';

  @override
  String get tabActive => 'En cours';

  @override
  String get tabHistory => 'Historique';

  @override
  String get tabToday => 'Aujourd\'hui';

  @override
  String get vehicleBicycle => 'Vélo';

  @override
  String get vehicleBike => 'Moto';

  @override
  String get vehicleCar => 'Voiture';

  @override
  String get vehicleSubtitle => 'Comment allez-vous livrer ?';

  @override
  String get vehicleTitle => 'Votre véhicule';

  @override
  String get vehicleType => 'Type de véhicule';

  @override
  String get vehicleWalk => 'À pied';

  @override
  String get onbBack => 'Retour';

  @override
  String get onbCancel => 'Annuler';

  @override
  String get onbSignOutTitle => 'Se déconnecter ?';

  @override
  String get onbSignOutBody =>
      'Votre progression est enregistrée. Reconnectez-vous avec le même numéro pour continuer.';

  @override
  String onbStep(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get onbFillRequired =>
      'Ajoutez votre nom, votre ville et votre zone de livraison pour continuer.';

  @override
  String get onbEmailInvalid => 'Entrez une adresse e-mail valide.';

  @override
  String get onbDateOfBirth => 'Date de naissance (facultatif)';

  @override
  String get onbDateOfBirthHint => 'Choisir une date';

  @override
  String get onbVehicleModelHint => 'ex. moto 125cc';

  @override
  String get onbVehicleFillRequired =>
      'Ajoutez votre plaque et votre numéro de permis pour continuer.';

  @override
  String onbCannotOpen(String url) {
    return 'Impossible d\'ouvrir $url';
  }

  @override
  String get zoneLabel => 'Zone de livraison';

  @override
  String get zoneHint => 'Choisissez votre zone';

  @override
  String get zonePickerTitle => 'Où allez-vous livrer ?';

  @override
  String get zonePickerSubtitle =>
      'Vous recevrez des demandes des magasins de cette zone.';

  @override
  String get zoneSearchHint => 'Rechercher des zones';

  @override
  String get zoneEmpty =>
      'Aucune zone de livraison n\'est encore ouverte dans votre marché. Contactez le support.';

  @override
  String get zoneNoMatch => 'Aucune zone ne correspond à votre recherche.';

  @override
  String get zoneLoadFailed => 'Impossible de charger les zones de livraison.';

  @override
  String get zoneRequired =>
      'Choisissez la zone dans laquelle vous allez livrer.';

  @override
  String get docStatusApproved => 'Approuvé';

  @override
  String get docStatusRejected => 'Nouvelle photo nécessaire';

  @override
  String docRejectedReason(String reason) {
    return 'Rejeté : $reason';
  }

  @override
  String get docRejectedNoReason => 'Rejeté. Téléversez une photo plus nette.';

  @override
  String get docReplace => 'Remplacer';

  @override
  String get docReupload => 'Retéléverser';

  @override
  String docUploadingPercent(int percent) {
    return 'Téléversement $percent %';
  }

  @override
  String get docSaving => 'Enregistrement…';

  @override
  String get docContinue => 'Continuer vers le versement des gains';

  @override
  String get docFixRejected =>
      'Certains documents nécessitent une nouvelle photo. Remplacez-les pour continuer.';

  @override
  String get docManageTitle => 'Vos documents';

  @override
  String get docManageSubtitle =>
      'Remplacez tout document que notre équipe vous a demandé de corriger.';

  @override
  String get docReplaced => 'Document téléversé. Nous l\'examinerons sous peu.';

  @override
  String get payout2Title => 'Versement des gains';

  @override
  String get payout2FillRequired =>
      'Renseignez tous les détails de versement des gains pour continuer.';

  @override
  String get payout2BankHint => 'Le nom de votre banque';

  @override
  String get payout2WalletHint => 'Votre fournisseur de portefeuille mobile';

  @override
  String get payout2AccountHint => 'Numéro de compte ou IBAN';

  @override
  String get payout2WalletNumberHint => 'Numéro lié au portefeuille';

  @override
  String payout2KeepSaved(String masked) {
    return 'Laissez vide pour conserver le numéro enregistré $masked.';
  }

  @override
  String get payout2Saved => 'Détails de versement des gains enregistrés.';

  @override
  String get payout2Reverify =>
      'Les informations modifiées sont revérifiées par notre équipe avant votre prochain versement.';

  @override
  String get payout2PendingVerification => 'Nouvelle vérification en attente';

  @override
  String get payout2Save => 'Enregistrer les modifications';

  @override
  String get payout2Change => 'Modifier les détails de versement';

  @override
  String get payout2AccountInvalid => 'Entrez un numéro de compte valide.';

  @override
  String get payout2NoChanges => 'Rien à enregistrer.';

  @override
  String get reviewAutoCheck =>
      'Nous vérifions automatiquement les mises à jour.';

  @override
  String get reviewRejectedTitle => 'Votre candidature doit être modifiée';

  @override
  String get reviewRejectedSubtitle =>
      'Corrigez les éléments ci-dessous et soumettez à nouveau.';

  @override
  String get reviewRejectedReason => 'Remarque de notre équipe';

  @override
  String get reviewFixApplication => 'Corriger ma candidature';

  @override
  String get reviewDocumentsToFix => 'Documents à remplacer';

  @override
  String get reviewSuspendedTitle => 'Compte suspendu';

  @override
  String get reviewSuspendedSubtitle =>
      'Vous ne pouvez pas accepter de livraisons pour le moment. Contactez le support pour en savoir plus.';

  @override
  String get reviewOpenApp => 'Continuer vers l\'application';

  @override
  String get reviewStepDocuments2 => 'Documents et versement des gains';

  @override
  String get reviewApproved => 'Vous êtes approuvé. Bienvenue à bord !';

  @override
  String get reviewContactSupport => 'Contacter le support';

  @override
  String get signIn2Subtitle =>
      'Commencez à travailler, récupérez des commandes à proximité et soyez payé pour chaque livraison.';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'En continuant, vous acceptez les $terms et la $privacy.';
  }

  @override
  String get signIn2TermsLink => 'Conditions du livreur';

  @override
  String get signIn2PrivacyLink => 'Politique de confidentialité';

  @override
  String signIn2ResendIn(int seconds) {
    return 'Renvoyer dans $seconds s';
  }

  @override
  String get signIn2CodeResent => 'Nous vous avons envoyé un nouveau code.';

  @override
  String signIn2PhoneDigits(int digits) {
    return 'Entrez un numéro de téléphone à $digits chiffres.';
  }

  @override
  String get signIn2LoadFailedTitle => 'Vous êtes connecté';

  @override
  String get signIn2LoadFailed =>
      'Impossible de charger votre compte livreur. Vérifiez votre connexion et réessayez.';

  @override
  String get signIn2PhoneHintIntl => 'Indicatif pays et numéro';

  @override
  String get profile2Payout => 'Versement des gains';

  @override
  String get profile2Personal => 'Informations personnelles';

  @override
  String get profile2EditTitle => 'Modifier les informations personnelles';

  @override
  String get profile2Saved => 'Vos informations ont été mises à jour.';

  @override
  String get profile2Save => 'Enregistrer';

  @override
  String get profile2VehicleViaSupport =>
      'Pour changer de véhicule, contactez le support afin que nous puissions le revérifier.';

  @override
  String get profile2ManageDocuments => 'Gérer les documents';

  @override
  String get profile2Legal => 'Conditions et confidentialité';

  @override
  String get profile2SignOutBody =>
      'Vous cesserez de recevoir des demandes de livraison sur ce téléphone.';

  @override
  String get coreDocOther => 'Document';

  @override
  String get coreVehicleOther => 'Véhicule';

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
      'Impossible de charger. Vérifiez votre connexion et réessayez.';

  @override
  String get coreSessionExpired => 'Votre session a expiré. Reconnectez-vous.';

  @override
  String get authErrorBanned =>
      'Ce compte ne peut pas être utilisé. Contactez le support pour obtenir de l\'aide.';

  @override
  String appTitleBrand(String brand) {
    return '$brand Livreur';
  }

  @override
  String appSignInHeadline(String brand) {
    return 'Livrez avec $brand';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'Apportez les espèces à votre hub $brand ou transférez-les selon les instructions de votre responsable de zone. Une fois enregistré, votre solde se met à jour ici.';
  }

  @override
  String appSplashFailed(String brand) {
    return 'Impossible de joindre $brand. Vérifiez votre connexion.';
  }

  @override
  String get locBannerDenied =>
      'La localisation est désactivée pour cette application, les clients ne peuvent donc pas suivre votre livraison.';

  @override
  String get locBannerDeniedForever =>
      'L\'accès à la localisation est bloqué. Activez-le dans les réglages pour que les clients puissent suivre votre livraison.';

  @override
  String get locBannerServiceOff =>
      'Les services de localisation sont désactivés. Activez-les pour que les clients puissent suivre votre livraison.';

  @override
  String get locAllow => 'Autoriser';

  @override
  String get locOpenSettings => 'Ouvrir les réglages';

  @override
  String get locTurnOn => 'Activer';

  @override
  String get locTrackingTitle => 'Partage de votre position';

  @override
  String get locTrackingText =>
      'Le client peut suivre votre livraison jusqu\'à sa fin.';

  @override
  String get locTrackingChannel => 'Suivi de livraison en direct';

  @override
  String get notifChannelJobs => 'Demandes de livraison';

  @override
  String get notifChannelJobsDesc =>
      'Nouvelles demandes de livraison près de vous';

  @override
  String get notifChannelUpdates => 'Livraisons et mises à jour du compte';

  @override
  String get notifChannelUpdatesDesc =>
      'Livraisons annulées et changements sur votre compte';

  @override
  String get notifJobCancelled =>
      'Une livraison qui vous était assignée a été annulée.';

  @override
  String get notifStatusChanged =>
      'Le statut de votre compte a été mis à jour.';

  @override
  String get themeAppearance => 'Apparence';

  @override
  String get themeAppearanceSubtitle =>
      'Choisissez l\'apparence de l\'application.';

  @override
  String get themeSystem => 'Utiliser le réglage de l\'appareil';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String cashEntryCollected(String number) {
    return 'Encaissé · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'Espèces encaissées';

  @override
  String get cashEntryHubDeposit => 'Remis au hub';

  @override
  String get cashEntryBankTransfer => 'Virement bancaire';

  @override
  String get cashEntryPayoutDeduction => 'Déduit de vos gains';

  @override
  String get cashEntrySettled => 'Espèces remises';

  @override
  String get cashLoadFailed => 'Impossible de charger votre solde en espèces.';

  @override
  String get cashTotalCollected => 'Encaissé (total)';

  @override
  String get cashTotalHandedIn => 'Remis (total)';

  @override
  String get chatButton => 'Discussion';

  @override
  String get chatEmpty =>
      'Aucun message pour l\'instant. Dites bonjour ou demandez votre chemin.';

  @override
  String get chatHint => 'Envoyer un message au client';

  @override
  String get chatLoadFailed => 'Impossible d\'ouvrir la discussion.';

  @override
  String get chatSendFailed => 'Message non envoyé. Réessayez.';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livraisons en cours',
      one: '1 livraison en cours',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed =>
      'Impossible de charger les gains d\'aujourd\'hui.';

  @override
  String get dashGoOffline => 'Passer hors ligne';

  @override
  String get dashStayOnline => 'Rester disponible';

  @override
  String get dashOfflineActiveTitle =>
      'Passer hors ligne en pleine livraison ?';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez encore $count livraisons en cours.',
      one: 'Vous avez encore une livraison en cours.',
    );
    return '$_temp0 Vous ne recevrez plus de nouvelles demandes, mais vous devez terminer celles déjà acceptées.';
  }

  @override
  String get dashOfflineEmpty =>
      'Vous êtes hors ligne. Passez en ligne pour voir et accepter des demandes de livraison.';

  @override
  String get dashOfflineStillDelivering =>
      'Vous êtes hors ligne, mais votre livraison en cours reste active. Terminez-la normalement.';

  @override
  String get dashProfileFailed =>
      'Impossible de charger votre compte. Vérifiez votre connexion et réessayez.';

  @override
  String get dashRequestsFailed =>
      'Impossible de charger les demandes à proximité.';

  @override
  String distanceKm(String value) {
    return '$value km';
  }

  @override
  String distanceMi(String value) {
    return '$value mi';
  }

  @override
  String get earnLoadFailed => 'Impossible de charger vos gains.';

  @override
  String get earnStale =>
      'Impossible d\'actualiser — affichage des derniers chiffres chargés.';

  @override
  String get earnPaidOut => 'Déjà versé';

  @override
  String get earnYouOwe => 'Vous devez';

  @override
  String get earnNetNote =>
      'Montant qui vous est dû = gains − espèces que vous détenez − ce qui a déjà été versé. Les versements vont sur le compte indiqué dans votre profil.';

  @override
  String get earnYouOweNote =>
      'Vous détenez plus d\'espèces que vous n\'avez gagné. Remettez des espèces pour combler la différence.';

  @override
  String get earnPayoutHistory => 'Historique des versements';

  @override
  String get earnPayoutsTitle => 'Versements';

  @override
  String get earnPayoutsEmpty =>
      'Aucun versement pour l\'instant. Ils apparaîtront ici une fois envoyés.';

  @override
  String get earnPayoutsFailed => 'Impossible de charger vos versements.';

  @override
  String earnPayoutPeriod(String from, String to) {
    return 'du $from au $to';
  }

  @override
  String get earnMethodBank => 'Virement bancaire';

  @override
  String get earnMethodWallet => 'Portefeuille mobile';

  @override
  String get earnMethodCash => 'Espèces';

  @override
  String get earnMethodOther => 'Versement';

  @override
  String get flowArrivedAtStore => 'Je suis au magasin';

  @override
  String get flowStoreKnowsYoureHere => 'Le magasin sait que vous êtes là.';

  @override
  String get flowBackToHome => 'Retour à l\'accueil';

  @override
  String get flowCancelledTitle => 'Cette commande a été annulée';

  @override
  String get flowCancelledBody =>
      'Vous n\'avez pas besoin de la livrer. Si vous l\'avez déjà récupérée, rendez-la au magasin ou suivez les instructions du support.';

  @override
  String flowCancelledToast(String number) {
    return 'La commande $number a été annulée.';
  }

  @override
  String get flowCollectCashLabel => 'Encaisser à la livraison';

  @override
  String get flowDeliverToLabel => 'Livrer à';

  @override
  String get flowPickupFromLabel => 'Récupérer chez';

  @override
  String get flowDirections => 'Itinéraire';

  @override
  String get flowGaveUp =>
      'Mission rendue. Elle a été proposée à d\'autres livreurs.';

  @override
  String get flowGiveUp => 'Abandonner la mission';

  @override
  String get flowGiveUpTitle => 'Abandonner cette mission ?';

  @override
  String get flowGiveUpBody =>
      'La commande retourne à d\'autres livreurs. Le faire souvent peut affecter votre compte.';

  @override
  String get flowGiveUpConfirm => 'Abandonner';

  @override
  String get flowKeepJob => 'Garder la mission';

  @override
  String get flowProblem => 'Un problème ?';

  @override
  String flowReadySince(String time) {
    return 'Emballée et prête depuis $time.';
  }

  @override
  String get flowRouteDistanceSum => 'Distances des trajets (total)';

  @override
  String get flowRouteOrderHint =>
      'Ordre suggéré : récupérez tout, puis livrez. Les distances sont celles de chaque trajet, pas de l\'itinéraire combiné.';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arrêts',
      one: '1 arrêt',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'Magasin';

  @override
  String get histCashCollected => 'Espèces encaissées';

  @override
  String histDeliveredAt(String time) {
    return 'Livré à $time';
  }

  @override
  String get histDeliveredOn => 'Livré';

  @override
  String get histDistance => 'Distance';

  @override
  String get histDropoff => 'Dépôt';

  @override
  String get histPickup => 'Récupération';

  @override
  String get histPayment => 'Paiement';

  @override
  String get histNoneToday =>
      'Aucune livraison terminée aujourd\'hui pour l\'instant.';

  @override
  String get issueTitle => 'Quel est le problème ?';

  @override
  String get issueSubtitle =>
      'Le support reçoit ceci immédiatement et vous contactera.';

  @override
  String get issueCustomerUnreachable => 'Impossible de joindre le client';

  @override
  String get issueWrongAddress => 'Adresse erronée ou peu claire';

  @override
  String get issueStoreClosed => 'Le magasin est fermé';

  @override
  String get issueNotReadyLong =>
      'Commande toujours pas prête après une longue attente';

  @override
  String get issueVehicleProblem => 'Problème avec mon véhicule';

  @override
  String get issueOther => 'Autre chose';

  @override
  String get issueNoteHint => 'Ajouter des détails (facultatif)';

  @override
  String get issueNoteRequired => 'Dites-nous ce qui s\'est passé';

  @override
  String get issueSend => 'Envoyer au support';

  @override
  String get issueSent => 'Signalé. Le support vous contactera.';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'Annulé';

  @override
  String get jobCashCapReached =>
      'Vous détenez trop d\'espèces pour accepter cette commande en espèces. Remettez d\'abord des espèces.';

  @override
  String get jobDetailsAfterAccept =>
      'Le nom, le téléphone et l\'adresse exacte du client apparaissent après acceptation.';

  @override
  String get jobDropArea => 'Zone de dépôt';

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
      'Impossible de charger. Vérifiez votre connexion et réessayez.';

  @override
  String get jobNoLongerAvailable => 'Cette demande n\'est plus disponible.';

  @override
  String get jobPayoutLabel => 'Votre rémunération';

  @override
  String get jobSecondsShort => 's';

  @override
  String get jobShowMore => 'Afficher plus';

  @override
  String get issueGiveUpTitle => 'Pourquoi abandonnez-vous cette mission ?';

  @override
  String get issueGiveUpSubtitle =>
      'La commande retourne à d\'autres livreurs et ne vous sera plus proposée.';

  @override
  String get earnPendingPayout => 'Versement en cours';

  @override
  String get earnPayoutPending => 'En attente';

  @override
  String get coreOnlineTitle => 'Vous êtes en ligne';

  @override
  String get coreOfflineTitle => 'Vous êtes hors ligne';

  @override
  String get coreOfflineSubtitle =>
      'Passez en ligne pour recevoir des demandes';

  @override
  String get jobTakenByOther => 'Un autre livreur a pris cette commande.';

  @override
  String get jobOutOfArea =>
      'Cette commande est en dehors de votre zone de livraison.';

  @override
  String get jobUnpaidAccept =>
      'Cette commande n\'a pas encore été payée. Elle revient dans votre liste une fois le paiement confirmé.';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous avez déjà $count missions en cours. Terminez-en une avant d\'en prendre une autre.',
      one:
          'Vous avez déjà une mission en cours. Terminez-la avant d\'en prendre une autre.',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept =>
      'Passez en ligne pour accepter de nouvelles demandes.';

  @override
  String get jobRemovedTitle =>
      'Le support a retiré cette mission de votre liste';

  @override
  String get jobRemovedBody =>
      'Ne la récupérez pas. Si vous avez déjà la commande, suivez les instructions du support.';

  @override
  String jobRemovedToast(String number) {
    return 'La commande $number a été retirée de votre liste par le support.';
  }

  @override
  String jobAssignedToast(String number) {
    return 'Le support vous a assigné la commande $number.';
  }

  @override
  String get podUnpaid =>
      'Le paiement de cette commande n\'est pas confirmé. Ne la remettez pas : contactez le support.';

  @override
  String get podCashNotConfirmed =>
      'Confirmez que vous avez encaissé les espèces avant de terminer cette livraison.';

  @override
  String get offlineTakenTitle => 'Vous avez été passé hors ligne';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'L\'application ne s\'est pas manifestée depuis $minutes minutes (elle était fermée ou le signal a été perdu), vous avez donc arrêté de recevoir des demandes.',
      one:
          'L\'application ne s\'est pas manifestée depuis 1 minute, vous avez donc arrêté de recevoir des demandes.',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'Le support vous a passé hors ligne. Repassez en ligne quand vous êtes prêt, ou contactez le support.';

  @override
  String get offlineGoOnlineAgain => 'Passer en ligne';

  @override
  String get offlineDismiss => 'Ignorer';

  @override
  String get profileChangedToast =>
      'Les détails de votre compte ont été mis à jour.';

  @override
  String get zoneChangedToast => 'Votre zone de livraison a été modifiée.';

  @override
  String get zoneChangeRejectedToast =>
      'Votre demande de changement de zone n\'a pas été approuvée.';

  @override
  String get readyTitle => 'Avant de passer en ligne';

  @override
  String get readySubtitle =>
      'Corrigez ces points pour ne pas manquer de demandes.';

  @override
  String get readyNotifTitle => 'Notifications';

  @override
  String get readyNotifBody =>
      'Nécessaires pour entendre les nouvelles demandes, même quand l\'application est fermée.';

  @override
  String get readyLocationTitle => 'Position';

  @override
  String get readyLocationBody =>
      'Nécessaire pour recevoir des demandes près de vous et partager votre trajet avec les clients.';

  @override
  String get readyLocationServiceBody =>
      'Les services de localisation sont désactivés sur votre téléphone. Activez-les.';

  @override
  String get readyBackgroundTitle => 'Position en arrière-plan';

  @override
  String get readyBackgroundBody =>
      'Choisissez « Toujours » pour rester en ligne même quand le téléphone est verrouillé.';

  @override
  String get readyBatteryTitle => 'Optimisation de la batterie';

  @override
  String get readyBatteryBody =>
      'Laissez l\'application s\'exécuter en arrière-plan pour rester en ligne même écran éteint.';

  @override
  String get readyRequired => 'Obligatoire';

  @override
  String get readyRecommended => 'Recommandé';

  @override
  String get readyDone => 'Terminé';

  @override
  String get readyAllow => 'Autoriser';

  @override
  String get readyGoOnline => 'Passer en ligne';

  @override
  String get readyGoOnlineAnyway => 'Passer en ligne quand même';

  @override
  String get onlineServiceTitle => 'Vous êtes en ligne';

  @override
  String get onlineServiceText =>
      'En attente de demandes de livraison. Passez hors ligne dans l\'application pour arrêter.';

  @override
  String get onlineServiceChannel => 'Statut en ligne';

  @override
  String get navChooseTitle => 'Ouvrir l\'itinéraire dans';

  @override
  String get navGoogleMaps => 'Google Maps';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'Apple Maps';

  @override
  String get navRemember => 'Mémoriser mon choix';

  @override
  String get navNoApp => 'Impossible d\'ouvrir une application de cartes.';

  @override
  String get profileNavApp => 'Application de navigation';

  @override
  String get profileNavAsk => 'Demander à chaque fois';

  @override
  String get flowStageAtCustomer => 'À la porte du client';

  @override
  String get flowActionHandOver => 'Remettre la commande';

  @override
  String flowWaitingFor(String elapsed) {
    return 'En attente du client · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Si le client ne vient pas, vous pouvez retourner la commande après $minutes minutes.',
      one:
          'Si le client ne vient pas, vous pouvez retourner la commande après 1 minute.',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'Vous avez assez attendu. Si le client n\'est toujours pas venu, vous pouvez retourner la commande.';

  @override
  String get flowCustomerToldArrived =>
      'Le client a été informé que vous êtes à la porte.';

  @override
  String get flowCouldntDeliver => 'Impossible de livrer';

  @override
  String get failedTitle => 'Pourquoi n\'avez-vous pas pu livrer ?';

  @override
  String get failedSubtitle =>
      'La commande retourne au magasin. Le support est informé immédiatement.';

  @override
  String get failedNoShow => 'Le client n\'est pas là';

  @override
  String get failedUnreachable => 'Impossible de joindre le client';

  @override
  String get failedRefused => 'Le client a refusé la commande';

  @override
  String get failedWrongAddress => 'Impossible de trouver l\'adresse';

  @override
  String get failedUnsafe => 'Dangereux à livrer';

  @override
  String failedAfterWait(String time) {
    return 'Disponible à $time';
  }

  @override
  String get failedArriveFirst =>
      'Touchez d\'abord « Arrivé au point de dépose »';

  @override
  String get failedSend => 'Retourner au magasin';

  @override
  String get failedNoteHint => 'Que s\'est-il passé ? (facultatif)';

  @override
  String get flowStageReturning => 'Rapporter la commande au magasin';

  @override
  String flowReturningBody(String store) {
    return 'Le support a été informé. Retournez la commande à $store, puis confirmez ci-dessous. Le support peut aussi vous demander de réessayer.';
  }

  @override
  String get flowNoCashToCollect =>
      'Ne collectez aucune espèce pour cette commande.';

  @override
  String get flowActionReturned => 'Je l\'ai rapportée au magasin';

  @override
  String flowReturnedToast(String number) {
    return 'Commande $number retournée au magasin.';
  }

  @override
  String get flowReturnedTitle => 'Retournée au magasin';

  @override
  String get flowReturnedBody =>
      'Cette livraison est terminée. Rien n\'a été collecté auprès du client.';

  @override
  String get flowRetryDelivery =>
      'Le support vous a demandé de réessayer la livraison.';

  @override
  String flowFailedReason(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get histReturnedBadge => 'Retournée';

  @override
  String get histProofPhoto => 'Photo de livraison';

  @override
  String get histAssignedAt => 'Acceptée';

  @override
  String get histPickedUpAt => 'Récupérée';

  @override
  String get histCancelledAt => 'Annulée';

  @override
  String profileZonePending(String zone) {
    return 'En attente d\'approbation pour passer à $zone.';
  }

  @override
  String get profileZoneWithdraw => 'Retirer';

  @override
  String get profileZoneRequested =>
      'Changement de zone envoyé. Le support l\'examinera avant que votre zone change.';

  @override
  String get dashCashCapBanner =>
      'Vous avez atteint votre limite d\'espèces. Remettez les espèces pour reprendre des commandes en espèces.';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous avez le nombre maximal de missions autorisé ($count). Terminez-en une pour en prendre une nouvelle.',
      one:
          'Vous avez le nombre maximal de missions autorisé. Terminez-la pour en prendre une nouvelle.',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'Nous n\'avons pas eu de nouvelles de l\'application depuis un moment. Tirez pour actualiser et rester en ligne.';

  @override
  String get accountDeleteTitle => 'Supprimer le compte';

  @override
  String accountDeleteIntro(int days) {
    return 'Votre compte est supprimé $days jours après votre confirmation. D\'ici là, vous pouvez vous connecter et annuler.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Votre compte est supprimé peu après votre confirmation.';

  @override
  String get accountDeleteWhatGoes => 'Ce que nous supprimons';

  @override
  String get accountDeleteWhatStays => 'Ce que nous conservons';

  @override
  String get accountDeleteBlockedTitle => 'Terminez d\'abord ceci';

  @override
  String get accountDeleteReasonLabel =>
      'Pourquoi nous quittez-vous ? (facultatif)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Tapez $word pour confirmer';
  }

  @override
  String get accountDeleteConfirmWord => 'SUPPRIMER';

  @override
  String get accountDeleteButton => 'Supprimer mon compte';

  @override
  String get accountDeleteCodeTitle => 'Confirmez que c\'est bien vous';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'Saisissez le code à 6 chiffres que nous avons envoyé au $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'Confirmer et supprimer';

  @override
  String get accountDeletePendingTitle => 'Suppression programmée';

  @override
  String accountDeletePendingBody(String date) {
    return 'Votre compte sera supprimé le $date. Vous pouvez encore changer d\'avis d\'ici là.';
  }

  @override
  String get accountDeleteCancelButton => 'Annuler la suppression';

  @override
  String get accountDeleteCancelled =>
      'Suppression annulée. Votre compte reste actif.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Votre compte sera supprimé le $date. Connectez-vous avant cette date pour annuler.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Confirmez que c\'est bien vous en vous reconnectant.';

  @override
  String get accountDeletePromptTitle =>
      'Votre compte est programmé pour suppression';

  @override
  String accountDeletePromptBody(String date) {
    return 'Il sera supprimé le $date. Voulez-vous le conserver ?';
  }

  @override
  String get accountDeleteKeepButton => 'Conserver mon compte';

  @override
  String get accountDeleteContinueButton => 'Poursuivre la suppression';

  @override
  String get accountDeleteLoadFailed =>
      'Impossible de charger les détails de votre compte. Vérifiez votre connexion et réessayez.';

  @override
  String get accountDeleteWalletTitle => 'Portefeuille';

  @override
  String get pushPrimerTitle => 'Ne manquez aucune mission de livraison';

  @override
  String get pushPrimerBody =>
      'Activez les notifications pour recevoir les nouvelles missions de livraison et les mises à jour même quand l\'application est en arrière-plan.';

  @override
  String get pushPrimerAllow => 'Activer les notifications';

  @override
  String get pushPrimerLater => 'Plus tard';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get profileDeleteAccount => 'Supprimer le compte';

  @override
  String get accountDeleteWalletConsent => 'Je comprends que je perds ce solde';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Votre compte contient encore $amount. Le supprimer vous en fait perdre le bénéfice, et il ne pourra plus être versé par la suite.';
  }

  @override
  String get parcelBadge => 'Colis';

  @override
  String get parcelRequestTitle => 'Nouvelle demande de colis';

  @override
  String get parcelSenderFallback => 'Expéditeur';

  @override
  String get parcelActionHeadToPickup => 'Se diriger vers le retrait';

  @override
  String get parcelStageToPickup => 'Récupérer le colis chez l\'expéditeur';

  @override
  String get parcelStageReturning => 'Rapporter le colis à l\'expéditeur';

  @override
  String get parcelActionReturned => 'De retour à l\'adresse de retrait';

  @override
  String get parcelCashAtPickup => 'L\'expéditeur paie en espèces au retrait';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'Collecter $amount auprès de l\'expéditeur';
  }

  @override
  String get parcelCollectCashBody =>
      'L\'expéditeur paie ce colis en espèces. Confirmez que vous avez l\'argent avant de partir.';

  @override
  String get parcelCollectCashConfirm => 'J\'ai les espèces';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages non lus',
      one: '1 message non lu',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'Mes demandes de support';

  @override
  String get supportNewTicket => 'Nouvelle demande';

  @override
  String get supportTicketsEmptyBody =>
      'Aucune demande de support pour l\'instant. Posez-nous une question sur une livraison, vos revenus ou votre compte — nous répondons ici.';

  @override
  String get supportLoadFailed =>
      'Nous n\'avons pas pu charger cette page. Vérifiez votre connexion et réessayez.';

  @override
  String get supportNewTitle => 'Contacter le support';

  @override
  String get supportWhatAbout => 'De quoi s\'agit-il ?';

  @override
  String supportAboutJob(String number) {
    return 'À propos de la mission $number';
  }

  @override
  String get supportMessageLabel => 'Décrivez le problème';

  @override
  String get supportMessageHint =>
      'Dites-nous ce qui s\'est passé. Les photos aident.';

  @override
  String get supportAddPhoto => 'Ajouter une photo';

  @override
  String get supportRemovePhoto => 'Retirer la photo';

  @override
  String get supportSend => 'Envoyer';

  @override
  String get supportSendRequest => 'Envoyer la demande';

  @override
  String get supportMessageTooShort =>
      'Veuillez écrire un peu plus pour que nous puissions vous aider.';

  @override
  String get supportChooseCategory => 'Choisissez le sujet de votre demande.';

  @override
  String get supportSendFailed =>
      'Nous n\'avons pas pu envoyer cela. Réessayez.';

  @override
  String get supportReplyHint => 'Écrire une réponse…';

  @override
  String get supportClose => 'Fermer';

  @override
  String get supportReopen => 'Rouvrir';

  @override
  String get supportClosedNote =>
      'Cette demande est fermée. Rouvrez-la si vous avez encore besoin d\'aide.';

  @override
  String get supportYou => 'Vous';

  @override
  String get supportAgent => 'Support';

  @override
  String get supportStatusOpen => 'En attente du support';

  @override
  String get supportStatusPending => 'Le support a répondu';

  @override
  String get supportStatusResolved => 'Résolu';

  @override
  String get supportStatusClosed => 'Fermé';

  @override
  String get offerActionAccept => 'Accepter';

  @override
  String get offerActionDecline => 'Refuser';

  @override
  String get offerExpiredToast => 'Cette demande a expiré.';

  @override
  String get watchdogTitle => 'Vous êtes toujours en ligne';

  @override
  String get watchdogBody =>
      'L\'application a été fermée, donc de nouvelles missions pourraient ne pas vous parvenir. Appuyez pour continuer à recevoir des missions.';

  @override
  String get watchdogChannel => 'Statut en ligne';

  @override
  String get readyBatteryStrongBody =>
      'Sans cela, votre téléphone peut fermer l\'application écran éteint : vous arrêtez de recevoir des missions et pourriez être mis hors ligne.';

  @override
  String get readyJobAlertsTitle => 'Son d\'alerte des missions';

  @override
  String get readyJobAlertsMutedBody =>
      'Les alertes de mission sont en mode silencieux. Réactivez leur son pour entendre les nouvelles demandes.';

  @override
  String get readyJobAlertsBlockedBody =>
      'Les alertes de mission sont désactivées. Activez-les, sinon vous ne saurez pas qu\'il y a de nouvelles demandes.';

  @override
  String get readyFullScreenTitle => 'Demandes sur un téléphone verrouillé';

  @override
  String get readyFullScreenBody =>
      'Autorisez les alertes plein écran afin qu\'une nouvelle demande s\'ouvre même lorsque votre téléphone est verrouillé.';

  @override
  String get readyStronglyRecommended => 'Fortement recommandé';

  @override
  String get dashBatteryRisk =>
      'L\'économie de batterie peut fermer l\'application pendant que vous êtes en ligne, et vous manqueriez des missions.';

  @override
  String get dashBatteryFix => 'Corriger';

  @override
  String get declineOfferTitle => 'Passer cette mission ?';

  @override
  String get declineOfferBody =>
      'Passez-la pour l\'instant et elle pourrait revenir dans quelques minutes si personne ne la prend. Refusez-la et vous ne la reverrez plus.';

  @override
  String get declineOfferSkip => 'Passer pour l\'instant';

  @override
  String get declineOfferNever => 'Refuser';

  @override
  String get errArriveFirst =>
      'Appuyez d\'abord sur « Je suis arrivé » à l\'adresse, puis attendez le client.';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Veuillez attendre $count minutes de plus pour le client avant d\'abandonner.',
      one:
          'Veuillez attendre 1 minute de plus pour le client avant d\'abandonner.',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'Cette mission est déjà terminée ou annulée.';

  @override
  String get errReturnNotAllowed =>
      'Seule une mission dont la livraison a échoué peut être reprise.';

  @override
  String get errUnassignNotAllowed =>
      'Vous ne pouvez rendre une mission qu\'avant de la récupérer.';

  @override
  String get errZoneRequired =>
      'Choisissez la zone dans laquelle vous travaillez.';

  @override
  String get issueTicketTitle => 'Problème signalé';

  @override
  String get issueTicketBody =>
      'Le support répondra dans une demande d\'aide. Vous recevrez une notification lorsqu\'il le fera.';

  @override
  String get issueTicketLater => 'Plus tard';

  @override
  String get issueTicketView => 'Voir la demande';

  @override
  String get onbMoreOptions => 'Plus d\'options';

  @override
  String get inboxTitle => 'Notifications';

  @override
  String get inboxMarkAllRead => 'Tout marquer comme lu';

  @override
  String get inboxEmpty =>
      'Les paiements, règlements en espèces, vérifications de documents et réponses du support apparaissent ici.';

  @override
  String inboxUnreadCount(int count) {
    return '$count nouvelles';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réponses',
      one: '1 réponse',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'Cette mission a changé entre-temps. Voici où elle en est maintenant.';

  @override
  String get loadErrorOfflineTitle => 'Vous êtes hors ligne';

  @override
  String get loadErrorOfflineBody =>
      'Vérifiez votre connexion internet et réessayez.';

  @override
  String get loadErrorFailedTitle => 'Un problème est survenu';

  @override
  String get loadErrorFailedBody =>
      'Impossible de charger ce contenu. Réessayez dans un instant.';

  @override
  String get loadErrorInlineTitle => 'Chargement impossible';

  @override
  String get loadErrorInlineOfflineBody => 'Vérifiez votre connexion.';

  @override
  String get loadErrorInlineFailedBody => 'Veuillez réessayer.';

  @override
  String get loadErrorMore => 'Impossible d\'en charger plus';

  @override
  String get loadErrorRetry => 'Réessayer';

  @override
  String get loadErrorTryAgain => 'Réessayer';
}
