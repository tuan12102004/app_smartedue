class ApiUrls {
  ApiUrls._();

  // Authen
  static const String login = '/auth/login';
  // static const String sendOtp = '/auth/resend-otp';
  // static const String verifyOtp = '/auth/verification-otp';
  // static const String signUp = '/users/register';
  // static const String forgotPass = '/auth/update-password';

  // Customer
  static const String addNewCustomer = '/customers/register';
  static const String updateProfileCustomer = '/customers/update-profile';
  static const String getAllCustomer = '/customers';
  static const String getDetailCustomer = '/customers';

  // Address
  static const String getAllProvinces = '/address/provinces';
  static const String getAllWards = '/address/wards/';

  // Check email và Sdt
  static const String checkEmailAndPhone = '/auth/check-email-phone';

  // Address
  static const String getAllSchool = '/schools';


  // Area
  static const String getAllArea = '/areas';
}
