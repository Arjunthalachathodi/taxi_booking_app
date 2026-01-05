class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://api.carrental.com/v1';

  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  static const String userProfile = '/user/profile';
  static const String updateProfile = '/user/update';
  static const String uploadProfileImage = '/user/upload-image';

  static const String cars = '/cars';
  static const String carDetails = '/cars/{id}';
  static const String carsByCategory = '/cars/category/{category}';
  static const String popularCars = '/cars/popular';
  static const String searchCars = '/cars/search';
  static const String filterCars = '/cars/filter';

  static const String bookings = '/bookings';
  static const String createBooking = '/bookings/create';
  static const String bookingDetails = '/bookings/{id}';
  static const String cancelBooking = '/bookings/{id}/cancel';
  static const String userBookings = '/bookings/user/{userId}';
  static const String updateBooking = '/bookings/{id}/update';

  static const String initiatePayment = '/payment/initiate';
  static const String verifyPayment = '/payment/verify';
  static const String paymentHistory = '/payment/history';

  static const String favorites = '/favorites';
  static const String addFavorite = '/favorites/add';
  static const String removeFavorite = '/favorites/remove/{carId}';

  static const String reviews = '/reviews/car/{carId}';
  static const String addReview = '/reviews/add';
  static const String updateReview = '/reviews/{id}/update';
  static const String deleteReview = '/reviews/{id}/delete';

  static const String locations = '/locations';
  static const String nearbyLocations = '/locations/nearby';

  static const String notifications = '/notifications';
  static const String markAsRead = '/notifications/{id}/read';

  static String replacePathParams(
      String endpoint, Map<String, dynamic> params) {
    String result = endpoint;
    params.forEach((key, value) {
      result = result.replaceAll('{$key}', value.toString());
    });
    return result;
  }

  static String buildUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }
}
