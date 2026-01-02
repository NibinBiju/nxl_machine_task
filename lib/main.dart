import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:nxl_machine_task/firebase_options.dart';
import 'package:nxl_machine_task/provider/auth_provider.dart';
import 'package:nxl_machine_task/screens/home_page.dart';
import 'package:nxl_machine_task/screens/login_page.dart';
import 'package:nxl_machine_task/screens/registeration_page.dart';
import 'package:nxl_machine_task/screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthServicesProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
        routes: {
          '/login': (context) => LoginPage(),
          '/register': (context) => RegisterPage(),
          '/home': (context) => HomePage(),
        },
      ),
    );
  }
}
