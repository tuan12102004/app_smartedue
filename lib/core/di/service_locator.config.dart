// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart'
    as _i705;
import 'package:app_smartedu_3220/common/blocs/permission/permission_bloc.dart'
    as _i561;
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart'
    as _i326;
import 'package:app_smartedu_3220/core/di/register_module.dart' as _i343;
import 'package:app_smartedu_3220/core/network/dio_client.dart' as _i568;
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart'
    as _i64;
import 'package:app_smartedu_3220/features/address/data/datasouce/province_and_ward_remote_datasource.dart'
    as _i377;
import 'package:app_smartedu_3220/features/address/data/reps_iml/province_and_ward_repository_iml.dart'
    as _i440;
import 'package:app_smartedu_3220/features/address/domain/reps/province_and_ward_repository.dart'
    as _i392;
import 'package:app_smartedu_3220/features/address/domain/usecase/get_all_province_usecase.dart'
    as _i420;
import 'package:app_smartedu_3220/features/address/domain/usecase/get_all_ward_usecase.dart'
    as _i157;
import 'package:app_smartedu_3220/features/area/data/datasouce/get_all_are_remote_datasource.dart'
    as _i476;
import 'package:app_smartedu_3220/features/area/data/reps_iml/get_all_area_%20repository_iml.dart'
    as _i338;
import 'package:app_smartedu_3220/features/area/domain/reps/get_all_area_repository.dart'
    as _i856;
import 'package:app_smartedu_3220/features/area/domain/usecase/get_all_area_usecase.dart'
    as _i366;
import 'package:app_smartedu_3220/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i785;
import 'package:app_smartedu_3220/features/auth/data/repos/auth_repository_impl.dart'
    as _i310;
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart'
    as _i120;
import 'package:app_smartedu_3220/features/auth/domain/usecase/login_usecase.dart'
    as _i291;
import 'package:app_smartedu_3220/features/auth/presentation/blocs/auth/auth_bloc.dart'
    as _i386;
import 'package:app_smartedu_3220/features/customer/data/datasource/customer_remote_datasource.dart'
    as _i630;
import 'package:app_smartedu_3220/features/customer/data/reps_iml/customer_repository_iml.dart'
    as _i1045;
import 'package:app_smartedu_3220/features/customer/domain/reps/customer_repository.dart'
    as _i83;
import 'package:app_smartedu_3220/features/customer/domain/usecase/add_new_customer_usecase.dart'
    as _i986;
import 'package:app_smartedu_3220/features/customer/domain/usecase/check_email_phone_usecase.dart'
    as _i545;
import 'package:app_smartedu_3220/features/customer/domain/usecase/get_detail_customer_usecase.dart'
    as _i452;
import 'package:app_smartedu_3220/features/customer/domain/usecase/search_and_get_all_customer_usecase.dart'
    as _i157;
import 'package:app_smartedu_3220/features/customer/domain/usecase/update_profile_customer_usecase.dart'
    as _i569;
import 'package:app_smartedu_3220/features/customer/presentation/bloc/customer_bloc.dart'
    as _i841;
import 'package:app_smartedu_3220/features/school/data/datasouce/get_all_school_remote_datasource.dart'
    as _i979;
import 'package:app_smartedu_3220/features/school/data/reps_iml/get_all_school_repository_iml.dart'
    as _i1072;
import 'package:app_smartedu_3220/features/school/domain/reps/get_all_school_repository.dart'
    as _i599;
import 'package:app_smartedu_3220/features/school/domain/usecase/get_all_school_usecase.dart'
    as _i234;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.factory<_i561.PermissionBloc>(() => _i561.PermissionBloc());
    gh.factory<_i326.SelectBloc<dynamic>>(() => _i326.SelectBloc<dynamic>());
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.factory<_i326.SelectBloc<bool>>(() => registerModule.selectBoolBloc);
    gh.factory<_i326.SelectBloc<DateTime>>(() => registerModule.selectDateBloc);
    gh.factory<_i326.SelectBloc<int>>(() => registerModule.selectIntBloc);
    gh.factory<_i326.SelectBloc<Set<int>>>(() => registerModule.selectSetBloc);
    gh.factory<_i326.SelectBloc<String>>(() => registerModule.selectStringBloc);
    gh.lazySingleton<_i705.DialogObserverBloc>(
      () => _i705.DialogObserverBloc(),
    );
    gh.lazySingleton<_i568.DioClient>(() => registerModule.dioClient);
    gh.lazySingleton<_i64.SharedPrefsService>(
      () => registerModule.sharedPrefsService(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i785.AuthRemoteDatasource>(
      () => _i785.AuthRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.lazySingleton<_i476.GetAllAreRemoteDatasource>(
      () =>
          _i476.GetAllAreRemoteDatasourceIml(dioClient: gh<_i568.DioClient>()),
    );
    gh.lazySingleton<_i979.GetAllSchoolRemoteDatasource>(
      () => _i979.GetAllSchoolRemoteDatasourceIml(
        dioClient: gh<_i568.DioClient>(),
      ),
    );
    gh.lazySingleton<_i377.ProvinceAndWardRemoteDatasource>(
      () => _i377.ProvinceAndWardRemoteDatasourceIml(
        dioClient: gh<_i568.DioClient>(),
      ),
    );
    gh.lazySingleton<_i630.CustomerRemoteDatasource>(
      () => _i630.CustomerRemoteDatasourceIml(dioClient: gh<_i568.DioClient>()),
    );
    gh.lazySingleton<_i599.GetAllSchoolRepository>(
      () => _i1072.GetAllSchoolRepositoryIml(
        getAllSchoolRemoteDatasource: gh<_i979.GetAllSchoolRemoteDatasource>(),
      ),
    );
    gh.factory<_i120.AuthRepository>(
      () => _i310.AuthRepositoryImpl(
        authRemoteDatasource: gh<_i785.AuthRemoteDatasource>(),
      ),
    );
    gh.factory<_i291.LoginUsecase>(
      () => _i291.LoginUsecase(authRepository: gh<_i120.AuthRepository>()),
    );
    gh.lazySingleton<_i856.GetAllAreaRepository>(
      () => _i338.GetAllAreaRepositoryIml(
        getAllAreRemoteDatasource: gh<_i476.GetAllAreRemoteDatasource>(),
      ),
    );
    gh.lazySingleton<_i392.ProvinceAndWardRepository>(
      () => _i440.ProvinceAndWardRepositoryIml(
        provinceAndWardRemoteDatasource:
            gh<_i377.ProvinceAndWardRemoteDatasource>(),
      ),
    );
    gh.lazySingleton<_i234.GetAllSchoolUsecase>(
      () => _i234.GetAllSchoolUsecase(
        getAllSchoolRepository: gh<_i599.GetAllSchoolRepository>(),
      ),
    );
    gh.lazySingleton<_i420.GetAllProvinceUsecase>(
      () => _i420.GetAllProvinceUsecase(
        provinceAndWardRepository: gh<_i392.ProvinceAndWardRepository>(),
      ),
    );
    gh.lazySingleton<_i157.GetAllWardUsecase>(
      () => _i157.GetAllWardUsecase(
        provinceAndWardRepository: gh<_i392.ProvinceAndWardRepository>(),
      ),
    );
    gh.lazySingleton<_i83.CustomerRepository>(
      () => _i1045.CustomerRepositoryIml(
        customerRemoteDatasource: gh<_i630.CustomerRemoteDatasource>(),
      ),
    );
    gh.factory<_i386.AuthBloc>(
      () => _i386.AuthBloc(loginUsecase: gh<_i291.LoginUsecase>()),
    );
    gh.factory<_i545.CheckEmailPhoneUseCase>(
      () => _i545.CheckEmailPhoneUseCase(gh<_i83.CustomerRepository>()),
    );
    gh.lazySingleton<_i366.GetAllAreaUsecase>(
      () => _i366.GetAllAreaUsecase(
        getAllAreaRepository: gh<_i856.GetAllAreaRepository>(),
      ),
    );
    gh.factory<_i986.AddNewCustomerUsecase>(
      () => _i986.AddNewCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i452.GetDetailCustomerUsecase>(
      () => _i452.GetDetailCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i157.SearchAndGetAllCustomerUsecase>(
      () => _i157.SearchAndGetAllCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i569.UpdateProfileCustomerUsecase>(
      () => _i569.UpdateProfileCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i841.CustomerBloc>(
      () => _i841.CustomerBloc(
        getAllSchoolUsecase: gh<_i234.GetAllSchoolUsecase>(),
        getAllWardUsecase: gh<_i157.GetAllWardUsecase>(),
        getAllProvinceUsecase: gh<_i420.GetAllProvinceUsecase>(),
        addNewCustomerUsecase: gh<_i986.AddNewCustomerUsecase>(),
        getAllAreaUsecase: gh<_i366.GetAllAreaUsecase>(),
        getDetailCustomerUsecase: gh<_i452.GetDetailCustomerUsecase>(),
        updateProfileCustomerUsecase: gh<_i569.UpdateProfileCustomerUsecase>(),
        checkEmailPhoneUseCase: gh<_i545.CheckEmailPhoneUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i343.RegisterModule {}
