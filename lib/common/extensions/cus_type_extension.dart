import '../enums/customer_type.dart';

extension CustomerTypeX on CustomerType {
  String get label {
    switch (this) {
      case CustomerType.regular:
        return 'Khách hàng thường';
      case CustomerType.vip:
        return 'Khách hàng VIP';
      case CustomerType.premium:
        return 'Khách hàng Premium';
      case CustomerType.diamond:
        return 'Khách hàng Diamond';
      case CustomerType.corporate:
        return 'Khách hàng doanh nghiệp';
      case CustomerType.newCustomer:
        return 'Khách hàng mới';
      case CustomerType.loyal:
        return 'Khách hàng thân thiết';
      case CustomerType.blocked:
        return 'Khách hàng bị khóa';
    }
  }

  String get value {
    switch (this) {
      case CustomerType.regular:
        return 'regular';
      case CustomerType.vip:
        return 'vip';
      case CustomerType.premium:
        return 'premium';
      case CustomerType.diamond:
        return 'diamond';
      case CustomerType.corporate:
        return 'corporate';
      case CustomerType.newCustomer:
        return 'new_customer';
      case CustomerType.loyal:
        return 'loyal';
      case CustomerType.blocked:
        return 'blocked';
    }
  }

  static CustomerType? fromValue(String? value) {
    switch (value) {
      case 'regular':
        return CustomerType.regular;
      case 'vip':
        return CustomerType.vip;
      case 'premium':
        return CustomerType.premium;
      case 'diamond':
        return CustomerType.diamond;
      case 'corporate':
        return CustomerType.corporate;
      case 'new_customer':
        return CustomerType.newCustomer;
      case 'loyal':
        return CustomerType.loyal;
      case 'blocked':
        return CustomerType.blocked;
      default:
        return null;
    }
  }
}