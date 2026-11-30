import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:instagram/core/utility/constant.dart';
import 'package:instagram/core/utility/injector.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';

Future<String?> initializeDefaultValues() async {
  await Firebase.initializeApp();
  await Future.wait([
    initializeDependencies(),
    GetStorage.init("AppLang"),
    if (!kIsWeb) _initializeCrashlytics(),
  ]);

  if (!kIsWeb) {
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
  }

  FirebaseMessaging.onBackgroundMessage(_backgroundHandler);

  final sharePrefs = injector<SharedPreferences>();
  String? myId = sharePrefs.getString("myPersonalId");
  if (myId != null) myPersonalId = myId;
  return myId;
}

Future<void> _initializeCrashlytics() async {
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  await FirebaseCrashlytics.instance
      .setCrashlyticsCollectionEnabled(!kDebugMode);
}

@pragma('vm:entry-point')
Future<void> _backgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  if (kDebugMode) {
    debugPrint(message.data.toString());
    debugPrint(message.notification?.title);
  }
}
