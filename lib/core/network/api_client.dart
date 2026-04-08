class ApiClient {
  // Base URL
  static const String baseUrl = 'https://websmartcons.com/api';

  // Auth Endpoints
  static const String login = '/login/';
  static const String register = '/register/';
  static const String logout = '/logout';
  static const String resetPassword = '/reset-password';
  static const String verifyOtp = '/verify-otp';
  static const String refreshToken = '/token/refresh/';
  static const String profile = '/profile/';

  // Training & Nutrition
  static const String trainingHistory = '/training/history';
  static const String nutritionPlan = '/nutrition/plan';
  static const String trackMeals = '/nutrition/track-meals';

  // Experts
  static const String getExperts = '/experts';
  static String expertArticles(String expertId) =>
      '/experts/$expertId/articles';

  // Consultations
  static const String clientAppointments = '/appointment/client/';
  static const String expertAppointments = '/appointment/expert/';

  // Schedule
  static const String schedule = '/schedule/';
  static const String scheduleTimezone = '/schedule/timezone/';
  static const String scheduleExtraList = '/schedule/extra/list';
  static const String scheduleExtra = '/schedule/extra/';

  // Categories
  static const String categories = '/categories/';

  // Projects
  static const String createProject = '/projects/create/';
  static const String projectDetails = '/projects';
  static const String expertProjects = '/projects/expert';

  // Add other endpoints here as needed
}
