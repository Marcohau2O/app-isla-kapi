import 'dart:io';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'core/notifications/notification_service.dart';
import 'core/notifications/firebase_messaging_handler.dart';

import 'router/app_router.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const KapiApp());
  
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyAeuFQD7cw69E_Ts3b4bmfW7nCwT49VwVc",
      appId: "1:1027020460093:android:4daa93cfbbc7b169c65a54",
      messagingSenderId: "1027020460093",
      projectId: "arka-418ce",
    ),
  );

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  final notificationService = NotificationService();
  await notificationService.init();

  await _requestPermissions();
  _configureForeground(notificationService);

}

Future<void> _requestPermissions() async {
  final messaging = FirebaseMessaging.instance;

  if (Platform.isAndroid) {
    final androidImpl = FlutterLocalNotificationsPlugin()
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.requestNotificationsPermission();
  }
}

void _configureForeground(NotificationService local) {
  FirebaseMessaging.onMessage.listen((message) {
    final title = message.notification?.title ?? "Notificación";
    final body = message.notification?.body ?? "Tienes un mensaje";

    local.showLocal(title: title, body: body);
  });

  FirebaseMessaging.onMessageOpenedApp.listen((message) {
    log("▶️ Notificación abierta: ${message.data}");
  });
}

class KapiApp extends StatelessWidget {
  const KapiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
