
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Fishbook',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: FB_LIGHT_PRIMARY,
            colorScheme: ColorScheme.fromSeed(
              seedColor: FB_PRIMARY,
            ),
          ),
          home: child,
        );
      },
      child: const HomeScreen(),
    );
  }
}
