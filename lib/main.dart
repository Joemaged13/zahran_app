
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'core/app_router/app_router.dart';
import 'core/theme/font_manager.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
     // designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child){
        return  MaterialApp.router(
          theme: ThemeData(
            fontFamily: FontManager.fontFamily,
          ),
          debugShowCheckedModeBanner: false,
          routerConfig: router,

        );
      }

    );
  }
}




