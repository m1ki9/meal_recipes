import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as zones;
import 'package:timezone/timezone.dart' as tz;

tz.TZDateTime nextNoon(tz.TZDateTime now) {
  return tz.TZDateTime(
    now.location,
    now.year,
    now.month,
    now.day + (now.hour >= 12 ? 1 : 0),
    12,
  );
}

Future<void> startReminders(VoidCallback openRecipe) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    return;
  }
  final plugin = FlutterLocalNotificationsPlugin();
  await plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    ),
    onDidReceiveNotificationResponse: (_) => openRecipe(),
  );
  final launch = await plugin.getNotificationAppLaunchDetails();
  if (launch?.didNotificationLaunchApp == true) {
    openRecipe();
  }
  try {
    await Firebase.initializeApp();
    final messaging = FirebaseMessaging.instance;
    final permission = await messaging.requestPermission();
    FirebaseMessaging.onMessageOpenedApp.listen((_) => openRecipe());
    if (await messaging.getInitialMessage() != null) {
      openRecipe();
    }
    if (permission.authorizationStatus == AuthorizationStatus.denied) {
      return;
    }
  } catch (e) {
    debugPrint('Firebase unavailable: $e');
    final android = plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (await android?.requestNotificationsPermission() != true) {
      return;
    }
  }
  zones.initializeTimeZones();
  final zone = await FlutterTimezone.getLocalTimezone();
  tz.setLocalLocation(tz.getLocation(zone.identifier));
  await plugin.zonedSchedule(
    id: 1,
    title: 'Recipe of the day',
    body: 'Open Recipes to discover a random meal!',
    scheduledDate: nextNoon(tz.TZDateTime.now(tz.local)),
    notificationDetails: const NotificationDetails(
      android: AndroidNotificationDetails('daily_recipe', 'Daily recipe'),
    ),
    androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    matchDateTimeComponents: DateTimeComponents.time,
  );
}
