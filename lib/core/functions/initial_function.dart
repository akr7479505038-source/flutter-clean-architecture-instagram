import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:instagram/core/utility/constant.dart';
import 'package:instagram/core/utility/injector.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';

Future<String?> initializeDefaultValues() async {
  await Future.wait([
    initializeDependencies(),
    GetStorage.init("AppLang"),
  ]);

  if (!kIsWeb) {
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
  }

  final sharePrefs = injector<SharedPreferences>();
  String? myId = sharePrefs.getString("myPersonalId");
  if (myId != null) myPersonalId = myId;
  return myId;
}
