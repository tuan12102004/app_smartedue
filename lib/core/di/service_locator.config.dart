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
    gh.factory<_i705.DialogObserverBloc>(() => _i705.DialogObserverBloc());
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
    gh.lazySingleton<_i568.DioClient>(() => registerModule.dioClient);
    gh.lazySingleton<_i64.SharedPrefsService>(
      () => registerModule.sharedPrefsService(gh<_i460.SharedPreferences>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i343.RegisterModule {}
