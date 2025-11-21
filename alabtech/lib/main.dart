import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'api/storage/storage_service.dart';
import 'api/services/notification_service.dart';
import 'screens/constance/constantstring.dart';
import 'screens/ui/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await StorageService.initHive();
  await NotificationService().initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ConstanceString.app,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        typography: Typography.material2021(),
      ),
      home: const LoginScreen(),
    );
  }
}
