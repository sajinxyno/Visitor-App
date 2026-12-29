import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:visitor_app/screens/login_screen.dart';
import 'package:visitor_app/screens/visit_details_screen.dart';
import 'package:visitor_app/screens/visitor_details_screen.dart';


import 'theme/app_colors.dart';



final GlobalKey<NavigatorState> navigatorKey =
GlobalKey<NavigatorState>();




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const VisitorApp());
}

class VisitorApp extends StatelessWidget {
  const VisitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      navigatorKey: navigatorKey,

      title: 'Visitor App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
