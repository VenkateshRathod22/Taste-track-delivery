// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get actionAccept => 'Aceptar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionContinueDelivery => 'Continuar entrega';

  @override
  String get actionDecline => 'Rechazar';

  @override
  String get actionDone => 'Listo';

  @override
  String get actionGotIt => 'Entendido';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionSignOut => 'Cerrar sesión';

  @override
  String get actionUpload => 'Subir';

  @override
  String get actionViewRequest => 'Ver solicitud';

  @override
  String get appTitle => 'Taste Delivary Repartidor';

  @override
  String applicationRejected(String reason) {
    return 'Tu solicitud necesita cambios: $reason';
  }

  @override
  String get authErrorCodeExpired => 'Este código caducó. Envía uno nuevo.';

  @override
  String get authErrorGeneric =>
      'No pudimos iniciar tu sesión. Inténtalo de nuevo.';

  @override
  String get authErrorInvalidPhone => 'Ingresa un número de teléfono válido.';

  @override
  String get authErrorTooMany =>
      'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';

  @override
  String get authErrorWrongAccount =>
      'Este número está registrado como cliente o tienda. Usa otro número para repartir.';

  @override
  String get authErrorWrongCode =>
      'Ese código no es correcto. Revisa el SMS e inténtalo de nuevo.';

  @override
  String badgeCollect(String amount) {
    return 'Cobrar $amount';
  }

  @override
  String get badgeDelivered => 'Entregado';

  @override
  String get badgeOnTheWay => 'En camino';

  @override
  String get badgePrepaid => 'Prepagado';

  @override
  String get cashActivity => 'Actividad reciente en efectivo';

  @override
  String get cashEmpty =>
      'Aún no has cobrado efectivo. Los pedidos contra entrega aparecerán aquí.';

  @override
  String get cashHolding => 'Efectivo que tienes';

  @override
  String get cashHowToSettle => 'Cómo entregar el efectivo';

  @override
  String cashLimit(String limit) {
    return 'Entrega el efectivo antes de llegar a $limit';
  }

  @override
  String get cashOverLimit =>
      'Superaste el límite de efectivo. Entrega el efectivo antes de aceptar más pedidos en efectivo.';

  @override
  String cashSupportPhone(String phone) {
    return '¿Tienes preguntas? Llama al $phone';
  }

  @override
  String get cashTitle => 'Efectivo en mano';

  @override
  String get customerFallback => 'Cliente';

  @override
  String get dashboardActive => 'Entrega activa';

  @override
  String get dashboardAvailable => 'Solicitudes cerca de ti';

  @override
  String get dashboardGreeting => 'Bienvenido de nuevo';

  @override
  String get dashboardNoRequests =>
      'No hay solicitudes cerca por ahora. Te avisaremos cuando llegue una.';

  @override
  String get dashboardRoute => 'Ruta';

  @override
  String get dashboardSuspended =>
      'Tu cuenta está suspendida, por lo que no puedes aceptar nuevas entregas. Contacta a soporte para resolverlo.';

  @override
  String get deliveriesNoActive => 'No hay entregas en curso.';

  @override
  String get deliveriesNone => 'Aún no hay entregas.';

  @override
  String get docDrivingLicense => 'Licencia de conducir';

  @override
  String get docHintLicense => 'Licencia válida para tu vehículo';

  @override
  String get docHintNationalId => 'Parte frontal, todas las esquinas visibles';

  @override
  String get docHintPhoto => 'Una foto nítida de tu rostro, sin lentes de sol';

  @override
  String get docHintRegistration =>
      'Tarjeta de circulación de la placa ingresada';

  @override
  String get docNationalId => 'Identificación nacional';

  @override
  String get docProfilePhoto => 'Foto de perfil';

  @override
  String get docStatusReview => 'En revisión';

  @override
  String get docVehicleRegistration => 'Tarjeta de circulación del vehículo';

  @override
  String get documentMissing => 'Falta';

  @override
  String get documentUploaded => 'Subido';

  @override
  String get documentsChooseSource => 'Agregar una foto';

  @override
  String get documentsIncomplete =>
      'Sube todos los documentos requeridos para continuar.';

  @override
  String get documentsPrivacy =>
      'Tus documentos se usan solo para verificarte y nunca se muestran a los clientes.';

  @override
  String get documentsSubtitle =>
      'Cada repartidor se verifica antes de empezar a operar. Las fotos nítidas se aprueban más rápido.';

  @override
  String get documentsTitle => 'Verifica tu identidad';

  @override
  String get earningsAllTime => 'Ganado (histórico)';

  @override
  String get earningsCashHeld => 'Efectivo que tienes';

  @override
  String get earningsNet => 'Lo que se te debe';

  @override
  String get earningsPerDelivery => 'Por entrega';

  @override
  String get earningsPeriodTotal => 'Ganado';

  @override
  String get earningsReconciliation => 'Saldo';

  @override
  String get errorGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get errorOffline =>
      'Estás sin conexión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get fieldAccountHolder => 'Nombre del titular de la cuenta';

  @override
  String get fieldAccountNumber => 'Número de cuenta o IBAN';

  @override
  String get fieldBankName => 'Banco';

  @override
  String get fieldCity => 'Ciudad';

  @override
  String get fieldEmailOptional => 'Correo electrónico (opcional)';

  @override
  String get fieldFullName => 'Nombre completo';

  @override
  String get fieldLicense => 'Número de licencia de conducir';

  @override
  String get fieldPhone => 'Teléfono';

  @override
  String get fieldPlate => 'Número de placa';

  @override
  String get fieldVehicleColor => 'Color (opcional)';

  @override
  String get fieldVehicleModel => 'Marca y modelo (opcional)';

  @override
  String get fieldWalletName => 'Billetera';

  @override
  String get fieldWalletNumber => 'Número de billetera';

  @override
  String get flowActionArrived => 'Llegó al punto de entrega';

  @override
  String get flowActionHeadToStore => 'Dirígete a la tienda';

  @override
  String get flowActionPickedUp => 'Recogí el pedido';

  @override
  String get flowActionStartTrip => 'Iniciar viaje hacia el cliente';

  @override
  String get flowCall => 'Llamar';

  @override
  String get flowItems => 'Artículos';

  @override
  String get flowNoLocation =>
      'No hay ubicación para esta parada. Llámalos para pedir indicaciones.';

  @override
  String get flowNoPhone => 'No hay número de teléfono para esta parada.';

  @override
  String get flowStageAssigned => 'Nuevo trabajo — dirígete a la tienda';

  @override
  String get flowStagePickedUp => 'Pedido recogido';

  @override
  String get flowStageToCustomer => 'En camino hacia el cliente';

  @override
  String get flowStageToStore => 'Recoger el pedido';

  @override
  String get flowStoreNotReady =>
      'La tienda aún no ha empacado este pedido. Espera un momento e inténtalo de nuevo.';

  @override
  String get flowStorePreparing =>
      'La tienda todavía está preparando este pedido.';

  @override
  String get flowStoreReady => 'Empacado y listo para recoger.';

  @override
  String get helpCall => 'Llamar a soporte';

  @override
  String get helpEmail => 'Correo electrónico';

  @override
  String get helpNoContact =>
      'Los datos de contacto de soporte aún no se han configurado. Pregunta a tu gerente de zona.';

  @override
  String get helpPhone => 'Teléfono';

  @override
  String get helpSendEmail => 'Enviar un correo';

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String get languageApplied => 'Idioma actualizado';

  @override
  String get languageSubtitle => 'Elige el idioma que quieres usar en la app.';

  @override
  String get navDeliveries => 'Entregas';

  @override
  String get navEarnings => 'Ganancias';

  @override
  String get navHome => 'Inicio';

  @override
  String get navProfile => 'Perfil';

  @override
  String get onlineSubtitle => 'Recibiendo solicitudes cercanas';

  @override
  String get payoutBank => 'Cuenta bancaria';

  @override
  String get payoutMobileWallet => 'Billetera móvil';

  @override
  String get payoutPrivacy =>
      'Los números de cuenta están cifrados y solo se usan para pagarte.';

  @override
  String get payoutSubmit => 'Enviar para revisión';

  @override
  String get payoutSubtitle => '¿A dónde enviamos tus ganancias?';

  @override
  String get periodMonth => 'Mes';

  @override
  String get periodWeek => 'Semana';

  @override
  String get personalSubtitle =>
      'Así es como las tiendas y los clientes te reconocerán.';

  @override
  String get personalTitle => 'Tus datos';

  @override
  String podCashConfirmed(String amount) {
    return 'Efectivo cobrado · $amount';
  }

  @override
  String get podCollectCashHint =>
      'Cobra el monto exacto antes de entregar el pedido.';

  @override
  String get podComplete => 'Completar entrega';

  @override
  String podCompleted(String amount) {
    return 'Entrega completada · ganaste $amount';
  }

  @override
  String podConfirmCash(String amount) {
    return 'Cobré $amount';
  }

  @override
  String get podConfirmCashFirst =>
      'Confirma primero que cobraste el efectivo.';

  @override
  String get podPhotoHint => 'Opcional: ayuda si surge una duda más adelante';

  @override
  String get podPhotoLabel => 'Prueba de entrega';

  @override
  String get podPhotoTitle => 'Toma una foto en la puerta';

  @override
  String get podRetake => 'Repetir foto';

  @override
  String get podTitle => 'Confirmar entrega';

  @override
  String get profileAppSection => 'App';

  @override
  String get profileApproved => 'Repartidor aprobado';

  @override
  String get profileArea => 'Zona';

  @override
  String get profileHelp => 'Ayuda y soporte';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileRating => 'Calificación';

  @override
  String get profileRiderSection => 'Repartidor';

  @override
  String profileSince(String year) {
    return 'Desde $year';
  }

  @override
  String get profileVehicle => 'Vehículo y documentos';

  @override
  String get requestPayout => 'Ganarás';

  @override
  String requestSubtitle(String store) {
    return 'Recoger en $store';
  }

  @override
  String get requestSubtitleGeneric => 'Una entrega cerca de ti';

  @override
  String get requestTitle => 'Nueva solicitud de entrega';

  @override
  String get reviewCheckStatus => 'Revisar estado';

  @override
  String get reviewEta => 'Normalmente en 1 a 2 días hábiles';

  @override
  String get reviewNotice => 'Te avisaremos en cuanto haya una decisión.';

  @override
  String get reviewStatusLabel => 'Estado de aprobación';

  @override
  String get reviewStepApproved => 'Aprobado — conéctate';

  @override
  String get reviewStepApprovedSub =>
      'Empieza a aceptar solicitudes de entrega';

  @override
  String get reviewStepDocumentsSub => 'Subidos y guardados';

  @override
  String get reviewStepPending => 'En revisión';

  @override
  String get reviewStepPendingSub =>
      'Nuestro equipo está revisando tus documentos';

  @override
  String get reviewStepProfile => 'Perfil y vehículo';

  @override
  String get reviewStepProfileSub => 'Tus datos están completos';

  @override
  String get reviewStillPending =>
      'Todavía en revisión. Te avisaremos cuando termine.';

  @override
  String get reviewSubtitle =>
      'Tu solicitud está con nuestro equipo. Te avisaremos en cuanto seas aprobado.';

  @override
  String get reviewTitle => 'Solicitud en revisión';

  @override
  String routeDropTo(String name) {
    return 'Entrega · $name';
  }

  @override
  String get routeJobs => 'Trabajos';

  @override
  String get routeOpenNext => 'Ir a la siguiente parada';

  @override
  String routePickupAt(String name) {
    return 'Recogida · $name';
  }

  @override
  String get routeTitle => 'Tu ruta';

  @override
  String get signInChangeNumber => 'Cambiar número';

  @override
  String signInCodeSubtitle(String phone) {
    return 'Ingresa el código de 6 dígitos que enviamos a $phone.';
  }

  @override
  String get signInCodeTitle => 'Ingresa el código';

  @override
  String get signInPhoneHint => 'Número de teléfono';

  @override
  String get signInPhoneSubtitle =>
      'Te enviaremos un código de 6 dígitos para verificarlo.';

  @override
  String get signInPhoneTitle => 'Ingresa tu número de teléfono';

  @override
  String get signInResend => 'Reenviar código';

  @override
  String get signInSendCode => 'Enviar código';

  @override
  String get signInVerify => 'Verificar';

  @override
  String get sourceCamera => 'Tomar una foto';

  @override
  String get sourceGallery => 'Elegir de la galería';

  @override
  String get statCashHeld => 'Efectivo retenido';

  @override
  String get statDeliveries => 'Entregas';

  @override
  String get statDeliveriesToday => 'Hoy';

  @override
  String get statEarnedToday => 'Ganado hoy';

  @override
  String get statThisWeek => 'Esta semana';

  @override
  String get tabActive => 'Activas';

  @override
  String get tabHistory => 'Historial';

  @override
  String get tabToday => 'Hoy';

  @override
  String get vehicleBicycle => 'Bicicleta';

  @override
  String get vehicleBike => 'Motocicleta';

  @override
  String get vehicleCar => 'Carro';

  @override
  String get vehicleSubtitle => '¿Cómo vas a entregar?';

  @override
  String get vehicleTitle => 'Tu vehículo';

  @override
  String get vehicleType => 'Tipo de vehículo';

  @override
  String get vehicleWalk => 'A pie';

  @override
  String get onbBack => 'Atrás';

  @override
  String get onbCancel => 'Cancelar';

  @override
  String get onbSignOutTitle => '¿Cerrar sesión?';

  @override
  String get onbSignOutBody =>
      'Tu progreso está guardado. Vuelve a iniciar sesión con el mismo número para continuar.';

  @override
  String onbStep(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get onbFillRequired =>
      'Agrega tu nombre, ciudad y zona de entrega para continuar.';

  @override
  String get onbEmailInvalid => 'Ingresa una dirección de correo válida.';

  @override
  String get onbDateOfBirth => 'Fecha de nacimiento (opcional)';

  @override
  String get onbDateOfBirthHint => 'Selecciona una fecha';

  @override
  String get onbVehicleModelHint => 'p. ej. moto 125cc';

  @override
  String get onbVehicleFillRequired =>
      'Agrega tu placa y número de licencia para continuar.';

  @override
  String onbCannotOpen(String url) {
    return 'No se pudo abrir $url';
  }

  @override
  String get zoneLabel => 'Zona de entrega';

  @override
  String get zoneHint => 'Elige tu zona';

  @override
  String get zonePickerTitle => '¿Dónde vas a entregar?';

  @override
  String get zonePickerSubtitle =>
      'Recibirás solicitudes de las tiendas de esta zona.';

  @override
  String get zoneSearchHint => 'Buscar zonas';

  @override
  String get zoneEmpty =>
      'Todavía no hay zonas de entrega abiertas en tu mercado. Contacta a soporte.';

  @override
  String get zoneNoMatch => 'Ninguna zona coincide con tu búsqueda.';

  @override
  String get zoneLoadFailed => 'No se pudieron cargar las zonas de entrega.';

  @override
  String get zoneRequired => 'Elige la zona en la que vas a entregar.';

  @override
  String get docStatusApproved => 'Aprobado';

  @override
  String get docStatusRejected => 'Necesita una foto nueva';

  @override
  String docRejectedReason(String reason) {
    return 'Rechazado: $reason';
  }

  @override
  String get docRejectedNoReason => 'Rechazado. Sube una foto más nítida.';

  @override
  String get docReplace => 'Reemplazar';

  @override
  String get docReupload => 'Volver a subir';

  @override
  String docUploadingPercent(int percent) {
    return 'Subiendo $percent%';
  }

  @override
  String get docSaving => 'Guardando…';

  @override
  String get docContinue => 'Continuar a los pagos de ganancias';

  @override
  String get docFixRejected =>
      'Algunos documentos necesitan una foto nueva. Reemplázalos para continuar.';

  @override
  String get docManageTitle => 'Tus documentos';

  @override
  String get docManageSubtitle =>
      'Reemplaza cualquier documento que nuestro equipo te pidió corregir.';

  @override
  String get docReplaced => 'Documento subido. Lo revisaremos pronto.';

  @override
  String get payout2Title => 'Pago de ganancias';

  @override
  String get payout2FillRequired =>
      'Completa todos los datos de pago de ganancias para continuar.';

  @override
  String get payout2BankHint => 'El nombre de tu banco';

  @override
  String get payout2WalletHint => 'Tu proveedor de billetera móvil';

  @override
  String get payout2AccountHint => 'Número de cuenta o IBAN';

  @override
  String get payout2WalletNumberHint => 'Número vinculado a la billetera';

  @override
  String payout2KeepSaved(String masked) {
    return 'Déjalo en blanco para conservar el número guardado $masked.';
  }

  @override
  String get payout2Saved => 'Datos de pago de ganancias guardados.';

  @override
  String get payout2Reverify =>
      'Los datos modificados son verificados de nuevo por nuestro equipo antes de tu próximo pago.';

  @override
  String get payout2PendingVerification => 'Reverificación pendiente';

  @override
  String get payout2Save => 'Guardar cambios';

  @override
  String get payout2Change => 'Cambiar datos de pago';

  @override
  String get payout2AccountInvalid => 'Ingresa un número de cuenta válido.';

  @override
  String get payout2NoChanges => 'Nada que guardar.';

  @override
  String get reviewAutoCheck => 'Revisamos actualizaciones automáticamente.';

  @override
  String get reviewRejectedTitle => 'Tu solicitud necesita cambios';

  @override
  String get reviewRejectedSubtitle =>
      'Corrige los elementos a continuación y envíala de nuevo.';

  @override
  String get reviewRejectedReason => 'Nota de nuestro equipo';

  @override
  String get reviewFixApplication => 'Corregir mi solicitud';

  @override
  String get reviewDocumentsToFix => 'Documentos por reemplazar';

  @override
  String get reviewSuspendedTitle => 'Cuenta suspendida';

  @override
  String get reviewSuspendedSubtitle =>
      'No puedes aceptar entregas por ahora. Contacta a soporte para saber más.';

  @override
  String get reviewOpenApp => 'Continuar a la app';

  @override
  String get reviewStepDocuments2 => 'Documentos y pago de ganancias';

  @override
  String get reviewApproved => 'Fuiste aprobado. ¡Bienvenido a bordo!';

  @override
  String get reviewContactSupport => 'Contactar a soporte';

  @override
  String get signIn2Subtitle =>
      'Empieza a trabajar, recoge pedidos cercanos y cobra por cada entrega.';

  @override
  String signIn2Terms(String terms, String privacy) {
    return 'Al continuar, aceptas los $terms y la $privacy.';
  }

  @override
  String get signIn2TermsLink => 'Términos del repartidor';

  @override
  String get signIn2PrivacyLink => 'Política de privacidad';

  @override
  String signIn2ResendIn(int seconds) {
    return 'Reenviar en $seconds s';
  }

  @override
  String get signIn2CodeResent => 'Te enviamos un nuevo código.';

  @override
  String signIn2PhoneDigits(int digits) {
    return 'Ingresa un número de teléfono de $digits dígitos.';
  }

  @override
  String get signIn2LoadFailedTitle => 'Tu sesión está iniciada';

  @override
  String get signIn2LoadFailed =>
      'No pudimos cargar tu cuenta de repartidor. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get signIn2PhoneHintIntl => 'Código de país y número';

  @override
  String get profile2Payout => 'Pago de ganancias';

  @override
  String get profile2Personal => 'Datos personales';

  @override
  String get profile2EditTitle => 'Editar datos personales';

  @override
  String get profile2Saved => 'Tus datos se actualizaron.';

  @override
  String get profile2Save => 'Guardar';

  @override
  String get profile2VehicleViaSupport =>
      'Para cambiar tu vehículo, contacta a soporte para que podamos volver a verificarlo.';

  @override
  String get profile2ManageDocuments => 'Administrar documentos';

  @override
  String get profile2Legal => 'Términos y privacidad';

  @override
  String get profile2SignOutBody =>
      'Dejarás de recibir solicitudes de entrega en este teléfono.';

  @override
  String get coreDocOther => 'Documento';

  @override
  String get coreVehicleOther => 'Vehículo';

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
      'No se pudo cargar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get coreSessionExpired =>
      'Tu sesión terminó. Vuelve a iniciar sesión.';

  @override
  String get authErrorBanned =>
      'Esta cuenta no se puede usar. Contacta a soporte para obtener ayuda.';

  @override
  String appTitleBrand(String brand) {
    return '$brand Repartidor';
  }

  @override
  String appSignInHeadline(String brand) {
    return 'Reparte con $brand';
  }

  @override
  String appCashSettleSteps(String brand) {
    return 'Lleva el efectivo a tu centro $brand o transfiérelo según las instrucciones de tu gerente de zona. En cuanto quede registrado, tu saldo se actualiza aquí.';
  }

  @override
  String appSplashFailed(String brand) {
    return 'No pudimos conectar con $brand. Revisa tu conexión.';
  }

  @override
  String get locBannerDenied =>
      'La ubicación está desactivada para esta app, por lo que los clientes no pueden seguir tu entrega.';

  @override
  String get locBannerDeniedForever =>
      'El acceso a la ubicación está bloqueado. Actívalo en Configuración para que los clientes puedan seguir tu entrega.';

  @override
  String get locBannerServiceOff =>
      'Los servicios de ubicación están desactivados. Actívalos para que los clientes puedan seguir tu entrega.';

  @override
  String get locAllow => 'Permitir';

  @override
  String get locOpenSettings => 'Abrir configuración';

  @override
  String get locTurnOn => 'Activar';

  @override
  String get locTrackingTitle => 'Compartiendo tu ubicación';

  @override
  String get locTrackingText =>
      'El cliente puede seguir tu entrega hasta que termine.';

  @override
  String get locTrackingChannel => 'Seguimiento de entrega en vivo';

  @override
  String get notifChannelJobs => 'Solicitudes de entrega';

  @override
  String get notifChannelJobsDesc =>
      'Nuevas solicitudes de entrega cerca de ti';

  @override
  String get notifChannelUpdates => 'Entregas y actualizaciones de cuenta';

  @override
  String get notifChannelUpdatesDesc =>
      'Entregas canceladas y cambios en tu cuenta';

  @override
  String get notifJobCancelled =>
      'Se canceló una entrega que te habían asignado.';

  @override
  String get notifStatusChanged => 'El estado de tu cuenta se actualizó.';

  @override
  String get themeAppearance => 'Apariencia';

  @override
  String get themeAppearanceSubtitle => 'Elige cómo se ve la app.';

  @override
  String get themeSystem => 'Usar la configuración del dispositivo';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String cashEntryCollected(String number) {
    return 'Cobrado · $number';
  }

  @override
  String get cashEntryCollectedPlain => 'Efectivo cobrado';

  @override
  String get cashEntryHubDeposit => 'Entregado en el centro';

  @override
  String get cashEntryBankTransfer => 'Transferencia bancaria';

  @override
  String get cashEntryPayoutDeduction => 'Deducido de tus ganancias';

  @override
  String get cashEntrySettled => 'Efectivo entregado';

  @override
  String get cashLoadFailed => 'No se pudo cargar tu saldo en efectivo.';

  @override
  String get cashTotalCollected => 'Cobrado (histórico)';

  @override
  String get cashTotalHandedIn => 'Entregado (histórico)';

  @override
  String get chatButton => 'Chat';

  @override
  String get chatEmpty => 'Aún no hay mensajes. Saluda o pregunta cómo llegar.';

  @override
  String get chatHint => 'Enviar mensaje al cliente';

  @override
  String get chatLoadFailed => 'No se pudo abrir el chat.';

  @override
  String get chatSendFailed => 'Mensaje no enviado. Inténtalo de nuevo.';

  @override
  String dashActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entregas activas',
      one: '1 entrega activa',
    );
    return '$_temp0';
  }

  @override
  String get dashEarningsFailed =>
      'No se pudieron cargar las ganancias de hoy.';

  @override
  String get dashGoOffline => 'Desconectarse';

  @override
  String get dashStayOnline => 'Seguir disponible';

  @override
  String get dashOfflineActiveTitle =>
      '¿Desconectarte en medio de una entrega?';

  @override
  String dashOfflineActiveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todavía tienes $count entregas en curso.',
      one: 'Todavía tienes una entrega en curso.',
    );
    return '$_temp0 No recibirás nuevas solicitudes, pero debes terminar las que ya aceptaste.';
  }

  @override
  String get dashOfflineEmpty =>
      'Estás desconectado. Conéctate para ver y aceptar solicitudes de entrega.';

  @override
  String get dashOfflineStillDelivering =>
      'Estás desconectado, pero tu entrega actual sigue activa. Complétala como de costumbre.';

  @override
  String get dashProfileFailed =>
      'No se pudo cargar tu cuenta. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get dashRequestsFailed =>
      'No se pudieron cargar las solicitudes cercanas.';

  @override
  String distanceKm(String value) {
    return '$value km';
  }

  @override
  String distanceMi(String value) {
    return '$value mi';
  }

  @override
  String get earnLoadFailed => 'No se pudieron cargar tus ganancias.';

  @override
  String get earnStale =>
      'No se pudo actualizar — mostrando los últimos datos cargados.';

  @override
  String get earnPaidOut => 'Ya pagado';

  @override
  String get earnYouOwe => 'Debes';

  @override
  String get earnNetNote =>
      'Lo que se te debe = ganado − efectivo que tienes − lo que ya se pagó. Los pagos van a la cuenta de tu perfil.';

  @override
  String get earnYouOweNote =>
      'Tienes más efectivo del que has ganado. Entrega efectivo para saldar la diferencia.';

  @override
  String get earnPayoutHistory => 'Historial de pagos';

  @override
  String get earnPayoutsTitle => 'Pagos';

  @override
  String get earnPayoutsEmpty =>
      'Aún no hay pagos. Aparecerán aquí una vez enviados.';

  @override
  String get earnPayoutsFailed => 'No se pudieron cargar tus pagos.';

  @override
  String earnPayoutPeriod(String from, String to) {
    return 'del $from al $to';
  }

  @override
  String get earnMethodBank => 'Transferencia bancaria';

  @override
  String get earnMethodWallet => 'Billetera móvil';

  @override
  String get earnMethodCash => 'Efectivo';

  @override
  String get earnMethodOther => 'Pago';

  @override
  String get flowArrivedAtStore => 'Estoy en la tienda';

  @override
  String get flowStoreKnowsYoureHere => 'La tienda sabe que estás aquí.';

  @override
  String get flowBackToHome => 'Volver al inicio';

  @override
  String get flowCancelledTitle => 'Este pedido fue cancelado';

  @override
  String get flowCancelledBody =>
      'No necesitas entregarlo. Si ya lo recogiste, devuélvelo a la tienda o sigue las instrucciones de soporte.';

  @override
  String flowCancelledToast(String number) {
    return 'El pedido $number fue cancelado.';
  }

  @override
  String get flowCollectCashLabel => 'Cobrar en efectivo al entregar';

  @override
  String get flowDeliverToLabel => 'Entregar a';

  @override
  String get flowPickupFromLabel => 'Recoger en';

  @override
  String get flowDirections => 'Indicaciones';

  @override
  String get flowGaveUp => 'Trabajo devuelto. Se ofreció a otros repartidores.';

  @override
  String get flowGiveUp => 'Abandonar trabajo';

  @override
  String get flowGiveUpTitle => '¿Abandonar este trabajo?';

  @override
  String get flowGiveUpBody =>
      'El pedido vuelve a otros repartidores. Hacerlo con frecuencia puede afectar tu cuenta.';

  @override
  String get flowGiveUpConfirm => 'Abandonar';

  @override
  String get flowKeepJob => 'Conservar trabajo';

  @override
  String get flowProblem => '¿Algún problema?';

  @override
  String flowReadySince(String time) {
    return 'Empacado y listo desde $time.';
  }

  @override
  String get flowRouteDistanceSum => 'Distancias de los viajes (suma)';

  @override
  String get flowRouteOrderHint =>
      'Orden sugerido: recoge todo primero y luego entrega. Las distancias son de cada viaje por separado, no de la ruta combinada.';

  @override
  String flowRouteStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paradas',
      one: '1 parada',
    );
    return '$_temp0';
  }

  @override
  String get flowStoreFallback => 'Tienda';

  @override
  String get histCashCollected => 'Efectivo cobrado';

  @override
  String histDeliveredAt(String time) {
    return 'Entregado a las $time';
  }

  @override
  String get histDeliveredOn => 'Entregado';

  @override
  String get histDistance => 'Distancia';

  @override
  String get histDropoff => 'Entrega';

  @override
  String get histPickup => 'Recogida';

  @override
  String get histPayment => 'Pago';

  @override
  String get histNoneToday => 'Aún no se ha completado ninguna entrega hoy.';

  @override
  String get issueTitle => '¿Cuál es el problema?';

  @override
  String get issueSubtitle =>
      'Soporte lo recibe de inmediato y se pondrá en contacto contigo.';

  @override
  String get issueCustomerUnreachable => 'No se puede contactar al cliente';

  @override
  String get issueWrongAddress => 'Dirección incorrecta o poco clara';

  @override
  String get issueStoreClosed => 'La tienda está cerrada';

  @override
  String get issueNotReadyLong =>
      'El pedido no está listo tras una larga espera';

  @override
  String get issueVehicleProblem => 'Problema con mi vehículo';

  @override
  String get issueOther => 'Algo más';

  @override
  String get issueNoteHint => 'Agregar detalles (opcional)';

  @override
  String get issueNoteRequired => 'Cuéntanos qué pasó';

  @override
  String get issueSend => 'Enviar a soporte';

  @override
  String get issueSent => 'Reportado. Soporte se pondrá en contacto.';

  @override
  String jobApproxDistance(String distance) {
    return '≈ $distance';
  }

  @override
  String get jobCancelledBadge => 'Cancelado';

  @override
  String get jobCashCapReached =>
      'Tienes demasiado efectivo para aceptar este pedido en efectivo. Entrega efectivo primero.';

  @override
  String get jobDetailsAfterAccept =>
      'El nombre, teléfono y dirección exacta del cliente aparecen después de aceptar.';

  @override
  String get jobDropArea => 'Zona de entrega';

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
      'No se pudo cargar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get jobNoLongerAvailable => 'Esta solicitud ya no está disponible.';

  @override
  String get jobPayoutLabel => 'Tu pago';

  @override
  String get jobSecondsShort => 's';

  @override
  String get jobShowMore => 'Mostrar más';

  @override
  String get issueGiveUpTitle => '¿Por qué estás abandonando este trabajo?';

  @override
  String get issueGiveUpSubtitle =>
      'El pedido vuelve a otros repartidores y no se te volverá a ofrecer.';

  @override
  String get earnPendingPayout => 'Pago en camino';

  @override
  String get earnPayoutPending => 'Pendiente';

  @override
  String get coreOnlineTitle => 'Estás conectado';

  @override
  String get coreOfflineTitle => 'Estás desconectado';

  @override
  String get coreOfflineSubtitle => 'Conéctate para recibir solicitudes';

  @override
  String get jobTakenByOther => 'Otro repartidor tomó este pedido.';

  @override
  String get jobOutOfArea => 'Este pedido está fuera de tu zona de entrega.';

  @override
  String get jobUnpaidAccept =>
      'Este pedido aún no se ha pagado. Volverá a tu lista cuando se confirme el pago.';

  @override
  String jobMaxActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ya tienes $count trabajos activos. Termina uno antes de tomar otro.',
      one: 'Ya tienes un trabajo activo. Termínalo antes de tomar otro.',
    );
    return '$_temp0';
  }

  @override
  String get jobGoOnlineToAccept =>
      'Conéctate para aceptar nuevas solicitudes.';

  @override
  String get jobRemovedTitle => 'Soporte quitó este trabajo de tu lista';

  @override
  String get jobRemovedBody =>
      'No lo recojas. Si ya tienes el pedido, sigue las instrucciones de soporte.';

  @override
  String jobRemovedToast(String number) {
    return 'Soporte quitó el pedido $number de tu lista.';
  }

  @override
  String jobAssignedToast(String number) {
    return 'Soporte te asignó el pedido $number.';
  }

  @override
  String get podUnpaid =>
      'El pago de este pedido no está confirmado. No lo entregues: contacta a soporte.';

  @override
  String get podCashNotConfirmed =>
      'Confirma que cobraste el efectivo antes de completar esta entrega.';

  @override
  String get offlineTakenTitle => 'Te desconectaron';

  @override
  String offlineInactiveBody(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'La app no se conectó durante $minutes minutos (se cerró o perdió señal), así que dejaste de recibir solicitudes.',
      one:
          'La app no se conectó durante 1 minuto, así que dejaste de recibir solicitudes.',
    );
    return '$_temp0';
  }

  @override
  String get offlineForcedBody =>
      'Soporte te desconectó. Conéctate de nuevo cuando estés listo, o contacta a soporte.';

  @override
  String get offlineGoOnlineAgain => 'Conectarte';

  @override
  String get offlineDismiss => 'Descartar';

  @override
  String get profileChangedToast => 'Se actualizaron los datos de tu cuenta.';

  @override
  String get zoneChangedToast => 'Tu zona de entrega cambió.';

  @override
  String get zoneChangeRejectedToast =>
      'Tu solicitud de cambio de zona no fue aprobada.';

  @override
  String get readyTitle => 'Antes de conectarte';

  @override
  String get readySubtitle => 'Resuelve esto para no perderte solicitudes.';

  @override
  String get readyNotifTitle => 'Notificaciones';

  @override
  String get readyNotifBody =>
      'Necesarias para escuchar nuevas solicitudes, incluso con la app cerrada.';

  @override
  String get readyLocationTitle => 'Ubicación';

  @override
  String get readyLocationBody =>
      'Necesaria para recibir solicitudes cercanas y compartir tu viaje con los clientes.';

  @override
  String get readyLocationServiceBody =>
      'Los servicios de ubicación están desactivados en tu teléfono. Actívalos.';

  @override
  String get readyBackgroundTitle => 'Ubicación en segundo plano';

  @override
  String get readyBackgroundBody =>
      'Elige \"Siempre\" para seguir conectado con el teléfono bloqueado.';

  @override
  String get readyBatteryTitle => 'Optimización de batería';

  @override
  String get readyBatteryBody =>
      'Permite que la app se ejecute en segundo plano para seguir conectado con la pantalla apagada.';

  @override
  String get readyRequired => 'Obligatorio';

  @override
  String get readyRecommended => 'Recomendado';

  @override
  String get readyDone => 'Hecho';

  @override
  String get readyAllow => 'Permitir';

  @override
  String get readyGoOnline => 'Conectarte';

  @override
  String get readyGoOnlineAnyway => 'Conectarte de todas formas';

  @override
  String get onlineServiceTitle => 'Estás conectado';

  @override
  String get onlineServiceText =>
      'Esperando solicitudes de entrega. Desconéctate en la app para detenerlo.';

  @override
  String get onlineServiceChannel => 'Estado de conexión';

  @override
  String get navChooseTitle => 'Abrir direcciones en';

  @override
  String get navGoogleMaps => 'Google Maps';

  @override
  String get navWaze => 'Waze';

  @override
  String get navAppleMaps => 'Apple Maps';

  @override
  String get navRemember => 'Recordar mi elección';

  @override
  String get navNoApp => 'No se pudo abrir una app de mapas.';

  @override
  String get profileNavApp => 'App de navegación';

  @override
  String get profileNavAsk => 'Preguntar cada vez';

  @override
  String get flowStageAtCustomer => 'En la puerta del cliente';

  @override
  String get flowActionHandOver => 'Entregar el pedido';

  @override
  String flowWaitingFor(String elapsed) {
    return 'Esperando al cliente · $elapsed';
  }

  @override
  String flowWaitHint(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Si el cliente no llega, puedes devolver el pedido después de $minutes minutos.',
      one:
          'Si el cliente no llega, puedes devolver el pedido después de 1 minuto.',
    );
    return '$_temp0';
  }

  @override
  String get flowWaitOver =>
      'Ya esperaste lo suficiente. Si el cliente todavía no ha llegado, puedes devolver el pedido.';

  @override
  String get flowCustomerToldArrived =>
      'Se le avisó al cliente que estás en la puerta.';

  @override
  String get flowCouldntDeliver => 'No se pudo entregar';

  @override
  String get failedTitle => '¿Por qué no pudiste entregar?';

  @override
  String get failedSubtitle =>
      'El pedido vuelve a la tienda. Se avisa a soporte de inmediato.';

  @override
  String get failedNoShow => 'El cliente no está';

  @override
  String get failedUnreachable => 'No se puede contactar al cliente';

  @override
  String get failedRefused => 'El cliente rechazó el pedido';

  @override
  String get failedWrongAddress => 'No se encuentra la dirección';

  @override
  String get failedUnsafe => 'No es seguro entregar';

  @override
  String failedAfterWait(String time) {
    return 'Disponible a las $time';
  }

  @override
  String get failedArriveFirst => 'Toca primero \"Llegué al punto de entrega\"';

  @override
  String get failedSend => 'Devolver a la tienda';

  @override
  String get failedNoteHint => '¿Qué pasó? (opcional)';

  @override
  String get flowStageReturning => 'Lleva el pedido de vuelta a la tienda';

  @override
  String flowReturningBody(String store) {
    return 'Se avisó a soporte. Devuelve el pedido a $store y luego confirma abajo. Soporte también podría pedirte que lo intentes de nuevo.';
  }

  @override
  String get flowNoCashToCollect => 'No cobres efectivo por este pedido.';

  @override
  String get flowActionReturned => 'Ya lo devolví a la tienda';

  @override
  String flowReturnedToast(String number) {
    return 'El pedido $number se devolvió a la tienda.';
  }

  @override
  String get flowReturnedTitle => 'Devuelto a la tienda';

  @override
  String get flowReturnedBody =>
      'Esta entrega está cerrada. No se cobró nada al cliente.';

  @override
  String get flowRetryDelivery =>
      'Soporte te pidió que intentes la entrega de nuevo.';

  @override
  String flowFailedReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get histReturnedBadge => 'Devuelto';

  @override
  String get histProofPhoto => 'Foto de entrega';

  @override
  String get histAssignedAt => 'Aceptado';

  @override
  String get histPickedUpAt => 'Recogido';

  @override
  String get histCancelledAt => 'Cancelado';

  @override
  String profileZonePending(String zone) {
    return 'Esperando aprobación para pasar a $zone.';
  }

  @override
  String get profileZoneWithdraw => 'Retirar';

  @override
  String get profileZoneRequested =>
      'Cambio de zona enviado. Soporte lo revisará antes de que cambie tu zona.';

  @override
  String get dashCashCapBanner =>
      'Alcanzaste tu límite de efectivo. Entrega el efectivo para volver a aceptar pedidos en efectivo.';

  @override
  String dashAtJobLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tienes el máximo de trabajos permitidos ($count). Termina uno para tomar uno nuevo.',
      one:
          'Tienes el máximo de trabajos permitidos. Termínalo para tomar uno nuevo.',
    );
    return '$_temp0';
  }

  @override
  String get dashNotDispatchable =>
      'No hemos sabido de la app en un rato. Desliza para actualizar y seguir conectado.';

  @override
  String get accountDeleteTitle => 'Eliminar cuenta';

  @override
  String accountDeleteIntro(int days) {
    return 'Tu cuenta se elimina $days días después de que confirmes. Hasta entonces puedes iniciar sesión y cancelar.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Tu cuenta se elimina poco después de que confirmes.';

  @override
  String get accountDeleteWhatGoes => 'Qué eliminamos';

  @override
  String get accountDeleteWhatStays => 'Qué conservamos';

  @override
  String get accountDeleteBlockedTitle => 'Termina esto primero';

  @override
  String get accountDeleteReasonLabel => '¿Por qué te vas? (opcional)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get accountDeleteConfirmWord => 'ELIMINAR';

  @override
  String get accountDeleteButton => 'Eliminar mi cuenta';

  @override
  String get accountDeleteCodeTitle => 'Confirma que eres tú';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'Ingresa el código de 6 dígitos que enviamos a $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'Confirmar y eliminar';

  @override
  String get accountDeletePendingTitle => 'Eliminación programada';

  @override
  String accountDeletePendingBody(String date) {
    return 'Tu cuenta se eliminará el $date. Todavía puedes cambiar de opinión hasta entonces.';
  }

  @override
  String get accountDeleteCancelButton => 'Cancelar eliminación';

  @override
  String get accountDeleteCancelled =>
      'Eliminación cancelada. Tu cuenta sigue activa.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Tu cuenta se eliminará el $date. Inicia sesión antes de esa fecha para cancelar.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Confirma que eres tú iniciando sesión de nuevo.';

  @override
  String get accountDeletePromptTitle =>
      'Tu cuenta está programada para eliminarse';

  @override
  String accountDeletePromptBody(String date) {
    return 'Se eliminará el $date. ¿Quieres conservarla?';
  }

  @override
  String get accountDeleteKeepButton => 'Conservar mi cuenta';

  @override
  String get accountDeleteContinueButton => 'Continuar con la eliminación';

  @override
  String get accountDeleteLoadFailed =>
      'No se pudieron cargar los detalles de tu cuenta. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get accountDeleteWalletTitle => 'Billetera';

  @override
  String get pushPrimerTitle => 'No te pierdas trabajos de entrega';

  @override
  String get pushPrimerBody =>
      'Activa las notificaciones para que los nuevos trabajos de entrega y actualizaciones te lleguen incluso con la app en segundo plano.';

  @override
  String get pushPrimerAllow => 'Activar notificaciones';

  @override
  String get pushPrimerLater => 'Ahora no';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get profileDeleteAccount => 'Eliminar cuenta';

  @override
  String get accountDeleteWalletConsent => 'Entiendo que perderé este saldo';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Tu cuenta todavía tiene $amount. Al eliminarla renuncias a ese saldo y no podrá pagarse después.';
  }

  @override
  String get parcelBadge => 'Paquete';

  @override
  String get parcelRequestTitle => 'Nueva solicitud de paquete';

  @override
  String get parcelSenderFallback => 'Remitente';

  @override
  String get parcelActionHeadToPickup => 'Dirígete a la recogida';

  @override
  String get parcelStageToPickup => 'Recoge el paquete del remitente';

  @override
  String get parcelStageReturning => 'Lleva el paquete de vuelta al remitente';

  @override
  String get parcelActionReturned => 'De vuelta en la dirección de recogida';

  @override
  String get parcelCashAtPickup => 'El remitente paga en efectivo al recoger';

  @override
  String parcelCollectCashTitle(String amount) {
    return 'Cobra $amount al remitente';
  }

  @override
  String get parcelCollectCashBody =>
      'El remitente paga este paquete en efectivo. Confirma que tienes el dinero antes de irte.';

  @override
  String get parcelCollectCashConfirm => 'Tengo el efectivo';

  @override
  String chatUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes no leídos',
      one: '1 mensaje no leído',
    );
    return '$_temp0';
  }

  @override
  String get supportTicketsTitle => 'Mis solicitudes de soporte';

  @override
  String get supportNewTicket => 'Nueva solicitud';

  @override
  String get supportTicketsEmptyBody =>
      'Aún no hay solicitudes de soporte. Pregúntanos sobre una entrega, tus ganancias o tu cuenta — te respondemos aquí.';

  @override
  String get supportLoadFailed =>
      'No pudimos cargar esto. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get supportNewTitle => 'Contactar a soporte';

  @override
  String get supportWhatAbout => '¿De qué se trata?';

  @override
  String supportAboutJob(String number) {
    return 'Sobre el trabajo $number';
  }

  @override
  String get supportMessageLabel => 'Describe el problema';

  @override
  String get supportMessageHint => 'Cuéntanos qué pasó. Las fotos ayudan.';

  @override
  String get supportAddPhoto => 'Añadir foto';

  @override
  String get supportRemovePhoto => 'Quitar foto';

  @override
  String get supportSend => 'Enviar';

  @override
  String get supportSendRequest => 'Enviar solicitud';

  @override
  String get supportMessageTooShort =>
      'Por favor, escribe un poco más para poder ayudarte.';

  @override
  String get supportChooseCategory => 'Elige de qué trata tu solicitud.';

  @override
  String get supportSendFailed => 'No pudimos enviar eso. Inténtalo de nuevo.';

  @override
  String get supportReplyHint => 'Escribe una respuesta…';

  @override
  String get supportClose => 'Cerrar';

  @override
  String get supportReopen => 'Reabrir';

  @override
  String get supportClosedNote =>
      'Esta solicitud está cerrada. Reábrela si todavía necesitas ayuda.';

  @override
  String get supportYou => 'Tú';

  @override
  String get supportAgent => 'Soporte';

  @override
  String get supportStatusOpen => 'Esperando a soporte';

  @override
  String get supportStatusPending => 'Soporte respondió';

  @override
  String get supportStatusResolved => 'Resuelto';

  @override
  String get supportStatusClosed => 'Cerrado';

  @override
  String get offerActionAccept => 'Aceptar';

  @override
  String get offerActionDecline => 'Rechazar';

  @override
  String get offerExpiredToast => 'Esta solicitud ha vencido.';

  @override
  String get watchdogTitle => 'Sigues conectado';

  @override
  String get watchdogBody =>
      'La app se cerró, por lo que es posible que no te lleguen trabajos nuevos. Toca para seguir recibiendo trabajos.';

  @override
  String get watchdogChannel => 'Estado de conexión';

  @override
  String get readyBatteryStrongBody =>
      'Sin esto, tu teléfono puede cerrar la app con la pantalla apagada: dejas de recibir trabajos y podrías quedar desconectado.';

  @override
  String get readyJobAlertsTitle => 'Sonido de alerta de trabajos';

  @override
  String get readyJobAlertsMutedBody =>
      'Las alertas de trabajo están en silencio. Vuelve a activar su sonido para escuchar las solicitudes nuevas.';

  @override
  String get readyJobAlertsBlockedBody =>
      'Las alertas de trabajo están desactivadas. Actívalas o no sabrás si hay solicitudes nuevas.';

  @override
  String get readyFullScreenTitle => 'Solicitudes en un teléfono bloqueado';

  @override
  String get readyFullScreenBody =>
      'Permite las alertas de pantalla completa para que una solicitud nueva se abra incluso con tu teléfono bloqueado.';

  @override
  String get readyStronglyRecommended => 'Muy recomendado';

  @override
  String get dashBatteryRisk =>
      'El ahorro de batería puede cerrar la app mientras estás conectado, y podrías perderte trabajos.';

  @override
  String get dashBatteryFix => 'Corregir';

  @override
  String get declineOfferTitle => '¿Pasar de este trabajo?';

  @override
  String get declineOfferBody =>
      'Pásalo por ahora y puede volver en unos minutos si nadie lo toma. Recházalo y no lo volverás a ver.';

  @override
  String get declineOfferSkip => 'Pasar por ahora';

  @override
  String get declineOfferNever => 'Rechazar';

  @override
  String get errArriveFirst =>
      'Toca primero \"Llegué\" en la dirección, luego espera al cliente.';

  @override
  String errDoorstepWait(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Espera $count minutos más al cliente antes de desistir.',
      one: 'Espera 1 minuto más al cliente antes de desistir.',
    );
    return '$_temp0';
  }

  @override
  String get errOrderClosed => 'Este trabajo ya está terminado o cancelado.';

  @override
  String get errReturnNotAllowed =>
      'Solo se puede retomar un trabajo cuya entrega haya fallado.';

  @override
  String get errUnassignNotAllowed =>
      'Solo puedes devolver un trabajo antes de recogerlo.';

  @override
  String get errZoneRequired => 'Elige la zona en la que trabajas.';

  @override
  String get issueTicketTitle => 'Problema reportado';

  @override
  String get issueTicketBody =>
      'Soporte responderá en una solicitud de ayuda. Recibirás una notificación cuando lo haga.';

  @override
  String get issueTicketLater => 'Más tarde';

  @override
  String get issueTicketView => 'Ver solicitud';

  @override
  String get onbMoreOptions => 'Más opciones';

  @override
  String get inboxTitle => 'Notificaciones';

  @override
  String get inboxMarkAllRead => 'Marcar todo como leído';

  @override
  String get inboxEmpty =>
      'Los pagos, liquidaciones de efectivo, revisiones de documentos y respuestas de soporte aparecen aquí.';

  @override
  String inboxUnreadCount(int count) {
    return '$count nuevas';
  }

  @override
  String supportUnreadReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas',
      one: '1 respuesta',
    );
    return '$_temp0';
  }

  @override
  String get errJobChanged =>
      'Este trabajo cambió mientras tanto. Así está ahora.';

  @override
  String get loadErrorOfflineTitle => 'Sin conexión';

  @override
  String get loadErrorOfflineBody =>
      'Revisa tu conexión a internet e inténtalo de nuevo.';

  @override
  String get loadErrorFailedTitle => 'Algo salió mal';

  @override
  String get loadErrorFailedBody =>
      'No pudimos cargar esto. Inténtalo de nuevo en un momento.';

  @override
  String get loadErrorInlineTitle => 'No se pudo cargar';

  @override
  String get loadErrorInlineOfflineBody => 'Revisa tu conexión.';

  @override
  String get loadErrorInlineFailedBody => 'Inténtalo de nuevo.';

  @override
  String get loadErrorMore => 'No se pudo cargar más';

  @override
  String get loadErrorRetry => 'Reintentar';

  @override
  String get loadErrorTryAgain => 'Intentar de nuevo';
}
