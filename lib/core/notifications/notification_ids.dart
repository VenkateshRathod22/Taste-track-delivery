/// Local-notification ids, one namespace per kind so they never collide.
///
/// Android/iOS key a notification by its 32-bit id: posting an id that's
/// already showing replaces it, cancelling one removes it. Using the raw
/// order id (as tray notices once did) let order #21065 (0x5249) replace —
/// or cancel — the job ring. Every kind now lives in its own range:
///
/// | range                       | what                                  |
/// |-----------------------------|---------------------------------------|
/// | 0x5249                      | the in-app job ring ([ring])          |
/// | 0x5257                      | the online watchdog (native, Kotlin)  |
/// | 0x10000000 + job            | background offer alert ([offer])      |
/// | 0x20000000 + job            | job tray notices ([job])              |
/// | 0x30000000 + order          | customer chat ([chat])                |
/// | 0x40000000 + ticket         | support replies ([ticket])            |
/// | 0x50000000 + hash           | everything else ([other])             |
///
/// A job key is an order id, or a parcel as its negated id (RiderJob.id);
/// parcels get their own half of each job range.
abstract final class NotificationIds {
  /// The ringing notification for the offer on screen (JobRinger).
  static const ring = 0x5249; // "RI"

  /// Reserved for RiderWatchdog.kt's "you're still online" notice.
  static const watchdog = 0x5257; // "RW"

  static const _offerBase = 0x10000000;
  static const _jobBase = 0x20000000;
  static const _chatBase = 0x30000000;
  static const _ticketBase = 0x40000000;
  static const _otherBase = 0x50000000;

  /// Room for 2^27 ids per kind; parcels set bit 27 inside a job range.
  static const _span = 0x07FFFFFF;
  static const _parcelBit = 0x08000000;

  static int _jobKey(int base, int jobKey) =>
      base | (jobKey.abs() & _span) | (jobKey < 0 ? _parcelBit : 0);

  /// The full-screen, ringing offer for one job (posted in the background).
  static int offer(int jobKey) => _jobKey(_offerBase, jobKey);

  /// A tray notice about one job (new job while busy, assigned, …).
  static int job(int jobKey) => _jobKey(_jobBase, jobKey);

  static int chat(int orderId) => _chatBase | (orderId.abs() & _span);

  static int ticket(int ticketId) => _ticketBase | (ticketId.abs() & _span);

  /// Anything without a natural key ([seed]: e.g. the message's hash).
  static int other(int seed) => _otherBase | (seed & _span);

  /// Whether [id] is a background offer alert.
  static bool isOffer(int id) => id >= _offerBase && id < _jobBase;
}
