class ApiUrls {
  ApiUrls._();

  // Authen
  static const String login = '/auth/login';
  static const String checkEmailPhone = '/auth/check-email-phone';
  static const String sendOtp = '/auth/resend-otp';
  static const String verifyOtp = '/auth/verification-otp';
  static const String signUp = '/staffs/register';
  static const String forgotPass = '/auth/update-password';
  static const String updateDeviceToken = '/auth/update-device-token';

  // Customer
  static const String addNewCustomer = '/customers/register';
  static const String updateProfileCustomer = '/customers/update-profile';
  static const String getAllCustomer = '/customers';
  static const String getDetailCustomer = '/customers';
  static const String searchCustomer = '/customers/search';
  static const String customerCategories = '/customer_categories';

  // Address
  static const String getAllProvinces = '/address/provinces';
  static const String getAllWards = '/address/wards/';

  // Check email và Sdt
  static const String checkEmailAndPhone = '/auth/check-email-phone';

  // Address
  static const String getAllSchool = '/schools';

  // Area
  static const String getAllArea = '/areas';

  // Home
  static const String sliders = '/sliders';
  static const String statistics = '/statistics';
  static const String productFeatured = '/products/featured';
  static const String posts = '/posts';
  static const String catalog = '/product_catalogs';
  static const String productByCatalog = '/products/by-catalog';
  static const String products = '/products';

  // Profile
  static const String detailUser = '/auth';
  static const String general = '/settings/general';
  static const String changePassword = '/auth/change-password';
  static const String updateUser = '/users/update';
  static const String supports = '/supports';

  // Notification
  static const String allNotifications = '/notifications';
  static const String readAllNoti = '/notifications/read-all';
  static const String readNoti = '/notifications/read';

  // Order
  static const String orders = '/orders';

  // Wallet
  static const String banks = '/banks';
  static const String balance = '/wallets/balance';
  static const String transactions = '/transactions';
  static const String withdraw = '/wallets/withdraw';
}
