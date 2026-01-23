part of 'customer_bloc.dart';

@freezed
sealed class CustomerState with _$CustomerState {
  const factory CustomerState({
    @Default(false) bool isLoading,
    // Reference data
    @Default([]) List<SchoolEntity> schools,
    @Default([]) List<ProvinceEntity> provinces,
    @Default([]) List<WardEntity> wards,
    @Default([]) List<AreaEntity> areas,
    @Default([]) List<CustomerCategoryEntity> customerCategories,

    // Customers list (search / pagination)
    @Default([]) List<CustomerEntity> customers,
    String? searchQuery,

    // Selected / Detail customer
    CustomerEntity? detailCustomer,

    // Add / Update status
    bool? addCustomerSuccess,
    @Default(false) bool updateCustomerSuccess,
    int? idCustomer,

    // Check email/phone result
    EmailPhoneStatusEntity? emailPhoneStatus,

    // Failure message
    Failure? failure,
  }) = _CustomerState;
}
