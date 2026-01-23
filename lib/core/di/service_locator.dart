import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'service_locator.config.dart';

final sl = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => sl.init();
void registerExtraDependencies() {} // Reset DI
Future<void> resetDi() async {
  await sl.reset();
  await configureDependencies();
  await sl.allReady();
}
