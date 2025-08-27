import 'package:backgroung_sheduling/background_task.dart';
import 'package:backgroung_sheduling/home_screen.dart';
import 'package:backgroung_sheduling/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init notifications
  await NotificationService().init();

  // Init Workmanager
  Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: true, // disable in production
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
