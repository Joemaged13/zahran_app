
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings/app_assets.dart';



class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  static const String routeName = 'splash_screen';
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go('/Login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          AppAssets.splashimage,
          width: 250,
          height: 90,
        ),
      ),
    );
  }
}
