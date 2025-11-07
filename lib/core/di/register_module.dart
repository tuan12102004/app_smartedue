import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  DioClient get dioClient => DioClient();

  @lazySingleton
  SharedPrefsService sharedPrefsService(SharedPreferences prefs) =>
      SharedPrefsService(prefs: prefs);

  @factoryMethod
  SelectBloc<bool> get selectBoolBloc => SelectBloc<bool>();

  @factoryMethod
  SelectBloc<DateTime> get selectDateBloc => SelectBloc<DateTime>();

  @factoryMethod
  SelectBloc<int> get selectIntBloc => SelectBloc<int>();

  @factoryMethod
  SelectBloc<Set<int>> get selectSetBloc => SelectBloc<Set<int>>();

  @factoryMethod
  SelectBloc<String> get selectStringBloc => SelectBloc<String>();
}
