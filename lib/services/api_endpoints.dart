
class ApiEndpoints {
  static const String baseUrl =
      'https://visitorportal.xynosoft.com';

  static const String login =
      '/api/v1/reception/auth/login';

  static const String verifyOtp =
      '/api/v1/reception/auth/verify-otp';

  static const String receptionHome = '/api/v1/reception';


  static const String previousVisitors =
      '/api/v1/reception/previous-visitors';

  static String visitorVisits(int visitorId) =>
      '/api/v1/reception/previous-visitors/$visitorId/visits';

  static const String walkInPunchIn =
      '/api/v1/reception/walk-ins';


  static String checkOut(int visitId) =>
      '/api/v1/reception/visits/$visitId/check-out';

  static String watchlist(int visitId) =>
      '/api/v1/reception/visits/$visitId/watchlist';

  static const String getWatchlist =
      '/api/v1/reception/watchlist';

  static String deleteWatchlistEntry(dynamic entryId) =>
      '/api/v1/reception/watchlist/$entryId';
}
