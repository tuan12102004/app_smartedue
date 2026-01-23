// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app_smartedu_3220/common/blocs/count_down/count_down_bloc.dart'
    as _i802;
import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart'
    as _i705;
import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart'
    as _i602;
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart'
    as _i326;
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart'
    as _i339;
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart'
    as _i582;
import 'package:app_smartedu_3220/core/di/register_module.dart' as _i343;
import 'package:app_smartedu_3220/core/network/dio_client.dart' as _i568;
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart'
    as _i64;
import 'package:app_smartedu_3220/core/usecase/usecase.dart' as _i944;
import 'package:app_smartedu_3220/features/account/data/datasources/general_remote_datasource.dart'
    as _i617;
import 'package:app_smartedu_3220/features/account/data/datasources/profile_remote_datasource.dart'
    as _i862;
import 'package:app_smartedu_3220/features/account/data/repos/general_repository_impl.dart'
    as _i955;
import 'package:app_smartedu_3220/features/account/data/repos/profile_repository_impl.dart'
    as _i1058;
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart'
    as _i426;
import 'package:app_smartedu_3220/features/account/domain/repos/general_repository.dart'
    as _i653;
import 'package:app_smartedu_3220/features/account/domain/repos/profile_repository.dart'
    as _i973;
import 'package:app_smartedu_3220/features/account/domain/usecases/change_password_usecase.dart'
    as _i1019;
import 'package:app_smartedu_3220/features/account/domain/usecases/get_detail_user_usecase.dart'
    as _i585;
import 'package:app_smartedu_3220/features/account/domain/usecases/get_setting_general_usecase.dart'
    as _i581;
import 'package:app_smartedu_3220/features/account/domain/usecases/get_support_detail_usecase.dart'
    as _i222;
import 'package:app_smartedu_3220/features/account/domain/usecases/get_supports_usecase.dart'
    as _i991;
import 'package:app_smartedu_3220/features/account/domain/usecases/update_user_usecase.dart'
    as _i700;
import 'package:app_smartedu_3220/features/account/presentation/blocs/general/general_bloc.dart'
    as _i430;
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart'
    as _i848;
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
import 'package:app_smartedu_3220/features/auth/domain/usecase/check_email_phone_exist_usecase.dart'
    as _i64;
import 'package:app_smartedu_3220/features/auth/domain/usecase/forgot_pass_usecase.dart'
    as _i771;
import 'package:app_smartedu_3220/features/auth/domain/usecase/login_usecase.dart'
    as _i291;
import 'package:app_smartedu_3220/features/auth/domain/usecase/send_otp_usecase.dart'
    as _i390;
import 'package:app_smartedu_3220/features/auth/domain/usecase/sign_up_usecase.dart'
    as _i853;
import 'package:app_smartedu_3220/features/auth/domain/usecase/update_device_token_usecase.dart'
    as _i564;
import 'package:app_smartedu_3220/features/auth/domain/usecase/verify_otp_usecase.dart'
    as _i1067;
import 'package:app_smartedu_3220/features/auth/presentation/blocs/auth/auth_bloc.dart'
    as _i386;
import 'package:app_smartedu_3220/features/auth/presentation/blocs/otp/otp_bloc.dart'
    as _i966;
import 'package:app_smartedu_3220/features/customer/data/datasource/customer_remote_datasource.dart'
    as _i630;
import 'package:app_smartedu_3220/features/customer/data/reps_iml/customer_repository_iml.dart'
    as _i1045;
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart'
    as _i753;
import 'package:app_smartedu_3220/features/customer/domain/reps/customer_repository.dart'
    as _i83;
import 'package:app_smartedu_3220/features/customer/domain/usecase/add_new_customer_usecase.dart'
    as _i986;
import 'package:app_smartedu_3220/features/customer/domain/usecase/check_email_phone_usecase.dart'
    as _i545;
import 'package:app_smartedu_3220/features/customer/domain/usecase/get_customer_categories_usecase.dart'
    as _i342;
import 'package:app_smartedu_3220/features/customer/domain/usecase/get_detail_customer_usecase.dart'
    as _i452;
import 'package:app_smartedu_3220/features/customer/domain/usecase/search_and_get_all_customer_usecase.dart'
    as _i157;
import 'package:app_smartedu_3220/features/customer/domain/usecase/search_customer_usecase.dart'
    as _i560;
import 'package:app_smartedu_3220/features/customer/domain/usecase/update_profile_customer_usecase.dart'
    as _i569;
import 'package:app_smartedu_3220/features/customer/presentation/bloc/customer_bloc.dart'
    as _i841;
import 'package:app_smartedu_3220/features/home/data/datasources/home_remote_datasource.dart'
    as _i545;
import 'package:app_smartedu_3220/features/home/data/repos/home_repository_impl.dart'
    as _i203;
import 'package:app_smartedu_3220/features/home/domain/repos/home_repository.dart'
    as _i240;
import 'package:app_smartedu_3220/features/home/domain/usecases/get_product_featured_usecase.dart'
    as _i547;
import 'package:app_smartedu_3220/features/home/domain/usecases/get_sliders_usecase.dart'
    as _i842;
import 'package:app_smartedu_3220/features/home/domain/usecases/get_statistic_usecase.dart'
    as _i236;
import 'package:app_smartedu_3220/features/home/presentation/blocs/home/home_bloc.dart'
    as _i186;
import 'package:app_smartedu_3220/features/notification/data/datasource/noti_remote_datasource.dart'
    as _i307;
import 'package:app_smartedu_3220/features/notification/data/repo/noti_repository_impl.dart'
    as _i119;
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart'
    as _i521;
import 'package:app_smartedu_3220/features/notification/domain/repo/noti_repository.dart'
    as _i380;
import 'package:app_smartedu_3220/features/notification/domain/usecase/delete_noti_usecase.dart'
    as _i410;
import 'package:app_smartedu_3220/features/notification/domain/usecase/get_all_noti_usecase.dart'
    as _i65;
import 'package:app_smartedu_3220/features/notification/domain/usecase/get_detail_noti_usecase.dart'
    as _i815;
import 'package:app_smartedu_3220/features/notification/domain/usecase/read_all_noti_usecase.dart'
    as _i70;
import 'package:app_smartedu_3220/features/notification/domain/usecase/read_noti_usecase.dart'
    as _i1062;
import 'package:app_smartedu_3220/features/notification/presentation/blocs/noti/noti_bloc.dart'
    as _i737;
import 'package:app_smartedu_3220/features/order/data/datasource/order_remote_datasource.dart'
    as _i971;
import 'package:app_smartedu_3220/features/order/data/repo/order_repository_impl.dart'
    as _i205;
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart'
    as _i339;
import 'package:app_smartedu_3220/features/order/domain/repo/order_repository.dart'
    as _i797;
import 'package:app_smartedu_3220/features/order/domain/usecase/add_new_order_usecase.dart'
    as _i989;
import 'package:app_smartedu_3220/features/order/domain/usecase/get_order_detail_usecase.dart'
    as _i1012;
import 'package:app_smartedu_3220/features/order/domain/usecase/get_order_list_usecase.dart'
    as _i27;
import 'package:app_smartedu_3220/features/order/presentation/bloc/cart/cart_bloc.dart'
    as _i198;
import 'package:app_smartedu_3220/features/order/presentation/bloc/order/order_bloc.dart'
    as _i1034;
import 'package:app_smartedu_3220/features/post/data/datasource/post_remote_datasource.dart'
    as _i646;
import 'package:app_smartedu_3220/features/post/data/repo/post_repository_impl.dart'
    as _i106;
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart'
    as _i74;
import 'package:app_smartedu_3220/features/post/domain/repo/post_repository.dart'
    as _i1068;
import 'package:app_smartedu_3220/features/post/domain/usecase/get_detail_post_usecase.dart'
    as _i312;
import 'package:app_smartedu_3220/features/post/domain/usecase/get_posts_usecase.dart'
    as _i398;
import 'package:app_smartedu_3220/features/post/presentation/bloc/post/post_bloc.dart'
    as _i457;
import 'package:app_smartedu_3220/features/product/data/datasource/product_remote_datasource.dart'
    as _i102;
import 'package:app_smartedu_3220/features/product/data/repo/product_repository_impl.dart'
    as _i103;
import 'package:app_smartedu_3220/features/product/domain/repo/product_repository.dart'
    as _i691;
import 'package:app_smartedu_3220/features/product/domain/usecase/get_all_catalog_usecase.dart'
    as _i93;
import 'package:app_smartedu_3220/features/product/domain/usecase/get_product_by_catalog_usecase.dart'
    as _i325;
import 'package:app_smartedu_3220/features/product/domain/usecase/get_product_detail_usecase.dart'
    as _i1059;
import 'package:app_smartedu_3220/features/product/presentation/bloc/product/product_bloc.dart'
    as _i432;
import 'package:app_smartedu_3220/features/school/data/datasouce/get_all_school_remote_datasource.dart'
    as _i979;
import 'package:app_smartedu_3220/features/school/data/reps_iml/get_all_school_repository_iml.dart'
    as _i1072;
import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart'
    as _i947;
import 'package:app_smartedu_3220/features/school/domain/reps/get_all_school_repository.dart'
    as _i599;
import 'package:app_smartedu_3220/features/school/domain/usecase/get_all_school_usecase.dart'
    as _i234;
import 'package:app_smartedu_3220/features/wallet/data/datasource/wallet_remote_datasource.dart'
    as _i785;
import 'package:app_smartedu_3220/features/wallet/data/repo/wallet_repository_impl.dart'
    as _i722;
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart'
    as _i670;
import 'package:app_smartedu_3220/features/wallet/domain/repo/wallet_repository.dart'
    as _i123;
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_all_banks_usecase.dart'
    as _i343;
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_balance_usecase.dart'
    as _i588;
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_list_transactions_usecase.dart'
    as _i803;
import 'package:app_smartedu_3220/features/wallet/domain/usecase/request_withdraw_usecase.dart'
    as _i813;
import 'package:app_smartedu_3220/features/wallet/presentation/bloc/wallet/wallet_bloc.dart'
    as _i944;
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
    gh.factory<_i802.CountDownBloc>(() => _i802.CountDownBloc());
    gh.factory<_i326.SelectBloc<dynamic>>(() => _i326.SelectBloc<dynamic>());
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.factory<_i326.SelectBloc<bool>>(() => registerModule.selectBoolBloc);
    gh.factory<_i326.SelectBloc<DateTime>>(() => registerModule.selectDateBloc);
    gh.factory<_i326.SelectBloc<int>>(() => registerModule.selectIntBloc);
    gh.factory<_i326.SelectBloc<Set<String>>>(
      () => registerModule.selectSetBloc,
    );
    gh.factory<_i326.SelectBloc<String>>(() => registerModule.selectStringBloc);
    gh.factory<_i602.PaginatorBloc<_i339.CatalogEntity, _i944.NoParam>>(
      () => registerModule.catalogBloc,
    );
    gh.factory<_i602.PaginatorBloc<_i521.NotiEntity, _i944.NoParam>>(
      () => registerModule.notiPagiBloc,
    );
    gh.factory<_i602.PaginatorBloc<_i426.SupportEntity, String>>(
      () => registerModule.supportPagiBloc,
    );
    gh.factory<_i602.PaginatorBloc<_i74.PostEntity, String>>(
      () => registerModule.postPagiBloc,
    );
    gh.factory<
      _i602.PaginatorBloc<_i582.ProductEntity, _i325.GetProductByCatalogParam>
    >(() => registerModule.productBloc);
    gh.factory<_i602.PaginatorBloc<_i339.OrderEntity, _i27.GetOrderListParam>>(
      () => registerModule.orderBloc,
    );
    gh.factory<
      _i602.PaginatorBloc<
        _i670.TransactionEntity,
        _i803.GetListTransactionsParams
      >
    >(() => registerModule.transactionBloc);
    gh.factory<_i602.PaginatorBloc<_i947.SchoolEntity, _i944.NoParam>>(
      () => registerModule.schoolBloc,
    );
    gh.factory<
      _i602.PaginatorBloc<
        _i753.CustomerEntity,
        _i157.SearchAndGetAllCustomerParams
      >
    >(() => registerModule.customerBloc);
    gh.lazySingleton<_i705.DialogObserverBloc>(
      () => _i705.DialogObserverBloc(),
    );
    gh.lazySingleton<_i568.DioClient>(() => registerModule.dioClient);
    gh.lazySingleton<_i198.CartBloc>(() => _i198.CartBloc());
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
    gh.factory<_i785.WalletRemoteDatasource>(
      () => _i785.WalletRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.lazySingleton<_i979.GetAllSchoolRemoteDatasource>(
      () => _i979.GetAllSchoolRemoteDatasourceIml(
        dioClient: gh<_i568.DioClient>(),
      ),
    );
    gh.factory<_i307.NotiRemoteDatasource>(
      () => _i307.NotiRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.lazySingleton<_i377.ProvinceAndWardRemoteDatasource>(
      () => _i377.ProvinceAndWardRemoteDatasourceIml(
        dioClient: gh<_i568.DioClient>(),
      ),
    );
    gh.factory<_i971.OrderRemoteDatasource>(
      () => _i971.OrderRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.factory<_i545.HomeRemoteDatasource>(
      () => _i545.HomeRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.factory<_i380.NotiRepository>(
      () => _i119.NotiRepositoryImpl(
        notiRemoteDatasource: gh<_i307.NotiRemoteDatasource>(),
      ),
    );
    gh.factory<_i630.CustomerRemoteDatasource>(
      () => _i630.CustomerRemoteDatasourceIml(dioClient: gh<_i568.DioClient>()),
    );
    gh.lazySingleton<_i599.GetAllSchoolRepository>(
      () => _i1072.GetAllSchoolRepositoryIml(
        getAllSchoolRemoteDatasource: gh<_i979.GetAllSchoolRemoteDatasource>(),
      ),
    );
    gh.factory<_i646.PostRemoteDatasource>(
      () => _i646.PostRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.factory<_i617.GeneralRemoteDatasource>(
      () => _i617.GeneralRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.factory<_i797.OrderRepository>(
      () => _i205.OrderRepositoryImpl(
        orderRemoteDatasource: gh<_i971.OrderRemoteDatasource>(),
      ),
    );
    gh.factory<_i102.ProductRemoteDatasource>(
      () => _i102.ProductRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.factory<_i120.AuthRepository>(
      () => _i310.AuthRepositoryImpl(
        authRemoteDatasource: gh<_i785.AuthRemoteDatasource>(),
      ),
    );
    gh.factory<_i64.CheckEmailPhoneExistUsecase>(
      () => _i64.CheckEmailPhoneExistUsecase(
        authRepository: gh<_i120.AuthRepository>(),
      ),
    );
    gh.factory<_i771.ForgotPassUsecase>(
      () => _i771.ForgotPassUsecase(authRepository: gh<_i120.AuthRepository>()),
    );
    gh.factory<_i291.LoginUsecase>(
      () => _i291.LoginUsecase(authRepository: gh<_i120.AuthRepository>()),
    );
    gh.factory<_i390.SendOtpUsecase>(
      () => _i390.SendOtpUsecase(authRepository: gh<_i120.AuthRepository>()),
    );
    gh.factory<_i853.SignUpUsecase>(
      () => _i853.SignUpUsecase(authRepository: gh<_i120.AuthRepository>()),
    );
    gh.factory<_i564.UpdateDeviceTokenUsecase>(
      () => _i564.UpdateDeviceTokenUsecase(
        authRepository: gh<_i120.AuthRepository>(),
      ),
    );
    gh.factory<_i1067.VerifyOtpUsecase>(
      () => _i1067.VerifyOtpUsecase(authRepository: gh<_i120.AuthRepository>()),
    );
    gh.factory<_i862.ProfileRemoteDatasource>(
      () => _i862.ProfileRemoteDatasourceImpl(dioClient: gh<_i568.DioClient>()),
    );
    gh.factory<_i1068.PostRepository>(
      () => _i106.PostRepositoryImpl(
        postRemoteDatasource: gh<_i646.PostRemoteDatasource>(),
      ),
    );
    gh.factory<_i691.ProductRepository>(
      () => _i103.ProductRepositoryImpl(
        productRemoteDatasource: gh<_i102.ProductRemoteDatasource>(),
      ),
    );
    gh.factory<_i966.OtpBloc>(
      () => _i966.OtpBloc(
        sendOtpUsecase: gh<_i390.SendOtpUsecase>(),
        verifyOtpUsecase: gh<_i1067.VerifyOtpUsecase>(),
      ),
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
    gh.factory<_i973.ProfileRepository>(
      () => _i1058.ProfileRepositoryImpl(
        profileRemoteDatasource: gh<_i862.ProfileRemoteDatasource>(),
      ),
    );
    gh.factory<_i1019.ChangePasswordUsecase>(
      () => _i1019.ChangePasswordUsecase(
        profileRepository: gh<_i973.ProfileRepository>(),
      ),
    );
    gh.factory<_i585.GetDetailUserUsecase>(
      () => _i585.GetDetailUserUsecase(
        profileRepository: gh<_i973.ProfileRepository>(),
      ),
    );
    gh.factory<_i700.UpdateUserUsecase>(
      () => _i700.UpdateUserUsecase(
        profileRepository: gh<_i973.ProfileRepository>(),
      ),
    );
    gh.factory<_i312.GetDetailPostUsecase>(
      () => _i312.GetDetailPostUsecase(
        postRepository: gh<_i1068.PostRepository>(),
      ),
    );
    gh.factory<_i398.GetPostsUsecase>(
      () => _i398.GetPostsUsecase(postRepository: gh<_i1068.PostRepository>()),
    );
    gh.factory<_i240.HomeRepository>(
      () => _i203.HomeRepositoryImpl(
        homeRemoteDatasource: gh<_i545.HomeRemoteDatasource>(),
      ),
    );
    gh.factory<_i123.WalletRepository>(
      () => _i722.WalletRepositoryImpl(
        walletRemoteDatasource: gh<_i785.WalletRemoteDatasource>(),
      ),
    );
    gh.lazySingleton<_i234.GetAllSchoolUsecase>(
      () => _i234.GetAllSchoolUsecase(
        getAllSchoolRepository: gh<_i599.GetAllSchoolRepository>(),
      ),
    );
    gh.factory<_i989.AddNewOrderUsecase>(
      () => _i989.AddNewOrderUsecase(
        orderRepository: gh<_i797.OrderRepository>(),
      ),
    );
    gh.factory<_i1012.GetOrderDetailUsecase>(
      () => _i1012.GetOrderDetailUsecase(
        orderRepository: gh<_i797.OrderRepository>(),
      ),
    );
    gh.factory<_i27.GetOrderListUsecase>(
      () => _i27.GetOrderListUsecase(
        orderRepository: gh<_i797.OrderRepository>(),
      ),
    );
    gh.factory<_i386.AuthBloc>(
      () => _i386.AuthBloc(
        loginUsecase: gh<_i291.LoginUsecase>(),
        checkEmailPhoneExistUsecase: gh<_i64.CheckEmailPhoneExistUsecase>(),
        signUpUsecase: gh<_i853.SignUpUsecase>(),
        forgotPassUsecase: gh<_i771.ForgotPassUsecase>(),
        updateDeviceTokenUsecase: gh<_i564.UpdateDeviceTokenUsecase>(),
      ),
    );
    gh.factory<_i93.GetAllCatalogUsecase>(
      () => _i93.GetAllCatalogUsecase(
        productRepository: gh<_i691.ProductRepository>(),
      ),
    );
    gh.factory<_i325.GetProductByCatalogUsecase>(
      () => _i325.GetProductByCatalogUsecase(
        productRepository: gh<_i691.ProductRepository>(),
      ),
    );
    gh.factory<_i1059.GetProductDetailUsecase>(
      () => _i1059.GetProductDetailUsecase(
        productRepository: gh<_i691.ProductRepository>(),
      ),
    );
    gh.factory<_i653.GeneralRepository>(
      () => _i955.GeneralRepositoryImpl(
        generalRemoteDatasource: gh<_i617.GeneralRemoteDatasource>(),
      ),
    );
    gh.factory<_i420.GetAllProvinceUsecase>(
      () => _i420.GetAllProvinceUsecase(
        provinceAndWardRepository: gh<_i392.ProvinceAndWardRepository>(),
      ),
    );
    gh.factory<_i157.GetAllWardUsecase>(
      () => _i157.GetAllWardUsecase(
        provinceAndWardRepository: gh<_i392.ProvinceAndWardRepository>(),
      ),
    );
    gh.factory<_i410.DeleteNotiUsecase>(
      () => _i410.DeleteNotiUsecase(notiRepository: gh<_i380.NotiRepository>()),
    );
    gh.factory<_i65.GetAllNotiUsecase>(
      () => _i65.GetAllNotiUsecase(notiRepository: gh<_i380.NotiRepository>()),
    );
    gh.factory<_i815.GetDetailNotiUsecase>(
      () => _i815.GetDetailNotiUsecase(
        notiRepository: gh<_i380.NotiRepository>(),
      ),
    );
    gh.factory<_i70.ReadAllNotiUsecase>(
      () => _i70.ReadAllNotiUsecase(notiRepository: gh<_i380.NotiRepository>()),
    );
    gh.factory<_i1062.ReadNotiUsecase>(
      () => _i1062.ReadNotiUsecase(notiRepository: gh<_i380.NotiRepository>()),
    );
    gh.factory<_i83.CustomerRepository>(
      () => _i1045.CustomerRepositoryIml(
        customerRemoteDatasource: gh<_i630.CustomerRemoteDatasource>(),
      ),
    );
    gh.factory<_i457.PostBloc>(
      () => _i457.PostBloc(
        getDetailPostUsecase: gh<_i312.GetDetailPostUsecase>(),
      ),
    );
    gh.factory<_i343.GetAllBanksUsecase>(
      () => _i343.GetAllBanksUsecase(
        walletRepository: gh<_i123.WalletRepository>(),
      ),
    );
    gh.factory<_i588.GetBalanceUsecase>(
      () => _i588.GetBalanceUsecase(
        walletRepository: gh<_i123.WalletRepository>(),
      ),
    );
    gh.factory<_i803.GetListTransactionsUsecase>(
      () => _i803.GetListTransactionsUsecase(
        walletRepository: gh<_i123.WalletRepository>(),
      ),
    );
    gh.factory<_i813.RequestWithdrawUsecase>(
      () => _i813.RequestWithdrawUsecase(
        walletRepository: gh<_i123.WalletRepository>(),
      ),
    );
    gh.factory<_i545.CheckEmailPhoneUseCase>(
      () => _i545.CheckEmailPhoneUseCase(gh<_i83.CustomerRepository>()),
    );
    gh.lazySingleton<_i366.GetAllAreaUsecase>(
      () => _i366.GetAllAreaUsecase(
        getAllAreaRepository: gh<_i856.GetAllAreaRepository>(),
      ),
    );
    gh.factory<_i581.GetSettingGeneralUsecase>(
      () => _i581.GetSettingGeneralUsecase(
        generalRepository: gh<_i653.GeneralRepository>(),
      ),
    );
    gh.factory<_i222.GetSupportDetailUsecase>(
      () => _i222.GetSupportDetailUsecase(
        generalRepository: gh<_i653.GeneralRepository>(),
      ),
    );
    gh.factory<_i991.GetSupportsUsecase>(
      () => _i991.GetSupportsUsecase(
        generalRepository: gh<_i653.GeneralRepository>(),
      ),
    );
    gh.factory<_i432.ProductBloc>(
      () => _i432.ProductBloc(
        getProductDetailUsecase: gh<_i1059.GetProductDetailUsecase>(),
      ),
    );
    gh.factory<_i986.AddNewCustomerUsecase>(
      () => _i986.AddNewCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i342.GetCustomerCategoriesUsecase>(
      () => _i342.GetCustomerCategoriesUsecase(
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
    gh.factory<_i560.SearchCustomerUsecase>(
      () => _i560.SearchCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i569.UpdateProfileCustomerUsecase>(
      () => _i569.UpdateProfileCustomerUsecase(
        customerRepository: gh<_i83.CustomerRepository>(),
      ),
    );
    gh.factory<_i547.GetProductFeaturedUsecase>(
      () => _i547.GetProductFeaturedUsecase(
        homeRepository: gh<_i240.HomeRepository>(),
      ),
    );
    gh.factory<_i842.GetSlidersUsecase>(
      () => _i842.GetSlidersUsecase(homeRepository: gh<_i240.HomeRepository>()),
    );
    gh.factory<_i236.GetStatisticUsecase>(
      () =>
          _i236.GetStatisticUsecase(homeRepository: gh<_i240.HomeRepository>()),
    );
    gh.lazySingleton<_i848.ProfileBloc>(
      () => _i848.ProfileBloc(
        getDetailUserUsecase: gh<_i585.GetDetailUserUsecase>(),
        changePasswordUsecase: gh<_i1019.ChangePasswordUsecase>(),
        updateUserUsecase: gh<_i700.UpdateUserUsecase>(),
      ),
    );
    gh.factory<_i1034.OrderBloc>(
      () => _i1034.OrderBloc(
        getOrderDetailUsecase: gh<_i1012.GetOrderDetailUsecase>(),
        addNewOrderUsecase: gh<_i989.AddNewOrderUsecase>(),
      ),
    );
    gh.factory<_i430.GeneralBloc>(
      () => _i430.GeneralBloc(
        getSettingGeneralUsecase: gh<_i581.GetSettingGeneralUsecase>(),
        getSupportDetailUsecase: gh<_i222.GetSupportDetailUsecase>(),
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
        searchCustomerUsecase: gh<_i560.SearchCustomerUsecase>(),
        getCustomerCategoriesUsecase: gh<_i342.GetCustomerCategoriesUsecase>(),
      ),
    );
    gh.factory<_i186.HomeBloc>(
      () => _i186.HomeBloc(
        getSlidersUsecase: gh<_i842.GetSlidersUsecase>(),
        getStatisticUsecase: gh<_i236.GetStatisticUsecase>(),
        getProductFeaturedUsecase: gh<_i547.GetProductFeaturedUsecase>(),
      ),
    );
    gh.lazySingleton<_i737.NotiBloc>(
      () => _i737.NotiBloc(
        readAllNotiUsecase: gh<_i70.ReadAllNotiUsecase>(),
        getDetailNotiUsecase: gh<_i815.GetDetailNotiUsecase>(),
        readNotiUsecase: gh<_i1062.ReadNotiUsecase>(),
        deleteNotiUsecase: gh<_i410.DeleteNotiUsecase>(),
      ),
    );
    gh.lazySingleton<_i944.WalletBloc>(
      () => _i944.WalletBloc(
        getAllBanksUsecase: gh<_i343.GetAllBanksUsecase>(),
        getBalanceUsecase: gh<_i588.GetBalanceUsecase>(),
        requestWithdrawUsecase: gh<_i813.RequestWithdrawUsecase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i343.RegisterModule {}
