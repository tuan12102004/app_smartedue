part of 'customer_bloc.dart';

@freezed
class CustomerEvent with _$CustomerEvent {
  const factory CustomerEvent.fetchSchools({
    required int limit,
    required int page,
  }) = FetchSchools;
  const factory CustomerEvent.fetchProvinces() = FetchProvinces;
  const factory CustomerEvent.fetchWards({required int provinceId}) =
      FetchWards;
  const factory CustomerEvent.fetchAreas({
    required int limit,
    required int page,
  }) = FetchAreas;
  const factory CustomerEvent.fetchCustomerCategories() =
      FetchCustomerCategories;
  // Thêm khách hàng mới
  const factory CustomerEvent.addNewCustomer({
    required String fullname,
    // required String birthday,
    // required int gender,
    required String phone,
    required String email,
    required List<int> customerCategories,
    required String unitCode,
    required int wardId,
    required int provinceId,
    required int areaId,
    required int schoolId,
    required String position,
    required String notes,
    required String customerRequirements,
    required File? avatar,
  }) = AddNewCustomer;

  // Cập nhật khách hàng
  const factory CustomerEvent.updateProfileCustomer({
    required int id,
    required String fullname,
    required String birthday,
    required int gender,
    required String phone,
    required String email,
    required String customerTypeChange,
    required List<int> customerCategories,
    required int wardId,
    required int provinceId,
    required int schoolId,
    required int areaId,
    required String position,
    required String unitCode,
    required String notes,
    required String customerRequirements,
    File? avatar,
    String? oldAvatar,
  }) = UpdateProfileCustomer;
  // Lấy chi tiết khách hàng
  const factory CustomerEvent.getDetailCustomer({required int id}) =
      GetDetailCustomer;

  // Reset search
  const factory CustomerEvent.resetSearch() = ResetSearch;
  const factory CustomerEvent.checkEmailPhone({
    required String? email,
    required String? phone,
    required String type,
  }) = CheckEmailPhone;

  const factory CustomerEvent.resetEmailPhoneStatus() = ResetEmailPhoneStatus;

  const factory CustomerEvent.searchCustomerByPhone({required String phone}) =
      SearchCustomerByPhone;

  const factory CustomerEvent.resetCustomerDetail() = ResetCustomerDetail;
}
