import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ScreenUtilInit is required because your other files use ScreenUtil()
    return ScreenUtilInit(
      // The designSize is the size of the artboard used in the design (width, height)
      // 360x690 is a common default, but you can adjust this if your layout looks too small/big
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'NU BD Exchange',
          theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.white,
            useMaterial3: true, // Uses the latest Material Design standards
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}