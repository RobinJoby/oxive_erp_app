import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:oxive/res/routes/routes.dart';
import 'core/app_export.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

var globalMessengerKey = GlobalKey<ScaffoldMessengerState>();
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  initializeFirebase();
  ThemeHelper().changeTheme('primary');
  runApp(MyApp());
}

Future<void> initializeFirebase() async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner:false,
          supportedLocales: [
            Locale('en', 'US'), // Add your supported locales
          ],
          title: 'Concrete Industries Complex',
          locale: const Locale('en' ,'US'),
          fallbackLocale: const Locale('en' ,'US'),

          getPages: AppRoutes.appRoutes(),
        );
      },
    );
  }
}
