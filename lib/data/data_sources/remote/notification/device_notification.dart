import 'dart:convert';

// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

import 'package:instagram/core/utility/app_config.dart';
import 'package:instagram/data/models/child_classes/notification.dart';
import 'package:instagram/data/models/parent_classes/without_sub_classes/push_notification.dart';

class DeviceNotification {
  static Future<void> pushNotification(
      {required CustomNotification customNotification,
      required String token}) async {
    String notificationRoute;
    String routeParameterId;
    if (customNotification.isThatPost) {
      notificationRoute = "post";
      routeParameterId = customNotification.postId;
    } else {
      notificationRoute = "profile";
      routeParameterId = customNotification.senderId;
    }
    PushNotification detail = PushNotification(
      title: customNotification.senderName,
      body: customNotification.text,
      deviceToken: token,
      notificationRoute: notificationRoute,
      routeParameterId: routeParameterId,

      /// to avoid errors
      isThatGroupChat: false,
      userCallingId: "",
    );
    return await sendPopupNotification(pushNotification: detail);
  }

  static Future<void> sendPopupNotification(
      {required PushNotification pushNotification}) async {
    if (AppConfig.notificationKey.isEmpty) {
      throw StateError(
        'FCM notification credentials are not configured. '
        'Send push notifications through a trusted backend.',
      );
    }

    final response = await http.post(
      Uri.parse('https://fcm.googleapis.com/fcm/send'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': AppConfig.notificationKey,
      },
      body: jsonEncode(pushNotification.toMap()),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError(
        'FCM notification request failed with HTTP ${response.statusCode}.',
      );
    }
  }
}
