import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final injector = GetIt.I;

Future<void> initializeDependencies() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  if (!injector.isRegistered<SharedPreferences>()) {
    injector.registerSingleton<SharedPreferences>(sharedPrefs);
  }
}
