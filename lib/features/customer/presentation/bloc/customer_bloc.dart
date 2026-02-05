import 'dart:io';
import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/province_entity.dart';
import 'package:app_smartedu_3220/features/address/domain/etities/ward_entity.dart';
import 'package:app_smartedu_3220/features/address/domain/usecase/get_all_province_usecase.dart';
import 'package:app_smartedu_3220/features/address/domain/usecase/get_all_ward_usecase.dart';
import 'package:app_smartedu_3220/features/area/domain/etities/area_entity.dart';
import 'package:app_smartedu_3220/features/area/domain/usecase/get_all_area_usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_category_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/add_new_customer_usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/get_customer_categories_usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/get_detail_customer_usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/search_customer_usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/update_profile_customer_usecase.dart';
import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart';
import 'package:app_smartedu_3220/features/school/domain/usecase/get_all_school_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/server_exception.dart';
import '../../domain/entites/email_phone_status_entity.dart';
import '../../domain/usecase/check_email_phone_usecase.dart';

part 'customer_event.dart';

part 'customer_state.dart';

part 'customer_bloc.freezed.dart';

@injectable
class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final GetAllSchoolUsecase getAllSchoolUsecase;
  final GetAllWardUsecase getAllWardUsecase;
  final GetAllProvinceUsecase getAllProvinceUsecase;
  final GetAllAreaUsecase getAllAreaUsecase;
  final AddNewCustomerUsecase addNewCustomerUsecase;
  final GetDetailCustomerUsecase getDetailCustomerUsecase;
  final UpdateProfileCustomerUsecase updateProfileCustomerUsecase;
  final CheckEmailPhoneUseCase checkEmailPhoneUseCase;
  final SearchCustomerUsecase searchCustomerUsecase;
  final GetCustomerCategoriesUsecase getCustomerCategoriesUsecase;

  CustomerBloc({
    required this.getAllSchoolUsecase,
    required this.getAllWardUsecase,
    required this.getAllProvinceUsecase,
    required this.addNewCustomerUsecase,
    required this.getAllAreaUsecase,
    required this.getDetailCustomerUsecase,
    required this.updateProfileCustomerUsecase,
    required this.checkEmailPhoneUseCase,
    required this.searchCustomerUsecase,
    required this.getCustomerCategoriesUsecase,
  }) : super(const CustomerState()) {
    on<FetchSchools>(_onFetchSchools);
    on<FetchProvinces>(_onFetchProvinces);
    on<FetchWards>(_onFetchWards);
    on<FetchAreas>(_onFetchAreas);
    on<FetchCustomerCategories>(_onFetchCustomerCategories);
    on<AddNewCustomer>(_onAddNewCustomer);
    on<GetDetailCustomer>(_onGetDetailCustomer);
    on<UpdateProfileCustomer>(_onUpdateProfileCustomer);
    on<ResetSearch>(_onResetSearch);
    on<CheckEmailPhone>(_onCheckEmailPhone);
    on<SearchCustomerByPhone>(_onSearchCustomerByPhone);
    on<ResetEmailPhoneStatus>((event, emit) {
      emit(state.copyWith(emailPhoneStatus: null));
    });
    on<ResetCustomerDetail>((event, emit) {
      emit(state.copyWith(detailCustomer: null));
    });
  }
  void _onFetchSchools(FetchSchools event, Emitter<CustomerState> emit) async {
    try {
      final result = await getAllSchoolUsecase.call(
        PaginatorParam(limit: event.limit, page: event.page),
      );
      result.fold(
        (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
        (schools) => emit(state.copyWith(schools: schools, isLoading: false)),
      );
    } catch (e) {
      print('❌❌❌ $e');
    }
  }

  void _onFetchProvinces(
    FetchProvinces event,
    Emitter<CustomerState> emit,
  ) async {
    try {
      final result = await getAllProvinceUsecase.call(NoParam());
      result.fold(
        (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
        (provinces) =>
            emit(state.copyWith(provinces: provinces, isLoading: false)),
      );
    } catch (e) {
      print('❌❌❌ $e');
    }
  }

  void _onFetchWards(FetchWards event, Emitter<CustomerState> emit) async {
    try {
      final result = await getAllWardUsecase.call(
        GetAllWardParam(provinceId: event.provinceId),
      );
      result.fold(
        (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
        (wards) => emit(state.copyWith(wards: wards, isLoading: false)),
      );
    } catch (e) {
      print('❌❌❌ $e');
    }
  }

  void _onFetchAreas(FetchAreas event, Emitter<CustomerState> emit) async {
    try {
      final result = await getAllAreaUsecase.call(
        PaginatorParam(limit: event.limit, page: event.page),
      );
      result.fold(
        (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
        (areas) => emit(state.copyWith(areas: areas, isLoading: false)),
      );
    } catch (e) {
      print('❌❌❌ $e');
    }
  }

  void _onFetchCustomerCategories(
    FetchCustomerCategories event,
    Emitter<CustomerState> emit,
  ) async {
    try {
      final result = await getCustomerCategoriesUsecase.call(NoParam());
      result.fold(
        (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
        (customerCategories) => emit(
          state.copyWith(
            customerCategories: customerCategories,
            isLoading: false,
          ),
        ),
      );
    } catch (e) {
      print('❌❌❌ $e');
    }
  }

  void _onAddNewCustomer(
    AddNewCustomer event,
    Emitter<CustomerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, failure: null));
    try {
      final result = await addNewCustomerUsecase.call(
        AddNewCustomerParam(
          fullname: event.fullname,
          // birthday: event.birthday,
          unitCode: event.unitCode,
          // gender: event.gender,
          phone: event.phone,
          email: event.email,
          customerCategories: event.customerCategories,
          wardId: event.wardId,
          schoolId: event.schoolId,
          provinceId: event.provinceId,
          areaId: event.areaId,
          position: event.position,
          notes: event.notes,
          customerRequirements: event.customerRequirements,
          avatar: event.avatar,
        ),
      );
      result.fold(
        (failure) {
          emit(
            state.copyWith(
              isLoading: false,
              addCustomerSuccess: false,
              updateCustomerSuccess: false,
            ),
          );
        },
        (success) {
          emit(
            state.copyWith(
              isLoading: false, // loading tắt
              addCustomerSuccess: success != 0,
              idCustomer: success, // trigger listener
              updateCustomerSuccess: false, // trigger listener
            ),
          );
        },
      );
    } catch (e) {
      if (e is ServerException) {
        emit(
          state.copyWith(
            failure: Failure(err: e.err),
            isLoading: false,
            addCustomerSuccess: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            failure: Failure(err: e.toString()),
            isLoading: false,
            addCustomerSuccess: false,
          ),
        );
      }
    }
  }

  void _onUpdateProfileCustomer(
    UpdateProfileCustomer event,
    Emitter<CustomerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await updateProfileCustomerUsecase.call(
      UpdateProfileCustomerParams(
        id: event.id,
        fullname: event.fullname,
        birthday: event.birthday,
        gender: event.gender,
        phone: event.phone,
        email: event.email,
        schoolId: event.schoolId,
        customerCategories: event.customerCategories,
        wardId: event.wardId,
        provinceId: event.provinceId,
        areaId: event.areaId,
        position: event.position,
        unitCode: event.unitCode,
        customerTypeChange: event.customerTypeChange,
        notes: event.notes,
        customerRequirements: event.customerRequirements,
        avatar: event.avatar,
      ),
    );
    try {
      result.fold(
        (failure) {
          emit(
            state.copyWith(
              isLoading: false,
              addCustomerSuccess: false,
              updateCustomerSuccess: false,
            ),
          );
        },
        (success) {
          emit(
            state.copyWith(
              isLoading: false, // loading tắt
              addCustomerSuccess: false, // trigger listener
              updateCustomerSuccess: true, // trigger listener
            ),
          );
        },
      );
    } catch (e) {
      if (e is ServerException) {
        emit(
          state.copyWith(
            failure: Failure(err: e.err),
            isLoading: false,
            updateCustomerSuccess: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            failure: Failure(err: e.toString()),
            isLoading: false,
            updateCustomerSuccess: false,
          ),
        );
      }
    }
  }

  void _onGetDetailCustomer(
    GetDetailCustomer event,
    Emitter<CustomerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final result = await getDetailCustomerUsecase.call(event.id);
      result.fold(
        (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
        (detailCustomer) => emit(
          state.copyWith(detailCustomer: detailCustomer, isLoading: false),
        ),
      );
    } catch (e) {
      print('❌❌❌ $e');
    }
  }

  void _onResetSearch(ResetSearch event, Emitter<CustomerState> emit) async {
    emit(state.copyWith(searchQuery: ''));
  }

  void _onCheckEmailPhone(
    CheckEmailPhone event,
    Emitter<CustomerState> emit,
  ) async {
    emit(state.copyWith(updateCustomerSuccess: false));
    final result = await checkEmailPhoneUseCase.call(
      CheckEmailPhoneParams(
        email: event.email,
        phone: event.phone?.replaceAll(" ", ""),
        type: event.type,
      ),
    );

    result.fold(
      (failure) {
        emit(state.copyWith(failure: failure));
      },
      (emailPhoneStatus) {
        emit(state.copyWith(emailPhoneStatus: emailPhoneStatus));
      },
    );
  }

  void _onSearchCustomerByPhone(
    SearchCustomerByPhone event,
    Emitter<CustomerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, detailCustomer: null));

    final result = await searchCustomerUsecase.call(event.phone);
    result.fold(
      (failure) => emit(state.copyWith(failure: failure, isLoading: false)),
      (detailCustomer) => emit(
        state.copyWith(detailCustomer: detailCustomer, isLoading: false),
      ),
    );
  }
}
