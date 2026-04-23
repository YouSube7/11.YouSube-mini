import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yousube7/pages/MainScreen.dart';

void main() => runApp(ScreenUtilInit(
  designSize: Size(360,690),
  splitScreenMode: true,
  minTextAdapt: true,
  builder: (context, child) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Color(0xFF121212),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    ),
    home: MainScreen(),
  ),
));