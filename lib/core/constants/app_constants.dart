class AppConstants {
  // Base URL
  static const String baseUrl = 'https://dummyjson.com';

  // Auth Endpoints
  static const String loginEndpoint = '/auth/login';

  // Products Endpoints
  static const String productsEndpoint = '/products';

  // Posts Endpoints
  static const String postsEndpoint = '/posts';

  // Pagination
  static const int pageLimit = 10;

  // Storage Keys
  static const String userKey = 'cached_user';
  static const String tokenKey = 'auth_token';
  static const String themeModeKey = 'theme_mode';
  static const String isLoggedInKey = 'is_logged_in';
}
